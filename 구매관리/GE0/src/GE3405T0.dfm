object GE3405S0: TGE3405S0
  Left = 236
  Top = 186
  Width = 970
  Height = 563
  Caption = 'GE3405S0 '#51333#51204' '#44032#44201#51088#47308' '#51312#54924
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  PrintScale = poPrintToFit
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 962
    Height = 472
    ActivePage = TabSheet5
    Align = alClient
    TabOrder = 0
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = #44228#50557#51068#51088' '#48324
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Splitter3: TSplitter
        Left = 126
        Top = 65
        Height = 379
      end
      object gbx1: TGroupBox
        Left = 0
        Top = 0
        Width = 954
        Height = 65
        Align = alTop
        TabOrder = 0
        object Label2: TLabel
          Left = 494
          Top = 28
          Width = 7
          Height = 13
          Caption = '~'
        end
        object Label3: TLabel
          Left = 150
          Top = 28
          Width = 219
          Height = 13
          Caption = #51312#54924' '#54624' '#44228#50557#44592#44036#51012' '#49440#53469#54616#49464#50836
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DTP1_1: TDateTimePicker
          Left = 379
          Top = 24
          Width = 103
          Height = 21
          Date = 36266.854533796290000000
          Time = 36266.854533796290000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
        end
        object DTP1_2: TDateTimePicker
          Left = 512
          Top = 24
          Width = 103
          Height = 21
          Date = 36266.854571990740000000
          Time = 36266.854571990740000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
        end
        object bbtFind1: TBitBtn
          Left = 786
          Top = 7
          Width = 157
          Height = 56
          Caption = #44228#50557#44592#44036' '#51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = bbtFind1Click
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
      object dbgd1_1: TDBGrid
        Left = 0
        Top = 65
        Width = 126
        Height = 379
        Align = alLeft
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd1_1TitleClick
        Columns = <
          item
            Alignment = taCenter
            Color = clTeal
            Expanded = False
            FieldName = 'A_CONT_DTE'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557' '#51068#51088
            Width = 95
            Visible = True
          end>
      end
      object dbgd1_2: TDBGrid
        Left = 129
        Top = 65
        Width = 825
        Height = 379
        Align = alClient
        DataSource = DS11
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 2
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd1_2TitleClick
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_ASSET_CLS'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51088
            Width = 19
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MTR_CD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MTR_SUBCD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = 'SUB'
            Width = 32
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932' '#54408' '#47749
            Width = 101
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_SZ'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44508' '#44201
            Width = 74
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_UNT'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_PRC'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#45800#44032
            Width = 83
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'C_VENDOR_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376' '#47749
            Width = 85
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'D_MAKER_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51228#51312#54924#49324' '#47749
            Width = 87
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_SDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49884#51089#51068#51088
            Width = 78
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_EDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51333#47308#51068#51088
            Width = 81
            Visible = True
          end>
      end
    end
    object TabSheet2: TTabSheet
      Caption = #47932#54408#53076#46300' '#48324
      object Splitter2: TSplitter
        Left = 392
        Top = 65
        Height = 379
      end
      object gbx2: TGroupBox
        Left = 0
        Top = 0
        Width = 954
        Height = 65
        Align = alTop
        TabOrder = 0
        object Label5: TLabel
          Left = 37
          Top = 15
          Width = 310
          Height = 13
          Caption = #51312#54924' '#54624' '#44288#47532#48512#49436' '#48324' '#47932#54408#53076#46300#47484' '#49440#53469#54616#49464#50836
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label12: TLabel
          Left = 401
          Top = 16
          Width = 56
          Height = 13
          Caption = #44288#47532#48512#49436
        end
        object Label13: TLabel
          Left = 401
          Top = 40
          Width = 56
          Height = 13
          Caption = #47932#54408#53076#46300
        end
        object Label20: TLabel
          Left = 547
          Top = 40
          Width = 7
          Height = 13
          Caption = '~'
        end
        object bbtFind2: TBitBtn
          Left = 786
          Top = 7
          Width = 157
          Height = 56
          Caption = #47932#54408#53076#46300' '#51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = bbtFind2Click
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
        object EDStart: TEdit
          Left = 460
          Top = 37
          Width = 84
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 7
          TabOrder = 1
        end
        object EDEnd: TEdit
          Left = 558
          Top = 37
          Width = 83
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 7
          TabOrder = 2
        end
        object CBDept: TComboBox
          Left = 544
          Top = 14
          Width = 157
          Height = 21
          Hint = 'CBDept_cd'
          Style = csDropDownList
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 0
          MaxLength = 5
          TabOrder = 3
          OnClick = CBDeptClick
        end
        object CBDept_cd: TComboBox
          Left = 460
          Top = 14
          Width = 83
          Height = 21
          Hint = 'CBDept'
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 0
          MaxLength = 5
          TabOrder = 4
          OnClick = CBDept_cdClick
        end
      end
      object dbgd2_1: TDBGrid
        Left = 0
        Top = 65
        Width = 392
        Height = 379
        Align = alLeft
        DataSource = DS2
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd2_1TitleClick
        Columns = <
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_ASSET_CLS'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #51088
            Width = 19
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_MTR_CD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 62
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_MTR_SUBCD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = 'SUB'
            Width = 25
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #47932' '#54408' '#47749
            Width = 136
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'B_SZ'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #44508' '#44201
            Width = 80
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'B_UNT'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Width = 34
            Visible = True
          end>
      end
      object dbgd2_2: TDBGrid
        Left = 395
        Top = 65
        Width = 559
        Height = 379
        Align = alClient
        DataSource = DS12
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 2
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd2_2TitleClick
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_DTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#51068#51088
            Width = 86
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_PRC'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#45800#44032
            Width = 83
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'C_VENDOR_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376' '#47749
            Width = 85
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'D_MAKER_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51228#51312#54924#49324' '#47749
            Width = 87
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_SDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49884#51089#51068#51088
            Width = 81
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_EDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51333#47308#51068#51088
            Width = 84
            Visible = True
          end>
      end
    end
    object TabSheet3: TTabSheet
      Caption = #44228#50557#51068#51088' + '#47932#54408#53076#46300' '#48324
      object gbx3: TGroupBox
        Left = 0
        Top = 0
        Width = 954
        Height = 65
        Align = alTop
        TabOrder = 0
        object Label7: TLabel
          Left = 15
          Top = 19
          Width = 136
          Height = 13
          Caption = #51312#54924' '#54624' '#44228#50557#44592#44036#44284
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label14: TLabel
          Left = 15
          Top = 42
          Width = 249
          Height = 13
          Caption = #44288#47532#48512#49436' '#48324' '#47932#54408#53076#46300#47484' '#49440#53469#54616#49464#50836
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label15: TLabel
          Left = 458
          Top = 18
          Width = 56
          Height = 13
          Caption = #44288#47532#48512#49436
        end
        object Label16: TLabel
          Left = 458
          Top = 41
          Width = 56
          Height = 13
          Caption = #47932#54408#53076#46300
        end
        object Label18: TLabel
          Left = 273
          Top = 18
          Width = 56
          Height = 13
          Caption = #44228#50557#44592#44036
        end
        object Label6: TLabel
          Left = 321
          Top = 41
          Width = 7
          Height = 13
          Caption = '~'
        end
        object Label24: TLabel
          Left = 603
          Top = 41
          Width = 7
          Height = 13
          Caption = '~'
        end
        object DTP3_1: TDateTimePicker
          Left = 332
          Top = 13
          Width = 103
          Height = 21
          Date = 36266.854533796290000000
          Time = 36266.854533796290000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
        end
        object DTP3_2: TDateTimePicker
          Left = 332
          Top = 37
          Width = 103
          Height = 21
          Date = 36266.854571990740000000
          Time = 36266.854571990740000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
        end
        object bbtFind3: TBitBtn
          Left = 786
          Top = 7
          Width = 157
          Height = 56
          Caption = #51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = bbtFind3Click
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
        object CBDept1: TComboBox
          Left = 600
          Top = 13
          Width = 155
          Height = 21
          Hint = 'CBDept1_cd'
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 0
          MaxLength = 5
          TabOrder = 3
          OnClick = CBDept1Click
        end
        object EDStart1: TEdit
          Left = 516
          Top = 37
          Width = 83
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 7
          TabOrder = 4
        end
        object EDEnd1: TEdit
          Left = 615
          Top = 37
          Width = 83
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 7
          TabOrder = 5
        end
        object CBDept1_cd: TComboBox
          Left = 516
          Top = 13
          Width = 83
          Height = 21
          Hint = 'CBDept1'
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 0
          MaxLength = 5
          TabOrder = 6
          OnClick = CBDept1_cdClick
        end
      end
      object dbgd3_1: TDBGrid
        Left = 0
        Top = 65
        Width = 954
        Height = 379
        Align = alClient
        DataSource = DS3
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd3_1TitleClick
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_ASSET_CLS'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51088
            Width = 20
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MTR_CD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 63
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MTR_SUBCD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = 'SUB'
            Width = 31
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932' '#54408' '#47749
            Width = 150
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_SZ'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44508' '#44201
            Width = 106
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_UNT'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Width = 36
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_DTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557' '#51068#51088
            Width = 76
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_PRC'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#45800#44032
            Width = 76
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'C_VENDOR_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376' '#47749
            Width = 90
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'D_MAKER_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51228#51312#54924#49324' '#47749
            Width = 102
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_SDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49884#51089#51068#51088
            Width = 77
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_EDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51333#47308#51068#51088
            Width = 72
            Visible = True
          end>
      end
    end
    object TabSheet4: TTabSheet
      Caption = #47932#54408#53076#46300
      ImageIndex = 3
      object dbgd4: TDBGrid
        Left = 0
        Top = 71
        Width = 954
        Height = 373
        Align = alClient
        DataSource = DS4
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd4TitleClick
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_DTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557' '#51068#51088
            Width = 104
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_SDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#51068#51088
            Width = 120
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_EDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #45225#44592#51068#51088
            Width = 114
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_PRC'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#45800#44032
            Width = 125
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MGT_CLS'
            Title.Alignment = taCenter
            Title.Caption = #44288#47532#44400
            Width = 66
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'C_VENDOR_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376' '#47749
            Width = 194
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'D_MAKER_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51228#51312#54924#49324' '#47749
            Width = 156
            Visible = True
          end>
      end
      object gbx4: TGroupBox
        Left = 0
        Top = 0
        Width = 954
        Height = 71
        Align = alTop
        TabOrder = 1
        object Label9: TLabel
          Left = 15
          Top = 19
          Width = 136
          Height = 13
          Caption = #51312#54924' '#54624' '#47932#54408#53076#46300#47484
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 15
          Top = 42
          Width = 243
          Height = 13
          Caption = #51077#47141' '#54980' '#51312#54924' '#48260#53948#51012' '#53364#47533#54616#49464#50836'!!'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label19: TLabel
          Left = 281
          Top = 18
          Width = 56
          Height = 13
          Caption = #47932#54408#53076#46300
        end
        object bbtFind4: TBitBtn
          Left = 786
          Top = 10
          Width = 157
          Height = 56
          Caption = #51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          OnClick = bbtFind4Click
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
        object edAsset: TEdit
          Left = 339
          Top = 14
          Width = 18
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 1
          TabOrder = 0
          Text = '1'
        end
        object edMtr: TEdit
          Left = 366
          Top = 14
          Width = 72
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 7
          TabOrder = 1
        end
        object edMtrS: TEdit
          Left = 442
          Top = 14
          Width = 24
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 2
          TabOrder = 2
          Text = '01'
        end
        object DBEd1: TDBEdit
          Left = 470
          Top = 14
          Width = 259
          Height = 21
          Color = clSilver
          DataField = 'B_MTR_NM_KOR'
          DataSource = DS4
          ImeName = #54620#44397#50612'('#54620#44544')'
          ReadOnly = True
          TabOrder = 4
        end
        object DBEd2: TDBEdit
          Left = 470
          Top = 43
          Width = 184
          Height = 21
          Color = clSilver
          DataField = 'B_SZ'
          DataSource = DS4
          ImeName = #54620#44397#50612'('#54620#44544')'
          ReadOnly = True
          TabOrder = 5
        end
        object DBEd3: TDBEdit
          Left = 670
          Top = 42
          Width = 59
          Height = 21
          Color = clSilver
          DataField = 'B_UNT'
          DataSource = DS4
          ImeName = #54620#44397#50612'('#54620#44544')'
          ReadOnly = True
          TabOrder = 6
        end
        object rg4: TRadioGroup
          Left = 340
          Top = 35
          Width = 127
          Height = 32
          Color = clBtnFace
          Columns = 2
          Enabled = False
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ItemIndex = 0
          Items.Strings = (
            #51068#48152
            #45800#44032)
          ParentColor = False
          ParentFont = False
          TabOrder = 7
        end
      end
    end
    object TabSheet5: TTabSheet
      Caption = #47932' '#54408' '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImageIndex = 4
      ParentFont = False
      object Splitter1: TSplitter
        Left = 310
        Top = 109
        Height = 335
      end
      object dbgd51: TDBGrid
        Left = 313
        Top = 109
        Width = 641
        Height = 335
        Align = alClient
        DataSource = DS4
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd51TitleClick
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_DTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557' '#51068#51088
            Visible = False
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_SDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#51068#51088
            Width = 73
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_EDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #45225#44592#51068#51088
            Width = 73
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_PRC'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#45800#44032
            Width = 97
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MGT_CLS'
            Title.Alignment = taCenter
            Title.Caption = #44288#47532#44400
            Width = 44
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'C_VENDOR_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376' '
            Width = 117
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'D_MAKER_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51228#51312#54924#49324
            Width = 92
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'F_APRCNUM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#48264#54840
            Width = 120
            Visible = True
          end>
      end
      object dbgd5: TDBGrid
        Left = 0
        Top = 109
        Width = 310
        Height = 335
        Align = alLeft
        DataSource = DS5_1
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 2
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Alignment = taCenter
            Color = clTeal
            Expanded = False
            FieldName = 'A_ASSET_CLS'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #51088#49328
            Width = 28
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_MTR_CD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 71
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_MTR_SUBCD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = 'SUB'
            Width = 24
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 176
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_CASE_UNT'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #44508#44201
            Width = 109
            Visible = True
          end>
      end
      object gbx5: TGroupBox
        Left = 0
        Top = 71
        Width = 954
        Height = 38
        Align = alTop
        TabOrder = 3
        object Label21: TLabel
          Left = 59
          Top = 14
          Width = 56
          Height = 13
          AutoSize = False
          Caption = #47932#54408#53076#46300
        end
        object Label22: TLabel
          Left = 458
          Top = 14
          Width = 28
          Height = 13
          Caption = #44508#44201
        end
        object Label23: TLabel
          Left = 679
          Top = 14
          Width = 28
          Height = 13
          Caption = #45800#50948
        end
        object Label8: TLabel
          Left = 239
          Top = 15
          Width = 56
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #47932#54408#47749
        end
        object Label11: TLabel
          Left = 782
          Top = 14
          Width = 56
          Height = 13
          AutoSize = False
          Caption = #44228#50557#44396#48516
        end
        object DBEdit1: TDBEdit
          Left = 117
          Top = 11
          Width = 116
          Height = 19
          TabStop = False
          Color = clInfoBk
          Ctl3D = False
          DataField = 'MTR_NO'
          DataSource = DS4
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentCtl3D = False
          ReadOnly = True
          TabOrder = 0
        end
        object DBEdit2: TDBEdit
          Left = 488
          Top = 11
          Width = 170
          Height = 19
          TabStop = False
          Color = clInfoBk
          Ctl3D = False
          DataField = 'B_SZ'
          DataSource = DS4
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentCtl3D = False
          ReadOnly = True
          TabOrder = 1
        end
        object DBEdit3: TDBEdit
          Left = 709
          Top = 11
          Width = 52
          Height = 19
          TabStop = False
          Color = clInfoBk
          Ctl3D = False
          DataField = 'B_UNT'
          DataSource = DS4
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentCtl3D = False
          ReadOnly = True
          TabOrder = 2
        end
        object DBEdit4: TDBEdit
          Left = 297
          Top = 11
          Width = 140
          Height = 19
          TabStop = False
          Color = clInfoBk
          Ctl3D = False
          DataField = 'B_MTR_NM_KOR'
          DataSource = DS4
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentCtl3D = False
          ReadOnly = True
          TabOrder = 3
        end
        object edtBuyReqCls: TEdit
          Left = 840
          Top = 11
          Width = 52
          Height = 19
          Color = clInfoBk
          Ctl3D = False
          ImeName = 'Microsoft IME 2003'
          ParentCtl3D = False
          TabOrder = 4
        end
      end
      object GroupBox1: TGroupBox
        Left = 0
        Top = 0
        Width = 954
        Height = 71
        Align = alTop
        TabOrder = 0
        object Label4: TLabel
          Left = 21
          Top = 15
          Width = 478
          Height = 13
          AutoSize = False
          Caption = #51312#54924' '#54624' '#47932#54408#53076#46300' '#54841#51008' '#47932#54408#47749#51012' '#51077#47141' '#54980' '#51312#54924' '#48260#53948#51012' '#53364#47533#54616#49464#50836'!!'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblSearchNM: TLabel
          Left = 405
          Top = 43
          Width = 83
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #47932#54408#53076#46300
        end
        object Label17: TLabel
          Left = 80
          Top = 43
          Width = 83
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #51312#54924#44396#48516
        end
        object edMtrNm: TEdit
          Left = 490
          Top = 39
          Width = 214
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 20
          TabOrder = 1
          OnKeyPress = edMtrNmKeyPress
        end
        object BitBtn1: TBitBtn
          Left = 786
          Top = 11
          Width = 157
          Height = 56
          Caption = #51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = BitBtn1Click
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
        object rgSearchType: TRadioGroup
          Left = 166
          Top = 30
          Width = 229
          Height = 32
          Color = clBtnFace
          Columns = 2
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ItemIndex = 0
          Items.Strings = (
            #47932#54408#53076#46300
            #47932' '#54408' '#47749)
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          OnClick = rgSearchTypeClick
        end
      end
    end
    object tsVendoer: TTabSheet
      Caption = #44144#47000#52376#48324
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImageIndex = 5
      ParentFont = False
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 954
        Height = 66
        Align = alTop
        BevelInner = bvRaised
        BevelOuter = bvLowered
        TabOrder = 0
        object Label25: TLabel
          Left = 21
          Top = 10
          Width = 644
          Height = 13
          AutoSize = False
          Caption = #51312#54924' '#54624' '#44144#47000#52376' '#51221#48372#47484' '#51077#47141' '#54980' '#51312#54924' '#48260#53948#51012' '#53364#47533#54616#49464#50836'!!'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label26: TLabel
          Left = 460
          Top = 39
          Width = 94
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #47932#54408#53076#46300
        end
        object Label27: TLabel
          Left = 58
          Top = 39
          Width = 83
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44144#47000#52376#51221#48372
        end
        object bbt_Query: TBitBtn
          Left = 786
          Top = 6
          Width = 157
          Height = 56
          Caption = #51312#54924'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = bbt_QueryClick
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
        object rgKbn: TRadioGroup
          Left = 144
          Top = 26
          Width = 307
          Height = 32
          Columns = 3
          Ctl3D = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ItemIndex = 1
          Items.Strings = (
            #44144#47000#52376#53076#46300
            #44144#47000#52376#47749
            #49324#50629#51088#48264#54840)
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 1
          OnClick = rgKbnClick
        end
        object ed_Go: TEdit
          Left = 556
          Top = 35
          Width = 158
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
        end
      end
      object DBGrid1: TDBGrid
        Left = 0
        Top = 66
        Width = 411
        Height = 378
        Align = alLeft
        DataSource = DSVendor
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'VENDOR_CD'
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376#53076#46300
            Width = 72
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'VENDOR_NM'
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376' '#47749
            Width = 196
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'BIZSNO'
            Title.Alignment = taCenter
            Title.Caption = #49324#50629#51088#46321#47197#48264#54840
            Width = 104
            Visible = True
          end>
      end
      object DBGrid2: TDBGrid
        Left = 411
        Top = 66
        Width = 543
        Height = 378
        Align = alClient
        DataSource = DSvendorMtr
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 2
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd51TitleClick
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_NO'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 70
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749'('#54620#44544')'
            Width = 145
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_SZ'
            Title.Alignment = taCenter
            Title.Caption = #44508#44201
            Width = 101
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_DTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#51068#51088
            Width = 105
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_SDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#44592#44036
            Width = 97
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_CONT_PRC'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#45800#44032
            Width = 91
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_EDTE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #45225#44592#51068#51088
            Width = 68
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'A_MGT_CLS'
            Title.Alignment = taCenter
            Title.Caption = #44288#47532#44400
            Width = 66
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'C_VENDOR_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44144#47000#52376' '
            Width = 185
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clInfoBk
            Expanded = False
            FieldName = 'D_MAKER_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51228#51312#54924#49324
            Width = 62
            Visible = True
          end>
      end
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 472
    Width = 962
    Height = 57
    Align = alBottom
    TabOrder = 1
    object Label1: TLabel
      Left = 56
      Top = 14
      Width = 133
      Height = 13
      Caption = #51333#51204' '#44032#44201#51088#47308' '#51312#54924' '
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object RG1: TRadioGroup
      Left = 201
      Top = 6
      Width = 480
      Height = 38
      Columns = 5
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 4
      Items.Strings = (
        #44228#50557#51068#51088
        #47932#54408#53076#46300
        #51068#51088'+'#53076#46300
        #47932#54408#53076#46300
        #47932#54408#47749)
      ParentFont = False
      TabOrder = 0
      Visible = False
      OnClick = RG1Click
    end
    object bbt_Exit: TBitBtn
      Left = 794
      Top = 9
      Width = 153
      Height = 39
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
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
  object Memo1: TMemo
    Left = 544
    Top = 312
    Width = 257
    Height = 113
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 2
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 261
    Top = 249
  end
  object DS0: TDataSource
    DataSet = CDSet0
    OnDataChange = DS0DataChange
    Left = 260
    Top = 194
  end
  object DS2: TDataSource
    DataSet = CDSet2
    OnDataChange = DS2DataChange
    Left = 261
    Top = 387
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 461
    Top = 261
  end
  object DS11: TDataSource
    DataSet = CDSet11
    Left = 261
    Top = 339
  end
  object DS12: TDataSource
    DataSet = CDSet12
    Left = 461
    Top = 207
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 461
    Top = 313
  end
  object DS5: TDataSource
    DataSet = CDSet5
    OnDataChange = DS5DataChange
    Left = 461
    Top = 360
  end
  object CDSet0: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 108
    Top = 193
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 108
    Top = 249
    object CDSet1A_CONT_DTE: TStringField
      FieldName = 'A_CONT_DTE'
    end
  end
  object CDSet11: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 108
    Top = 329
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 108
    Top = 377
  end
  object CDSet12: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 324
    Top = 206
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 324
    Top = 254
  end
  object CDSet4: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ''
      ''
      'select A.ASSET_CLS||'#39'-'#39'||A.MTR_CD||'#39'-'#39'||A.MTR_SUBCD MTR_NO,   '
      
        '       A.ASSET_CLS'#9'       A_ASSET_CLS,'#9'                         ' +
        '  '
      
        '       A.MTR_CD           A_MTR_CD,                             ' +
        '  '
      
        '       A.MTR_SUBCD        A_MTR_SUBCD,                          ' +
        '  '
      
        '       A.CASE_UNT         A_CASE_UNT,                           ' +
        '  '
      
        '       A.CONV_QTY         A_CONV_QTY,                           ' +
        '  '
      
        '       A.MGT_CLS          A_MGT_CLS,                            ' +
        '  '
      
        '       A.BUY_REQ_CLS      A_BUY_REQ_CLS,                        ' +
        '  '
      
        '       A.CONT_DTE         A_CONT_DTE,                           ' +
        '  '
      
        '       A.VENDOR_CD        A_VENDOR_CD,                          ' +
        '  '
      
        '       A.MAKER_CD         A_MAKER_CD,                           ' +
        '  '
      
        '       A.CONT_PRC         A_CONT_PRC,                           ' +
        '  '
      
        '       A.SDTE             A_SDTE,                               ' +
        '  '
      
        '       A.EDTE             A_EDTE,                               ' +
        '  '
      
        '       B.MGT_DEPT         B_MGT_DEPT,                           ' +
        '  '
      
        '       B.ACCT_CD          B_ACCT_CD,                            ' +
        '  '
      
        '       B.MTR_NM_KOR       B_MTR_NM_KOR,                         ' +
        '  '
      
        '       B.SZ               B_SZ,                                 ' +
        '  '
      
        '       B.UNT              B_UNT,                                ' +
        '  '
      
        '       C.VENDOR_NM'#9'       C_VENDOR_NM,'#9'                         ' +
        '  '
      
        '       D.MAKER_NM'#9'       D_MAKER_NM,                            ' +
        ' '
      
        '       F.APRCNUM          F_APRCNUM '#9'                           ' +
        '  '
      
        'from   GEBFCSTT A,                                              ' +
        '  '
      
        '       GEMTCDIT B,                                              ' +
        '  '
      
        '       GEVNDIFT C,                                              ' +
        '  '
      
        '       GEMANCOT D,                                              ' +
        '   '
      
        '       (                                                        ' +
        '  '
      
        '    select   AA.PRC_CONT_CLS || AA.DEPT_CD || AA.YR || CONVERT(C' +
        'HAR, AA.SEQ) APRCNUM      '
      
        '           , BB.CONT_DTE                                        ' +
        '             CONT_DTE     '
      
        '           , BB.CONT_MONY                                       ' +
        '             CONT_MONY    '
      
        '     from   GEUNCNCT AA                                         ' +
        '                          '
      
        '          , GEUNCNDT BB                                         ' +
        '                          '
      
        '          , GECNSTDT C1                                         ' +
        '                          '
      
        '          , GECNSTCT C2                                         ' +
        '                          '
      
        '          , GEBRDEST DD                                         ' +
        '                          '
      
        '     where  AA.PRC_CONT_CLS = BB.PRC_CONT_CLS                   ' +
        '                          '
      
        '       and  AA.DEPT_CD      = BB.DEPT_CD                        ' +
        '                          '
      
        '       and  AA.YR           = BB.YR                             ' +
        '                          '
      
        '       and  AA.SEQ          = BB.SEQ                            ' +
        '                          '
      
        '       and  C1.CNSLT_CLS    = Substring(AA.CNSLT_NO,1,1)        ' +
        '                          '
      
        '       and  C1.DEPT_CD      = rtrim(Str_replace(Substring(AA.CNS' +
        'LT_NO,2,5),'#39'-'#39', '#39#39'))  '
      
        '       and  C1.YR           = Substring(AA.CNSLT_NO,7,4)        ' +
        '                          '
      
        '       and  C1.SEQ          = CONVERT(INTEGER, Substring(AA.CNSL' +
        'T_NO,11,5))               '
      
        '       and  C1.ASSET_CLS    = BB.ASSET_CLS                      ' +
        '                          '
      
        '       and  C1.MTR_CD       = BB.MTR_CD                         ' +
        '                          '
      
        '       and  C1.MTR_SUBCD    = BB.MTR_SUBCD                      ' +
        '                          '
      
        '       and  C1.LINE_NO      = BB.LINE_NO                        ' +
        '                          '
      
        '       and  DD.BUY_CLS      = Substring(C1.BUY_REQ_NO,1,1)      ' +
        '                          '
      
        '       and  DD.DEPT_CD      = rtrim(Str_replace(Substring(C1.BUY' +
        '_REQ_NO,2,5),'#39'-'#39', '#39#39'))'
      
        '       and  DD.YR           = Substring(C1.BUY_REQ_NO,7,4)      ' +
        '                          '
      
        '       and  DD.SEQ          = CONVERT(INTEGER, Substring(C1.BUY_' +
        'REQ_NO,11,5))             '
      
        '       and  DD.ASSET_CLS    = BB.ASSET_CLS                      ' +
        '                          '
      
        '       and  DD.MTR_CD       = BB.MTR_CD                         ' +
        '                          '
      
        '       and  DD.MTR_SUBCD    = BB.MTR_SUBCD                      ' +
        '                          '
      
        '       and  C2.CNSLT_CLS    = C1.CNSLT_CLS                      ' +
        '                          '
      
        '       and  C2.DEPT_CD      = C1.DEPT_CD                        ' +
        '                          '
      
        '       and  C2.YR           = C1.YR                             ' +
        '                          '
      
        '       and  C2.SEQ          = C1.SEQ                            ' +
        '                          '
      '       and  BB.ASSET_CLS    = '#39'1'#39
      '       and  BB.MTR_CD       = '#39'ABM1'#39
      '       and  BB.MTR_SUBCD    = '#39'01'#39
      
        '       ) F                                                      ' +
        '  '
      
        'where  A.ASSET_CLS  = B.ASSET_CLS                               ' +
        '  '
      
        'and    A.MTR_CD     = B.MTR_CD                                  ' +
        '  '
      
        'and    A.MTR_SUBCD  = B.MTR_SUBCD                               ' +
        '  '
      'and    B.BUY_REQ_YN = '#39'Y'#39'                                       '
      
        'and    A.VENDOR_CD  = C.VENDOR_CD                               ' +
        '  '
      
        'and    A.MAKER_CD  *= D.MAKER_CD                                ' +
        '  '
      'and    A.ASSET_CLS  = '#39'1'#39'                                '
      'and    A.MTR_CD     = '#39'ABM1'#39'                                   '
      'and    A.MTR_SUBCD  = '#39'01'#39'                                '
      
        'and    A.CONT_DTE   *= F.CONT_DTE                               ' +
        '  '
      '                           ')
    Left = 324
    Top = 318
    object CDSet4A_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDSet4A_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDSet4A_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDSet4A_CASE_UNT: TStringField
      FieldName = 'A_CASE_UNT'
    end
    object CDSet4A_CONV_QTY: TFloatField
      FieldName = 'A_CONV_QTY'
    end
    object CDSet4A_MGT_CLS: TStringField
      FieldName = 'A_MGT_CLS'
    end
    object CDSet4A_BUY_REQ_CLS: TStringField
      FieldName = 'A_BUY_REQ_CLS'
    end
    object CDSet4A_CONT_DTE: TStringField
      FieldName = 'A_CONT_DTE'
    end
    object CDSet4A_VENDOR_CD: TStringField
      FieldName = 'A_VENDOR_CD'
    end
    object CDSet4A_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
    end
    object CDSet4A_CONT_PRC: TFloatField
      FieldName = 'A_CONT_PRC'
      DisplayFormat = '###,###,##0'
    end
    object CDSet4A_SDTE: TStringField
      FieldName = 'A_SDTE'
    end
    object CDSet4A_EDTE: TStringField
      FieldName = 'A_EDTE'
    end
    object CDSet4B_MGT_DEPT: TStringField
      FieldName = 'B_MGT_DEPT'
    end
    object CDSet4B_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDSet4B_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
    end
    object CDSet4B_SZ: TStringField
      FieldName = 'B_SZ'
    end
    object CDSet4B_UNT: TStringField
      FieldName = 'B_UNT'
    end
    object CDSet4C_VENDOR_NM: TStringField
      FieldName = 'C_VENDOR_NM'
    end
    object CDSet4D_MAKER_NM: TStringField
      FieldName = 'D_MAKER_NM'
    end
    object CDSet4MTR_NO: TStringField
      FieldName = 'MTR_NO'
    end
    object CDSet4F_APRCNUM: TStringField
      FieldName = 'F_APRCNUM'
      Size = 40
    end
  end
  object CDSet5: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 324
    Top = 366
    object CDSet5A_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDSet5A_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDSet5A_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDSet5A_CASE_UNT: TStringField
      FieldName = 'A_CASE_UNT'
    end
    object CDSet5A_CONV_QTY: TFloatField
      FieldName = 'A_CONV_QTY'
    end
    object CDSet5A_MGT_CLS: TStringField
      FieldName = 'A_MGT_CLS'
    end
    object CDSet5A_BUY_REQ_CLS: TStringField
      FieldName = 'A_BUY_REQ_CLS'
    end
    object CDSet5A_CONT_DTE: TStringField
      FieldName = 'A_CONT_DTE'
    end
    object CDSet5A_VENDOR_CD: TStringField
      FieldName = 'A_VENDOR_CD'
    end
    object CDSet5A_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
    end
    object CDSet5A_CONT_PRC: TFloatField
      FieldName = 'A_CONT_PRC'
      DisplayFormat = '###,###,##0'
    end
    object CDSet5A_SDTE: TStringField
      FieldName = 'A_SDTE'
    end
    object CDSet5A_EDTE: TStringField
      FieldName = 'A_EDTE'
    end
    object CDSet5B_MGT_DEPT: TStringField
      FieldName = 'B_MGT_DEPT'
    end
    object CDSet5B_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDSet5B_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
    end
    object CDSet5B_SZ: TStringField
      FieldName = 'B_SZ'
    end
    object CDSet5B_UNT: TStringField
      FieldName = 'B_UNT'
    end
    object CDSet5C_VENDOR_NM: TStringField
      FieldName = 'C_VENDOR_NM'
    end
    object CDSet5D_MAKER_NM: TStringField
      FieldName = 'D_MAKER_NM'
    end
  end
  object CDSVendor: TADOQuery
    Connection = DM0.ADOConnection1
    AfterScroll = CDSVendorAfterScroll
    Parameters = <>
    SQL.Strings = (
      'select distinct                            '
      '       C.VENDOR_CD                         '
      '      ,C.VENDOR_NM                         '
      '      ,C.BIZSNO                            '
      'from   GEBFCSTT A,  GEVNDIFT C             '
      'where  A.VENDOR_CD         = C.VENDOR_CD   ')
    Left = 669
    Top = 211
    object CDSVendorVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSVendorVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSVendorBIZSNO: TStringField
      FieldName = 'BIZSNO'
      EditMask = '###-##-#####;0;'
      Size = 13
    end
  end
  object CDSVendorMtr: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select A.ASSET_CLS         A_ASSET_CLS,'
      '       A.MTR_CD            A_MTR_CD,'
      '       A.MTR_SUBCD         A_MTR_SUBCD,'
      '       A.CASE_UNT          A_CASE_UNT,'
      '       A.CONV_QTY          A_CONV_QTY,'
      '       A.MGT_CLS           A_MGT_CLS,'
      '       A.BUY_REQ_CLS       A_BUY_REQ_CLS,'
      '       A.CONT_DTE          A_CONT_DTE,'
      '       A.VENDOR_CD         A_VENDOR_CD,'
      '       A.MAKER_CD          A_MAKER_CD,'
      '       A.CONT_PRC          A_CONT_PRC,'
      '       A.SDTE              A_SDTE,'
      '       A.EDTE              A_EDTE,'
      '       B.MGT_DEPT          B_MGT_DEPT,'
      '       B.ACCT_CD           B_ACCT_CD,'
      '       B.MTR_NM_KOR        B_MTR_NM_KOR,'
      '       B.SZ                B_SZ,'
      '       B.UNT               B_UNT,'
      '       C.VENDOR_NM         C_VENDOR_NM,'
      '       D.MAKER_NM'#9'        D_MAKER_NM ,'
      '       A.ASSET_CLS||'#39'-'#39'||A.MTR_CD||'#39'-'#39'||A.MTR_SUBCD   MTR_NO '
      'from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D'
      'where  A.ASSET_CLS       = B.ASSET_CLS'
      'and    A.MTR_CD          = B.MTR_CD'
      'and    A.MTR_SUBCD       = B.MTR_SUBCD'
      'and    B.BUY_REQ_YN      = '#39'Y'#39
      'and    A.VENDOR_CD       = C.VENDOR_CD'
      'and    A.MAKER_CD       *= D.MAKER_CD'
      'and    C.VENDOR_CD       = '#39'3354'#39)
    Left = 669
    Top = 259
    object CDSVendorMtrA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSVendorMtrA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSVendorMtrA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSVendorMtrA_CASE_UNT: TStringField
      FieldName = 'A_CASE_UNT'
      Size = 4
    end
    object CDSVendorMtrA_CONV_QTY: TBCDField
      FieldName = 'A_CONV_QTY'
      Precision = 10
      Size = 0
    end
    object CDSVendorMtrA_MGT_CLS: TStringField
      FieldName = 'A_MGT_CLS'
      Size = 4
    end
    object CDSVendorMtrA_BUY_REQ_CLS: TStringField
      FieldName = 'A_BUY_REQ_CLS'
      Size = 1
    end
    object CDSVendorMtrA_CONT_DTE: TStringField
      FieldName = 'A_CONT_DTE'
      Size = 10
    end
    object CDSVendorMtrA_VENDOR_CD: TStringField
      FieldName = 'A_VENDOR_CD'
      Size = 5
    end
    object CDSVendorMtrA_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
      Size = 5
    end
    object CDSVendorMtrA_CONT_PRC: TBCDField
      FieldName = 'A_CONT_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSVendorMtrA_SDTE: TStringField
      FieldName = 'A_SDTE'
      Size = 10
    end
    object CDSVendorMtrA_EDTE: TStringField
      FieldName = 'A_EDTE'
      Size = 10
    end
    object CDSVendorMtrB_MGT_DEPT: TStringField
      FieldName = 'B_MGT_DEPT'
      Size = 5
    end
    object CDSVendorMtrB_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
      Size = 9
    end
    object CDSVendorMtrB_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
      Size = 50
    end
    object CDSVendorMtrB_SZ: TStringField
      FieldName = 'B_SZ'
      Size = 40
    end
    object CDSVendorMtrB_UNT: TStringField
      FieldName = 'B_UNT'
      Size = 4
    end
    object CDSVendorMtrC_VENDOR_NM: TStringField
      FieldName = 'C_VENDOR_NM'
      Size = 40
    end
    object CDSVendorMtrD_MAKER_NM: TStringField
      FieldName = 'D_MAKER_NM'
      Size = 40
    end
    object CDSVendorMtrMTR_NO: TStringField
      FieldName = 'MTR_NO'
      Size = 12
    end
  end
  object DSVendor: TDataSource
    DataSet = CDSVendor
    Left = 806
    Top = 212
  end
  object DSvendorMtr: TDataSource
    DataSet = CDSVendorMtr
    Left = 806
    Top = 266
  end
  object CDSet5_1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    Left = 372
    Top = 366
    object StringField1: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object StringField2: TStringField
      FieldName = 'A_MTR_CD'
    end
    object StringField3: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object StringField4: TStringField
      FieldName = 'A_CASE_UNT'
    end
    object StringField14: TStringField
      FieldName = 'B_MTR_NM_KOR'
    end
    object CDSet5_1A_BUY_REQ_CLS: TStringField
      FieldName = 'A_BUY_REQ_CLS'
      Size = 1
    end
  end
  object DS5_1: TDataSource
    DataSet = CDSet5_1
    OnDataChange = DS5_1DataChange
    Left = 405
    Top = 368
  end
end
