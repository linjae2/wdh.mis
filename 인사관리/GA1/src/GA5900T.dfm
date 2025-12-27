object GA5900S: TGA5900S
  Left = 257
  Top = 147
  BorderStyle = bsSingle
  Caption = 'GA5900S '#45380#50900#52264#51089#50629
  ClientHeight = 604
  ClientWidth = 1019
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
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
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1019
    Height = 585
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = #45380#50900#52264' '#48143' '#54252#49345#50900#52264' '#52376#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Label85: TLabel
        Left = 12
        Top = 59
        Width = 38
        Height = 13
        Caption = #49457' '#47749
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Bevel1: TBevel
        Left = 1
        Top = 45
        Width = 848
        Height = 3
      end
      object Label3: TLabel
        Left = 123
        Top = 18
        Width = 15
        Height = 13
        Caption = #45380
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 4
        Top = 17
        Width = 60
        Height = 13
        Caption = #51089#50629#45380#46020
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ed_NAME: TEdit
        Left = 53
        Top = 55
        Width = 88
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 12
        OnKeyDown = ed_NAMEKeyDown
      end
      object pg1: TPageControl
        Left = 335
        Top = 84
        Width = 674
        Height = 467
        ActivePage = tabs_1
        TabOrder = 8
        object tabs_1: TTabSheet
          Caption = #51649#51333'/'#51649#44553#48324' '#45236#50669
          object Label7: TLabel
            Left = 2
            Top = 3
            Width = 354
            Height = 12
            Caption = #51649#51333'/'#51649#44553#48324' '#45236#50669#51012' '#45908#48660#53364#47533#54616#47732' '#49464#48512#45236#50669#51012' '#51312#54924#54633#45768#45796'.'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            WordWrap = True
          end
          object DBGrid3: TDBGrid
            Left = 0
            Top = 18
            Width = 666
            Height = 421
            Align = alBottom
            DataSource = DS1
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = HANGEUL_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -13
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = [fsBold]
            OnDblClick = DBGrid3DblClick
            Columns = <
              item
                Expanded = False
                FieldName = 'Ca_No'
                Title.Alignment = taCenter
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 51
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'JOBTYPE_NM'
                Title.Alignment = taCenter
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 155
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'POSRK_NM'
                Title.Alignment = taCenter
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 137
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CNT'
                Title.Alignment = taCenter
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 78
                Visible = True
              end>
          end
          object ltbx1: TListBox
            Left = 504
            Top = 58
            Width = 121
            Height = 97
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 13
            TabOrder = 1
            Visible = False
          end
          object ltbx2: TListBox
            Left = 508
            Top = 204
            Width = 121
            Height = 97
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 13
            TabOrder = 2
            Visible = False
          end
          object pl_Wait: TPanel
            Left = 2
            Top = 76
            Width = 301
            Height = 56
            BevelInner = bvLowered
            BevelWidth = 2
            Color = 8421631
            TabOrder = 3
            Visible = False
            object Label17: TLabel
              Left = 59
              Top = 23
              Width = 160
              Height = 13
              Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Animate1: TAnimate
              Left = 8
              Top = 5
              Width = 30
              Height = 25
              Active = True
              AutoSize = False
              CommonAVI = aviFindComputer
              StopFrame = 8
            end
          end
          object ListBox1: TListBox
            Left = 500
            Top = 28
            Width = 121
            Height = 405
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 13
            TabOrder = 4
            Visible = False
          end
        end
        object tabs_3: TTabSheet
          Caption = #49464#48512' '#45236#50669
          ImageIndex = 2
          object DBGrid4: TDBGrid
            Left = 0
            Top = 0
            Width = 666
            Height = 439
            Align = alClient
            DataSource = DS3
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = HANGEUL_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -13
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = [fsBold]
            Columns = <
              item
                Expanded = False
                FieldName = 'Ca_NO'
                Title.Alignment = taCenter
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 43
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'ID'
                Title.Alignment = taCenter
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 62
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NM'
                Title.Alignment = taCenter
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 69
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'YMVAC_OCCR'
                Title.Alignment = taCenter
                Title.Caption = #48156#49373#50900#52264
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 65
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'YRVAC_OCCR'
                Title.Alignment = taCenter
                Title.Caption = #48156#49373#45572#51652#52264
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'A_YRV_OCCR'
                Title.Alignment = taCenter
                Title.Caption = #48156#49373#45380#52264
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'YMVAC_USE'
                Title.Alignment = taCenter
                Title.Caption = #49324#50857#50900#52264
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Width = 65
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'YRVAC_USE'
                Title.Alignment = taCenter
                Title.Caption = #49324#50857#50672#52264
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'A_YRV_USE'
                Title.Alignment = taCenter
                Title.Caption = #49324#50857#45572#51652#52264
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'YMVAC_PYDY'
                Title.Alignment = taCenter
                Title.Caption = #50900#52264#51648#44553#51068#49688
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'YRVAC_PYDY'
                Title.Alignment = taCenter
                Title.Caption = #50672#52264#51648#44553#51068#49688
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'A_YRV_PYDY'
                Title.Alignment = taCenter
                Title.Caption = #45572#51652#52264#51648#44553#51068#49688
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'TIME'
                Title.Alignment = taCenter
                Title.Caption = #45800#49884#44036#45380#50900#52264#49884#44036#44228#49328
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clNavy
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = [fsBold]
                Visible = True
              end>
          end
        end
      end
      object DBGrid2: TDBGrid
        Left = 0
        Top = 84
        Width = 333
        Height = 467
        DataSource = DSReport
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clNavy
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = [fsBold]
        OnDblClick = DBGrid2DblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'ID'
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Width = 58
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NM'
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Width = 71
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Lu_DEPT_CD'
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Lu_JOBTYPE_CD'
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Width = 81
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IN_DTE'
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Width = 72
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'RET_DTE'
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SSN'
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Width = 128
            Visible = True
          end>
      end
      object bbt_delete: TBitBtn
        Tag = 1
        Left = 210
        Top = 52
        Width = 80
        Height = 25
        Caption = #49325#51228'(&D)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = bbt_deleteClick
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
      object bbt_input: TBitBtn
        Left = 257
        Top = 123
        Width = 75
        Height = 25
        Caption = #52628#44032'(&N)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Visible = False
        OnClick = bbt_inputClick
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
      object BitBtn3: TBitBtn
        Left = 156
        Top = 12
        Width = 165
        Height = 25
        Caption = #50672#50900#52264' '#44060#51064#48324#52376#47532
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnClick = BitBtn3Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
          7700333333337777777733333333008088003333333377F73377333333330088
          88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
          000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
          FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
          99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
          99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
          99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
          93337FFFF7737777733300000033333333337777773333333333}
        NumGlyphs = 2
      end
      object se_Year1: TSpinEdit
        Left = 66
        Top = 14
        Width = 54
        Height = 22
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        MaxValue = 3000
        MinValue = 1900
        ParentFont = False
        TabOrder = 4
        Value = 2004
        OnChange = se_Year1Change
      end
      object BitBtn1: TBitBtn
        Left = 321
        Top = 12
        Width = 165
        Height = 25
        Caption = #50672#50900#52264' '#51204#52404#51068#44292#52376#47532
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
        OnClick = BitBtn1Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
          7700333333337777777733333333008088003333333377F73377333333330088
          88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
          000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
          FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
          99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
          99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
          99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
          93337FFFF7737777733300000033333333337777773333333333}
        NumGlyphs = 2
      end
      object BitBtn4: TBitBtn
        Left = 486
        Top = 12
        Width = 165
        Height = 25
        Caption = #54252#49345#50900#52264' '#44060#51064#48324#52376#47532
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = BitBtn4Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
          7700333333337777777733333333008088003333333377F73377333333330088
          88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
          000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
          FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
          99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
          99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
          99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
          93337FFFF7737777733300000033333333337777773333333333}
        NumGlyphs = 2
      end
      object BitBtn5: TBitBtn
        Left = 651
        Top = 12
        Width = 180
        Height = 25
        Caption = #54252#49345#50900#52264' '#51204#52404#51068#44292#52376#47532
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        OnClick = BitBtn5Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
          7700333333337777777733333333008088003333333377F73377333333330088
          88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
          000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
          FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
          99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
          99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
          99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
          93337FFFF7737777733300000033333333337777773333333333}
        NumGlyphs = 2
      end
      object BitBtn6: TBitBtn
        Left = 531
        Top = 52
        Width = 80
        Height = 25
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
        OnClick = BitBtn6Click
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
      object Panel2: TPanel
        Left = 334
        Top = 53
        Width = 167
        Height = 24
        Caption = #52376#47532#44208#44284' '#51312#54924
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 10
      end
      object bbt_close: TBitBtn
        Left = 612
        Top = 52
        Width = 80
        Height = 25
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 11
        OnClick = bbt_closeClick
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
      object ed_ID: TEdit
        Left = 146
        Top = 55
        Width = 62
        Height = 21
        Color = clSilver
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 13
      end
    end
    object TabSheet3: TTabSheet
      Caption = #51312#54924' '#48143' '#52636#47141'(2004)'
      ImageIndex = 2
      object stgrid1: TAdvStringGrid
        Left = 0
        Top = 109
        Width = 1011
        Height = 448
        Cursor = crDefault
        Align = alClient
        ColCount = 27
        DefaultRowHeight = 21
        DefaultDrawing = False
        FixedCols = 5
        RowCount = 10
        FixedRows = 2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        GridLineWidth = 1
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goEditing]
        ParentFont = False
        TabOrder = 2
        OnDrawCell = stgrid1DrawCell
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
        OnCanEditCell = stgrid1CanEditCell
        OnCellValidate = stgrid1CellValidate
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
        Flat = False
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
        FixedColWidth = 40
        FixedRowHeight = 21
        FixedRowAlways = True
        FixedColAlways = True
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
          40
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
          64
          64
          64
          64
          64
          64
          64
          64)
        RowHeights = (
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21)
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1011
        Height = 109
        Align = alTop
        TabOrder = 0
        object Panel7: TPanel
          Left = 807
          Top = 5
          Width = 84
          Height = 96
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = #50630#51020
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
        end
        object GroupBox1: TGroupBox
          Left = 1
          Top = 5
          Width = 453
          Height = 101
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object Label13: TLabel
            Left = 8
            Top = 27
            Width = 60
            Height = 13
            Caption = #49548#49549#48512#49436
          end
          object Label2: TLabel
            Left = 8
            Top = 66
            Width = 60
            Height = 13
            Caption = #51089#50629#45380#46020
          end
          object Label1: TLabel
            Left = 134
            Top = 66
            Width = 15
            Height = 13
            Caption = #45380
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object rg_1: TRadioGroup
            Left = 255
            Top = 15
            Width = 194
            Height = 34
            Columns = 3
            ItemIndex = 0
            Items.Strings = (
              #51204#52404
              #48512#49436
              #44060#51064#48324)
            TabOrder = 0
            OnClick = rg_1Click
          end
          object se_Year: TSpinEdit
            Left = 72
            Top = 62
            Width = 54
            Height = 22
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 2090
            MinValue = 1990
            ParentFont = False
            TabOrder = 1
            Value = 2004
            OnChange = se_YearChange
          end
          object rg_2: TRadioGroup
            Left = 152
            Top = 52
            Width = 297
            Height = 34
            Columns = 4
            ItemIndex = 0
            Items.Strings = (
              #51204'  '#52404
              #51068#48152#51649
              #51204#51076#51032
              #45800#49884#44036)
            TabOrder = 2
          end
          object cb_deptcd: TColumnComboBox
            Left = 71
            Top = 24
            Width = 184
            Height = 22
            Color = clWindow
            Ctl3D = True
            Columns = <
              item
                Color = clWindow
                ColumnType = ctText
                Width = 125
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
            DropWidth = 184
            DropHeight = 200
            Etched = False
            Flat = False
            FlatParentColor = True
            FlatLineColor = clBlack
            FocusBorder = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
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
            TabOrder = 3
          end
        end
        object Panel4: TPanel
          Left = 1
          Top = 1
          Width = 100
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
          TabOrder = 1
        end
        object bbt_Find: TBitBtn
          Left = 902
          Top = 4
          Width = 100
          Height = 25
          Caption = #51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = bbt_FindClick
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
        object bbt_print: TBitBtn
          Left = 902
          Top = 30
          Width = 100
          Height = 25
          Caption = #51064#49604'(&P)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          OnClick = bbt_Preview4Click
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
        object gbx_3401B: TGroupBox
          Left = 455
          Top = 5
          Width = 351
          Height = 101
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          object Label9: TLabel
            Left = 12
            Top = 80
            Width = 136
            Height = 13
            Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
          end
          object Label6: TLabel
            Left = 257
            Top = 52
            Width = 14
            Height = 13
            Caption = #65291
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 86
            Top = 52
            Width = 14
            Height = 13
            Caption = #65291
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 172
            Top = 52
            Width = 14
            Height = 13
            Caption = #65291
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object cbx_Jobtype_Cd: TCheckBox
            Left = 82
            Top = 23
            Width = 54
            Height = 17
            Hint = 'JOBTYPE_CD'
            Caption = #51649' '#51333
            TabOrder = 1
            OnClick = cbx_Dept_cdClick
          end
          object cbx_Nm: TCheckBox
            Left = 204
            Top = 23
            Width = 60
            Height = 17
            Hint = 'NM'
            Caption = #49457' '#47749
            TabOrder = 2
            OnClick = cbx_Dept_cdClick
          end
          object cbx_Id: TCheckBox
            Left = 266
            Top = 23
            Width = 75
            Height = 17
            Hint = 'ID'
            Caption = #44060#51064#48264#54840
            TabOrder = 3
            OnClick = cbx_Dept_cdClick
          end
          object pn_Seq1: TPanel
            Left = 15
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 5
          end
          object pn_Seq3: TPanel
            Left = 186
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 6
          end
          object cbx_Dept_cd: TCheckBox
            Left = 15
            Top = 23
            Width = 60
            Height = 17
            Hint = 'SERIALNO'
            Caption = #48512#49436#47749
            TabOrder = 0
            OnClick = cbx_Dept_cdClick
          end
          object cbx_Posrk_cd: TCheckBox
            Left = 144
            Top = 23
            Width = 54
            Height = 17
            Hint = 'POSRK_CD'
            Caption = #51649' '#44553
            TabOrder = 4
            OnClick = cbx_Dept_cdClick
          end
          object pn_Seq4: TPanel
            Left = 273
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 7
          end
          object pn_Seq2: TPanel
            Left = 101
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 8
          end
          object CheckBox1: TCheckBox
            Left = 206
            Top = 78
            Width = 143
            Height = 17
            Caption = #54252#49345#50900#52264#52636#47141#50668#48512
            TabOrder = 9
          end
        end
        object Panel5: TPanel
          Left = 461
          Top = 1
          Width = 120
          Height = 19
          BevelOuter = bvNone
          Caption = #52636#47141#49692' '#49440#53469
          Color = clNavy
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
        end
        object Panel6: TPanel
          Left = 807
          Top = 1
          Width = 80
          Height = 19
          BevelOuter = bvNone
          Caption = #49548#44228' '#49440#53469
          Color = clNavy
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 6
        end
        object bbn_EXCEL: TBitBtn
          Left = 902
          Top = 55
          Width = 100
          Height = 25
          Caption = '&EXCEL'#48320#54872
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 8
          OnClick = bbn_EXCELClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
            333333333333337FF3333333333333903333333333333377FF33333333333399
            03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
            99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
            99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
            03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
            33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
            33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
            3333777777333333333333333333333333333333333333333333}
          NumGlyphs = 2
        end
        object BitBtn11: TBitBtn
          Left = 902
          Top = 81
          Width = 100
          Height = 25
          Caption = #51200#51109
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 9
          OnClick = BitBtn11Click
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
      object Panel8: TPanel
        Left = 326
        Top = 194
        Width = 368
        Height = 290
        BevelInner = bvRaised
        BevelOuter = bvLowered
        BorderWidth = 2
        TabOrder = 1
        Visible = False
        object Label43: TLabel
          Left = 17
          Top = 51
          Width = 60
          Height = 13
          Caption = #44060#51064#48264#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Bevel2: TBevel
          Left = 10
          Top = 36
          Width = 348
          Height = 244
        end
        object Label31: TLabel
          Left = 178
          Top = 82
          Width = 49
          Height = 13
          Caption = 'Label31'
        end
        object Label30: TLabel
          Left = 18
          Top = 14
          Width = 151
          Height = 13
          Caption = #9632#44060#51064#48324' '#45380#50900#52264' '#51312#54924
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbed_ID2: TDBEdit
          Tag = 1
          Left = 79
          Top = 46
          Width = 48
          Height = 21
          Color = 12582911
          DataField = 'ID'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          TabOrder = 0
          OnKeyPress = dbed_ID2KeyPress
        end
        object BitBtn7: TBitBtn
          Tag = 1
          Left = 137
          Top = 46
          Width = 75
          Height = 25
          Caption = #49325#51228'(&D)'
          TabOrder = 1
          OnClick = BitBtn7Click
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
        object DBGrid1: TDBGrid
          Left = 18
          Top = 77
          Width = 331
          Height = 196
          TabStop = False
          DataSource = DSnm_1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clNavy
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = [fsBold]
          Columns = <
            item
              Color = 15724527
              Expanded = False
              FieldName = 'ID'
              Width = 63
              Visible = True
            end
            item
              Color = 15724527
              Expanded = False
              FieldName = 'NM'
              Width = 71
              Visible = True
            end
            item
              Color = 15724527
              Expanded = False
              FieldName = 'Lu_DEPT_CD'
              Width = 161
              Visible = True
            end>
        end
        object bbt_input2: TBitBtn
          Left = 317
          Top = 127
          Width = 75
          Height = 25
          Caption = #52628#44032'(&N)'
          Enabled = False
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          Visible = False
          OnClick = bbt_input2Click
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
        object BitBtn8: TBitBtn
          Left = 215
          Top = 46
          Width = 75
          Height = 25
          Caption = #51333#47308
          TabOrder = 2
          OnClick = BitBtn8Click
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
    end
    object TabSheet2: TTabSheet
      Caption = #51312#54924' '#48143' '#52636#47141'(2005 '#51060#54980')'
      ImageIndex = 2
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 1011
        Height = 109
        Align = alTop
        TabOrder = 0
        object Panel9: TPanel
          Left = 811
          Top = 5
          Width = 81
          Height = 96
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = #50630#51020
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
        end
        object GroupBox2: TGroupBox
          Left = 1
          Top = 5
          Width = 456
          Height = 95
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object Label4: TLabel
            Left = 8
            Top = 27
            Width = 60
            Height = 13
            Caption = #49548#49549#48512#49436
          end
          object Label8: TLabel
            Left = 8
            Top = 66
            Width = 60
            Height = 13
            Caption = #51089#50629#45380#46020
          end
          object Label10: TLabel
            Left = 134
            Top = 66
            Width = 15
            Height = 13
            Caption = #45380
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object rg_3: TRadioGroup
            Left = 259
            Top = 15
            Width = 194
            Height = 34
            Columns = 3
            ItemIndex = 0
            Items.Strings = (
              #51204#52404
              #48512#49436
              #44060#51064#48324)
            TabOrder = 0
            OnClick = rg_1Click
          end
          object se_Year2: TSpinEdit
            Left = 72
            Top = 62
            Width = 54
            Height = 22
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 3000
            MinValue = 1990
            ParentFont = False
            TabOrder = 1
            Value = 2004
            OnChange = se_Year2Change
          end
          object rg_4: TRadioGroup
            Left = 259
            Top = 52
            Width = 144
            Height = 34
            Columns = 2
            ItemIndex = 0
            Items.Strings = (
              #51068#48152#51649
              #45800#49884#44036)
            TabOrder = 2
          end
          object cb_deptcd1: TColumnComboBox
            Left = 71
            Top = 24
            Width = 184
            Height = 22
            Color = clWindow
            Ctl3D = True
            Columns = <
              item
                Color = clWindow
                ColumnType = ctText
                Width = 125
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
            DropWidth = 184
            DropHeight = 200
            Etched = False
            Flat = False
            FlatParentColor = True
            FlatLineColor = clBlack
            FocusBorder = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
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
            TabOrder = 3
          end
        end
        object Panel10: TPanel
          Left = 1
          Top = 1
          Width = 100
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
          TabOrder = 1
        end
        object BitBtn2: TBitBtn
          Left = 905
          Top = 14
          Width = 100
          Height = 25
          Caption = #51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = BitBtn2Click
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
        object BitBtn9: TBitBtn
          Left = 905
          Top = 40
          Width = 100
          Height = 25
          Caption = #51064#49604'(&P)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          OnClick = bbt_Preview4Click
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
        object GroupBox3: TGroupBox
          Left = 459
          Top = 4
          Width = 351
          Height = 97
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          object Label11: TLabel
            Left = 12
            Top = 80
            Width = 136
            Height = 13
            Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
          end
          object Label12: TLabel
            Left = 257
            Top = 52
            Width = 14
            Height = 13
            Caption = #65291
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label16: TLabel
            Left = 86
            Top = 52
            Width = 14
            Height = 13
            Caption = #65291
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 172
            Top = 52
            Width = 14
            Height = 13
            Caption = #65291
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object CheckBox2: TCheckBox
            Left = 82
            Top = 23
            Width = 54
            Height = 17
            Hint = 'JOBTYPE_CD'
            Caption = #51649' '#51333
            TabOrder = 1
            OnClick = cbx_Dept_cdClick
          end
          object CheckBox3: TCheckBox
            Left = 204
            Top = 23
            Width = 60
            Height = 17
            Hint = 'NM'
            Caption = #49457' '#47749
            TabOrder = 2
            OnClick = cbx_Dept_cdClick
          end
          object CheckBox4: TCheckBox
            Left = 266
            Top = 23
            Width = 75
            Height = 17
            Hint = 'ID'
            Caption = #44060#51064#48264#54840
            TabOrder = 3
            OnClick = cbx_Dept_cdClick
          end
          object Panel11: TPanel
            Left = 15
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 5
          end
          object Panel12: TPanel
            Left = 186
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 6
          end
          object CheckBox5: TCheckBox
            Left = 15
            Top = 23
            Width = 60
            Height = 17
            Hint = 'SERIALNO'
            Caption = #48512#49436#47749
            TabOrder = 0
            OnClick = cbx_Dept_cdClick
          end
          object CheckBox6: TCheckBox
            Left = 144
            Top = 23
            Width = 54
            Height = 17
            Hint = 'POSRK_CD'
            Caption = #51649' '#44553
            TabOrder = 4
            OnClick = cbx_Dept_cdClick
          end
          object Panel13: TPanel
            Left = 273
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 7
          end
          object Panel14: TPanel
            Left = 101
            Top = 49
            Width = 70
            Height = 21
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = clBlack
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clYellow
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 8
          end
          object CheckBox7: TCheckBox
            Left = 206
            Top = 78
            Width = 143
            Height = 17
            Caption = #54252#49345#50900#52264#52636#47141#50668#48512
            TabOrder = 9
          end
        end
        object Panel15: TPanel
          Left = 462
          Top = 1
          Width = 120
          Height = 19
          BevelOuter = bvNone
          Caption = #52636#47141#49692' '#49440#53469
          Color = clNavy
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
        end
        object Panel16: TPanel
          Left = 812
          Top = 1
          Width = 80
          Height = 19
          BevelOuter = bvNone
          Caption = #49548#44228' '#49440#53469
          Color = clNavy
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 6
        end
        object BitBtn10: TBitBtn
          Left = 905
          Top = 65
          Width = 100
          Height = 25
          Caption = '&EXCEL'#48320#54872
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 8
          OnClick = bbn_EXCELClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
            333333333333337FF3333333333333903333333333333377FF33333333333399
            03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
            99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
            99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
            03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
            33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
            33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
            3333777777333333333333333333333333333333333333333333}
          NumGlyphs = 2
        end
      end
      object Panel17: TPanel
        Left = 0
        Top = 109
        Width = 1011
        Height = 448
        Align = alClient
        Caption = 'Panel17'
        TabOrder = 1
        object stgrid2: TAdvStringGrid
          Left = 1
          Top = 1
          Width = 1009
          Height = 446
          Cursor = crDefault
          Align = alClient
          ColCount = 21
          DefaultRowHeight = 21
          DefaultDrawing = False
          FixedCols = 5
          RowCount = 5
          FixedRows = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          GridLineWidth = 1
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
          ParentFont = False
          TabOrder = 0
          OnDrawCell = stgrid2DrawCell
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
          Flat = False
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
          FixedColWidth = 64
          FixedRowHeight = 21
          FixedRowAlways = True
          FixedColAlways = True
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
        end
      end
    end
  end
  object Memo1: TMemo
    Left = 392
    Top = 400
    Width = 441
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 1
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 585
    Width = 1019
    Height = 19
    Panels = <>
  end
  object ProgressBar1: TProgressBar
    Left = 1
    Top = 589
    Width = 1015
    Height = 13
    TabOrder = 3
    Visible = False
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 709
    Top = 173
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 431
    Top = 328
  end
  object DSReport: TDataSource
    DataSet = CDSetReport
    Left = 178
    Top = 428
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 67
    Top = 227
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 659
    Top = 107
  end
  object DSnm_1: TDataSource
    DataSet = CDSetnm_1
    Left = 281
    Top = 328
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 390
    Top = 328
    object CDSetnmLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmINTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSetnmRET_DTE: TStringField
      FieldName = 'RET_DTE'
    end
    object CDSetnmCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSetnmSSN: TStringField
      FieldName = 'SSN'
    end
    object CDSetnmIN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object CDSetnmENG_NM: TStringField
      FieldName = 'ENG_NM'
    end
    object CDSetnmHANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetnmBRTH: TStringField
      FieldName = 'BRTH'
    end
    object CDSetnmBRTH_CLS: TStringField
      FieldName = 'BRTH_CLS'
    end
    object CDSetnmSEX_CLS: TStringField
      FieldName = 'SEX_CLS'
    end
    object CDSetnmPYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSetnmDUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSetnmPOS_DTE1: TStringField
      FieldName = 'POS_DTE1'
    end
    object CDSetnmPOS_EDTE1: TStringField
      FieldName = 'POS_EDTE1'
    end
    object CDSetnmDUTY_CD2: TStringField
      FieldName = 'DUTY_CD2'
    end
    object CDSetnmPOS_DTE2: TStringField
      FieldName = 'POS_DTE2'
    end
    object CDSetnmPOS_EDTE2: TStringField
      FieldName = 'POS_EDTE2'
    end
    object CDSetnmDUTY_CD3: TStringField
      FieldName = 'DUTY_CD3'
    end
    object CDSetnmPOS_DTE3: TStringField
      FieldName = 'POS_DTE3'
    end
    object CDSetnmPOS_EDTE3: TStringField
      FieldName = 'POS_EDTE3'
    end
    object CDSetnmDUTY_CD4: TStringField
      FieldName = 'DUTY_CD4'
    end
    object CDSetnmPOS_DTE4: TStringField
      FieldName = 'POS_DTE4'
    end
    object CDSetnmPOS_EDTE4: TStringField
      FieldName = 'POS_EDTE4'
    end
    object CDSetnmDUTY_CD5: TStringField
      FieldName = 'DUTY_CD5'
    end
    object CDSetnmPOS_DTE5: TStringField
      FieldName = 'POS_DTE5'
    end
    object CDSetnmPOS_EDTE5: TStringField
      FieldName = 'POS_EDTE5'
    end
    object CDSetnmJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSetnmJIK_CD: TStringField
      FieldName = 'JIK_CD'
    end
    object CDSetnmBRANCH_CD: TStringField
      FieldName = 'BRANCH_CD'
    end
    object CDSetnmENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
    end
    object CDSetnmPYSTEP_DTE: TStringField
      FieldName = 'PYSTEP_DTE'
    end
    object CDSetnmBLN_DTE: TStringField
      FieldName = 'BLN_DTE'
    end
    object CDSetnmPOSRK_DTE: TStringField
      FieldName = 'POSRK_DTE'
    end
    object CDSetnmBOHUN_CD: TStringField
      FieldName = 'BOHUN_CD'
    end
    object CDSetnmBOHUN_NO: TStringField
      FieldName = 'BOHUN_NO'
    end
    object CDSetnmBOHUN_ORG: TStringField
      FieldName = 'BOHUN_ORG'
    end
    object CDSetnmHDC_CD: TStringField
      FieldName = 'HDC_CD'
    end
    object CDSetnmHDC_TYPE: TStringField
      FieldName = 'HDC_TYPE'
    end
    object CDSetnmADDR1_CD: TStringField
      FieldName = 'ADDR1_CD'
    end
    object CDSetnmHOUSE_HNM: TStringField
      FieldName = 'HOUSE_HNM'
    end
    object CDSetnmRELA_HCD: TStringField
      FieldName = 'RELA_HCD'
    end
    object CDSetnmHOUSEH_NAM: TStringField
      FieldName = 'HOUSEH_NAM'
    end
    object CDSetnmBONKWAN: TStringField
      FieldName = 'BONKWAN'
    end
    object CDSetnmRLIGN_NM: TStringField
      FieldName = 'RLIGN_NM'
    end
    object CDSetnmHOBBY_CD: TStringField
      FieldName = 'HOBBY_CD'
    end
    object CDSetnmHOUSING_YN: TStringField
      FieldName = 'HOUSING_YN'
    end
    object CDSetnmMRY: TStringField
      FieldName = 'MRY'
    end
    object CDSetnmABO: TStringField
      FieldName = 'ABO'
    end
    object CDSetnmADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSetnmADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSetnmHOUSE_TEL: TStringField
      FieldName = 'HOUSE_TEL'
    end
    object CDSetnmPA_DUTY_YN: TStringField
      FieldName = 'PA_DUTY_YN'
    end
    object CDSetnmPA_PLACE_CD: TStringField
      FieldName = 'PA_PLACE_CD'
    end
    object CDSetnmPA_FROM: TStringField
      FieldName = 'PA_FROM'
    end
    object CDSetnmPA_TO: TStringField
      FieldName = 'PA_TO'
    end
    object CDSetnmSUSPN_YN: TStringField
      FieldName = 'SUSPN_YN'
    end
    object CDSetnmSUSPN_FROM: TStringField
      FieldName = 'SUSPN_FROM'
    end
    object CDSetnmSUSPN_TO: TStringField
      FieldName = 'SUSPN_TO'
    end
    object CDSetnmPPTIME_FROM: TStringField
      FieldName = 'PPTIME_FROM'
    end
    object CDSetnmPPTIME_TO: TStringField
      FieldName = 'PPTIME_TO'
    end
    object CDSetnmPAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSetnmHPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSetnmADDR2: TStringField
      FieldName = 'ADDR2'
    end
    object CDSetnmPREV_ID: TStringField
      FieldName = 'PREV_ID'
    end
    object CDSetnmUNION_YN: TStringField
      FieldName = 'UNION_YN'
    end
    object CDSetnmLICNO: TStringField
      FieldName = 'LICNO'
    end
    object CDSetnmREGIT_NO: TStringField
      FieldName = 'REGIT_NO'
    end
    object CDSetnmEMAIL_ADDR: TStringField
      FieldName = 'EMAIL_ADDR'
    end
    object CDSetnmPOS_SDTE1: TStringField
      FieldName = 'POS_SDTE1'
      Size = 10
    end
    object CDSetnmPOS_SDTE2: TStringField
      FieldName = 'POS_SDTE2'
      Size = 10
    end
    object CDSetnmPOS_SDTE3: TStringField
      FieldName = 'POS_SDTE3'
      Size = 10
    end
    object CDSetnmPOS_SDTE4: TStringField
      FieldName = 'POS_SDTE4'
      Size = 10
    end
    object CDSetnmPOS_SDTE5: TStringField
      FieldName = 'POS_SDTE5'
      Size = 10
    end
    object CDSetnmHGHT: TBCDField
      FieldName = 'HGHT'
      Precision = 12
      Size = 0
    end
    object CDSetnmBWT: TBCDField
      FieldName = 'BWT'
      Precision = 12
      Size = 0
    end
    object CDSetnmPTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object CDSetnmJOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSetnmGAUN: TStringField
      FieldName = 'GAUN'
      Size = 5
    end
    object CDSetnmGIJANG: TStringField
      FieldName = 'GIJANG'
      Size = 4
    end
    object CDSetnmSOMEA: TStringField
      FieldName = 'SOMEA'
      Size = 5
    end
    object CDSetnmHOBBY: TStringField
      FieldName = 'HOBBY'
    end
    object CDSetnmGUN_BO: TStringField
      FieldName = 'GUN_BO'
      Size = 1
    end
  end
  object CDSetnm_1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 234
    Top = 320
    object CDSetnm_1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSetnm_1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetnm_1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnm_1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnm_1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnm_1INTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSetnm_1Lu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnm_1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnm_1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnm_1RET_DTE: TStringField
      FieldName = 'RET_DTE'
    end
    object CDSetnm_1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSetnm_1SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSetnm_1IN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object CDSetnm_1ENG_NM: TStringField
      FieldName = 'ENG_NM'
    end
    object CDSetnm_1HANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetnm_1BRTH: TStringField
      FieldName = 'BRTH'
    end
    object CDSetnm_1BRTH_CLS: TStringField
      FieldName = 'BRTH_CLS'
    end
    object CDSetnm_1SEX_CLS: TStringField
      FieldName = 'SEX_CLS'
    end
    object CDSetnm_1PYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSetnm_1DUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSetnm_1POS_DTE1: TStringField
      FieldName = 'POS_DTE1'
    end
    object CDSetnm_1POS_EDTE1: TStringField
      FieldName = 'POS_EDTE1'
    end
    object CDSetnm_1DUTY_CD2: TStringField
      FieldName = 'DUTY_CD2'
    end
    object CDSetnm_1POS_DTE2: TStringField
      FieldName = 'POS_DTE2'
    end
    object CDSetnm_1POS_EDTE2: TStringField
      FieldName = 'POS_EDTE2'
    end
    object CDSetnm_1DUTY_CD3: TStringField
      FieldName = 'DUTY_CD3'
    end
    object CDSetnm_1POS_DTE3: TStringField
      FieldName = 'POS_DTE3'
    end
    object CDSetnm_1POS_EDTE3: TStringField
      FieldName = 'POS_EDTE3'
    end
    object CDSetnm_1DUTY_CD4: TStringField
      FieldName = 'DUTY_CD4'
    end
    object CDSetnm_1POS_DTE4: TStringField
      FieldName = 'POS_DTE4'
    end
    object CDSetnm_1POS_EDTE4: TStringField
      FieldName = 'POS_EDTE4'
    end
    object CDSetnm_1DUTY_CD5: TStringField
      FieldName = 'DUTY_CD5'
    end
    object CDSetnm_1POS_DTE5: TStringField
      FieldName = 'POS_DTE5'
    end
    object CDSetnm_1POS_EDTE5: TStringField
      FieldName = 'POS_EDTE5'
    end
    object CDSetnm_1JOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSetnm_1JIK_CD: TStringField
      FieldName = 'JIK_CD'
    end
    object CDSetnm_1BRANCH_CD: TStringField
      FieldName = 'BRANCH_CD'
    end
    object CDSetnm_1ENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
    end
    object CDSetnm_1PYSTEP_DTE: TStringField
      FieldName = 'PYSTEP_DTE'
    end
    object CDSetnm_1BLN_DTE: TStringField
      FieldName = 'BLN_DTE'
    end
    object CDSetnm_1POSRK_DTE: TStringField
      FieldName = 'POSRK_DTE'
    end
    object CDSetnm_1BOHUN_CD: TStringField
      FieldName = 'BOHUN_CD'
    end
    object CDSetnm_1BOHUN_NO: TStringField
      FieldName = 'BOHUN_NO'
    end
    object CDSetnm_1BOHUN_ORG: TStringField
      FieldName = 'BOHUN_ORG'
    end
    object CDSetnm_1HDC_CD: TStringField
      FieldName = 'HDC_CD'
    end
    object CDSetnm_1HDC_TYPE: TStringField
      FieldName = 'HDC_TYPE'
    end
    object CDSetnm_1ADDR1_CD: TStringField
      FieldName = 'ADDR1_CD'
    end
    object CDSetnm_1HOUSE_HNM: TStringField
      FieldName = 'HOUSE_HNM'
    end
    object CDSetnm_1RELA_HCD: TStringField
      FieldName = 'RELA_HCD'
    end
    object CDSetnm_1HOUSEH_NAM: TStringField
      FieldName = 'HOUSEH_NAM'
    end
    object CDSetnm_1BONKWAN: TStringField
      FieldName = 'BONKWAN'
    end
    object CDSetnm_1RLIGN_NM: TStringField
      FieldName = 'RLIGN_NM'
    end
    object CDSetnm_1HOBBY_CD: TStringField
      FieldName = 'HOBBY_CD'
    end
    object CDSetnm_1HOUSING_YN: TStringField
      FieldName = 'HOUSING_YN'
    end
    object CDSetnm_1MRY: TStringField
      FieldName = 'MRY'
    end
    object CDSetnm_1ABO: TStringField
      FieldName = 'ABO'
    end
    object CDSetnm_1ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSetnm_1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSetnm_1HOUSE_TEL: TStringField
      FieldName = 'HOUSE_TEL'
    end
    object CDSetnm_1PA_DUTY_YN: TStringField
      FieldName = 'PA_DUTY_YN'
    end
    object CDSetnm_1PA_PLACE_CD: TStringField
      FieldName = 'PA_PLACE_CD'
    end
    object CDSetnm_1PA_FROM: TStringField
      FieldName = 'PA_FROM'
    end
    object CDSetnm_1PA_TO: TStringField
      FieldName = 'PA_TO'
    end
    object CDSetnm_1SUSPN_YN: TStringField
      FieldName = 'SUSPN_YN'
    end
    object CDSetnm_1SUSPN_FROM: TStringField
      FieldName = 'SUSPN_FROM'
    end
    object CDSetnm_1SUSPN_TO: TStringField
      FieldName = 'SUSPN_TO'
    end
    object CDSetnm_1PPTIME_FROM: TStringField
      FieldName = 'PPTIME_FROM'
    end
    object CDSetnm_1PPTIME_TO: TStringField
      FieldName = 'PPTIME_TO'
    end
    object CDSetnm_1PAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSetnm_1HPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSetnm_1ADDR2: TStringField
      FieldName = 'ADDR2'
    end
    object CDSetnm_1PREV_ID: TStringField
      FieldName = 'PREV_ID'
    end
    object CDSetnm_1UNION_YN: TStringField
      FieldName = 'UNION_YN'
    end
    object CDSetnm_1LICNO: TStringField
      FieldName = 'LICNO'
    end
    object CDSetnm_1REGIT_NO: TStringField
      FieldName = 'REGIT_NO'
    end
    object CDSetnm_1EMAIL_ADDR: TStringField
      FieldName = 'EMAIL_ADDR'
    end
    object CDSetnm_1POS_SDTE1: TStringField
      FieldName = 'POS_SDTE1'
      Size = 10
    end
    object CDSetnm_1POS_SDTE2: TStringField
      FieldName = 'POS_SDTE2'
      Size = 10
    end
    object CDSetnm_1POS_SDTE3: TStringField
      FieldName = 'POS_SDTE3'
      Size = 10
    end
    object CDSetnm_1POS_SDTE4: TStringField
      FieldName = 'POS_SDTE4'
      Size = 10
    end
    object CDSetnm_1POS_SDTE5: TStringField
      FieldName = 'POS_SDTE5'
      Size = 10
    end
    object CDSetnm_1HGHT: TBCDField
      FieldName = 'HGHT'
      Precision = 12
      Size = 0
    end
    object CDSetnm_1BWT: TBCDField
      FieldName = 'BWT'
      Precision = 12
      Size = 0
    end
    object CDSetnm_1PTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object CDSetnm_1JOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSetnm_1GAUN: TStringField
      FieldName = 'GAUN'
      Size = 5
    end
    object CDSetnm_1GIJANG: TStringField
      FieldName = 'GIJANG'
      Size = 4
    end
    object CDSetnm_1SOMEA: TStringField
      FieldName = 'SOMEA'
      Size = 5
    end
    object CDSetnm_1BLN_DP: TStringField
      FieldName = 'BLN_DP'
    end
    object CDSetnm_1BLN_DP1: TStringField
      FieldName = 'BLN_DP1'
    end
    object CDSetnm_1BLN_DP2: TStringField
      FieldName = 'BLN_DP2'
    end
    object CDSetnm_1BLN_DP3: TStringField
      FieldName = 'BLN_DP3'
    end
    object CDSetnm_1PTR_ACT_YN: TStringField
      FieldName = 'PTR_ACT_YN'
    end
    object CDSetnm_1CLNC_ACT_YN: TStringField
      FieldName = 'CLNC_ACT_YN'
    end
    object CDSetnm_1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSetnm_1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSetnm_1PWD: TStringField
      FieldName = 'PWD'
    end
    object CDSetnm_1INSA_CLS: TStringField
      FieldName = 'INSA_CLS'
      Size = 1
    end
    object CDSetnm_1GUN_BO: TStringField
      FieldName = 'GUN_BO'
      Size = 1
    end
    object CDSetnm_1DUTY_OLDCD1: TStringField
      FieldName = 'DUTY_OLDCD1'
    end
    object CDSetnm_1HOBBY: TStringField
      FieldName = 'HOBBY'
    end
  end
  object CDSetReport: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT'
      '')
    Left = 120
    Top = 429
    object CDSetReportLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetReportLu_JOBTYPE_ENM: TStringField
      DisplayLabel = #50689#47928#51649#51333#47749
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_ENM'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'ETC'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetReportLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetReportID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSetReportNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetReportENG_NM: TStringField
      DisplayLabel = #50689#47928#49457#47749
      FieldName = 'ENG_NM'
    end
    object CDSetReportHANMUN_NM: TStringField
      DisplayLabel = #54620#47928#49457#47749
      FieldName = 'HANMUN_NM'
    end
    object CDSetReportSSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSetReportIN_DTE: TStringField
      DisplayLabel = #51077#49324#51068
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetReportRET_DTE: TStringField
      DisplayLabel = #53748#51649#51068
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetReportDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetReportSUSPN_FROM: TStringField
      DisplayLabel = #55092#51649#49884#51089#51068
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetReportJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    JOBTYPE_CD,'
      '    POSRK_CD,'
      '    B.CODNAME   JOBTYPE_NM,'
      '    C.CODNAME   POSRK_NM,'
      '    CNT'
      'FROM'
      '('
      '    SELECT'
      '        JOBTYPE_CD,'
      '        POSRK_CD,'
      '        ISNULL(COUNT(ID),0)    CNT'
      '    FROM GAPWKSTT'
      '    WHERE WKATTI_YR = '#39'2004'#39
      '    GROUP BY JOBTYPE_CD, POSRK_CD'
      ') A, CCCODEST B, CCCODEST C'
      'WHERE B.CODEGUBN   = '#39'005'#39
      'AND   A.JOBTYPE_CD = B.CCD'
      'AND   C.CODEGUBN   = '#39'007'#39
      'AND   A.POSRK_CD   = C.CCD'
      'ORDER BY B.SORT, B.CCD')
    Left = 28
    Top = 226
    object CDSet1Ca_No: TIntegerField
      DisplayLabel = #49692#49436
      FieldKind = fkCalculated
      FieldName = 'Ca_No'
      Calculated = True
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1JOBTYPE_NM: TStringField
      DisplayLabel = #51649#51333
      FieldName = 'JOBTYPE_NM'
    end
    object CDSet1POSRK_NM: TStringField
      DisplayLabel = #51649#44553
      FieldName = 'POSRK_NM'
    end
    object CDSet1CNT: TIntegerField
      DisplayLabel = #51064#50896
      FieldName = 'CNT'
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE,'
      '       B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD,'
      '       B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD,'
      '       C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE,'
      '       C.EDTE APPEDTE, C.CLS_CD APPCLS_CD,'
      '       E.SERIALNO  SERIALNO,'
      '       ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR,'
      '       ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR,'
      '       ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR,'
      
        '       ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CN' +
        'T1,'
      '       ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR,'
      '       ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR,'
      '       ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR,'
      
        '       ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) CTOTAL_C' +
        'NT,'
      '       ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR,'
      '       ISNULL(B.YMVAC_USE,0)  YMVAC_USE,'
      '       ISNULL(B.YRVAC_USE,0)  YRVAC_USE,'
      '       ISNULL(B.A_YRV_USE,0)  A_YRV_USE,'
      '       ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2,'
      '       ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY,'
      '       ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY,'
      '       ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY,'
      
        '       ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CN' +
        'T3,'
      '       0 TOTAL_CNT5,'
      
        '       ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE' +
        '+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,' +
        '0) TOTAL_CNT4,'
      '       ISNULL(B.TIME,0) TIME'
      'FROM  GAINSAMT A,'
      '( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD,'
      '         B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD,'
      '         B.COST_UNT_CD   COST_UNT_CD,'
      '         ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR,'
      '         ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR,'
      '         ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR,'
      '         ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR,'
      '         ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR,'
      '         ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR,'
      '         ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR,'
      '         ISNULL(B.YMVAC_USE,0)   YMVAC_USE,'
      '         ISNULL(B.YRVAC_USE,0)   YRVAC_USE,'
      '         ISNULL(B.A_YRV_USE,0)   A_YRV_USE,'
      '         ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY,'
      '         ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY,'
      '         ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY,'
      '         ISNULL(B.TIME,0)        TIME'
      '   FROM GAPWKSTT B'
      '   WHERE B.YR =   '#39'2004'#39
      '   AND   B.ID = '#39'02370'#39
      ') B,'
      '( SELECT  C.ID,'
      '          SUBSTRING(C.DTE,5,2)||'#39'/'#39'||SUBSTRING(C.DTE,7,2) DTE,'
      '          C.CLS_CD, A.EDTE,  C.SDTE'
      '   FROM GAWRKSDT C , GAWRKSAT A'
      '   WHERE C.CLS_CD IN ('#39'01'#39','#39'03'#39','#39'04'#39','#39'05'#39','#39'13'#39','#39'14'#39','#39'15'#39')'
      '   AND C.DTE LIKE '#39'2004%'#39
      '   AND C.ID = A.ID'
      '   AND C.CLS_CD = A.CLS_CD'
      '   AND C.SDTE = A.SDTE'
      '   AND A.YN = '#39'Y'#39
      ' ) C, CCDEPART E'
      'WHERE B.ID *= A.ID'
      'AND B.ID   *= C.ID'
      'AND B.DEPT_CD = E.DEPT_CD'
      'AND B.JOBTYPE_CD <> '#39'61'#39
      'ORDER BY A.ID , C.CLS_CD, C.DTE')
    Left = 675
    Top = 166
    object CDSet2Ca_NO: TIntegerField
      Tag = 1
      DisplayLabel = #49692#48264
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet2ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet2NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet2IN_DTE: TStringField
      Tag = 1
      DisplayLabel = #51077#49324#51068
      FieldName = 'IN_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2Lu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_JOBTYPE_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2YMVAC_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #48156#49373#50900#52264
      FieldName = 'YMVAC_OCCR'
    end
    object CDSet2YRVAC_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #48156#49373#45380#52264
      FieldName = 'YRVAC_OCCR'
    end
    object CDSet2A_YRV_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #48156#49373#45572#51652#52264
      FieldName = 'A_YRV_OCCR'
    end
    object CDSet2TOTAL_CNT1: TIntegerField
      Tag = 1
      DisplayLabel = #48156#49373#44228
      FieldName = 'TOTAL_CNT1'
    end
    object CDSet2CMVAC_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #48320#44221#45572#51652
      FieldName = 'CMVAC_OCCR'
    end
    object CDSet2CRVAC_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #48320#44221#45572#51652
      FieldName = 'CRVAC_OCCR'
    end
    object CDSet2C_YRV_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #48320#44221#48156#49373#44228
      FieldName = 'C_YRV_OCCR'
    end
    object CDSet2CTOTAL_CNT: TIntegerField
      FieldName = 'CTOTAL_CNT'
    end
    object CDSet2YMVAC_USE: TIntegerField
      Tag = 1
      DisplayLabel = #49324#50857#50900#52264
      FieldName = 'YMVAC_USE'
    end
    object CDSet2YRVAC_USE: TIntegerField
      Tag = 1
      DisplayLabel = #49324#50857#45380#52264
      FieldName = 'YRVAC_USE'
    end
    object CDSet2A_YRV_USE: TIntegerField
      Tag = 1
      DisplayLabel = #49324#50857#45572#51652#52264
      FieldName = 'A_YRV_USE'
    end
    object CDSet2TOTAL_CNT2: TIntegerField
      Tag = 1
      DisplayLabel = #49324#50857#44228
      FieldName = 'TOTAL_CNT2'
    end
    object CDSet2YMVAC_PYDY: TIntegerField
      Tag = 1
      DisplayLabel = #50900#52264#51648#44553#51068
      FieldName = 'YMVAC_PYDY'
    end
    object CDSet2YRVAC_PYDY: TIntegerField
      Tag = 1
      DisplayLabel = #45380#52264#51648#44553#51068
      FieldName = 'YRVAC_PYDY'
    end
    object CDSet2A_YRV_PYDY: TIntegerField
      Tag = 1
      DisplayLabel = #45572#51652#52264#51648#44553#51068
      FieldName = 'A_YRV_PYDY'
    end
    object CDSet2TOTAL_CNT3: TIntegerField
      Tag = 1
      DisplayLabel = #51648#44553#44228
      FieldName = 'TOTAL_CNT3'
    end
    object CDSet2TOTAL_CNT4: TIntegerField
      Tag = 1
      DisplayLabel = #52509#44228
      FieldName = 'TOTAL_CNT4'
    end
    object CDSet2PRVAC_OCCR: TIntegerField
      DisplayLabel = #54252#49345#50900#52264
      FieldName = 'PRVAC_OCCR'
    end
    object CDSet2TIME: TBCDField
      DisplayLabel = #45800#49884#44036#45380#50900#52264#49884#44036
      FieldName = 'TIME'
      Precision = 12
      Size = 0
    end
    object CDSet2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2Lu_APPCLS_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APPCLS_CD'
      LookupDataSet = GADMCOS.CDSet010
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APPCLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2Lu_CLS_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet003
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet2DTE: TStringField
      FieldName = 'DTE'
    end
    object CDSet2APPDTE: TStringField
      FieldName = 'APPDTE'
    end
    object CDSet2APPEDTE: TStringField
      FieldName = 'APPEDTE'
    end
    object CDSet2APPCLS_CD: TStringField
      FieldName = 'APPCLS_CD'
    end
    object CDSet2CLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
    object CDSet2SERIALNO: TBCDField
      FieldName = 'SERIALNO'
      Precision = 12
      Size = 0
    end
    object CDSet2TOTAL_CNT5: TIntegerField
      Tag = 1
      DisplayLabel = #48372#51316#44228
      FieldName = 'TOTAL_CNT5'
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '  B.ID'#9#9#9'ID,'
      '  A.NM'#9#9#9'NM,'
      '  ISNULL(YMVAC_OCCR,   0)'#9'YMVAC_OCCR,'
      '  ISNULL(YRVAC_OCCR,   0)'#9'YRVAC_OCCR,'
      '  ISNULL(A_YRV_OCCR,   0)'#9'A_YRV_OCCR,'
      '  ISNULL(CMVAC_OCCR,   0)'#9'CMVAC_OCCR,'
      '  ISNULL(CRVAC_OCCR,   0)'#9'CRVAC_OCCR,'
      '  ISNULL(C_YRV_OCCR,   0)'#9'C_YRV_OCCR,'
      '  ISNULL(PRVAC_OCCR,   0)'#9'PRVAC_OCCR,'
      '  ISNULL(YMVAC_USE,    0)'#9'YMVAC_USE,'
      '  ISNULL(YRVAC_USE,    0)'#9'YRVAC_USE,'
      '  ISNULL(A_YRV_USE,    0)'#9'A_YRV_USE,'
      '  ISNULL(YMVAC_PYDY,   0)'#9'YMVAC_PYDY,'
      '  ISNULL(YRVAC_PYDY,   0)'#9'YRVAC_PYDY,'
      '  ISNULL(A_YRV_PYDY,   0)'#9'A_YRV_PYDY,'
      '  ISNULL(TIME,   0)'#9#9'TIME,'
      '  ISNULL(YMVAC_PYDY+YRVAC_PYDY+A_YRV_PYDY,0)'#9'TOTAL_CNT'
      'FROM GAINSAMT A, GAPWKSTT B'
      'WHERE A.ID = B.ID')
    Left = 624
    Top = 108
    object CDSet3ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet3NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet3Ca_NO: TIntegerField
      DisplayLabel = #49692#49436
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet3YMVAC_OCCR: TIntegerField
      FieldName = 'YMVAC_OCCR'
    end
    object CDSet3YRVAC_OCCR: TIntegerField
      FieldName = 'YRVAC_OCCR'
    end
    object CDSet3A_YRV_OCCR: TIntegerField
      FieldName = 'A_YRV_OCCR'
    end
    object CDSet3PRVAC_OCCR: TIntegerField
      FieldName = 'PRVAC_OCCR'
    end
    object CDSet3YMVAC_USE: TIntegerField
      FieldName = 'YMVAC_USE'
    end
    object CDSet3YRVAC_USE: TIntegerField
      FieldName = 'YRVAC_USE'
    end
    object CDSet3A_YRV_USE: TIntegerField
      FieldName = 'A_YRV_USE'
    end
    object CDSet3YMVAC_PYDY: TIntegerField
      FieldName = 'YMVAC_PYDY'
    end
    object CDSet3YRVAC_PYDY: TIntegerField
      FieldName = 'YRVAC_PYDY'
    end
    object CDSet3A_YRV_PYDY: TIntegerField
      FieldName = 'A_YRV_PYDY'
    end
    object CDSet3TIME: TBCDField
      FieldName = 'TIME'
      Precision = 12
      Size = 0
    end
    object CDSet3TOTAL_CNT: TIntegerField
      FieldName = 'TOTAL_CNT'
    end
    object CDSet3CMVAC_OCCR: TIntegerField
      FieldName = 'CMVAC_OCCR'
    end
    object CDSet3CRVAC_OCCR: TIntegerField
      FieldName = 'CRVAC_OCCR'
    end
    object CDSet3C_YRV_OCCR: TIntegerField
      FieldName = 'C_YRV_OCCR'
    end
  end
  object tmp_INSA_1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '  A.ID,'
      '  A.IN_DTE,'
      '  A.RET_DTE,'
      '  A.JOBTYPE_CD,'
      '  A.POSRK_CD,'
      '  A.DEPT_CD,'
      '  A.COST_UNT_CD,'
      '  ISNULL(A.PTM_WKTM,0) PTM_WKTM,'
      '  CASE DTE01 WHEN NULL THEN 0 ELSE 1 END DTE01 ,'
      '  CASE DTE02 WHEN NULL THEN 0 ELSE 1 END DTE02 ,'
      '  CASE DTE03 WHEN NULL THEN 0 ELSE 1 END DTE03 ,'
      '  CASE DTE04 WHEN NULL THEN 0 ELSE 1 END DTE04 ,'
      '  CASE DTE05 WHEN NULL THEN 0 ELSE 1 END DTE05 ,'
      '  CASE DTE06 WHEN NULL THEN 0 ELSE 1 END DTE06 ,'
      '  CASE DTE07 WHEN NULL THEN 0 ELSE 1 END DTE07 ,'
      '  CASE DTE08 WHEN NULL THEN 0 ELSE 1 END DTE08 ,'
      '  CASE DTE09 WHEN NULL THEN 0 ELSE 1 END DTE09 ,'
      '  CASE DTE10 WHEN NULL THEN 0 ELSE 1 END DTE10 ,'
      '  CASE DTE11 WHEN NULL THEN 0 ELSE 1 END DTE11 ,'
      '  CASE DTE12 WHEN NULL THEN 0 ELSE 1 END DTE12 ,'
      '  C.CNT YMVAC_USE,'
      '  E.CNT YRVAC_USE,'
      
        '  CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, GETDATE() , 10' +
        '2), CONVERT(DATETIME,GETDATE(), 102))) WORK_TERM,'
      '  CONVERT(VARCHAR(4), GETDATE(), 102) YYYY'
      'FROM'
      '('
      
        '  SELECT ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_' +
        'CD,PTM_WKTM'
      '  FROM  GAINSAMT'
      ') A,'
      '('
      '  SELECT'
      '     GAWRKSDT.ID,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'01'#39' THEN 1 END) ' +
        'DTE01,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'02'#39' THEN 1 END) ' +
        'DTE02,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'03'#39' THEN 1 END) ' +
        'DTE03,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'04'#39' THEN 1 END) ' +
        'DTE04,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'05'#39' THEN 1 END) ' +
        'DTE05,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'06'#39' THEN 1 END) ' +
        'DTE06,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'07'#39' THEN 1 END) ' +
        'DTE07,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'08'#39' THEN 1 END) ' +
        'DTE08,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'09'#39' THEN 1 END) ' +
        'DTE09,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'10'#39' THEN 1 END) ' +
        'DTE10,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'11'#39' THEN 1 END) ' +
        'DTE11,'
      
        '     SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'12'#39' THEN 1 END) ' +
        'DTE12  FROM GAWRKSDT, GAWRKSAT'
      '  WHERE GAWRKSDT.DTE LIKE '#39'2004%'#39
      '  AND GAWRKSDT.CLS_CD IN ('#39'01'#39','#39'05'#39','#39'13'#39','#39'14'#39','#39'15'#39')'
      '  AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '  AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '  AND GAWRKSAT.YN = '#39'Y'#39
      '  GROUP BY GAWRKSDT.ID'
      ') B,'
      '('
      '  SELECT GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT'
      '  FROM GAWRKSDT,GAWRKSAT'
      '  WHERE GAWRKSDT.CLS_CD = '#39'03'#39
      '  AND GAWRKSDT.DTE LIKE  '#39'2004%'#39
      '  AND GAWRKSDT.ID = GAWRKSAT.ID'
      '  AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '  AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '  AND GAWRKSAT.YN = '#39'Y'#39
      '  GROUP BY GAWRKSDT.ID'
      ') C,'
      '('
      '  SELECT GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT'
      '  FROM GAWRKSDT,GAWRKSAT'
      '  WHERE GAWRKSDT.CLS_CD = '#39'04'#39
      '  AND GAWRKSDT.DTE LIKE  '#39'2004%'#39
      '  AND GAWRKSDT.ID = GAWRKSAT.ID'
      '  AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '  AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '  AND GAWRKSAT.YN = '#39'Y'#39
      '  GROUP BY GAWRKSDT.ID'
      ') E'
      'WHERE A.ID =* B.ID'
      'AND A.ID =* C.ID'
      'AND A.ID =* E.ID')
    Left = 29
    Top = 365
    object tmp_INSA_1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object tmp_INSA_1IN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object tmp_INSA_1RET_DTE: TStringField
      FieldName = 'RET_DTE'
      Size = 10
    end
    object tmp_INSA_1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object tmp_INSA_1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object tmp_INSA_1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object tmp_INSA_1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object tmp_INSA_1PTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object tmp_INSA_1DTE01: TIntegerField
      FieldName = 'DTE01'
    end
    object tmp_INSA_1DTE02: TIntegerField
      FieldName = 'DTE02'
    end
    object tmp_INSA_1DTE03: TIntegerField
      FieldName = 'DTE03'
    end
    object tmp_INSA_1DTE04: TIntegerField
      FieldName = 'DTE04'
    end
    object tmp_INSA_1DTE05: TIntegerField
      FieldName = 'DTE05'
    end
    object tmp_INSA_1DTE06: TIntegerField
      FieldName = 'DTE06'
    end
    object tmp_INSA_1DTE07: TIntegerField
      FieldName = 'DTE07'
    end
    object tmp_INSA_1DTE08: TIntegerField
      FieldName = 'DTE08'
    end
    object tmp_INSA_1DTE09: TIntegerField
      FieldName = 'DTE09'
    end
    object tmp_INSA_1DTE10: TIntegerField
      FieldName = 'DTE10'
    end
    object tmp_INSA_1DTE11: TIntegerField
      FieldName = 'DTE11'
    end
    object tmp_INSA_1DTE12: TIntegerField
      FieldName = 'DTE12'
    end
    object tmp_INSA_1YMVAC_USE: TIntegerField
      FieldName = 'YMVAC_USE'
    end
    object tmp_INSA_1YRVAC_USE: TIntegerField
      FieldName = 'YRVAC_USE'
    end
    object tmp_INSA_1WORK_TERM: TIntegerField
      FieldName = 'WORK_TERM'
    end
    object tmp_INSA_1YYYY: TStringField
      FieldName = 'YYYY'
      Size = 4
    end
  end
  object tmp_DEL: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 120
    Top = 308
  end
  object tmp_CNT: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT COUNT(A.DTE) CNT'
      'FROM GAWRKSDT A,GAWRKSAT B'
      'WHERE A.ID = '#39'11111'#39
      'AND A.DTE LIKE '#39'2004%'#39
      'AND A.CLS_CD IN ('#39'05'#39','#39'13'#39')'
      'AND A.ID = B.ID'
      'AND A.CLS_CD = B.CLS_CD'
      'AND A.SDTE = B.SDTE'
      'AND B.YN = '#39'Y'#39)
    Left = 28
    Top = 426
    object tmp_CNTCNT: TIntegerField
      FieldName = 'CNT'
    end
  end
  object tmp_INSERT: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 29
    Top = 309
  end
  object tmp_ALL: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   A.ID,'
      '   A.IN_DTE,'
      '   A.RET_DTE,'
      '   A.JOBTYPE_CD,'
      '   A.POSRK_CD,'
      '   A.DEPT_CD,'
      '   A.COST_UNT_CD,'
      '   ISNULL(A.PTM_WKTM,0) PTM_WKTM,'
      '   CASE DTE01 WHEN NULL THEN 0 ELSE 1 END DTE01 ,'
      '   CASE DTE02 WHEN NULL THEN 0 ELSE 1 END DTE02 ,'
      '   CASE DTE03 WHEN NULL THEN 0 ELSE 1 END DTE03 ,'
      '   CASE DTE04 WHEN NULL THEN 0 ELSE 1 END DTE04 ,'
      '   CASE DTE05 WHEN NULL THEN 0 ELSE 1 END DTE05 ,'
      '   CASE DTE06 WHEN NULL THEN 0 ELSE 1 END DTE06 ,'
      '   CASE DTE07 WHEN NULL THEN 0 ELSE 1 END DTE07 ,'
      '   CASE DTE08 WHEN NULL THEN 0 ELSE 1 END DTE08 ,'
      '   CASE DTE09 WHEN NULL THEN 0 ELSE 1 END DTE09 ,'
      '   CASE DTE10 WHEN NULL THEN 0 ELSE 1 END DTE10 ,'
      '   CASE DTE11 WHEN NULL THEN 0 ELSE 1 END DTE11 ,'
      '   CASE DTE12 WHEN NULL THEN 0 ELSE 1 END DTE12 ,'
      '   C.CNT YMVAC_USE,'#9#9'/*'#49324#50857#50900#52264'*/'
      '   E.CNT YRVAC_USE,'#9#9'/*'#49324#50857#45380#52264'*/'
      
        '   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME,   '#39'2004'#39' , 10' +
        '2), CONVERT(DATETIME,   '#39'2004'#39' ))) WORK_TERM,'
      '   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY'
      'FROM'
      '('
      '    SELECT'
      
        '        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_C' +
        'D,PTM_WKTM'
      '    FROM GAINSAMT'
      '    WHERE ID IN'
      '    ('
      '            SELECT ID'
      '          '#9#9'FROM  GAINSAMT'
      
        '    '#9#9'      WHERE'#9'((DEPT_CD <> '#39'BOH'#39') OR ( DEPT_CD = '#39'BOH'#39' AND B' +
        'LN_DTE > '#39'20040101'#39' ))'
      
        '    '#9#9'      AND  JOBTYPE_CD IN ('#39'02'#39','#39'04'#39','#39'14'#39','#39'31'#39','#39'32'#39','#39'33'#39','#39'3' +
        '4'#39','#39'35'#39','#39'36'#39','#39'37'#39','
      
        '                '#39'38'#39','#39'40'#39','#39'43'#39','#39'61'#39','#39'71'#39','#39'72'#39','#39'73'#39','#39'74'#39','#39'75'#39','#39'76' +
        #39','#39'77'#39','
      '                '#39'81'#39','#39'48'#39','#39'46'#39','#39'47'#39','#39'97'#39')'
      '            AND (RET_DTE IS NULL OR RET_DTE >= '#39'20040101'#39')'
      '            AND IN_DTE <= '#39'20040101'#39
      '            AND ID NOT IN'
      '            ('
      '                SELECT B.ID'
      '               '#9'FROM GAAPOINT A,'
      
        '                     (SELECT ID, MAX(DTE) DTE FROM GAAPOINT WHER' +
        'E DTE <= '#39'20040101'#39
      
        '                      AND ID IN ( SELECT ID FROM GAINSAMT WHERE ' +
        'BLN_DTE >= '#39'20040101'#39' AND RET_DTE IS NULL)'
      '                      GROUP BY ID'
      #9#9#9#9'                  ) B'
      '                WHERE A.BLN_CD = '#39'BOH'#39
      '                AND A.ID  = B.ID'
      '                AND A.DTE = B.DTE'
      '             )'
      '     )'
      ') A, /* '#51064#49324#44592#48376#51221#48372#51032' '#49324#48264' */'
      '('
      '    SELECT'
      '        GAWRKSDT.ID,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'01'#39' THEN 1 EN' +
        'D) DTE01,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'02'#39' THEN 1 EN' +
        'D) DTE02,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'03'#39' THEN 1 EN' +
        'D) DTE03,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'04'#39' THEN 1 EN' +
        'D) DTE04,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'05'#39' THEN 1 EN' +
        'D) DTE05,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'06'#39' THEN 1 EN' +
        'D) DTE06,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'07'#39' THEN 1 EN' +
        'D) DTE07,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'08'#39' THEN 1 EN' +
        'D) DTE08,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'09'#39' THEN 1 EN' +
        'D) DTE09,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'10'#39' THEN 1 EN' +
        'D) DTE10,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'11'#39' THEN 1 EN' +
        'D) DTE11,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'12'#39' THEN 1 EN' +
        'D) DTE12'
      '    FROM GAWRKSDT,GAWRKSAT'
      '    WHERE GAWRKSDT.DTE LIKE '#39'2004%'#39
      
        '    AND (GAWRKSDT.CLS_CD IN ('#39'01'#39','#39'05'#39','#39'13'#39','#39'14'#39','#39'15'#39') )  '#9'/*'#48337#44032' ' +
        ' '#44208#44540' '#55092#51649' '#51221#51649' '#45824#44592' */'
      '    AND GAWRKSDT.ID = GAWRKSAT.ID'
      '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '    AND GAWRKSAT.YN = '#39'Y'#39
      #9'GROUP BY GAWRKSDT.ID'
      ') B, /* '#44540#53468#51068#49688' '#53580#51060#48660#51032' '#48337#44032','#44208#44540#50640' '#45824#54620' '#50900#52264#48156#49373' '#50668#48512' */'
      '('
      '    SELECT'
      '        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT'
      '    FROM GAWRKSDT,GAWRKSAT'
      '    WHERE GAWRKSDT.CLS_CD = '#39'03'#39
      '    AND GAWRKSDT.DTE LIKE '#39'2004%'#39
      '    AND GAWRKSDT.ID = GAWRKSAT.ID'
      '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '    AND GAWRKSAT.YN = '#39'Y'#39
      '    GROUP BY GAWRKSDT.ID'
      ') C, /* '#44540#53468#51068#49688' '#53580#51060#48660#51032' '#49324#50857#50900#52264' '#54943#49688' */'
      '('
      '    SELECT'
      
        #9#9'      GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKS' +
        'AT'
      '    WHERE GAWRKSDT.CLS_CD = '#39'04'#39
      '    AND GAWRKSDT.DTE LIKE '#39'2004%'#39
      '    AND GAWRKSDT.ID = GAWRKSAT.ID'
      '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '    AND GAWRKSAT.YN = '#39'Y'#39
      '    GROUP BY GAWRKSDT.ID'
      ') E /* '#44540#53468#51068#49688' '#53580#51060#48660#51032' '#49324#50857#45380#52264' '#54943#49688'*/'
      'WHERE A.ID *= B.ID'
      'AND'#9'  A.ID *= C.ID'
      'AND'#9'  A.ID *= E.ID')
    Left = 118
    Top = 508
    object tmp_ALLID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object tmp_ALLIN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object tmp_ALLRET_DTE: TStringField
      FieldName = 'RET_DTE'
      Size = 10
    end
    object tmp_ALLJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object tmp_ALLPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object tmp_ALLDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object tmp_ALLCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object tmp_ALLPTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object tmp_ALLDTE01: TIntegerField
      FieldName = 'DTE01'
    end
    object tmp_ALLDTE02: TIntegerField
      FieldName = 'DTE02'
    end
    object tmp_ALLDTE03: TIntegerField
      FieldName = 'DTE03'
    end
    object tmp_ALLDTE04: TIntegerField
      FieldName = 'DTE04'
    end
    object tmp_ALLDTE05: TIntegerField
      FieldName = 'DTE05'
    end
    object tmp_ALLDTE06: TIntegerField
      FieldName = 'DTE06'
    end
    object tmp_ALLDTE07: TIntegerField
      FieldName = 'DTE07'
    end
    object tmp_ALLDTE08: TIntegerField
      FieldName = 'DTE08'
    end
    object tmp_ALLDTE09: TIntegerField
      FieldName = 'DTE09'
    end
    object tmp_ALLDTE10: TIntegerField
      FieldName = 'DTE10'
    end
    object tmp_ALLDTE11: TIntegerField
      FieldName = 'DTE11'
    end
    object tmp_ALLDTE12: TIntegerField
      FieldName = 'DTE12'
    end
    object tmp_ALLYMVAC_USE: TIntegerField
      FieldName = 'YMVAC_USE'
    end
    object tmp_ALLYRVAC_USE: TIntegerField
      FieldName = 'YRVAC_USE'
    end
    object tmp_ALLWORK_TERM: TIntegerField
      FieldName = 'WORK_TERM'
    end
    object tmp_ALLYYYY: TStringField
      FieldName = 'YYYY'
      Size = 4
    end
  end
  object tmp_UPDATE: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 260
    Top = 232
  end
  object Search_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 564
    Top = 189
  end
  object Temp_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 564
    Top = 341
  end
end
