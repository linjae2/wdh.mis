object GC9100S: TGC9100S
  Left = 231
  Top = 259
  Width = 1021
  Height = 675
  Caption = 'GC9100-'#44048#44032#49345#44033#51312#54924
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1013
    Height = 110
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 15
      Top = 18
      Width = 52
      Height = 12
      Caption = #54924#44228#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 206
      Top = 17
      Width = 48
      Height = 13
      Caption = #44288#47532#48512#49436
    end
    object Label1: TLabel
      Left = 525
      Top = 20
      Width = 48
      Height = 13
      Caption = #44288#47532#48264#54840
    end
    object Label4: TLabel
      Left = 609
      Top = 53
      Width = 30
      Height = 13
      Caption = #52286'  '#44592
    end
    object Label5: TLabel
      Left = 684
      Top = 20
      Width = 7
      Height = 13
      Caption = '~'
    end
    object ed_mon: TEdit
      Left = 135
      Top = 14
      Width = 25
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      Text = '6'
    end
    object UpDown1: TUpDown
      Left = 160
      Top = 14
      Width = 15
      Height = 21
      Associate = ed_mon
      Min = 1
      Max = 12
      Position = 6
      TabOrder = 3
    end
    object ed_year: TEdit
      Left = 76
      Top = 14
      Width = 41
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      Text = '1999'
    end
    object UpDown2: TUpDown
      Left = 117
      Top = 14
      Width = 15
      Height = 21
      Associate = ed_year
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 4
      Thousands = False
    end
    object CheckBox1: TCheckBox
      Left = 608
      Top = 80
      Width = 65
      Height = 17
      Caption = #44228#51221#48324
      TabOrder = 2
      Visible = False
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 267
      Top = 14
      Width = 97
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      TabOrder = 5
      OnClick = DBLCBoxCUFAClick
    end
    object BitBtnSel: TBitBtn
      Left = 813
      Top = 16
      Width = 90
      Height = 36
      Caption = #51312#54924
      TabOrder = 6
      OnClick = BitBtnSelClick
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
    object cbo_acct: TComboBox
      Left = 364
      Top = 14
      Width = 72
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 7
      Text = 'cbo_acct'
    end
    object Panel4: TPanel
      Left = 17
      Top = 48
      Width = 585
      Height = 50
      TabOrder = 8
      object DBEdit1: TDBEdit
        Left = 5
        Top = 24
        Width = 95
        Height = 21
        Color = clInfoBk
        DataField = 'MGTNO'
        DataSource = DS_1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Left = 102
        Top = 24
        Width = 161
        Height = 21
        Color = clInfoBk
        DataField = 'MODEL_NM'
        DataSource = DS_1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit3: TDBEdit
        Left = 265
        Top = 24
        Width = 97
        Height = 21
        Color = clMenu
        DataField = 'ACQ_DTE'
        DataSource = DS_1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
      end
      object DBEdit4: TDBEdit
        Left = 363
        Top = 24
        Width = 95
        Height = 21
        Color = clMenu
        DataField = 'ACQ_PRC'
        DataSource = DS_1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 3
      end
      object DBEdit5: TDBEdit
        Left = 458
        Top = 24
        Width = 46
        Height = 21
        Color = clMenu
        DataField = 'ENDUYR'
        DataSource = DS_1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 4
      end
      object StaticText1: TStaticText
        Left = 6
        Top = 4
        Width = 94
        Height = 17
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #44288#47532#48264#54840
        TabOrder = 5
      end
      object StaticText2: TStaticText
        Left = 102
        Top = 4
        Width = 161
        Height = 17
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #47784'      '#45944'      '#47749'  '
        TabOrder = 6
      end
      object StaticText3: TStaticText
        Left = 265
        Top = 4
        Width = 97
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #52712#46301#51068#51088
        TabOrder = 7
      end
      object StaticText4: TStaticText
        Left = 364
        Top = 4
        Width = 94
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #52712#46301#44032#50529
        TabOrder = 8
      end
      object StaticText5: TStaticText
        Left = 459
        Top = 4
        Width = 44
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #45380#49688
        TabOrder = 9
      end
      object StaticText6: TStaticText
        Left = 507
        Top = 4
        Width = 74
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #51092#50668#44060#50900
        TabOrder = 10
      end
      object DBEdit6: TDBEdit
        Left = 506
        Top = 24
        Width = 76
        Height = 21
        Color = clMenu
        DataField = 'REMAIN_MM'
        DataSource = DS_1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 11
      end
    end
    object ed_mgtno: TEdit
      Left = 660
      Top = 48
      Width = 90
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
    object BitBtnCal: TBitBtn
      Left = 671
      Top = 76
      Width = 75
      Height = 25
      Caption = #45817#50900#44228#49328
      TabOrder = 10
      Visible = False
    end
    object BitBtnEnd: TBitBtn
      Left = 904
      Top = 16
      Width = 90
      Height = 36
      Caption = #51333#47308
      TabOrder = 11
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
    object ed_mgtno_f: TEdit
      Left = 588
      Top = 16
      Width = 89
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
    end
    object ed_mgtno_t: TEdit
      Left = 698
      Top = 16
      Width = 92
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 13
    end
    object bbt_select: TBitBtn
      Left = 752
      Top = 47
      Width = 25
      Height = 23
      TabOrder = 14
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
    object cbx_asset_kbn: TComboBox
      Left = 435
      Top = 14
      Width = 85
      Height = 20
      Style = csDropDownList
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentFont = False
      TabOrder = 15
      Visible = False
      Items.Strings = (
        '1 '#51088#52404#51088#49328
        '2 '#44397#50976#51088#49328)
    end
    object BitBtnSelSum: TBitBtn
      Left = 813
      Top = 53
      Width = 182
      Height = 36
      Caption = #48512#49436#48324#44048#44032#49345#44033#51665#44228
      TabOrder = 16
      OnClick = BitBtnSelSumClick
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
    Left = 0
    Top = 110
    Width = 1013
    Height = 531
    Align = alClient
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 1
      Top = 387
      Width = 1011
      Height = 6
      Cursor = crVSplit
      Align = alBottom
      Beveled = True
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1011
      Height = 386
      Align = alClient
      DataSource = DS_1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'FIS_YR'
          Title.Alignment = taCenter
          Title.Caption = #54924#44228#45380#46020
          Width = 62
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 43
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_ASSET_KBN'
          Title.Alignment = taCenter
          Title.Caption = #44396#48516
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #44288#47532#48264#54840
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MODEL_NM'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 298
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #49692#48264
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_PRC'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#44032#50529
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRE_DPRC_SUM'
          Title.Alignment = taCenter
          Title.Caption = #44592#52488#49345#44033#48708
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaDPRC_SUM'
          Title.Alignment = taCenter
          Title.Caption = #45817#54644#44048#44033#49345#44033#45572#44228
          Width = 149
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaDPRC'
          Title.Alignment = taCenter
          Title.Caption = #45817#50900#44048#44032#49345#44033#48708
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'CaREMAINDER'
          Title.Alignment = taCenter
          Title.Caption = #51092#51316#44032#50529
          Width = 100
          Visible = True
        end>
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 393
      Width = 1011
      Height = 137
      Align = alBottom
      DataSource = DS_1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #44288#47532#48264#54840
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #49692#48264
          Width = 25
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC01'
          Title.Alignment = taCenter
          Title.Caption = '1'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC02'
          Title.Alignment = taCenter
          Title.Caption = '2'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC03'
          Title.Alignment = taCenter
          Title.Caption = '3'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC04'
          Title.Alignment = taCenter
          Title.Caption = '4'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC05'
          Title.Alignment = taCenter
          Title.Caption = '5'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC06'
          Title.Alignment = taCenter
          Title.Caption = '6'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC07'
          Title.Alignment = taCenter
          Title.Caption = '7'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC08'
          Title.Alignment = taCenter
          Title.Caption = '8'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC09'
          Title.Alignment = taCenter
          Title.Caption = '9'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC10'
          Title.Alignment = taCenter
          Title.Caption = '10'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC11'
          Title.Alignment = taCenter
          Title.Caption = '11'#50900
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC12'
          Title.Alignment = taCenter
          Title.Caption = '12'#50900
          Visible = True
        end>
    end
  end
  object DS_1: TDataSource
    DataSet = CDSET_1
    Left = 192
    Top = 193
  end
  object CDSET_1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSET_1CalcFields
    Parameters = <>
    SQL.Strings = (
      ' SELECT'
      '            A.MGTNO         MGTNO,'
      '            A.SEQNO         SEQNO,'
      '            A.MODEL_NM      MODEL_NM,'
      '            B.ENDUYR        ENDUYR,'
      '            B.ACCT_CD       ACCT_CD,'
      '            A.ACQ_DTE       ACQ_DTE,'
      '            A.ACQ_PRC       ACQ_PRC,'
      '            C.FIS_YR        FIS_YR,'
      '            C.PRE_DPRC_SUM  PRE_DPRC_SUM,'
      '            C.DPRC01        DPRC01,'
      '            C.DPRC02        DPRC02,'
      '            C.DPRC03        DPRC03,'
      '            C.DPRC04        DPRC04,'
      '            C.DPRC05        DPRC05,'
      '            C.DPRC06        DPRC06,'
      '            C.DPRC07        DPRC07,'
      '            C.DPRC08        DPRC08,'
      '            C.DPRC09        DPRC09,'
      '            C.DPRC10        DPRC10,'
      '            C.DPRC11        DPRC11,'
      '            C.DPRC12        DPRC12,'
      '            C.END_YR        END_YR,'
      '            B.ASSET_KBN     ASSET_KBN,'
      '            B.NCC_REGDT     NCC_REGDT'
      '       FROM GCFXASDT A, GCFXASTT B, GCFADYDT C'
      '      WHERE A.MGTNO = B.MGTNO'
      '        AND A.MGTNO = C.MGTNO'
      '        AND A.SEQNO = C.SEQNO'
      '')
    Left = 80
    Top = 182
    object CDSET_1MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET_1MODEL_NM: TStringField
      DisplayWidth = 50
      FieldName = 'MODEL_NM'
      Size = 50
    end
    object CDSET_1ENDUYR: TIntegerField
      FieldName = 'ENDUYR'
    end
    object CDSET_1REMAIN_MM: TIntegerField
      FieldName = 'REMAIN_MM'
    end
    object CDSET_1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSET_1ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSET_1ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET_1PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC01: TFloatField
      FieldName = 'DPRC01'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC02: TFloatField
      FieldName = 'DPRC02'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC03: TFloatField
      FieldName = 'DPRC03'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC04: TFloatField
      FieldName = 'DPRC04'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC05: TFloatField
      FieldName = 'DPRC05'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC06: TFloatField
      FieldName = 'DPRC06'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC07: TFloatField
      FieldName = 'DPRC07'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC08: TFloatField
      FieldName = 'DPRC08'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC09: TFloatField
      FieldName = 'DPRC09'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC10: TFloatField
      FieldName = 'DPRC10'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC11: TFloatField
      FieldName = 'DPRC11'
      DisplayFormat = '#,##0'
    end
    object CDSET_1DPRC12: TFloatField
      FieldName = 'DPRC12'
      DisplayFormat = '#,##0'
    end
    object CDSET_1END_YR: TStringField
      FieldName = 'END_YR'
    end
    object CDSET_1FIS_YR: TStringField
      FieldName = 'FIS_YR'
    end
    object CDSET_1CaDPRC_SUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaDPRC_SUM'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET_1CaDPRC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaDPRC'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET_1CaREMAINDER: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaREMAINDER'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET_1ASSET_KBN: TStringField
      FieldName = 'ASSET_KBN'
    end
    object CDSET_1NCC_REGDT: TStringField
      FieldName = 'NCC_REGDT'
    end
    object CDSET_1ca_ASSET_KBN: TStringField
      FieldKind = fkCalculated
      FieldName = 'ca_ASSET_KBN'
      Size = 50
      Calculated = True
    end
    object CDSET_1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
  end
end
