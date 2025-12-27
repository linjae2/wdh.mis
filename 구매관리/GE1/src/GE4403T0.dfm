object GE4403S0: TGE4403S0
  Left = 293
  Top = 205
  BorderStyle = bsSingle
  Caption = 'GE4403S0-'#47932#54408#51116#44256' '#54788#54889' '#51312#54924
  ClientHeight = 587
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object pgControl: TPageControl
    Left = 0
    Top = 0
    Width = 1000
    Height = 526
    Cursor = crHandPoint
    ActivePage = TabSheet3
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnChange = pgControlChange
    object TabSheet1: TTabSheet
      Caption = #47932#54408#51116#44256#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object DBGrid2: TDBGrid
        Left = 0
        Top = 89
        Width = 992
        Height = 409
        Align = alClient
        DataSource = DSItem
        FixedColor = 12176070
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
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 70
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_CD'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 59
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_NM_KOR'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 191
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'SZ'
            Title.Alignment = taCenter
            Title.Caption = #44508#44201
            Width = 77
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_UNT'
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Width = 38
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MON_AVR_USE'
            Title.Alignment = taCenter
            Title.Caption = #50900#54217#44512#49324#50857
            Width = 80
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'SOME_STCK'
            Title.Alignment = taCenter
            Title.Caption = #51201#51221#51116#44256#47049
            Width = 76
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'PROT_STCK'
            Title.Alignment = taCenter
            Title.Caption = #50504#51204#51116#44256#47049
            Width = 76
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'CURR_STCK_QTY'
            Title.Alignment = taCenter
            Title.Caption = #54788#51116#44256#47049
            Width = 85
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'AVE_PRC'
            Title.Alignment = taCenter
            Title.Caption = #45800#44032
            Width = 88
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MONY'
            Title.Alignment = taCenter
            Title.Caption = #44552#50529
            Width = 109
            Visible = True
          end>
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 992
        Height = 89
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
        object Label12: TLabel
          Left = 462
          Top = 42
          Width = 69
          Height = 15
          Alignment = taRightJustify
          Caption = #52509' '#44552' '#50529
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
        object stcTotal: TStaticText
          Left = 542
          Top = 39
          Width = 149
          Height = 20
          Alignment = taRightJustify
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
        object chkOption: TCheckBox
          Left = 94
          Top = 66
          Width = 187
          Height = 17
          Caption = #54788#51116#44256#47049' 0'#51064' '#47932#54408#54252#54632
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #50504#51204#51116#44256#47049' '#51060#54616' '#54408#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object DBGrid1: TDBGrid
        Left = 0
        Top = 73
        Width = 992
        Height = 425
        Align = alClient
        DataSource = DSSafe
        FixedColor = 12176070
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 72
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MTR_CD'
            Title.Alignment = taCenter
            Width = 68
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 287
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_SZ'
            Title.Alignment = taCenter
            Width = 137
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_UNT'
            Title.Alignment = taCenter
            Width = 52
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MON_AVR_USE'
            Title.Alignment = taCenter
            Title.Caption = #50900#54217#44512#49324#50857
            Width = 88
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_SOME_STCK'
            Title.Alignment = taCenter
            Title.Caption = #51201#51221#51116#44256
            Width = 78
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_PROT_STCK'
            Title.Alignment = taCenter
            Title.Caption = #50504#51204#51116#44256
            Width = 70
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CURR_STCK_QTY'
            Title.Alignment = taCenter
            Width = 76
            Visible = True
          end>
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 992
        Height = 73
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 1
        object Label2: TLabel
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
        object Label7: TLabel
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
        object BitBtn1: TBitBtn
          Left = 400
          Top = 15
          Width = 129
          Height = 41
          Caption = #50504#51204#51116#44256' '#44228#49328
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = BitBtn1Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
            000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
            00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
            F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
            0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
            FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
            FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
            0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
            00333377737FFFFF773333303300000003333337337777777333}
          NumGlyphs = 2
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = #44592#44036#48324' '#51077#52636#44256#54788#54889
      object Splitter1: TSplitter
        Left = 222
        Top = 73
        Height = 425
        Color = clBlue
        ParentColor = False
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 992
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
          Alignment = taRightJustify
          Caption = #51312#54924#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Edit1: TEdit
          Left = 545
          Top = 39
          Width = 121
          Height = 21
          CharCase = ecUpperCase
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 7
          TabOrder = 2
          OnKeyDown = Edit1KeyDown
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
      end
      object DBGrid4: TDBGrid
        Left = 0
        Top = 73
        Width = 222
        Height = 425
        Align = alLeft
        DataSource = DSDate
        FixedColor = 12176070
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
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_CD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 62
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_SUBCD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Caption = 'SUB'
            Width = 17
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_NM_KOR'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 187
            Visible = True
          end>
      end
      object Panel5: TPanel
        Left = 225
        Top = 73
        Width = 767
        Height = 425
        Align = alClient
        TabOrder = 2
        object Panel4: TPanel
          Left = 1
          Top = 1
          Width = 765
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
          object Label6: TLabel
            Left = 218
            Top = 12
            Width = 83
            Height = 13
            Caption = #51204#51116#44256' '#44552#50529
            Color = clSilver
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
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
          object stcbeforekemak: TStaticText
            Left = 306
            Top = 8
            Width = 141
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
        end
        object DBGrid3: TDBGrid
          Left = 1
          Top = 33
          Width = 765
          Height = 358
          Align = alClient
          DataSource = DSSub
          FixedColor = 12176070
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
          TabOrder = 1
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
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #51068#51088
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 66
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEPT_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #48512#49436
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 95
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'SUB_DOC_NO'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #51109#54364#48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 109
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'AVE_PRC'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #45800#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 69
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'I_QTY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #51077#44256#47049
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 45
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'PUTIN_MONY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #51077#44256#44552#50529
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 84
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'O_QTY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #48520#52636#47049
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 42
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'TOUT_MONY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #48520#52636#44552#50529
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 69
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'T_QTY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #51116#44256#47049
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 40
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'T_MONY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #51116#44256#44552#50529
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end>
        end
        object Panel6: TPanel
          Left = 1
          Top = 391
          Width = 765
          Height = 33
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 2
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
            Left = 198
            Top = 9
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
            Left = 379
            Top = 9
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
            Left = 587
            Top = 10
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
            Left = 286
            Top = 5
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
            Left = 481
            Top = 5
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
            Left = 656
            Top = 5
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
        object Memo1: TMemo
          Left = 144
          Top = 72
          Width = 561
          Height = 121
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Lines.Strings = (
            'Memo2')
          TabOrder = 3
          Visible = False
        end
      end
    end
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
    Sorted = True
    TabOrder = 4
    OnClick = cboAcctClick
    OnKeyDown = cboAcctKeyDown
  end
  object bbt_Query3: TBitBtn
    Left = 779
    Top = 39
    Width = 96
    Height = 35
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
  object pn_print: TPanel
    Left = 0
    Top = 526
    Width = 1000
    Height = 61
    Align = alBottom
    TabOrder = 6
    object RG_PFC: TRadioGroup
      Left = 368
      Top = 10
      Width = 185
      Height = 41
      Caption = #52636#47141#45824#49345' '#49440#53469
      Columns = 2
      ItemIndex = 1
      Items.Strings = (
        #51204#52404' '#54408#47785
        #54620' '#54408#47785#47564)
      TabOrder = 2
      Visible = False
    end
    object bbt_Preview: TBitBtn
      Left = 121
      Top = 10
      Width = 96
      Height = 41
      Caption = #48120#47532#48372#44592
      TabOrder = 0
      OnClick = bbt_PreviewClick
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
    object bbt_Print: TBitBtn
      Left = 21
      Top = 10
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      TabOrder = 1
      OnClick = bbt_PreviewClick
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
    object Bbt_Excel2: TBitBtn
      Left = 223
      Top = 10
      Width = 96
      Height = 41
      Caption = #50641#49472
      TabOrder = 3
      OnClick = bbt_PreviewClick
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
    object rg_Nm: TRadioGroup
      Left = 369
      Top = 10
      Width = 185
      Height = 42
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #50689#47928#47749
        #54620#44544#47749)
      TabOrder = 4
    end
    object bbt_Exit3: TBitBtn
      Left = 873
      Top = 11
      Width = 96
      Height = 41
      Caption = #51333#47308'(&X)'
      TabOrder = 5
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
  end
  object Memo2: TMemo
    Left = 304
    Top = 336
    Width = 561
    Height = 121
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo2')
    TabOrder = 7
    Visible = False
  end
  object DSItem: TDataSource
    DataSet = CDSetItem
    Left = 101
    Top = 456
  end
  object DSSafe: TDataSource
    DataSet = CDSetSafe
    Left = 187
    Top = 456
  end
  object DSSub: TDataSource
    DataSet = CDSetSub
    Left = 352
    Top = 456
  end
  object DSDate: TDataSource
    DataSet = CDSetDate
    OnDataChange = DSDateDataChange
    Left = 20
    Top = 456
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 307
    Top = 456
  end
  object CDSetItem: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSetItemAfterOpen
    Parameters = <>
    SQL.Strings = (
      ' SELECT P.ACCT_CD                 ACCT_CD,'
      '        Y.ACCT_NM                 ACCT_NM,'
      '        P.ASSET_CLS               ASSET_CLS,'
      '        P.MTR_CD                  MTR_CD,'
      '        P.MTR_SUBCD               MTR_SUBCD,'
      '        P.MTR_NM_KOR              MTR_NM_KOR,'
      '        P.MTR_NM_ENG2             MTR_NM_ENG2,'
      '        P.SZ                      SZ,'
      '        P.UNT                     UNT,'
      '        isnull(Q.MON_AVR_USE, 0)  MON_AVR_USE,'
      '        isnull(Q.SOME_STCK, 0)    SOME_STCK,'
      '        isnull(Q.PROT_STCK,0)     PROT_STCK,'
      '        isnull(Q.B_M_STCK_QTY, 0) CURR_STCK_QTY,'
      '        isnull(Q.AVE_PRC, 0)      AVE_PRC,'
      '        isnull(Q.QTY_MONY, 0)     MONY,'
      '        P.MGT_CLS                 MGT_CLS'
      ' FROM   GEMTCDIT P,'
      '       (SELECT'
      '              B.ASSET_CLS     ASSET_CLS,'
      '              B.MTR_CD        MTR_CD,'
      '              B.MTR_SUBCD     MTR_SUBCD,'
      '             (  SELECT AVE_PRC'
      '                FROM GEMAVPRT'
      '                WHERE   ASSET_CLS = B.ASSET_CLS'
      '                    AND MTR_CD = B.MTR_CD'
      '                    AND MTR_SUBCD = B.MTR_SUBCD'
      '                    AND OCC_DTE < '#39'2005-02-01'#39
      '                GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD'
      '                HAVING OCC_DTE = MAX(OCC_DTE) ) AVE_PRC,'
      '             (  SELECT B_M_STCK_QTY'
      '                FROM GEMTSTDT'
      '                WHERE   ASSET_CLS = B.ASSET_CLS'
      '                    AND MTR_CD = B.MTR_CD'
      '                    AND MTR_SUBCD = B.MTR_SUBCD'
      '                    AND DTE <  '#39'2005-02-01'#39
      '                GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD'
      '                HAVING DTE = MAX(DTE) ) B_M_STCK_QTY,'
      '             (  SELECT B_M_STCK_MONY'
      '                FROM GEMTSTDT'
      '                WHERE   ASSET_CLS = B.ASSET_CLS'
      '                    AND MTR_CD = B.MTR_CD'
      '                    AND MTR_SUBCD = B.MTR_SUBCD'
      '                    AND DTE < '#39'2005-02-01'#39
      '                GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD'
      '                HAVING DTE = MAX(DTE) ) QTY_MONY,'
      '              D.MON_AVR_USE   MON_AVR_USE,'
      '              D.PROT_STCK     PROT_STCK,'
      '              D.SOME_STCK     SOME_STCK'
      '         FROM GEMTINIT B, GEMDPSRT D'
      '        WHERE B.ASSET_CLS  = D.ASSET_CLS'
      '          AND B.MTR_CD     = D.MTR_CD'
      '          AND B.MTR_SUBCD  = D.MTR_SUBCD'
      '          AND B.MGT_DEPT   = '#39'22BB'#39
      '          AND B.INIT_YM    = substring( '#39'2005-02-01'#39',1,7)'
      '       ) Q,'
      '       GCCACCTT Y'
      ' WHERE P.ASSET_CLS  = Q.ASSET_CLS'
      '   AND P.MTR_CD     = Q.MTR_CD'
      '   AND P.MTR_SUBCD  = Q.MTR_SUBCD'
      '   AND P.ACCT_CD   *= Y.ACCT_CD'
      '   AND P.MTR_CD  BETWEEN isnull(rtrim( '#39#39' ) , P.MTR_CD)'
      '                     AND isnull(rtrim('#39#39' ) , P.MTR_CD)'
      '   AND P.ACCT_CD BETWEEN isnull(rtrim( '#39#39' ), P.ACCT_CD)'
      '                     AND isnull(rtrim( '#39#39'), P.ACCT_CD)'
      ''
      ''
      ''
      ''
      '')
    Left = 132
    Top = 456
    object CDSetItemACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetItemACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object CDSetItemASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSetItemMTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSetItemMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSetItemMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSetItemMTR_NM_ENG2: TStringField
      FieldName = 'MTR_NM_ENG2'
      Size = 50
    end
    object CDSetItemSZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSetItemUNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSetItemMON_AVR_USE: TBCDField
      FieldName = 'MON_AVR_USE'
      DisplayFormat = '#,##0.#####'
      Precision = 12
      Size = 2
    end
    object CDSetItemSOME_STCK: TBCDField
      FieldName = 'SOME_STCK'
      DisplayFormat = '#,##0.#####'
      Precision = 12
      Size = 2
    end
    object CDSetItemPROT_STCK: TBCDField
      FieldName = 'PROT_STCK'
      DisplayFormat = '#,##0.#####'
      Precision = 12
      Size = 2
    end
    object CDSetItemCURR_STCK_QTY: TBCDField
      FieldName = 'CURR_STCK_QTY'
      DisplayFormat = '#,##0.#####'
      Precision = 12
      Size = 2
    end
    object CDSetItemAVE_PRC: TBCDField
      FieldName = 'AVE_PRC'
      DisplayFormat = '#,##0.#####'
      Precision = 19
      Size = 5
    end
    object CDSetItemMONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0.#####'
      Precision = 16
      Size = 2
    end
    object CDSetItemMGT_CLS: TStringField
      FieldName = 'MGT_CLS'
      Size = 4
    end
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
    Left = 220
    Top = 456
    object CDSetSafeB_ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'B_ACCT_CD'
      Size = 5
    end
    object CDSetSafeA_MTR_CD: TStringField
      DisplayLabel = #47932#54408#53076#46300
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSetSafeA_MTR_SUBCD: TStringField
      DisplayLabel = #47932#54408#48512#53076#46300
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSetSafeB_MTR_NM_KOR: TStringField
      DisplayLabel = #47932#54408#47749'('#54620#44544')'
      FieldName = 'B_MTR_NM_KOR'
      Size = 50
    end
    object CDSetSafeB_MTR_NM_ENG2: TStringField
      DisplayLabel = #47932#54408#47749'('#50689#47928')'
      FieldName = 'B_MTR_NM_ENG2'
      Size = 50
    end
    object CDSetSafeB_SZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'B_SZ'
      Size = 40
    end
    object CDSetSafeB_UNT: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'B_UNT'
      Size = 4
    end
    object CDSetSafeA_MON_AVR_USE: TBCDField
      DisplayLabel = #50900#54217#44512#49324#50857#47049
      FieldName = 'A_MON_AVR_USE'
      DisplayFormat = '#,##0.####'
      Precision = 12
      Size = 2
    end
    object CDSetSafeA_PROT_STCK: TBCDField
      DisplayLabel = #51201#51221#51116#44256
      FieldName = 'A_PROT_STCK'
      DisplayFormat = '#,##0.####'
      Precision = 12
      Size = 2
    end
    object CDSetSafeA_SOME_STCK: TBCDField
      DisplayLabel = #50504#51204#51116#44256
      FieldName = 'A_SOME_STCK'
      DisplayFormat = '#,##0.####'
      Precision = 12
      Size = 2
    end
    object CDSetSafeA_CURR_STCK_QTY: TBCDField
      DisplayLabel = #54788#51116#44256#47049
      FieldName = 'A_CURR_STCK_QTY'
      DisplayFormat = '#,##0.####'
      Precision = 12
      Size = 2
    end
    object CDSetSafeVENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSetSafeVENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'VENDOR_NM'
      Size = 40
    end
  end
  object CDSetDate: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '      select   AA.DTE'
      
        '              ,CC.ASSET_CLS                                     ' +
        '                 ASSET_CLS'
      
        '              ,CC.MTR_CD                                        ' +
        '                 MTR_CD'
      
        '              ,CC.MTR_SUBCD                                     ' +
        '                 MTR_SUBCD'
      
        '              ,CC.MTR_NM_ENG2                                   ' +
        '                 MTR_NM_ENG2'
      
        '              ,CC.MTR_NM_KOR                                    ' +
        '                 MTR_NM_KOR'
      
        '              ,CC.SZ                                            ' +
        '                 SZ'
      
        '              ,CC.UNT                                           ' +
        '                 UNT'
      
        '              ,CC.ACCT_CD                                       ' +
        '                 ACCT_CD'
      
        '              ,CC.MTR_CD||'#39'-'#39'||CC.MTR_SUBCD                     ' +
        '               GMTR_CD'
      '         from GEMTINIT DD, GEMTCDIT CC,  GEMTSTDT AA '
      '        where AA.ASSET_CLS =  CC.ASSET_CLS'
      '          and AA.MTR_CD    =  CC.MTR_CD'
      '          and AA.MTR_SUBCD =  CC.MTR_SUBCD'
      '          and DD.ASSET_CLS = '#39'1'#39
      
        '          and isnull(AA.DTE,'#39'9999-99-99'#39') between isnull(rtrim('#39 +
        '2004-09-01'#39'), AA.DTE)'
      
        '                                                and isnull(rtrim' +
        '('#39'2005-01-31'#39'), AA.DTE)'
      '          and DD.ASSET_CLS = CC.ASSET_CLS'
      '          and DD.MTR_CD    = CC.MTR_CD'
      '          and DD.MTR_SUBCD = CC.MTR_SUBCD'
      '          and DD.MGT_DEPT  = '#39'14AA'#39
      
        '          and DD.INIT_YM between isnull(rtrim('#39'2004-09'#39'  ), DD.I' +
        'NIT_YM )'
      
        '                             and isnull(rtrim('#39'2005-02'#39'  ), DD.I' +
        'NIT_YM )'
      ''
      ''
      ''
      '')
    Left = 52
    Top = 456
    object CDSetDateASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSetDateMTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSetDateMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSetDateMTR_NM_ENG2: TStringField
      FieldName = 'MTR_NM_ENG2'
      Size = 50
    end
    object CDSetDateMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSetDateSZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSetDateUNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSetDateACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetDateGMTR_CD: TStringField
      FieldName = 'GMTR_CD'
      Size = 10
    end
  end
  object CDSetSub: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterClose = CDSetSubAfterClose
    Parameters = <>
    SQL.Strings = (
      'select  /*+first_rows*/'
      
        '      A.PUTIN_DTE                                               ' +
        '                 DTE,       '
      
        '      isnull(A.VENDOR_CD, A.SEND_DEPT_CD)                       ' +
        '                 DEPT_CD,   '
      
        '      A.PUTIN_CLS||'#39'-'#39'||A.DEPT_CD||'#39'-'#39'||A.YR||'#39'-'#39'||convert(varch' +
        'ar,A.SEQ)  SUB_DOC_NO,'
      
        '      B.PRC                                                     ' +
        '                 AVE_PRC,   '
      
        '      B.QTY                                                     ' +
        '                 I_QTY,     '
      
        '      isnull(B.PUTIN_MONY,0)                                    ' +
        '                 PUTIN_MONY,'
      
        '      convert(numeric(12,2),0  )                                ' +
        '                 O_QTY,     '
      
        '      convert(numeric(16,2),0  )                                ' +
        '                 TOUT_MONY, '
      
        '      convert(numeric(12,2),0.0)                                ' +
        '                 T_QTY,     '
      
        '      convert(numeric(16,2),0.0)                                ' +
        '                 T_MONY     '
      
        'from GEMDPICT A, GEMDPIDT B                                     ' +
        '                            '
      
        'Where A.PUTIN_CLS = B.PUTIN_CLS                                 ' +
        '                            '
      
        '  And A.DEPT_CD   = B.DEPT_CD                                   ' +
        '                            '
      
        '  And A.YR        = B.YR                                        ' +
        '                            '
      '  And A.SEQ       = B.SEQ'
      '')
    Left = 388
    Top = 456
    object CDSetSubDTE: TStringField
      FieldName = 'DTE'
      Size = 10
    end
    object CDSetSubDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 40
    end
    object CDSetSubSUB_DOC_NO: TStringField
      FieldName = 'SUB_DOC_NO'
      Size = 43
    end
    object CDSetSubAVE_PRC: TBCDField
      FieldName = 'AVE_PRC'
      DisplayFormat = '#,##0.00'
      Precision = 17
      Size = 3
    end
    object CDSetSubI_QTY: TBCDField
      FieldName = 'I_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSetSubPUTIN_MONY: TBCDField
      FieldName = 'PUTIN_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSetSubO_QTY: TBCDField
      FieldName = 'O_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSetSubTOUT_MONY: TBCDField
      FieldName = 'TOUT_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSetSubT_QTY: TBCDField
      FieldName = 'T_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSetSubT_MONY: TBCDField
      FieldName = 'T_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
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
    Left = 276
    Top = 456
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet3AfterOpen
    AfterClose = CDSet3AfterClose
    Parameters = <>
    Left = 436
    Top = 456
  end
end
