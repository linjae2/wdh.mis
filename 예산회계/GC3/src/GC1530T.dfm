object GC1530S: TGC1530S
  Left = 1784
  Top = 197
  ActiveControl = dtp_FisMonth
  BorderStyle = bsSingle
  Caption = 'GC1530S '#51116#44256#51088#49328' '#48520#52636#44208#51032
  ClientHeight = 688
  ClientWidth = 1077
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
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 1077
    Height = 688
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object ps_Data: TPageControl
      Left = 5
      Top = 55
      Width = 1067
      Height = 583
      ActivePage = ts_Pout
      Align = alClient
      MultiLine = True
      ParentShowHint = False
      ShowHint = True
      Style = tsFlatButtons
      TabOrder = 0
      object ts_Pout: TTabSheet
        Caption = #44288#47532#50900#48372
        ImageIndex = 2
        object DBGrid1: TDBGrid
          Left = 0
          Top = 23
          Width = 1059
          Height = 499
          Align = alClient
          BorderStyle = bsNone
          DataSource = DataSource2
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 2
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColEnter = DBGrid1ColEnter
          OnDblClick = DBGrid1DblClick
          OnKeyPress = DBGrid1KeyPress
          Columns = <
            item
              Color = 14342874
              Expanded = False
              FieldName = 'ACCT_CD'
              Title.Alignment = taCenter
              Title.Caption = #44228#51221
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'LuAcct_cd'
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 155
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'PRE_TOT'
              Title.Alignment = taCenter
              Title.Caption = #51204#50900#51060#50900
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'CURR_ADD'
              Title.Alignment = taCenter
              Title.Caption = #45817#50900#51613#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 93
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'CURR_DIS'
              Title.Alignment = taCenter
              Title.Caption = #45817#50900#44048#49548
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 106
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'CURR_TOT'
              Title.Alignment = taCenter
              Title.Caption = #45817#50900#51092#50529
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 119
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AVE_PRC'
              Title.Alignment = taCenter
              Title.Caption = #48520#52636#44208#51032#50529
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 97
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'AVE_MOVE'
              Title.Alignment = taCenter
              Title.Caption = #51060#46041#51652#47308
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 96
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AVE_RETURN'
              Title.Alignment = taCenter
              Title.Caption = #51081#50668#48152#45225#50529
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'AVE_RETURN1'
              Title.Alignment = taCenter
              Title.Caption = #46020#47588#49345#48152#45225
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = False
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'AVE_MONY'
              Title.Alignment = taCenter
              Title.Caption = #48520#52636#44228#49328#50529
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 80
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'AVE_MONY_TO'
              Title.Alignment = taCenter
              Title.Caption = #48520#52636#44228#49328#50529'('#51204#52404')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end>
        end
        object pl_deptmony: TPanel
          Left = 183
          Top = 78
          Width = 740
          Height = 369
          BevelInner = bvLowered
          BorderWidth = 8
          DockSite = True
          DragKind = dkDock
          DragMode = dmAutomatic
          TabOrder = 3
          Visible = False
          object DBGrid5: TDBGrid
            Left = 10
            Top = 39
            Width = 720
            Height = 270
            Align = alClient
            BorderStyle = bsNone
            DataSource = DataSource1
            ImeName = #54620#44397#50612'('#54620#44544')'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 0
            TitleFont.Charset = HANGEUL_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnColEnter = DBGrid5ColEnter
            OnKeyPress = DBGrid5KeyPress
            Columns = <
              item
                Color = 14342874
                Expanded = False
                FieldName = 'ACCT_CD'
                Title.Alignment = taCenter
                Title.Caption = #44228#51221
                Width = 56
                Visible = True
              end
              item
                Color = 14342874
                Expanded = False
                FieldName = 'LuAcct_cd'
                Title.Alignment = taCenter
                Width = 111
                Visible = True
              end
              item
                Color = 14281983
                Expanded = False
                FieldName = 'DEPT_CD'
                Title.Alignment = taCenter
                Title.Caption = #48512#49436
                Width = 46
                Visible = True
              end
              item
                Color = 14281983
                Expanded = False
                FieldName = 'DEPT_NM'
                Title.Alignment = taCenter
                Title.Caption = #48512#49436#47749
                Width = 85
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'AVE_PRC'
                Title.Alignment = taCenter
                Title.Caption = #48520#52636#44208#51032#50529
                Width = 97
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'AVE_RETURN'
                Title.Alignment = taCenter
                Title.Caption = #51081#50668#48152#45225#50529
                Width = 97
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'AVE_RETURN1'
                Title.Alignment = taCenter
                Title.Caption = #46020#47588#49345#48152#45225
                Width = 97
                Visible = True
              end
              item
                Color = 14342874
                Expanded = False
                FieldName = 'AVE_MONY'
                Title.Alignment = taCenter
                Title.Caption = #48520#52636#44228#49328#50529
                Width = 87
                Visible = True
              end>
          end
          object Panel7: TPanel
            Left = 10
            Top = 10
            Width = 720
            Height = 29
            Align = alTop
            Caption = #48512#49436#48324' '#48520#52636#44208#51032#50529
            Color = 10485760
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object Panel9: TPanel
            Left = 10
            Top = 309
            Width = 720
            Height = 50
            Align = alBottom
            TabOrder = 2
            object BitBtn1: TBitBtn
              Left = 304
              Top = 6
              Width = 85
              Height = 30
              Caption = #45803#44592'(&C)'
              TabOrder = 0
              OnClick = BitBtn1Click
              Glyph.Data = {
                DE010000424DDE01000000000000760000002800000024000000120000000100
                0400000000006801000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00388888888877
                F7F787F8888888888333333F00004444400888FFF444448888888888F333FF8F
                000033334D5007FFF4333388888888883338888F0000333345D50FFFF4333333
                338F888F3338F33F000033334D5D0FFFF43333333388788F3338F33F00003333
                45D50FEFE4333333338F878F3338F33F000033334D5D0FFFF43333333388788F
                3338F33F0000333345D50FEFE4333333338F878F3338F33F000033334D5D0FFF
                F43333333388788F3338F33F0000333345D50FEFE4333333338F878F3338F33F
                000033334D5D0EFEF43333333388788F3338F33F0000333345D50FEFE4333333
                338F878F3338F33F000033334D5D0EFEF43333333388788F3338F33F00003333
                4444444444333333338F8F8FFFF8F33F00003333333333333333333333888888
                8888333F00003333330000003333333333333FFFFFF3333F00003333330AAAA0
                333333333333888888F3333F00003333330000003333333333338FFFF8F3333F
                0000}
              NumGlyphs = 2
            end
          end
        end
        object Panel8: TPanel
          Left = 0
          Top = 0
          Width = 1059
          Height = 23
          Align = alTop
          BorderWidth = 2
          Caption = #51077#44256' '#48143' '#48520#52636
          Color = 14343645
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #46027#50880#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
        end
        object Panel3: TPanel
          Left = 0
          Top = 522
          Width = 1059
          Height = 31
          Align = alBottom
          Caption = '    '
          TabOrder = 1
          object Label7: TLabel
            Left = 20
            Top = 9
            Width = 52
            Height = 12
            Caption = #54924#44228#51068#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label2: TLabel
            Left = 567
            Top = 9
            Width = 48
            Height = 12
            Caption = #54633#44228#44552#50529
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object dtp_FisDte: TDateTimePicker
            Left = 83
            Top = 5
            Width = 102
            Height = 20
            Date = 36474.879042361110000000
            Time = 36474.879042361110000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 0
          end
          object sttxt_totACE: TStaticText
            Left = 922
            Top = 7
            Width = 116
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '                         '
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object sttxt_totTrs: TStaticText
            Left = 627
            Top = 7
            Width = 97
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '                         '
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object sttxt_totReturn: TStaticText
            Left = 312
            Top = 7
            Width = 97
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '                         '
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 3
            Visible = False
          end
          object sttxt_totReturn1: TStaticText
            Left = 409
            Top = 7
            Width = 97
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '                         '
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 4
            Visible = False
          end
          object sttxt_totmov: TStaticText
            Left = 726
            Top = 7
            Width = 97
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '                         '
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 5
          end
          object sttxt_totMony: TStaticText
            Left = 824
            Top = 7
            Width = 97
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '                         '
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 6
          end
        end
      end
      object ts_Trs: TTabSheet
        Caption = #48516#44060#45236#50669
        ImageIndex = 1
        TabVisible = False
        object Panel4: TPanel
          Left = 0
          Top = 533
          Width = 973
          Height = 29
          Align = alBottom
          Caption = '   '
          TabOrder = 1
          object Label3: TLabel
            Left = 439
            Top = 8
            Width = 60
            Height = 13
            Caption = #54633#44228#44552#50529
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object PnlD_MONY: TPanel
            Left = 503
            Top = 5
            Width = 168
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 0
          end
          object PnlC_MONY: TPanel
            Left = 671
            Top = 5
            Width = 169
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 1
          end
        end
        object DBGrid2: TDBGrid
          Left = 0
          Top = 22
          Width = 973
          Height = 511
          Align = alClient
          BorderStyle = bsNone
          DataSource = DS_Trs
          DragCursor = crDefault
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'CaRowNo'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LuHOSPI'
              Title.Alignment = taCenter
              Title.Caption = #49324#50629#51109
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'ACCT_CD'
              Title.Alignment = taCenter
              Title.Caption = #44228#51221
              Width = 52
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LuACCT_CD'
              Title.Alignment = taCenter
              Width = 161
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TITLE'
              Title.Alignment = taCenter
              Title.Caption = #54408' '#47749
              Width = 248
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'D_MONY'
              Title.Alignment = taCenter
              Title.Caption = #52264#48320#44552#50529
              Width = 166
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'C_MONY'
              Title.Alignment = taCenter
              Title.Caption = #45824#48320#44552#50529
              Width = 168
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SLP_ACT_CD'
              Visible = False
            end>
        end
        object pn_SlpNo: TPanel
          Left = 0
          Top = 0
          Width = 973
          Height = 22
          Align = alTop
          BorderWidth = 2
          Caption = ' '
          Color = 14343645
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -16
          Font.Name = #46027#50880#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
        end
      end
    end
    object Panel1: TPanel
      Left = 5
      Top = 5
      Width = 1067
      Height = 50
      Align = alTop
      BorderWidth = 4
      Caption = '  '
      TabOrder = 1
      object Label1: TLabel
        Left = 46
        Top = 14
        Width = 36
        Height = 12
        Caption = #44592#51456#50900
      end
      object Label5: TLabel
        Left = 195
        Top = 15
        Width = 36
        Height = 12
        Caption = #49324#50629#51109
      end
      object dtp_FisMonth: TDateTimePicker
        Left = 93
        Top = 10
        Width = 73
        Height = 20
        Date = 36474.879042361110000000
        Format = 'yyyy-MM'
        Time = 36474.879042361110000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnChange = dtp_FisMonthChange
        OnKeyDown = dtp_FisMonthKeyDown
      end
      object ed_Hospi: TEdit
        Left = 241
        Top = 10
        Width = 26
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 1
        TabOrder = 1
        OnChange = ed_HospiChange
        OnKeyDown = dtp_FisMonthKeyDown
      end
      object dblcombx_hospi: TDBLookupComboBox
        Left = 267
        Top = 10
        Width = 145
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS18
        TabOrder = 2
        OnClick = dblcombx_hospiClick
        OnKeyDown = dtp_FisMonthKeyDown
      end
      object bbt_select: TBitBtn
        Left = 839
        Top = 10
        Width = 85
        Height = 30
        Hint = #54788#51116' '#49440#53469#54620' '#54168#51060#51648#47484' '#51312#54924#54633#45768#45796'.'
        Caption = #51312#54924'(&F)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = bbt_selectClick
        OnKeyDown = dtp_FisMonthKeyDown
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
    object Panel2: TPanel
      Left = 5
      Top = 638
      Width = 1067
      Height = 45
      Align = alBottom
      BorderWidth = 4
      Caption = '   '
      TabOrder = 2
      object bbt_exit: TBitBtn
        Left = 849
        Top = 8
        Width = 85
        Height = 30
        Cursor = crHandPoint
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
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
      object bbt_trs: TBitBtn
        Left = 677
        Top = 8
        Width = 85
        Height = 30
        Hint = #49440#53469#54620' '#54168#51060#51648#51221#48372#47484' '#44208#51032#49436#47196' '#51200#51109#54633#45768#45796'.'
        Caption = #51200#51109'(&S)'
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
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
      object bbt_Delete: TBitBtn
        Left = 763
        Top = 8
        Width = 85
        Height = 30
        Cursor = crHandPoint
        Hint = #49440#53469#54620' '#54168#51060#51648#44208#51032#49436#47484' '#49325#51228#54633#45768#45796'.'
        Caption = #49325#51228'(&D)'
        Enabled = False
        TabOrder = 2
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
      object bbt_Excel: TBitBtn
        Left = 9
        Top = 8
        Width = 121
        Height = 30
        Caption = #50641#49472#51200#51109
        TabOrder = 3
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
  object DataSource1: TDataSource
    DataSet = CDSetPout
    Left = 108
    Top = 157
  end
  object DS_Trs: TDataSource
    AutoEdit = False
    DataSet = CDSetTrs
    Left = 108
    Top = 222
  end
  object CDSetPout: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSetPoutAfterOpen
    AfterClose = CDSetPoutAfterClose
    BeforeInsert = CDSetPoutBeforeInsert
    AfterEdit = CDSetPoutAfterEdit
    Parameters = <>
    SQL.Strings = (
      
        'SELECT ISNULL(AA.ACCT_CD, '#39' '#39')                                  ' +
        '         ACCT_CD     ,'
      
        '       ISNULL(AA.PRE_TOT ,0)                                    ' +
        '                  PRE_TOT     ,'
      
        '       ISNULL(AA.CURR_ADD,0)                                    ' +
        '                  CURR_ADD    ,'
      
        '       ISNULL(AA.CURR_DIS,0)                                    ' +
        '                  CURR_DIS    ,'
      
        '       ISNULL(BB.AVE_PRC,     ISNULL(ROUND(FF.AVE_PRC,0),0)) - I' +
        'SNULL(FF.AVE_MOVE, 0)  AVE_PRC     ,'
      
        '       ISNULL(FF.AVE_MOVE, 0)                                   ' +
        '                  AVE_MOVE   ,'
      
        '       ISNULL(BB.AVE_RETURN,  ISNULL(ROUND(FF.AVE_RETURN,0),0)) ' +
        '                  AVE_RETURN  ,'
      
        '       ISNULL(BB.AVE_RETURN1, ISNULL(GG.AVE_RETURN1,0))         ' +
        '                  AVE_RETURN1 ,'
      
        '       BB.SLPNO                                                 ' +
        '                  SLPNO       ,'
      
        '       BB.ROWNO                                                 ' +
        '                  ROWNO       ,'
      
        '       ISNULL(case BB.SLPNO WHEN NULL THEN (AA.CURR_TOT + ISNULL' +
        '(BB.AVE_PRC, 0))'
      
        '                                      else  AA.CURR_TOT END, 0) ' +
        '                  CURR_TOT    ,'
      
        '       ISNULL(BB.CALC_AVE, ISNULL(ROUND(ISNULL(AA.CURR_DIS,0) - ' +
        'ISNULL(FF.AVE_MOVE, 0),0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1,' +
        ' 0))    AVE_MONY    ,'
      
        '       FF.DEPT_CD                                               ' +
        '                  DEPT_CD     ,'
      
        '       CC.DEPT_NM                                               ' +
        '                  DEPT_NM     ,'
      '       '#39' '#39' FLAG'
      '     FROM CCDEPART CC,'
      '      ('
      
        '        SELECT ISNULL(B.ACCT_CD, '#39' '#39')                           ' +
        '                       ACCT_CD,'
      
        '                  SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MON' +
        'TH,'#39'0'#39'))-CONVERT(NUMERIC,'#39'01'#39')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-' +
        'ISNULL(A.MC_SUM, 0) else 0 END) PRE_TOT,'
      
        '                  SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MON' +
        'TH,'#39'0'#39'))-CONVERT(NUMERIC,'#39'01'#39')) WHEN  0 THEN ISNULL(A.MD_SUM,0) ' +
        'else 0 END)  CURR_ADD,'
      
        '                  SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MON' +
        'TH,'#39'0'#39'))-CONVERT(NUMERIC,'#39'01'#39')) WHEN  0 THEN ISNULL(A.MC_SUM,0) ' +
        'else 0 END)  CURR_DIS,'
      
        '                  SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))  ' +
        '                            CURR_TOT'
      '             FROM GCSSSMNT A, ('
      '                             SELECT AA.ACCT_CD'
      
        '                               FROM GCCACCTT_CON AA, ( SELECT AC' +
        'CT_CD, LEVL'
      
        '                                                         FROM GC' +
        'CACCTT'
      
        '                                                        WHERE AC' +
        'CT_CD = '#39'11300'#39
      
        '                                                      ) BB, GCCA' +
        'CCTT CC'
      
        '                              WHERE BB.ACCT_CD = (CASE BB.LEVL W' +
        'HEN 0 THEN AA.ACCT0'
      
        '                                                               W' +
        'HEN 1 THEN AA.ACCT1'
      
        '                                                               W' +
        'HEN 2 THEN AA.ACCT2'
      
        '                                                               W' +
        'HEN 3 THEN AA.ACCT3'
      
        '                                                               W' +
        'HEN 4 THEN AA.ACCT4'
      
        '                                                               W' +
        'HEN 5 THEN AA.ACCT5 END)'
      '                                and AA.ACCT_CD <> '#39'11300'#39
      '                                and AA.ACCT_CD = CC.ACCT_CD'
      '                                and CC.IN_ACCT_YN = '#39'Y'#39
      '                            ) B'
      '         WHERE A.FIS_YR       = '#39'2017'#39
      '           AND A.FIS_MONTH   <= '#39'01'#39
      '           AND A.HOSPI     LIKE rtrim('#39'1'#39') + '#39'%'#39
      '           AND A.MGTITEM1  IS NULL'
      '           AND A.MGTITEM2  IS NULL'
      '           AND A.MGTITEM3  IS NULL'
      '           AND A.ACCT_CD =* B.ACCT_CD'
      '         GROUP BY B.ACCT_CD'
      '      )  AA,'
      '      ('
      '        SELECT ISNULL(ACCT_CD, '#39' '#39')              ACCT_CD'
      '              ,ISNULL(DEPT_CD, '#39'22BB'#39')            DEPT_CD'
      '              ,ISNULL(MAX(SLPNO), '#39'0'#39')           SLPNO'
      '              ,ISNULL(MAX(ROWNO), 0)               ROWNO'
      '              ,ISNULL(SUM(AVE_PRC), 0)             AVE_PRC'
      '              ,ISNULL(SUM(AVE_RETURN), 0)          AVE_RETURN'
      '              ,ISNULL(SUM(AVE_RETURN1), 0)         AVE_RETURN1'
      '              ,ISNULL(SUM(CALC_AVE), 0)            CALC_AVE'
      '         FROM GCSLPOUT'
      '        WHERE FIS_YR    = '#39'2017'#39
      '          AND FIS_MONTH = '#39'01'#39
      '          AND HOSPI LIKE rtrim('#39'1'#39') + '#39'%'#39
      '        GROUP BY ACCT_CD,DEPT_CD'
      '      ) BB ,'
      '      ('
      '        SELECT ISNULL(D.ACCT_CD, '#39' '#39')   ACCT_CD,'
      '               A.DEPT_CD                  DEPT_CD,'
      
        '               SUM(CASE WHEN A.DEPT_CD = '#39'14AA'#39' THEN (CASE WHEN ' +
        'A.TOUT_CLS in ('#39'B'#39', '#39'D'#39')'
      
        '                                                             THE' +
        'N (B.QTY * P.AVE_PRC) ELSE 0 END)'
      
        '                        ELSE (CASE WHEN A.TOUT_CLS = '#39'B'#39' THEN (B' +
        '.QTY * P.AVE_PRC) ELSE 0 END) END) AVE_PRC,'
      
        '            SUM(CASE WHEN A.RECE_DEPT_CD = '#39'11A0'#39' THEN (CASE WHE' +
        'N A.TOUT_CLS in ('#39'B'#39', '#39'D'#39')'
      
        '                         THEN (B.QTY * P.AVE_PRC) ELSE 0 END) EL' +
        'SE 0 END) AVE_MOVE,'
      
        '               SUM(case A.TOUT_CLS WHEN '#39'C'#39' THEN (B.QTY * P.AVE_' +
        'PRC) ELSE 0 END) AVE_RETURN'
      '          FROM GEMDPOCT A,'
      '               GEMDPODT B,'
      '               GEMTCDIT D,'
      '               GEMAVPRT P'
      '         WHERE A.TOUT_DTE  BETWEEN '#39'2017-01-01'#39' AND '#39'2017-01-31'#39
      '           AND B.TOUT_CLS     = A.TOUT_CLS'
      '           AND B.DEPT_CD      = A.DEPT_CD'
      '           AND B.YR           = A.YR'
      '           AND B.SEQ          = A.SEQ'
      '           AND D.ASSET_CLS    = B.ASSET_CLS'
      '           AND D.MTR_CD       = B.MTR_CD'
      '           AND D.MTR_SUBCD    = B.MTR_SUBCD'
      '           AND P.ASSET_CLS    = B.ASSET_CLS'
      '           AND P.MTR_CD       = B.MTR_CD'
      '           AND P.OCC_DTE      = A.TOUT_DTE'
      '         GROUP BY D.ACCT_CD, A.DEPT_CD'
      '      )  FF,'
      '      ('
      '        SELECT ISNULL(D.ACCT_CD, '#39' '#39')   ACCT_CD,'
      '               A.DEPT_CD                  DEPT_CD,'
      
        '               SUM(case A.PUTIN_CLS WHEN '#39'C'#39' THEN ISNULL(B.PUTIN' +
        '_MONY, 0) ELSE 0 END) AVE_RETURN1'
      '          FROM GEMDPICT A,'
      '               GEMDPIDT B,'
      '               GEMTCDIT D'
      
        '         WHERE A.PUTIN_DTE  BETWEEN '#39'2017-01-01'#39' AND '#39'2017-01-31' +
        #39
      '           AND B.PUTIN_CLS    = A.PUTIN_CLS'
      '           AND B.DEPT_CD      = A.DEPT_CD'
      '           AND B.YR           = A.YR'
      '           AND B.SEQ          = A.SEQ'
      '           AND D.ASSET_CLS    = B.ASSET_CLS'
      '           AND D.MTR_CD       = B.MTR_CD'
      '           AND D.MTR_SUBCD    = B.MTR_SUBCD'
      '         GROUP BY D.ACCT_CD, A.DEPT_CD'
      '      )  GG'
      '   WHERE BB.ACCT_CD =* AA.ACCT_CD'
      '     AND FF.ACCT_CD =* AA.ACCT_CD'
      '     AND GG.ACCT_CD =* AA.ACCT_CD'
      '     AND BB.DEPT_CD =* FF.DEPT_CD'
      '     AND GG.DEPT_CD =* FF.DEPT_CD'
      '     AND CC.DEPT_CD =* FF.DEPT_CD')
    Left = 75
    Top = 157
    object CDSetPoutACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetPoutPRE_TOT: TBCDField
      FieldName = 'PRE_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutCURR_ADD: TBCDField
      FieldName = 'CURR_ADD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutCURR_DIS: TBCDField
      FieldName = 'CURR_DIS'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutAVE_PRC2: TBCDField
      FieldName = 'AVE_PRC'
      OnChange = CDSetPoutAVE_PRCChange
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutAVE_PRC: TBCDField
      FieldName = 'AVE_MOVE'
      OnChange = CDSetPoutAVE_PRCChange
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutAVE_RETURN: TBCDField
      FieldName = 'AVE_RETURN'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutAVE_RETURN1: TBCDField
      FieldName = 'AVE_RETURN1'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutSLPNO: TStringField
      FieldName = 'SLPNO'
      Size = 13
    end
    object CDSetPoutROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSetPoutCURR_TOT: TBCDField
      FieldName = 'CURR_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutAVE_MONY: TBCDField
      FieldName = 'AVE_MONY'
      OnSetText = CDSetPoutAVE_MONYSetText
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPoutFLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSetPoutLuAcct_cd: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetPoutDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSetPoutDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
  end
  object CDSetTrs: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    AfterOpen = CDSetTrsAfterOpen
    OnCalcFields = CDSetTrsCalcFields
    Parameters = <>
    SQL.Strings = (
      '      select '#9'FIS_DTE'#9'                      '
      ' '#9#9'     ,   SLP_CD'#9'                      '
      ' '#9#9'     ,   BIL_NO'#9'SEQNO'#9'              '
      ' '#9#9'     ,   ROWNO'#9#9'                  '
      ' '#9#9'     ,   HOSPI                         '
      ' '#9#9'     ,   VALID                         '
      ' '#9#9'     ,   DET_REQ_NO'#9'                  '
      ' '#9#9'     ,   BUD_AGRE_NO'#9'                  '
      ' '#9#9'     ,   ACCT_CD'#9'                      '
      #9#9'     ,   DEPT_CD'#9'                      '
      ' '#9#9'     ,   COST_UNT                      '
      ' '#9#9'     ,   OCC_DTE'#9'                      '
      ' '#9#9'     ,   REGDTE'#9'                      '
      ' '#9#9'     ,   REG_USR'#9'                      '
      ' '#9#9'     ,   UPDT_DTE                      '
      ' '#9#9'     ,   UPDTPS'#9'                      '
      ' '#9#9'     ,   FUNDS_KND_CD                  '
      ' '#9#9'     ,   D_MONY'#9'                      '
      ' '#9#9'     ,   C_MONY'#9'                      '
      ' '#9#9'     ,   FUNDS_CD                      '
      ' '#9#9'     ,   RPLC_SLPNO'#9'                  '
      ' '#9#9'     ,   SLP_ACT_CD'#9'                  '
      ' '#9#9'     ,   TITLE'#9'                      '
      ' '#9#9'     ,   VENDOR'#9'                      '
      ' '#9#9'     ,   BNK_CD'#9'                      '
      ' '#9#9'     ,   ACCNO'#9'                      '
      ' '#9#9'     ,   MGTNO'#9'                      '
      ' '#9#9'     ,   BIL_CD'#9'                      '
      ' '#9#9'     ,   BIL_NO'#9'                      '
      ' '#9#9'     ,   CUR_CD'#9'                      '
      ' '#9#9'     ,   ISNULL(EXC_RAT,0)'#9'EXC_RAT'#9'      '
      ' '#9#9'     ,   SDTE'#9'                      '
      ' '#9#9'     ,   EDTE'#9'                      '
      ' '#9#9'     ,   COMMENTS                      '
      ' '#9#9'     ,   SVG_TRS_CD                    '
      ' '#9#9'     ,   MGTITEM1                      '
      ' '#9#9'     ,   MGTITEM2                      '
      ' '#9#9'     ,   MGTITEM3                      '
      '             , CHECK_NO                        '
      #9'     from GCSLIPFT                        '
      #9'    where FIS_DTE = '#39'20040420'#39'      '
      '          and REGDTE  = '#39'20040420'#39
      #9'      and SLP_CD  = '#39'2'#39
      #9'      and BIL_NO  = '#39'001'#39
      #9'      and DEPT_CD LIKE '#39'%'#39
      #9'    order by FIS_DTE,SLP_CD,BIL_NO,ROWNO  ')
    Left = 75
    Top = 222
    object CDSetTrsCaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      ReadOnly = True
      Calculated = True
    end
    object CDSetTrsLuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSetTrsLuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Visible = False
      Size = 30
      Lookup = True
    end
    object CDSetTrsFIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSetTrsSLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSetTrsSEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSetTrsROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSetTrsHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSetTrsVALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSetTrsDET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSetTrsBUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSetTrsACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetTrsDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSetTrsCOST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSetTrsOCC_DTE: TStringField
      FieldName = 'OCC_DTE'
      Size = 10
    end
    object CDSetTrsREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSetTrsREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSetTrsUPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSetTrsUPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSetTrsFUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSetTrsD_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetTrsC_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetTrsFUNDS_CD: TStringField
      FieldName = 'FUNDS_CD'
      Size = 4
    end
    object CDSetTrsRPLC_SLPNO: TStringField
      FieldName = 'RPLC_SLPNO'
      Size = 16
    end
    object CDSetTrsSLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSetTrsTITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSetTrsVENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSetTrsBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSetTrsACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSetTrsMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSetTrsBIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSetTrsBIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object CDSetTrsCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSetTrsEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSetTrsSDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSetTrsEDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSetTrsCOMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSetTrsSVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSetTrsMGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSetTrsMGTITEM2: TStringField
      FieldName = 'MGTITEM2'
      Size = 22
    end
    object CDSetTrsMGTITEM3: TStringField
      FieldName = 'MGTITEM3'
      Size = 22
    end
    object CDSetTrsCHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
  end
  object CDSetDisp: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeInsert = CDSetPoutBeforeInsert
    OnCalcFields = CDSetDispCalcFields
    Parameters = <>
    SQL.Strings = (
      
        'SELECT ISNULL(AA.ACCT_CD, '#39' '#39')                                  ' +
        '         ACCT_CD     ,    '
      
        '       ISNULL(AA.PRE_TOT ,0)                                    ' +
        '                  PRE_TOT     ,    '
      
        '       ISNULL(AA.CURR_ADD,0)                                    ' +
        '                  CURR_ADD    ,    '
      
        '       ISNULL(AA.CURR_DIS,0)                                    ' +
        '                  CURR_DIS    ,    '
      
        '       ISNULL(AA.CURR_DIS,0) - ISNULL(FF.AVE_MOVE, 0)           ' +
        '                  AVE_PRC     ,    '
      
        '       ISNULL(FF.AVE_MOVE, 0)                                   ' +
        '                  AVE_MOVE    ,    '
      
        '       ISNULL(BB.AVE_RETURN,  ISNULL(ROUND(FF.AVE_RETURN,0),0)) ' +
        '                  AVE_RETURN  ,    '
      
        '       ISNULL(BB.AVE_RETURN1, ISNULL(GG.AVE_RETURN1,0))         ' +
        '                  AVE_RETURN1 ,    '
      
        '       BB.SLPNO                                                 ' +
        '                  SLPNO       ,    '
      
        '       BB.ROWNO                                                 ' +
        '                  ROWNO       ,    '
      
        '       ISNULL(case BB.SLPNO WHEN NULL THEN (AA.CURR_TOT + ISNULL' +
        '(BB.AVE_PRC, 0))                   '
      
        '                                      else  AA.CURR_TOT END, 0) ' +
        '                  CURR_TOT    ,    '
      
        '       ISNULL(BB.CALC_AVE, ISNULL(ROUND(ISNULL(AA.CURR_DIS,0) - ' +
        'ISNULL(FF.AVE_MOVE, 0),0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1,' +
        ' 0))    AVE_MONY    ,    '
      
        '       ISNULL(AA.CURR_DIS,0)   AVE_MONY_TO ,                    ' +
        '                                   '
      
        '       '#39' '#39' FLAG                                                 ' +
        '                                 '
      
        '     FROM                                                       ' +
        '                                   '
      
        '      (                                                         ' +
        '                                   '
      
        '        SELECT ISNULL(B.ACCT_CD, '#39' '#39')                           ' +
        '                       ACCT_CD,  '
      
        '   '#9'          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'#39 +
        '0'#39'))-CONVERT(NUMERIC,'#39'02'#39')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNU' +
        'LL(A.MC_SUM, 0) else 0 END) PRE_TOT, '
      
        '   '#9'          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'#39 +
        '0'#39'))-CONVERT(NUMERIC,'#39'02'#39')) WHEN  0 THEN ISNULL(A.MD_SUM,0) else' +
        ' 0 END)  CURR_ADD, '
      
        '   '#9'          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'#39 +
        '0'#39'))-CONVERT(NUMERIC,'#39'02'#39')) WHEN  0 THEN ISNULL(A.MC_SUM,0) else' +
        ' 0 END)  CURR_DIS, '
      
        '   '#9'          SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))      ' +
        '                        CURR_TOT  '
      
        '   '#9'     FROM GCSSSMNT A, (                                     ' +
        '                                  '
      
        '                             SELECT AA.ACCT_CD                  ' +
        '                                   '
      
        '                               FROM GCCACCTT_CON AA, ( SELECT AC' +
        'CT_CD, LEVL                        '
      
        '                                                         FROM GC' +
        'CACCTT                             '
      
        '                                                        WHERE AC' +
        'CT_CD = '#39'11300'#39'                  '
      
        '                                                      ) BB, GCCA' +
        'CCTT CC                            '
      
        '                              WHERE BB.ACCT_CD = (CASE BB.LEVL W' +
        'HEN 0 THEN AA.ACCT0                '
      
        '                                                               W' +
        'HEN 1 THEN AA.ACCT1                '
      
        '                                                               W' +
        'HEN 2 THEN AA.ACCT2                '
      
        '                                                               W' +
        'HEN 3 THEN AA.ACCT3                '
      
        '                                                               W' +
        'HEN 4 THEN AA.ACCT4                '
      
        '                                                               W' +
        'HEN 5 THEN AA.ACCT5 END)           '
      
        '                                and AA.ACCT_CD <> '#39'11300'#39'       ' +
        '                                 '
      
        '                                and AA.ACCT_CD = CC.ACCT_CD     ' +
        '                                   '
      
        '                                and CC.IN_ACCT_YN = '#39'Y'#39'         ' +
        '                                 '
      
        '                            ) B                                 ' +
        '                                   '
      
        '         WHERE A.FIS_YR       = '#39'2017'#39'                          ' +
        '                      '
      
        '           AND A.FIS_MONTH   <= '#39'02'#39'                            ' +
        '                   '
      
        '           AND A.HOSPI     LIKE rtrim('#39'1'#39') + '#39'%'#39'                ' +
        '                  '
      
        '           AND A.MGTITEM1  IS NULL                              ' +
        '                                   '
      
        '           AND A.MGTITEM2  IS NULL                              ' +
        '                                   '
      
        '           AND A.MGTITEM3  IS NULL                              ' +
        '                                   '
      
        '           AND A.ACCT_CD =* B.ACCT_CD                           ' +
        '                                   '
      
        '         GROUP BY B.ACCT_CD                                     ' +
        '                                   '
      
        '      )  AA,                                                    ' +
        '                                   '
      
        '      (                                                         ' +
        '                                   '
      
        '        SELECT ISNULL(ACCT_CD, '#39' '#39')              ACCT_CD        ' +
        '                                 '
      
        '              ,ISNULL(MAX(SLPNO), '#39'0'#39')           SLPNO          ' +
        '                                 '
      
        '              ,ISNULL(MAX(ROWNO), 0)               ROWNO        ' +
        '                                   '
      
        '              ,ISNULL(SUM(AVE_PRC), 0)             AVE_PRC      ' +
        '                                   '
      
        '              ,ISNULL(SUM(AVE_RETURN), 0)          AVE_RETURN   ' +
        '                                   '
      
        '              ,ISNULL(SUM(AVE_RETURN1), 0)         AVE_RETURN1  ' +
        '                                   '
      
        '              ,ISNULL(SUM(CALC_AVE), 0)            CALC_AVE     ' +
        '                                   '
      
        '         FROM GCSLPOUT                                          ' +
        '                                   '
      
        '        WHERE FIS_YR    = '#39'2017'#39'                                ' +
        '                      '
      
        '          AND FIS_MONTH = '#39'02'#39'                                  ' +
        '                   '
      
        '          AND HOSPI LIKE rtrim('#39'1'#39') + '#39'%'#39'                       ' +
        '                  '
      
        '        GROUP BY ACCT_CD                                        ' +
        '                                   '
      
        '      ) BB ,                                                    ' +
        '                                   '
      
        '      (                                                         ' +
        '                                   '
      
        '        SELECT ISNULL(D.ACCT_CD, '#39' '#39')   ACCT_CD,                ' +
        '                                 '
      
        '               SUM(CASE WHEN A.DEPT_CD = '#39'14AA'#39' THEN (CASE WHEN ' +
        'A.TOUT_CLS in ('#39'B'#39', '#39'D'#39')               '
      
        '                                                             THE' +
        'N (B.QTY * P.AVE_PRC) ELSE 0 END)            '
      
        '                        ELSE (CASE WHEN A.TOUT_CLS = '#39'B'#39' THEN (B' +
        '.QTY * P.AVE_PRC) ELSE 0 END) END) AVE_PRC,'
      
        '            SUM(CASE WHEN A.RECE_DEPT_CD = '#39'11A0'#39' THEN (CASE WHE' +
        'N A.TOUT_CLS in ('#39'B'#39', '#39'D'#39')             '
      
        '                         THEN (B.QTY * P.AVE_PRC) ELSE 0 END) EL' +
        'SE 0 END) AVE_MOVE,                          '
      
        '               SUM(case A.TOUT_CLS WHEN '#39'C'#39' THEN (B.QTY * P.AVE_' +
        'PRC) ELSE 0 END) AVE_RETURN      '
      
        '          FROM GEMDPOCT A,                                      ' +
        '                                   '
      
        '               GEMDPODT B,                                      ' +
        '                                   '
      
        '               GEMTCDIT D,                                      ' +
        '                                   '
      
        '               GEMAVPRT P                                       ' +
        '                                   '
      
        '         WHERE A.TOUT_DTE  BETWEEN '#39'2017-02-01'#39' AND '#39'2017-02-31'#39 +
        '                       '
      
        '           AND B.TOUT_CLS     = A.TOUT_CLS                      ' +
        '                                   '
      
        '           AND B.DEPT_CD      = A.DEPT_CD                       ' +
        '                                   '
      
        '           AND B.YR           = A.YR                            ' +
        '                                   '
      
        '           AND B.SEQ          = A.SEQ                           ' +
        '                                   '
      
        '           AND D.ASSET_CLS    = B.ASSET_CLS                     ' +
        '                                   '
      
        '           AND D.MTR_CD       = B.MTR_CD                        ' +
        '                                   '
      
        '           AND D.MTR_SUBCD    = B.MTR_SUBCD                     ' +
        '                                   '
      
        '           AND P.ASSET_CLS    = B.ASSET_CLS                     ' +
        '                                   '
      
        '           AND P.MTR_CD       = B.MTR_CD                        ' +
        '                                   '
      
        '           AND P.OCC_DTE      = A.TOUT_DTE                      ' +
        '                                   '
      
        '         GROUP BY D.ACCT_CD                                     ' +
        '                                   '
      
        '      )  FF,                                                    ' +
        '                                   '
      
        '      (                                                         ' +
        '                                   '
      
        '        SELECT ISNULL(D.ACCT_CD, '#39' '#39')   ACCT_CD,                ' +
        '                                 '
      
        '               SUM(case A.PUTIN_CLS WHEN '#39'C'#39' THEN ISNULL(B.PUTIN' +
        '_MONY, 0) ELSE 0 END) AVE_RETURN1'
      
        '          FROM GEMDPICT A,                                      ' +
        '                                   '
      
        '               GEMDPIDT B,                                      ' +
        '                                   '
      
        '               GEMTCDIT D                                       ' +
        '                                   '
      
        '         WHERE A.PUTIN_DTE  BETWEEN '#39'2017-02-01'#39' AND '#39'2017-02-31' +
        #39'                      '
      
        '           AND B.PUTIN_CLS    = A.PUTIN_CLS                     ' +
        '                                   '
      
        '           AND B.DEPT_CD      = A.DEPT_CD                       ' +
        '                                   '
      
        '           AND B.YR           = A.YR                            ' +
        '                                   '
      
        '           AND B.SEQ          = A.SEQ                           ' +
        '                                   '
      
        '           AND D.ASSET_CLS    = B.ASSET_CLS                     ' +
        '                                   '
      
        '           AND D.MTR_CD       = B.MTR_CD                        ' +
        '                                   '
      
        '           AND D.MTR_SUBCD    = B.MTR_SUBCD                     ' +
        '                                   '
      
        '         GROUP BY D.ACCT_CD                                     ' +
        '                                   '
      
        '      )  GG                                                     ' +
        '                                   '
      
        '   WHERE BB.ACCT_CD =* AA.ACCT_CD                               ' +
        '                                   '
      
        '     AND FF.ACCT_CD =* AA.ACCT_CD                               ' +
        '                                   '
      
        '     AND GG.ACCT_CD =* AA.ACCT_CD                               ' +
        '                                   ')
    Left = 75
    Top = 187
    object StringField1: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object BCDField1: TBCDField
      FieldName = 'PRE_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField2: TBCDField
      FieldName = 'CURR_ADD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'CURR_DIS'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField4: TBCDField
      FieldName = 'AVE_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDispAVE_MOVE: TBCDField
      FieldName = 'AVE_MOVE'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField5: TBCDField
      FieldName = 'AVE_RETURN'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField6: TBCDField
      FieldName = 'AVE_RETURN1'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object StringField2: TStringField
      FieldName = 'SLPNO'
      Size = 13
    end
    object IntegerField1: TIntegerField
      FieldName = 'ROWNO'
    end
    object BCDField7: TBCDField
      FieldName = 'CURR_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField8: TBCDField
      FieldName = 'AVE_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object StringField3: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object StringField4: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetDispAVE_MONY_TO: TBCDField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'AVE_MONY_TO'
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object DataSource2: TDataSource
    DataSet = CDSetDisp
    Left = 108
    Top = 187
  end
end
