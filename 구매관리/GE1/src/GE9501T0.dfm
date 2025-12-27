object GE9501S0: TGE9501S0
  Left = 36
  Top = 66
  BorderStyle = bsSingle
  Caption = 'GE9501S0-'#49440#45225#47932#54408#51116#44256' '#54788#54889' '#51312#54924
  ClientHeight = 605
  ClientWidth = 967
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pgControl: TPageControl
    Left = 0
    Top = 0
    Width = 967
    Height = 605
    Cursor = crHandPoint
    ActivePage = TabSheet1
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnChange = pgControlChange
    object TabSheet1: TTabSheet
      Caption = #47932#54408#51116#44256#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 959
        Height = 73
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label3: TLabel
          Left = 449
          Top = 15
          Width = 85
          Height = 15
          Alignment = taRightJustify
          Caption = #51312#54924#44592#51456#51068
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 15
          Top = 14
          Width = 70
          Height = 15
          Alignment = taRightJustify
          Caption = #48512'    '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label1: TLabel
          Left = 17
          Top = 42
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #44228#51221#44284#47785
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DTP: TDateTimePicker
          Left = 541
          Top = 12
          Width = 100
          Height = 21
          Date = 36116.429973148200000000
          Time = 36116.429973148200000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
        end
      end
      object PanelBottom: TPanel
        Left = 0
        Top = 529
        Width = 959
        Height = 48
        Align = alBottom
        TabOrder = 1
        object btnPrint: TBitBtn
          Left = 30
          Top = 5
          Width = 96
          Height = 41
          Caption = #52636#47141'(&P)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = Bbt_PreviewClick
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
        object Bbt_Preview: TBitBtn
          Left = 129
          Top = 5
          Width = 96
          Height = 41
          Caption = #48120#47532#48372#44592
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = Bbt_PreviewClick
          Glyph.Data = {
            6E040000424D6E04000000000000360000002800000013000000120000000100
            18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
            7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
            BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
            BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
            0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
            000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
            BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
            0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
            000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
            FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
            00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
            FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
            FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
            00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
            0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
            BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
            BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
        end
      end
      object DBGrid2: TDBGrid
        Left = 0
        Top = 73
        Width = 959
        Height = 456
        Align = alClient
        DataSource = DSItem
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 2
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'A_ASSET_CLS'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'B_ACCT_CD'
            Title.Caption = #44228#51221#44284#47785
            Width = 57
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'A_MTR_CD'
            Title.Caption = #47932#54408#53076#46300
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'A_MTR_SUBCD'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            Title.Caption = #47932#54408#47749
            Width = 184
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'B_SZ'
            Title.Caption = #44508#44201
            Width = 44
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'B_UNT'
            Title.Caption = #45800#50948
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'A_DTE'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'A_STOCK_QTY'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'A_PUTIN_QTY'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'A_TOUT_QTY'
            Title.Caption = #51116#44256#49688#47049
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'C_CURR_STCK_QTY'
            Title.Caption = #54788#51116#44256#47049
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'C_MON_AVR_USE'
            Title.Caption = #50900#54217#44512#49324#50857#47049
            Width = 89
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_SOME_STCK'
            Title.Caption = #51201#51221#51116#44256#47049
            Width = 77
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_PROT_STCK'
            Title.Caption = #50504#51204#51116#44256#47049
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_FIR_STCK_QTY'
            Title.Caption = #49440#45225#51116#44256#47049
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'B_VENDOR_CD'
            Title.Caption = #44144#47000#52376
            Width = 44
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'D_VENDOR_NM'
            Title.Caption = #44144#47000#52376#47749
            Width = 169
            Visible = True
          end>
      end
    end
    object TabSheet3: TTabSheet
      Caption = #44592#44036#48324' '#51077#52636#44256#54788#54889
      object Splitter1: TSplitter
        Left = 209
        Top = 73
        Height = 504
        Color = clBlue
        ParentColor = False
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 959
        Height = 73
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label10: TLabel
          Left = 196
          Top = 45
          Width = 10
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '~'
        end
        object Label8: TLabel
          Left = 15
          Top = 13
          Width = 70
          Height = 15
          Alignment = taRightJustify
          Caption = #48512'    '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 451
          Top = 43
          Width = 90
          Height = 13
          Caption = #47932#54408#53076#46300#51312#54924
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object SpeedButton1: TSpeedButton
          Left = 668
          Top = 39
          Width = 23
          Height = 21
          Glyph.Data = {
            6E040000424D6E04000000000000360000002800000013000000120000000100
            18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
            7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
            BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
            BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
            0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
            000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
            BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
            0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
            000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
            FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
            00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
            FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
            FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
            00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
            0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
            BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
            BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
          OnClick = SpeedButton1Click
        end
        object Label17: TLabel
          Left = 16
          Top = 44
          Width = 68
          Height = 15
          Alignment = taCenter
          Caption = #44228#51221#44284#47785
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dtpFrom: TDateTimePicker
          Left = 93
          Top = 41
          Width = 100
          Height = 21
          Date = 36116.429973148200000000
          Time = 36116.429973148200000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
        end
        object dtpTo: TDateTimePicker
          Left = 216
          Top = 40
          Width = 100
          Height = 21
          Date = 36116.429973148200000000
          Time = 36116.429973148200000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
        end
        object Edit1: TEdit
          Left = 545
          Top = 39
          Width = 121
          Height = 21
          CharCase = ecUpperCase
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          OnKeyDown = Edit1KeyDown
        end
      end
      object DBGrid4: TDBGrid
        Left = 0
        Top = 73
        Width = 209
        Height = 504
        Align = alLeft
        DataSource = DSDate
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'A_ASSET_CLS'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'A_MTR_CD'
            Title.Caption = #47932#54408#53076#46300
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'A_MTR_SUBCD'
            Title.Caption = 'SUB'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'A_MTR_NM_KOR'
            Title.Caption = #47932#54408#47749
            Visible = True
          end>
      end
      object Panel5: TPanel
        Left = 208
        Top = 73
        Width = 751
        Height = 504
        Align = alRight
        TabOrder = 2
        object Panel4: TPanel
          Left = 1
          Top = 1
          Width = 749
          Height = 32
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Label9: TLabel
            Left = 14
            Top = 12
            Width = 83
            Height = 13
            Caption = #51204#51068' '#51116#44256#47049
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object stcBefore: TStaticText
            Left = 104
            Top = 8
            Width = 87
            Height = 20
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSingle
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -16
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 0
          end
        end
        object Panel6: TPanel
          Left = 1
          Top = 470
          Width = 749
          Height = 33
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          object Label13: TLabel
            Left = 18
            Top = 10
            Width = 83
            Height = 13
            Caption = #51077#44256#49688#47049' '#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label14: TLabel
            Left = 208
            Top = 10
            Width = 83
            Height = 13
            Caption = #48520#52636#49688#47049' '#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label15: TLabel
            Left = 387
            Top = 10
            Width = 98
            Height = 13
            Caption = #44592#44036#48324' '#51116#44256#47049
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label16: TLabel
            Left = 580
            Top = 11
            Width = 60
            Height = 13
            Caption = #52509#51116#44256#47049
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object stcIn: TStaticText
            Left = 108
            Top = 6
            Width = 86
            Height = 20
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSingle
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -16
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 0
          end
          object stcOut: TStaticText
            Left = 296
            Top = 6
            Width = 86
            Height = 20
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSingle
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -16
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object stcCurr: TStaticText
            Left = 489
            Top = 6
            Width = 86
            Height = 20
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSingle
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -16
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object stx_Total: TStaticText
            Left = 649
            Top = 6
            Width = 86
            Height = 20
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSingle
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -16
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 3
          end
        end
        object DBGrid3: TDBGrid
          Left = 1
          Top = 33
          Width = 749
          Height = 437
          Align = alClient
          DataSource = DSSub
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 2
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DTE'
              Title.Alignment = taCenter
              Title.Caption = #51068#51088
              Width = 75
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEPT_CD'
              Title.Alignment = taCenter
              Title.Caption = #48512#49436
              Width = 85
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'SUB_DOC_NO'
              Title.Alignment = taCenter
              Title.Caption = #51109#54364#48264#54840
              Width = 209
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'I_QTY'
              Title.Alignment = taCenter
              Title.Caption = #51077#44256#49688#47049
              Width = 107
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'O_QTY'
              Title.Alignment = taCenter
              Title.Caption = #48520#52636#49688#47049
              Width = 107
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'T_QTY'
              Title.Alignment = taCenter
              Title.Caption = #51116#44256#49688#47049
              Width = 85
              Visible = True
            end>
        end
      end
    end
  end
  object bbt_Query3: TBitBtn
    Left = 735
    Top = 39
    Width = 96
    Height = 41
    Caption = #51312#54924'(&F)'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = bbt_Query3Click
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
  object bbt_Exit3: TBitBtn
    Left = 834
    Top = 39
    Width = 96
    Height = 41
    Caption = #51333#47308'(&X)'
    TabOrder = 3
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
  object edtDept: TEdit
    Left = 97
    Top = 36
    Width = 57
    Height = 21
    CharCase = ecUpperCase
    Color = clInfoBk
    Ctl3D = False
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 5
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 0
    OnExit = edtDeptExit
    OnKeyDown = edtDeptKeyDown
  end
  object stxDept: TStaticText
    Left = 157
    Top = 36
    Width = 241
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = clInfoBk
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 1
  end
  object cboAcct: TComboBox
    Left = 97
    Top = 64
    Width = 61
    Height = 21
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    MaxLength = 5
    ParentFont = False
    TabOrder = 4
    OnClick = cboAcctClick
    OnKeyDown = cboAcctKeyDown
  end
  object stxAcct: TStaticText
    Left = 158
    Top = 64
    Width = 239
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = clInfoBk
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 5
  end
  object DSItem: TDataSource
    DataSet = CDSetItem
    Left = 221
    Top = 255
  end
  object DSSafe: TDataSource
    DataSet = CDSetSafe
    Left = 219
    Top = 307
  end
  object DSSub: TDataSource
    DataSet = CDSetSub
    Left = 480
    Top = 206
  end
  object DSDate: TDataSource
    DataSet = CDSetDate
    OnDataChange = DSDateDataChange
    Left = 212
    Top = 356
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 288
    Top = 137
  end
  object CDSetSafe: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' SELECT  A.MTR_CD         A_MTR_CD        ,'
      '         A.MTR_SUBCD      A_MTR_SUBCD     ,'
      '         C.B_M_STCK_QTY   A_CURR_STCK_QTY ,'
      '         A.MON_AVR_USE    A_MON_AVR_USE   ,'
      '         A.PROT_STCK      A_PROT_STCK     ,'
      '         A.SOME_STCK      A_SOME_STCK     ,'
      '         B.ACCT_CD        B_ACCT_CD       ,'
      '         B.MTR_NM_KOR     B_MTR_NM_KOR    ,'
      '         B.MTR_NM_ENG2    B_MTR_NM_ENG2   ,'
      '         B.SZ             B_SZ            ,'
      '         B.UNT            B_UNT           ,'
      '         B.VENDOR_CD      VENDOR_CD       ,'
      '         D.VENDOR_NM      VENDOR_NM'
      ' FROM    GEMDPSRT A'
      '        ,GEMTCDIT B'
      '        ,GEMTSTDT C'
      '        ,GEVNDIFT D'
      ' WHERE   B.ASSET_CLS     =  A.ASSET_CLS'
      ' AND     B.MTR_CD        =  A.MTR_CD'
      ' AND     B.MTR_SUBCD     =  A.MTR_SUBCD'
      ' AND     A.ASSET_CLS     =  C.ASSET_CLS'
      ' AND     A.MTR_CD        =  C.MTR_CD'
      ' AND     A.MTR_SUBCD     =  C.MTR_SUBCD'
      ' AND     C.DTE           = (SELECT  Max(BB.DTE)'
      '                              FROM  GEMTSTDT BB'
      '                             WHERE  BB.ASSET_CLS  = C.ASSET_CLS'
      '                               AND  BB.MTR_CD     = C.MTR_CD'
      '                               AND  BB.MTR_SUBCD  = C.MTR_SUBCD'
      '                               AND  BB.DTE       <= '#39'2004-04-21'#39
      '                           )'
      ' AND     B.MGT_DEPT      = '#39'PHM'#39
      ' AND     B.ACCT_CD       = '#39'1314'#39
      ' AND     B.BUY_REQ_YN    = '#39'Y'#39
      ' AND     B.MGT_CLS      <> '#39'Y'#39
      ' AND     C.B_M_STCK_QTY <  A.PROT_STCK                          '
      ' AND     D.VENDOR_CD     = B.VENDOR_CD                          '
      ' Order   By A.MTR_CD                                            ')
    Left = 268
    Top = 312
  end
  object CDSetDate: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' SELECT  /*+ Rule */'
      '         distinct                                          '
      '         A.ASSET_CLS                         A_ASSET_CLS  ,'
      '         A.MTR_CD                            A_MTR_CD     ,'
      '         A.MTR_SUBCD                         A_MTR_SUBCD  ,'
      '         A.MTR_CD||'#39'-'#39'||A.MTR_SUBCD        GMTR_CD      ,'
      '         B.MTR_NM_KOR ||'#39'('#39'||B.SZ||'#39')'#39'  A_MTR_NM_KOR'
      ' FROM    GEMTSTDT A'
      '        ,GEMTCDIT B'
      ' WHERE   B.ASSET_CLS    = A.ASSET_CLS'
      ' AND     B.MTR_CD       = A.MTR_CD'
      ' AND     B.MTR_SUBCD    = A.MTR_SUBCD'
      ' AND     B.MGT_DEPT     = '#39'PHM'#39
      ' AND     B.BUY_REQ_YN   = '#39'Y'#39
      
        ' AND     A.DTE    Between  '#39'2004-04-19'#39' and '#39'2004-04-19'#39'        ' +
        '    ')
    Left = 276
    Top = 360
    object CDSetDateA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSetDateA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSetDateA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSetDateA_MTR_NM_KOR: TStringField
      FieldName = 'A_MTR_NM_KOR'
      Size = 92
    end
  end
  object CDSetSub: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterClose = CDSetSubAfterClose
    Parameters = <>
    SQL.Strings = (
      'select  /*+first_rows*/'
      'A.PUTIN_DTE    DTE,'
      
        '     isnull(A.VENDOR_CD, '#39#39')                                    ' +
        '    DEPT_CD,'
      
        '     A.PRE_PUTIN_CD||'#39'-'#39'||A.DEPT_CD||'#39'-'#39'||A.YR||'#39'-'#39'||convert(var' +
        'char,A.SEQ)  SUB_DOC_NO,'
      
        '     B.QTY                                                      ' +
        '                I_QTY,'
      
        '     convert(numeric(12,2),0  )                                 ' +
        '                O_QTY,'
      
        '     convert(numeric(12,2),0.0)                                 ' +
        '                T_QTY'
      'from GESINCMT A,GESINDET B'
      'Where A.PRE_PUTIN_CD = B.PRE_PUTIN_CD'
      ' And A.DEPT_CD   = B.DEPT_CD'
      ' And A.YR        = B.YR'
      ' And A.SEQ       = B.SEQ'
      ' And A.DEPT_CD   like  '#39'PHM'#39
      ' And B.ASSET_CLS = '#39'1'#39
      ' And B.MTR_CD    = '#39'CDI'#39
      ' And B.MTR_SUBCD = '#39'01'#39
      ' And A.PUTIN_DTE between '#39'2004-06-01'#39' and '#39'2004-06-25'#39
      'UNION ALL'
      'select'
      
        '      B.TOUT_DTE                                                ' +
        '               DTE,'
      
        '      B.RECE_DEPT_CD                                            ' +
        '              DEPT_CD,'
      
        '      B.PRE_TOUT_CD||'#39'-'#39'||B.DEPT_CD||'#39'-'#39'||B.YR||'#39'-'#39'||convert(var' +
        'char,B.SEQ) SUB_DOC_NO,'
      
        '      convert(numeric(12,2),0)                                  ' +
        '               I_QTY,'
      
        '      A.QTY                                                     ' +
        '               O_QTY,'
      
        '      convert(numeric(12,2),0.0)                                ' +
        '               T_QTY'
      'from GESOTDET A ,GESOTCMT B'
      'Where A.PRE_TOUT_CD  = B.PRE_TOUT_CD'
      ' And A.DEPT_CD   = B.DEPT_CD'
      ' And A.YR        = B.YR'
      ' And A.SEQ       = B.SEQ'
      ' And A.DEPT_CD   like '#39'PHM'#39
      ' And A.ASSET_CLS = '#39'1'#39
      ' And A.MTR_CD    = '#39'CDI'#39
      ' And A.MTR_SUBCD = '#39'01'#39
      ' And B.TOUT_DTE between '#39'2004-06-01'#39' and '#39'2004-06-25'#39
      'order by  DTE,SUB_DOC_NO,DEPT_CD'
      '')
    Left = 532
    Top = 208
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'i_ACCT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT A.ACCT_CD   ACCT_CD,  '
      '       A.ACCT_NM   ACCT_NM   '
      '  FROM GCCACCTT A            '
      ' WHERE A.ACCT_CD = :i_ACCT_CD')
    Left = 252
    Top = 136
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet3AfterOpen
    AfterClose = CDSet3AfterClose
    Parameters = <>
    Left = 732
    Top = 144
  end
  object CDSetItem: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_ACCT_CD'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MGT_DEPT'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      '   SELECT A.ASSET_CLS                 A_ASSET_CLS,'
      '          B.ACCT_CD                   B_ACCT_CD,'
      '          A.MTR_CD                    A_MTR_CD,'
      '          A.MTR_SUBCD                 A_MTR_SUBCD,'
      '          B.MTR_NM_KOR                B_MTR_NM_KOR,'
      '          B.SZ                        B_SZ,'
      '          B.UNT                       B_UNT,'
      '          B.VENDOR_CD                 B_VENDOR_CD,'
      '          D.VENDOR_NM                 D_VENDOR_NM,'
      '          A.DTE                       A_DTE,'
      '          isnull(A.STOCK_QTY,0)       A_STOCK_QTY,'
      '          isnull(A.PUTIN_QTY,0)       A_PUTIN_QTY,'
      '          isnull(A.TOUT_QTY,0)        A_TOUT_QTY,'
      '          isnull(C.CURR_STCK_QTY,0)   C_CURR_STCK_QTY,'
      '          C.MON_AVR_USE               C_MON_AVR_USE,'
      '          C.PROT_STCK                 C_PROT_STCK,'
      '          C.SOME_STCK                 C_SOME_STCK,'
      '          isnull(C.FIR_STCK_QTY,0)    C_FIR_STCK_QTY'
      '     FROM GESSTMTT A, GEMTCDIT B, GEMDPSRT C,GEVNDIFT D'
      '    WHERE A.ASSET_CLS             = C.ASSET_CLS'
      '      AND A.MTR_CD                = C.MTR_CD'
      '      AND A.MTR_SUBCD             = C.MTR_SUBCD'
      '      AND B.PREORDER_YN           = '#39'Y'#39
      '      AND A.MTR_CD                = B.MTR_CD'
      '      AND A.ASSET_CLS             = B.ASSET_CLS'
      '      AND A.MTR_SUBCD             = B.MTR_SUBCD'
      '      AND B.VENDOR_CD             = D.VENDOR_CD'
      '      AND B.ACCT_CD               = :I_ACCT_CD'
      '      AND B.MGT_DEPT              = :I_MGT_DEPT'
      '      AND A.DTE                   = :I_DTE'
      '   Order   By A.MTR_CD')
    Left = 268
    Top = 256
    object CDSetItemA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSetItemB_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
      Size = 9
    end
    object CDSetItemA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSetItemA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSetItemB_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
      Size = 50
    end
    object CDSetItemB_SZ: TStringField
      FieldName = 'B_SZ'
      Size = 40
    end
    object CDSetItemB_UNT: TStringField
      FieldName = 'B_UNT'
      Size = 4
    end
    object CDSetItemA_DTE: TStringField
      FieldName = 'A_DTE'
      Size = 10
    end
    object CDSetItemA_STOCK_QTY: TBCDField
      FieldName = 'A_STOCK_QTY'
      Precision = 12
      Size = 2
    end
    object CDSetItemA_PUTIN_QTY: TBCDField
      FieldName = 'A_PUTIN_QTY'
      Precision = 12
      Size = 2
    end
    object CDSetItemA_TOUT_QTY: TBCDField
      FieldName = 'A_TOUT_QTY'
      Precision = 12
      Size = 2
    end
    object CDSetItemC_CURR_STCK_QTY: TBCDField
      FieldName = 'C_CURR_STCK_QTY'
      Precision = 12
      Size = 2
    end
    object CDSetItemC_MON_AVR_USE: TBCDField
      FieldName = 'C_MON_AVR_USE'
      Precision = 12
      Size = 2
    end
    object CDSetItemC_PROT_STCK: TBCDField
      FieldName = 'C_PROT_STCK'
      Precision = 12
      Size = 2
    end
    object CDSetItemC_SOME_STCK: TBCDField
      FieldName = 'C_SOME_STCK'
      Precision = 12
      Size = 2
    end
    object CDSetItemC_FIR_STCK_QTY: TBCDField
      FieldName = 'C_FIR_STCK_QTY'
      Precision = 12
      Size = 2
    end
    object CDSetItemB_VENDOR_CD: TStringField
      FieldName = 'B_VENDOR_CD'
      Size = 5
    end
    object CDSetItemD_VENDOR_NM: TStringField
      FieldName = 'D_VENDOR_NM'
      Size = 40
    end
  end
end
