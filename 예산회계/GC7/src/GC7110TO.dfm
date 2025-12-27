object GC7110SO: TGC7110SO
  Left = 239
  Top = 222
  Width = 1004
  Height = 535
  Caption = #48520#50857#52376#48516#46321#47197'('#49324#50857#48512#49436') (GC7110SO)'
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 988
    Height = 45
    Align = alTop
    TabOrder = 0
    object Label7: TLabel
      Left = 16
      Top = 11
      Width = 52
      Height = 12
      Caption = #54924#44228#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 194
      Top = 12
      Width = 52
      Height = 12
      Caption = #49324#50857#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtnSel1: TBitBtn
      Left = 760
      Top = 7
      Width = 90
      Height = 30
      Caption = #51312#54924
      TabOrder = 1
      OnClick = BitBtnSel1Click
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
    object BitBtnPri: TBitBtn
      Left = 605
      Top = 7
      Width = 155
      Height = 30
      Caption = #54224#44592'/'#47588#44033#51312#49436#52636#47141
      TabOrder = 2
      OnClick = BitBtnPriClick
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
    object BitBtnEnd: TBitBtn
      Left = 851
      Top = 7
      Width = 90
      Height = 30
      Caption = #51333#47308
      TabOrder = 3
      OnClick = BitBtnEndClick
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
    object st_fisyr: TEdit
      Left = 79
      Top = 7
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      Text = '2004'
    end
    object UpDown2: TUpDown
      Left = 120
      Top = 7
      Width = 15
      Height = 20
      Associate = st_fisyr
      Min = 1900
      Max = 2100
      Position = 2004
      TabOrder = 5
      Thousands = False
    end
    object st_fismn: TEdit
      Left = 138
      Top = 7
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      Text = '6'
    end
    object UpDown1: TUpDown
      Left = 163
      Top = 7
      Width = 15
      Height = 20
      Associate = st_fismn
      Min = 1
      Max = 12
      Position = 6
      TabOrder = 7
    end
    object ed_dept: TEdit
      Left = 258
      Top = 7
      Width = 61
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnExit = ed_deptExit
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 320
      Top = 7
      Width = 156
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU2
      TabOrder = 8
      OnClick = DBLCBoxCUClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 45
    Width = 988
    Height = 452
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 4
      Top = 4
      Width = 980
      Height = 444
      ActivePage = TabSheet1
      Align = alClient
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnChange = PageControl1Change
      object TabSheet1: TTabSheet
        Hint = #49324#50857#48512#49436' '#52376#48516#50836#52397' '#49849#51064#45236#50669' '#48143' '#50868#50689#48512#49436' '#52376#48516#50836#52397
        Caption = #44288#47532#48512#49436' '#52376#48516#50836#52397
        ParentShowHint = False
        ShowHint = True
        object Panel12: TPanel
          Left = 0
          Top = 0
          Width = 972
          Height = 417
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 0
          object Panel13: TPanel
            Left = 135
            Top = 5
            Width = 832
            Height = 360
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 0
            object DBGrid1: TDBGrid
              Left = 6
              Top = 6
              Width = 820
              Height = 305
              Align = alClient
              BorderStyle = bsNone
              DataSource = DS1
              FixedColor = 11184727
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              PopupMenu = PopupMenu1
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnColExit = DBGrid1ColExit
              OnEditButtonClick = DBGrid1EditButtonClick
              OnKeyDown = DBGrid1KeyDown
              OnKeyPress = EnterKeyPress
              Columns = <
                item
                  Alignment = taCenter
                  ButtonStyle = cbsEllipsis
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'MGTNO'
                  Title.Alignment = taCenter
                  Title.Caption = #44288#47532#48264#54840
                  Width = 81
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'MODEL_NM'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Width = 201
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'SZ'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44508#44201
                  Width = 120
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'ACQ_DTE'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #52712#46301#51068#51088
                  Width = 88
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'ACQ_PRC'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #52712#46301#44552#50529
                  Width = 115
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'REMAIN'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51092#51316#44032#50529
                  Width = 108
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'ASSET_SENTA_DEPT'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44288#47532#48512#49436#53076#46300
                  Width = 91
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'DEPT_NM'
                  Title.Alignment = taCenter
                  Title.Caption = #44288#47532#48512#49436#47749
                  Width = 93
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'JUNK_NO'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #46321#47197#48264#54840
                  Width = 132
                  Visible = True
                end>
            end
            object Panel4: TPanel
              Left = 6
              Top = 311
              Width = 820
              Height = 43
              Align = alBottom
              BevelInner = bvLowered
              BorderWidth = 4
              TabOrder = 1
              object Panel5: TPanel
                Left = 6
                Top = 6
                Width = 185
                Height = 31
                Align = alLeft
                Caption = #52376#48516'('#49888#52397')'#49324#50976
                TabOrder = 0
              end
              object memReason: TMemo
                Left = 191
                Top = 6
                Width = 623
                Height = 31
                Align = alClient
                BorderStyle = bsNone
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                Lines.Strings = (
                  'memRemark')
                ScrollBars = ssVertical
                TabOrder = 1
              end
            end
          end
          object Panel15: TPanel
            Left = 5
            Top = 5
            Width = 130
            Height = 360
            Align = alLeft
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            object lb_JunkNo: TListBox
              Left = 6
              Top = 41
              Width = 118
              Height = 313
              Align = alClient
              BorderStyle = bsNone
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              TabOrder = 0
              OnClick = lb_JunkNoClick
            end
            object Panel16: TPanel
              Left = 6
              Top = 6
              Width = 118
              Height = 35
              Align = alTop
              BorderWidth = 4
              Caption = #46321#47197#48264#54840
              TabOrder = 1
            end
          end
          object Panel3: TPanel
            Left = 5
            Top = 365
            Width = 962
            Height = 47
            Align = alBottom
            BorderWidth = 6
            TabOrder = 2
            object DBNavigator2: TDBNavigator
              Left = 7
              Top = 7
              Width = 266
              Height = 33
              DataSource = DS1
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
              Align = alLeft
              TabOrder = 0
            end
            object BitBtnNew1: TBitBtn
              Left = 613
              Top = 9
              Width = 90
              Height = 30
              Caption = #49888#44508
              TabOrder = 1
              OnClick = BitBtnNew1Click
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
            object BitBtnSav1: TBitBtn
              Left = 704
              Top = 9
              Width = 90
              Height = 30
              Caption = #51200#51109
              TabOrder = 2
              OnClick = BitBtnSav1Click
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
            object BitBtn1: TBitBtn
              Left = 795
              Top = 9
              Width = 119
              Height = 30
              Caption = #52376#48516#50836#52397#52712#49548
              TabOrder = 3
              OnClick = BitBtn1Click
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
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = #44288#47532#48512#49436' '#52376#48516#49849#51064#44148
        ImageIndex = 1
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 972
          Height = 417
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 0
          object Panel7: TPanel
            Left = 5
            Top = 5
            Width = 130
            Height = 407
            Align = alLeft
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 0
            object lb_CompleteJunkNo: TListBox
              Left = 6
              Top = 41
              Width = 118
              Height = 360
              Align = alClient
              BorderStyle = bsNone
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              TabOrder = 0
              OnClick = lb_CompleteJunkNoClick
            end
            object Panel11: TPanel
              Left = 6
              Top = 6
              Width = 118
              Height = 35
              Align = alTop
              BorderWidth = 4
              Caption = #49849#51064#50756#47308' '#46321#47197#48264#54840
              TabOrder = 1
            end
          end
          object Panel8: TPanel
            Left = 135
            Top = 5
            Width = 832
            Height = 407
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            object DBGrid2: TDBGrid
              Left = 6
              Top = 6
              Width = 820
              Height = 352
              Align = alClient
              BorderStyle = bsNone
              DataSource = DataSource1
              FixedColor = 11184727
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              PopupMenu = PopupMenu1
              ReadOnly = True
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnColExit = DBGrid1ColExit
              OnEditButtonClick = DBGrid1EditButtonClick
              OnKeyDown = DBGrid1KeyDown
              OnKeyPress = EnterKeyPress
              Columns = <
                item
                  Alignment = taCenter
                  ButtonStyle = cbsEllipsis
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'MGTNO'
                  Title.Alignment = taCenter
                  Title.Caption = #44288#47532#48264#54840
                  Width = 81
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'MODEL_NM'
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Width = 201
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'SZ'
                  Title.Alignment = taCenter
                  Title.Caption = #44508#44201
                  Width = 120
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'ACQ_DTE'
                  Title.Alignment = taCenter
                  Title.Caption = #52712#46301#51068#51088
                  Width = 88
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'ACQ_PRC'
                  Title.Alignment = taCenter
                  Title.Caption = #52712#46301#44552#50529
                  Width = 115
                  Visible = True
                end
                item
                  Color = 15263976
                  Expanded = False
                  FieldName = 'REMAIN'
                  Title.Alignment = taCenter
                  Title.Caption = #51092#51316#44032#50529
                  Width = 108
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'ASSET_SENTA_DEPT'
                  Title.Alignment = taCenter
                  Title.Caption = #44288#47532#48512#49436#53076#46300
                  Width = 91
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'DEPT_NM'
                  Title.Alignment = taCenter
                  Title.Caption = #44288#47532#48512#49436#47749
                  Width = 93
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = 15263976
                  Expanded = False
                  FieldName = 'JUNK_NO'
                  Title.Alignment = taCenter
                  Title.Caption = #46321#47197#48264#54840
                  Width = 132
                  Visible = True
                end>
            end
            object Panel9: TPanel
              Left = 6
              Top = 358
              Width = 820
              Height = 43
              Align = alBottom
              BevelInner = bvLowered
              BorderWidth = 4
              TabOrder = 1
              object Panel10: TPanel
                Left = 6
                Top = 6
                Width = 185
                Height = 31
                Align = alLeft
                Caption = #52376#48516'('#49888#52397')'#49324#50976
                TabOrder = 0
              end
              object DBMemo1: TDBMemo
                Left = 191
                Top = 6
                Width = 623
                Height = 31
                Align = alClient
                BorderStyle = bsNone
                DataField = 'REASON'
                DataSource = DataSource1
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                ReadOnly = True
                ScrollBars = ssVertical
                TabOrder = 1
              end
            end
          end
        end
      end
    end
  end
  object Memo1: TMemo
    Left = 564
    Top = 207
    Width = 132
    Height = 69
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 2
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 84
    Top = 125
  end
  object DS9: TDataSource
    DataSet = CDSet9
    Left = 84
    Top = 197
  end
  object DS_D: TDataSource
    DataSet = CDSET_D
    OnDataChange = DS_DDataChange
    Left = 84
    Top = 229
  end
  object DS2: TDataSource
    DataSet = CDSET2
    Left = 84
    Top = 162
  end
  object PopupMenu1: TPopupMenu
    Left = 84
    Top = 310
    object N1: TMenuItem
      Caption = #44536#47532#46300#47196' '#51088#47308#51204#49569
      OnClick = N1Click
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeDelete = CDSet1BeforeDelete
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    Prepared = True
    SQL.Strings = (
      'SELECT'
      '       A.MGTNO                                MGTNO,'
      '        1                                     SEQNO,'
      '       MAX(B.ACCT_CD)                        ACCT_CD,'
      
        '       MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE  '#39#39' END) MOD' +
        'EL_NM,'
      
        '       MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE  '#39#39' END)    ' +
        '   SZ,'
      
        '       MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE  '#39#39' END)    ' +
        '  UNT,'
      '       '#39'1'#39'                                    QTY,'
      
        '       MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE ELSE  '#39#39'END) ACQ_D' +
        'TE,'
      '       SUM(A.ACQ_PRC)                        ACQ_PRC,'
      '       MAX(B.ASSET_OPER_DEPT)                ASSET_OPER_DEPT,'
      '       MAX(B.ASSET_SENTA_DEPT)               ASSET_SENTA_DEPT,'
      '       MAX(D.DEPT_NM)                        DEPT_NM,'
      
        '       MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN1 ELSE  '#39#39' END) DEA' +
        'L_YN1,'
      
        '       MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN2 ELSE  '#39#39' END) DEA' +
        'L_YN2,'
      '       SUM(A.DEAL_MONY)                      DEAL_MONY,'
      '       SUM(C.PRE_DPRC_SUM)                   PRE_DPRC_SUM,'
      '       SUM(C.DPRC01)                         DPRC01,'
      '       SUM(C.DPRC02)                         DPRC02,'
      '       SUM(C.DPRC03)                         DPRC03,'
      '       SUM(C.DPRC04)                         DPRC04,'
      '       SUM(C.DPRC05)                         DPRC05,'
      '       SUM(C.DPRC06)                         DPRC06,'
      '       SUM(C.DPRC07)                         DPRC07,'
      '       SUM(C.DPRC08)                         DPRC08,'
      '       SUM(C.DPRC09)                         DPRC09,'
      '       SUM(C.DPRC10)                         DPRC10,'
      '       SUM(C.DPRC11)                         DPRC11,'
      '       SUM(C.DPRC12)                         DPRC12,'
      '       0                                     REMAIN,'
      '       0                                     SSUM,'
      '       0                                     BENEFIT,'
      '       MAX(E.JUNK_NO) AS JUNK_NO'
      '  FROM'
      '       GCFXASDT A,'
      '       GCFXASTT B,'
      '       GCFADYDT C,'
      '       CCDEPART D,'
      '       (SELECT  P.MGTNO AS MGTNO, P.JUNK_NO AS JUNK_NO'
      '        FROM GCFXASDT P, GCFXASTT Q'
      '        WHERE P.MGTNO = Q.MGTNO'
      '          AND Q.ASSET_OPER_DEPT = '#39'13DA'#39
      '          AND P.JUNK_NO = '#39#39
      '        GROUP BY P.MGTNO, P.JUNK_NO'
      '       ) E'
      ' WHERE A.MGTNO          = B.MGTNO'
      '   AND A.MGTNO          *= C.MGTNO'
      '   AND A.SEQNO          *= C.SEQNO'
      '   AND A.MGTNO          = E.MGTNO'
      '   AND B.ASSET_SENTA_DEPT *= D.DEPT_CD'
      '   AND C.FIS_YR         = '#39'2004'#39
      '   AND A.DEAL_YN1       = '#39'Y'#39
      '   AND A.DEAL_YN2       = '#39'N'#39
      ' GROUP BY A.MGTNO')
    Left = 39
    Top = 125
    object CDSet1MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSet1SZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSet1UNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet1QTY: TStringField
      FieldName = 'QTY'
      Size = 1
    end
    object CDSet1ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;'
      Size = 10
    end
    object CDSet1ACQ_PRC: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSet1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet1DEAL_YN1: TStringField
      FieldName = 'DEAL_YN1'
      Size = 1
    end
    object CDSet1DEAL_YN2: TStringField
      FieldName = 'DEAL_YN2'
      Size = 1
    end
    object CDSet1DEAL_MONY: TBCDField
      FieldName = 'DEAL_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet1PRE_DPRC_SUM: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC01: TBCDField
      FieldName = 'DPRC01'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC02: TBCDField
      FieldName = 'DPRC02'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC03: TBCDField
      FieldName = 'DPRC03'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC04: TBCDField
      FieldName = 'DPRC04'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC05: TBCDField
      FieldName = 'DPRC05'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC06: TBCDField
      FieldName = 'DPRC06'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC07: TBCDField
      FieldName = 'DPRC07'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC08: TBCDField
      FieldName = 'DPRC08'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC09: TBCDField
      FieldName = 'DPRC09'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC10: TBCDField
      FieldName = 'DPRC10'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC11: TBCDField
      FieldName = 'DPRC11'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1DPRC12: TBCDField
      FieldName = 'DPRC12'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1REMAIN: TIntegerField
      FieldName = 'REMAIN'
      DisplayFormat = '#,##0'
    end
    object CDSet1SSUM: TIntegerField
      FieldName = 'SSUM'
    end
    object CDSet1ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1BENEFIT: TIntegerField
      FieldName = 'BENEFIT'
    end
    object CDSet1ASSET_SENTA_DEPT: TStringField
      FieldName = 'ASSET_SENTA_DEPT'
      Size = 6
    end
    object CDSet1JUNK_NO: TStringField
      FieldName = 'JUNK_NO'
      Size = 17
    end
  end
  object CDSET_D: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 39
    Top = 229
    object CDSET_DASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
    end
    object CDSET_DDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 60
    end
  end
  object CDSET2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    BeforeDelete = CDSET2BeforeDelete
    OnCalcFields = CDSET2CalcFields
    Parameters = <>
    Left = 39
    Top = 162
    object CDSET2MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET2SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSET2ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSET2MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
    end
    object CDSET2SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSET2ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####-##-##;0;_'
    end
    object CDSET2ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET2ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET2DEAL_YN1: TStringField
      FieldName = 'DEAL_YN1'
    end
    object CDSET2DEAL_YN2: TStringField
      FieldName = 'DEAL_YN2'
    end
    object CDSET2PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC01: TFloatField
      FieldName = 'DPRC01'
    end
    object CDSET2DPRC02: TFloatField
      FieldName = 'DPRC02'
    end
    object CDSET2DPRC03: TFloatField
      FieldName = 'DPRC03'
    end
    object CDSET2DPRC04: TFloatField
      FieldName = 'DPRC04'
    end
    object CDSET2DPRC05: TFloatField
      FieldName = 'DPRC05'
    end
    object CDSET2DPRC06: TFloatField
      FieldName = 'DPRC06'
    end
    object CDSET2DPRC07: TFloatField
      FieldName = 'DPRC07'
    end
    object CDSET2DPRC08: TFloatField
      FieldName = 'DPRC08'
    end
    object CDSET2DPRC09: TFloatField
      FieldName = 'DPRC09'
    end
    object CDSET2DPRC10: TFloatField
      FieldName = 'DPRC10'
    end
    object CDSET2DPRC11: TFloatField
      FieldName = 'DPRC11'
    end
    object CDSET2DPRC12: TFloatField
      FieldName = 'DPRC12'
    end
    object CDSET2ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object CDSet9: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet9CalcFields
    Parameters = <>
    Left = 39
    Top = 197
    object CDSet9MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSet9SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet9MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSet9SZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSet9ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet9ACQ_PRC: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet9ASSET_SENTA_DEPT: TStringField
      FieldName = 'ASSET_SENTA_DEPT'
      Size = 6
    end
    object CDSet9ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSet9DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet9ENDUYR: TIntegerField
      FieldName = 'ENDUYR'
    end
    object CDSet9DEAL_YN1: TStringField
      FieldName = 'DEAL_YN1'
      Size = 1
    end
    object CDSet9DEAL_YN2: TStringField
      FieldName = 'DEAL_YN2'
      Size = 1
    end
    object CDSet9DEAL_DTE: TStringField
      FieldName = 'DEAL_DTE'
      Size = 10
    end
    object CDSet9PRE_DPRC_SUM: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC01: TBCDField
      FieldName = 'DPRC01'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC02: TBCDField
      FieldName = 'DPRC02'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC03: TBCDField
      FieldName = 'DPRC03'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC04: TBCDField
      FieldName = 'DPRC04'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC05: TBCDField
      FieldName = 'DPRC05'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC06: TBCDField
      FieldName = 'DPRC06'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC07: TBCDField
      FieldName = 'DPRC07'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC08: TBCDField
      FieldName = 'DPRC08'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC09: TBCDField
      FieldName = 'DPRC09'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC10: TBCDField
      FieldName = 'DPRC10'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC11: TBCDField
      FieldName = 'DPRC11'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9DPRC12: TBCDField
      FieldName = 'DPRC12'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet9ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    Prepared = True
    SQL.Strings = (
      ' SELECT'
      '        A.MGTNO                                MGTNO,'
      '        1                                     SEQNO,'
      '        MAX(B.ACCT_CD)                        ACCT_CD,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '#39' '#39' END) MO' +
        'DEL_NM,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '#39' '#39' END)   ' +
        '    SZ,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '#39' '#39' END)   ' +
        '   UNT,'
      '        '#39'1'#39'                                   QTY,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE ELSE '#39' '#39'END) ACQ_' +
        'DTE,'
      '        SUM(A.ACQ_PRC)                        ACQ_PRC,'
      '        MAX(B.ASSET_OPER_DEPT)                ASSET_OPER_DEPT,'
      '        MAX(B.ASSET_SENTA_DEPT)               ASSET_SENTA_DEPT,'
      '        MAX(D.DEPT_NM)                        DEPT_NM,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN1 ELSE '#39' '#39' END) DE' +
        'AL_YN1,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN2 ELSE '#39' '#39' END) DE' +
        'AL_YN2,'
      '        SUM(A.DEAL_MONY)                      DEAL_MONY,'
      '        SUM(C.PRE_DPRC_SUM)                   PRE_DPRC_SUM,'
      '        SUM(C.DPRC01)                         DPRC01,'
      '        SUM(C.DPRC02)                         DPRC02,'
      '        SUM(C.DPRC03)                         DPRC03,'
      '        SUM(C.DPRC04)                         DPRC04,'
      '        SUM(C.DPRC05)                         DPRC05,'
      '        SUM(C.DPRC06)                         DPRC06,'
      '        SUM(C.DPRC07)                         DPRC07,'
      '        SUM(C.DPRC08)                         DPRC08,'
      '        SUM(C.DPRC09)                         DPRC09,'
      '        SUM(C.DPRC10)                         DPRC10,'
      '        SUM(C.DPRC11)                         DPRC11,'
      '        SUM(C.DPRC12)                         DPRC12,'
      '        0                                     REMAIN,'
      '        0                                     SSUM,'
      '        0                                     BENEFIT,'
      '        MAX(E.JUNK_NO) AS JUNK_NO,'
      '        MAX(R.REASON) AS REASON'
      
        '   FROM GCFXASDT A, GCJUNKRT R, GCFXASTT B,  GCFADYDT C, CCDEPAR' +
        'T D,'
      '        (SELECT P.MGTNO AS MGTNO, P.JUNK_NO AS JUNK_NO'
      '           FROM GCFXASDT P, GCFXASTT Q'
      '          WHERE P.MGTNO = Q.MGTNO'
      '            AND Q.ASSET_OPER_DEPT = '#39'22BB'#39
      '            AND P.JUNK_NO = '#39'Z-22BB-2005-2'#39
      '       GROUP BY P.MGTNO) E'
      '  WHERE A.MGTNO          = B.MGTNO'
      '    AND A.MGTNO          *= C.MGTNO'
      '    AND A.SEQNO          *= C.SEQNO'
      '    AND A.MGTNO          = E.MGTNO'
      '    AND A.JUNK_NO        *= R.JUNK_NO'
      '    AND B.ASSET_SENTA_DEPT *= D.DEPT_CD'
      '    AND C.FIS_YR         = '#39'2005'#39
      '    AND A.DEAL_YN1       = '#39'Y'#39
      '    AND A.DEAL_YN2       = '#39'N'#39
      '  GROUP BY A.MGTNO')
    Left = 39
    Top = 268
    object StringField1: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object IntegerField1: TIntegerField
      FieldName = 'SEQNO'
    end
    object StringField2: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField3: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object StringField4: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object StringField5: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object StringField6: TStringField
      FieldName = 'QTY'
      Size = 1
    end
    object StringField7: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;'
      Size = 10
    end
    object BCDField1: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object StringField8: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object StringField9: TStringField
      FieldName = 'DEPT_NM'
    end
    object StringField10: TStringField
      FieldName = 'DEAL_YN1'
      Size = 1
    end
    object StringField11: TStringField
      FieldName = 'DEAL_YN2'
      Size = 1
    end
    object BCDField2: TBCDField
      FieldName = 'DEAL_MONY'
      Precision = 32
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField4: TBCDField
      FieldName = 'DPRC01'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField5: TBCDField
      FieldName = 'DPRC02'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField6: TBCDField
      FieldName = 'DPRC03'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField7: TBCDField
      FieldName = 'DPRC04'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField8: TBCDField
      FieldName = 'DPRC05'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField9: TBCDField
      FieldName = 'DPRC06'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField10: TBCDField
      FieldName = 'DPRC07'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField11: TBCDField
      FieldName = 'DPRC08'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField12: TBCDField
      FieldName = 'DPRC09'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField13: TBCDField
      FieldName = 'DPRC10'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField14: TBCDField
      FieldName = 'DPRC11'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField15: TBCDField
      FieldName = 'DPRC12'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object IntegerField2: TIntegerField
      FieldName = 'REMAIN'
      DisplayFormat = '#,##0'
    end
    object IntegerField3: TIntegerField
      FieldName = 'SSUM'
    end
    object FloatField1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object IntegerField4: TIntegerField
      FieldName = 'BENEFIT'
    end
    object StringField12: TStringField
      FieldName = 'ASSET_SENTA_DEPT'
      Size = 6
    end
    object StringField13: TStringField
      FieldName = 'JUNK_NO'
      Size = 17
    end
    object ADOQuery1REASON: TStringField
      FieldName = 'REASON'
      Size = 255
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 84
    Top = 268
  end
  object CDSetJunkNo: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'YEAR'
        DataType = ftString
        Size = 4
        Value = '    '
      end>
    SQL.Strings = (
      '     SELECT B.JUNK_NO AS JUNK_NO                          '
      '       FROM GCFXASTT A, GCFXASDT B                        '
      '     WHERE A.ASSET_OPER_DEPT = :I_DEPT_CD   '
      '          AND B.JUNK_NO LIKE :YEAR                      '
      '          AND A.MGTNO = B.MGTNO                             '
      '          AND B.DEAL_YN1 = '#39'Y'#39'                            '
      '          AND B.DEAL_YN3 = '#39'Y'#39'                            '
      'GROUP BY B.JUNK_NO                                     '
      'ORDER BY B.JUNK_NO                                     ')
    Left = 39
    Top = 310
    object CDSetJunkNoJUNK_NO: TStringField
      FieldName = 'JUNK_NO'
      Size = 17
    end
  end
end
