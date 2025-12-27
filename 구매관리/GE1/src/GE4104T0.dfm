object GE4104S0: TGE4104S0
  Left = 259
  Top = 141
  BorderStyle = bsSingle
  Caption = 'GE4104S0 '#44144#47000#52376' '#48152#45225' '#44288#47532
  ClientHeight = 597
  ClientWidth = 892
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label12: TLabel
    Left = 48
    Top = 21
    Width = 84
    Height = 13
    Caption = #51077#44256#51648#49884#48264#54840
  end
  object Label14: TLabel
    Left = 281
    Top = 19
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label15: TLabel
    Left = 191
    Top = 19
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label16: TLabel
    Left = 353
    Top = 20
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label17: TLabel
    Left = 741
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label18: TLabel
    Left = 677
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label19: TLabel
    Left = 803
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 892
    Height = 542
    Align = alClient
    Caption = ' '
    TabOrder = 0
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 890
      Height = 96
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 411
        Top = 70
        Width = 63
        Height = 13
        Caption = #47932#54408' '#44148#49688
      end
      object Label7: TLabel
        Left = 34
        Top = 41
        Width = 63
        Height = 13
        Caption = #44144' '#47000'  '#52376
      end
      object Label8: TLabel
        Left = 34
        Top = 16
        Width = 63
        Height = 13
        Caption = #48152#45225' '#51068#51088
      end
      object Label5: TLabel
        Left = 206
        Top = 17
        Width = 63
        Height = 13
        Caption = #48152#52636' '#48512#49436
      end
      object Label2: TLabel
        Left = 212
        Top = 70
        Width = 63
        Height = 13
        Caption = #48152#45225' '#49324#50976
      end
      object Label3: TLabel
        Left = 34
        Top = 71
        Width = 63
        Height = 13
        Caption = #51088#49328' '#44396#48516
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dtp_Dte: TDateTimePicker
        Left = 102
        Top = 12
        Width = 94
        Height = 21
        Date = 36098.425363541700000000
        Time = 36098.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnChange = dtp_DteChange
        OnEnter = dtp_DteEnter
      end
      object stx_MtrCnt: TStaticText
        Left = 478
        Top = 66
        Width = 83
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 1
      end
      object stx_Dept: TStaticText
        Left = 276
        Top = 13
        Width = 108
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 2
      end
      object Panel8: TPanel
        Left = 411
        Top = 29
        Width = 342
        Height = 30
        BevelInner = bvLowered
        Color = 16769505
        TabOrder = 3
        object Label6: TLabel
          Left = 274
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label10: TLabel
          Left = 140
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label21: TLabel
          Left = 219
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label22: TLabel
          Left = 16
          Top = 9
          Width = 90
          Height = 13
          Caption = #48152#45225#48520#52636#48264#54840
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object StaticText7: TStaticText
          Left = 123
          Top = 5
          Width = 14
          Height = 20
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = 'C'
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object ed_Seq: TEdit
          Left = 284
          Top = 4
          Width = 49
          Height = 23
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          TabOrder = 1
        end
        object ed_Yr: TEdit
          Left = 229
          Top = 4
          Width = 42
          Height = 23
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 4
          ParentFont = False
          TabOrder = 2
          Text = '1999'
        end
        object ed_Dept: TEdit
          Left = 154
          Top = 4
          Width = 58
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 3
          OnChange = ed_DeptChange
        end
      end
      object bbt_Search: TBitBtn
        Left = 769
        Top = 22
        Width = 83
        Height = 43
        Caption = #51312#54924'(&F)'
        TabOrder = 4
        OnClick = bbt_SearchClick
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
      object combx_Vendor: TComboBox
        Left = 102
        Top = 37
        Width = 64
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 5
        OnClick = combx_VendorExit
        OnExit = combx_VendorExit
        OnKeyPress = combx_VendorKeyPress
      end
      object combx_BackRsn: TComboBox
        Left = 275
        Top = 65
        Width = 110
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 6
      end
      object stx_SumMony: TStaticText
        Left = 676
        Top = 70
        Width = 132
        Height = 17
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = 'stx_SumMony'
        TabOrder = 7
        Visible = False
      end
      object Combx_AsstCls: TComboBox
        Left = 101
        Top = 67
        Width = 35
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        MaxLength = 1
        TabOrder = 8
        Text = '1'
        OnChange = Combx_AsstClsChange
        OnClick = Combx_AsstClsClick
        OnEnter = Combx_AsstClsEnter
        Items.Strings = (
          '1'
          '2'
          '3'
          '4')
      end
      object stx_AsstCls: TStaticText
        Left = 135
        Top = 67
        Width = 71
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = #51116#44256#51088#49328
        Color = 15663103
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 9
      end
      object combx_vendornm: TComboBox
        Left = 167
        Top = 37
        Width = 219
        Height = 20
        DropDownCount = 15
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        ParentFont = False
        Sorted = True
        TabOrder = 10
      end
    end
    object DBNavigator1: TDBNavigator
      Left = 1
      Top = 97
      Width = 890
      Height = 24
      DataSource = DS_BackOut
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
      Align = alTop
      ConfirmDelete = False
      TabOrder = 1
      BeforeAction = DBNavigator1BeforeAction
    end
    object dbgd_BackOut: TDBGrid
      Left = 1
      Top = 121
      Width = 890
      Height = 420
      TabStop = False
      Align = alClient
      DataSource = DS_BackOut
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgd_BackOutColExit
      OnKeyDown = dbgd_BackOutKeyDown
      Columns = <
        item
          Expanded = False
          FieldName = 'MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 99
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_SUBCD'
          Title.Alignment = taCenter
          Title.Caption = 'SUB'
          Width = 29
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'MTR_NM_KOR'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932' '#54408' '#47749
          Width = 212
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508' '#44201
          Width = 103
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 45
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'CURR_STCK_QTY'
          Title.Alignment = taCenter
          Title.Caption = #54788' '#51116#44256#47049
          Width = 84
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QTY'
          Title.Alignment = taCenter
          Title.Caption = #48520#52636#49688#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 76
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'AVE_PRC'
          Title.Alignment = taCenter
          Title.Caption = #45800#44032
          Width = 80
          Visible = True
        end
        item
          Color = clBtnFace
          Expanded = False
          FieldName = 'Sum_mony'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48520#52636#44552#50529
          Width = 109
          Visible = True
        end
        item
          Color = clBtnFace
          Expanded = False
          FieldName = 'LINE_NO'
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Color = clBtnFace
          Expanded = False
          FieldName = 'StateFlag'
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Color = clBtnFace
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Visible = False
        end>
    end
    object sgd_Out: TStringGrid
      Left = 576
      Top = 320
      Width = 161
      Height = 113
      ColCount = 2
      DefaultRowHeight = 17
      FixedCols = 0
      TabOrder = 3
      Visible = False
      ColWidths = (
        64
        64)
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 542
    Width = 892
    Height = 55
    Align = alBottom
    TabOrder = 1
    object Bbt_MtrSearch: TBitBtn
      Left = 13
      Top = 9
      Width = 120
      Height = 38
      Hint = #51333#47308
      Caption = #47932#54408#53076#46300#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = Bbt_MtrSearchClick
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
      NumGlyphs = 2
    end
    object BitBtn3: TBitBtn
      Left = 759
      Top = 9
      Width = 96
      Height = 38
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtn1Click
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
    object Bbt_Insert: TBitBtn
      Left = 468
      Top = 9
      Width = 96
      Height = 38
      Caption = #52628#44032'(&E)'
      TabOrder = 2
      OnClick = Bbt_InsertClick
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
      NumGlyphs = 2
    end
    object Bbt_Delete: TBitBtn
      Left = 565
      Top = 9
      Width = 96
      Height = 38
      Caption = #49325#51228'(&D)'
      TabOrder = 3
      OnClick = Bbt_DeleteClick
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
    object Bbt_Save: TBitBtn
      Left = 662
      Top = 9
      Width = 96
      Height = 38
      Caption = #51200#51109'(&S)'
      TabOrder = 4
      OnClick = Bbt_SaveClick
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
    object bbt_Preview: TBitBtn
      Left = 134
      Top = 9
      Width = 103
      Height = 38
      Caption = #48120#47532#48372#44592
      TabOrder = 5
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
      NumGlyphs = 2
    end
    object bbt_Print: TBitBtn
      Left = 238
      Top = 9
      Width = 103
      Height = 38
      Caption = #52636#47141'(&P)'
      TabOrder = 6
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
  end
  object DBSumList_Mony: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'Sum_mony'
      end>
    DataSet = CDSet_BackOut
    SumListChanged = DBSumList_MonySumListChanged
    Left = 777
    Top = 169
  end
  object DS_BackOut: TDataSource
    DataSet = CDSet_BackOut
    OnStateChange = DS_BackOutStateChange
    Left = 384
    Top = 232
  end
  object DS164: TDataSource
    DataSet = CDS164
    Left = 492
    Top = 152
  end
  object CDSet_BackOut: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_BackOutAfterOpen
    BeforeInsert = CDSet_BackOutBeforeInsert
    AfterEdit = CDSet_BackOutAfterEdit
    BeforeCancel = CDSet_BackOutBeforeCancel
    BeforeDelete = CDSet_BackOutBeforeDelete
    AfterDelete = CDSet_BackOutAfterDelete
    OnCalcFields = CDSet_BackOutCalcFields
    OnNewRecord = CDSet_BackOutNewRecord
    Parameters = <
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      '      Select'
      '            A.LINE_NO                          LINE_NO,'
      '            A.ASSET_CLS                        ASSET_CLS,'
      '            A.MTR_CD                           MTR_CD,'
      '            A.MTR_SUBCD                        MTR_SUBCD,'
      '            A.QTY                              QTY,'
      '            isnull(D.TOT_MONY,0)               TOT_MONY,'
      '            isnull(D.MTR_CNT,0)                MTR_CNT,'
      '            D.PUTIN_DTE                        PUTIN_DTE,'
      '            D.VENDOR_CD                        VENDOR_CD,'
      '            C.MTR_NM_KOR                       MTR_NM_KOR,'
      '            isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG,'
      '            C.FRM_CLS                          FRM_CLS,'
      '            C.DRUG_CLS                         DRUG_CLS,'
      '            C.SZ                               SZ,'
      '            C.UNT                              UNT,'
      '            C.ACCT_CD                          ACCT_CD,'
      '            A.MAKER_CD                         MAKER_CD,'
      '            convert(numeric(19,5),0.0)         AVE_PRC,'
      '            convert(numeric(16,2),0.0)         Sum_mony,'
      '            convert(varchar,'#39#39')                StateFlag,'
      '            (select B_M_STCK_QTY'
      '              from GEMTSTDT B'
      '             Where A.ASSET_CLS    = B.ASSET_CLS'
      '               And A.MTR_CD       = B.MTR_CD'
      '               And A.MTR_SUBCD    = B.MTR_SUBCD'
      '               And B.DTE          =  (select Max(AA.DTE)'
      '                                        from GEMTSTDT AA'
      
        '                                       Where AA.ASSET_CLS  = A.A' +
        'SSET_CLS'
      
        '                                         And AA.MTR_CD     = A.M' +
        'TR_CD'
      
        '                                         And AA.MTR_SUBCD  = A.M' +
        'TR_SUBCD'
      
        '                                         And AA.DTE       <= D.P' +
        'UTIN_DTE ) )   CURR_STCK_QTY,'
      '            isnull(D.BACK_RSN,'#39' '#39')           BACK_RSN'
      '      From   GEMDPIDT A, GEMTCDIT C, GEMDPICT D'
      '     Where A.ASSET_CLS    = C.ASSET_CLS'
      '       And A.MTR_CD       = C.MTR_CD'
      '       And A.MTR_SUBCD    = C.MTR_SUBCD'
      '       And C.BUY_REQ_YN   = '#39'Y'#39
      '       And A.PUTIN_CLS    = D.PUTIN_CLS'
      '       And A.DEPT_CD      = D.DEPT_CD'
      '       And A.YR           = D.YR'
      '       And A.SEQ          = D.SEQ'
      '       And A.PUTIN_CLS    = '#39'C'#39
      '       And A.DEPT_CD      = :I_DEPT_CD'
      '       And A.YR           = :I_YR'
      '       And A.SEQ          = :I_SEQ'
      '       And D.BACK_RSN NOT IN ('#39'1'#39','#39'2'#39')'
      '       And D.BACK_RSN IS NOT NULL'
      '')
    Left = 328
    Top = 232
    object CDSet_BackOutCaOutNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaOutNo'
      Size = 30
      Calculated = True
    end
    object CDSet_BackOutLuBackRsnNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuBackRsnNm'
      LookupDataSet = CDS164
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BACK_RSN'
      LookupCache = True
      Lookup = True
    end
    object CDSet_BackOutLINE_NO: TIntegerField
      FieldName = 'LINE_NO'
    end
    object CDSet_BackOutASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_BackOutMTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_BackOutMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_BackOutQTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_BackOutTOT_MONY: TBCDField
      FieldName = 'TOT_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_BackOutMTR_CNT: TIntegerField
      FieldName = 'MTR_CNT'
      DisplayFormat = '#,##0.##'
    end
    object CDSet_BackOutPUTIN_DTE: TStringField
      FieldName = 'PUTIN_DTE'
      Size = 10
    end
    object CDSet_BackOutMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_BackOutMTR_NM_ENG: TStringField
      FieldName = 'MTR_NM_ENG'
      Size = 50
    end
    object CDSet_BackOutFRM_CLS: TStringField
      FieldName = 'FRM_CLS'
      Size = 4
    end
    object CDSet_BackOutDRUG_CLS: TStringField
      FieldName = 'DRUG_CLS'
      Size = 1
    end
    object CDSet_BackOutSZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_BackOutUNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet_BackOutACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 5
    end
    object CDSet_BackOutAVE_PRC: TBCDField
      FieldName = 'AVE_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_BackOutSum_mony: TBCDField
      FieldName = 'Sum_mony'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_BackOutStateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 1
    end
    object CDSet_BackOutCURR_STCK_QTY: TBCDField
      FieldName = 'CURR_STCK_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_BackOutBACK_RSN: TStringField
      FieldName = 'BACK_RSN'
      Size = 1
    end
    object CDSet_BackOutVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSet_BackOutMAKER_CD: TStringField
      FieldName = 'MAKER_CD'
      Size = 5
    end
  end
  object CDSet_Cloned: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 329
    Top = 315
  end
  object CDS164: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' Select  CODEGUBN,'
      '         CCD,'
      '         CODNAME, '
      '         ETC'
      '   from CCCODEST'
      ' Where CODEGUBN = '#39'164'#39
      '  and  CCD not in ('#39'1'#39','#39'2'#39','#39'3'#39','#39'4'#39') '
      '-- '#51228#50808#54616#45716' '#54637#47785
      '--1'#9#48337#46041#51081#50668#48152#45225
      '--2'#9#51312#51228#51081#50668#48152#45225
      '--3'#9#52376#48169#51204#48152#45225
      '--4'#9#48708#54408#48152#45225' ')
    Left = 440
    Top = 160
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 136
    Top = 240
  end
end
