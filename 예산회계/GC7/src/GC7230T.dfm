object GC7230S: TGC7230S
  Left = 70
  Top = 111
  Width = 1021
  Height = 639
  Caption = 'GC7230S - '#44256#51221#51088#49328#48372#54744#44032#51077#47932#54408#47749#49464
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1013
    Height = 136
    Align = alTop
    TabOrder = 0
    object Label14: TLabel
      Left = 20
      Top = 11
      Width = 42
      Height = 12
      Caption = #44396'   '#48516
    end
    object Label15: TLabel
      Left = 112
      Top = 56
      Width = 42
      Height = 12
      Caption = 'Label15'
    end
    object Label16: TLabel
      Left = 332
      Top = 12
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 529
      Top = 12
      Width = 36
      Height = 12
      Caption = #52509#44148#49688
    end
    object gb1: TGroupBox
      Left = 16
      Top = 35
      Width = 290
      Height = 94
      Caption = #51032#44277#54617#44284
      TabOrder = 2
      object Label9: TLabel
        Left = 13
        Top = 20
        Width = 24
        Height = 12
        Caption = #44228#51221
      end
      object Label10: TLabel
        Left = 9
        Top = 49
        Width = 48
        Height = 12
        Caption = #52712#46301#44552#50529
      end
      object Label11: TLabel
        Left = 157
        Top = 50
        Width = 24
        Height = 12
        Caption = #51060#49345
      end
      object Label12: TLabel
        Left = 9
        Top = 73
        Width = 48
        Height = 12
        Caption = #51092#51316#44032#50529
      end
      object Label13: TLabel
        Left = 158
        Top = 73
        Width = 24
        Height = 12
        Caption = #51060#49345
      end
      object StaticText1: TStaticText
        Left = 72
        Top = 19
        Width = 34
        Height = 16
        BorderStyle = sbsSunken
        Caption = '12350'
        TabOrder = 0
      end
      object Edit2: TEdit
        Left = 73
        Top = 45
        Width = 78
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 1
        Text = '10,000,000'
      end
      object Edit3: TEdit
        Left = 78
        Top = 69
        Width = 73
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
        Text = '5,000,000'
      end
    end
    object rg1: TRadioGroup
      Left = 16
      Top = 34
      Width = 290
      Height = 95
      Caption = #44221#47532#44284
      ItemIndex = 0
      Items.Strings = (
        #48708#54408#50808'(2240/2261/2271/2272/2281)'
        #44148#47932'/'#44148#47932#48512#49549'/'#44396#52629#47932
        #48120#49696#54408'/'#51312#44033#54408)
      TabOrder = 4
      Visible = False
    end
    object BitBtnSel: TBitBtn
      Left = 872
      Top = 13
      Width = 100
      Height = 40
      Caption = #51312#54924
      TabOrder = 0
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
    object GroupBox1: TGroupBox
      Left = 488
      Top = 34
      Width = 371
      Height = 95
      TabOrder = 1
      object Label2: TLabel
        Left = 29
        Top = 24
        Width = 48
        Height = 12
        Caption = #48372#54744#44592#44036
      end
      object Label3: TLabel
        Left = 199
        Top = 22
        Width = 18
        Height = 12
        Caption = ' - '
      end
      object Label1: TLabel
        Left = 29
        Top = 46
        Width = 48
        Height = 12
        Caption = #48372#54744#54924#49324
      end
      object Label4: TLabel
        Left = 91
        Top = 75
        Width = 84
        Height = 12
        Caption = '('#48120#51077#47141#49884#51204#52404')'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object DBLCBox08: TDBLookupComboBox
        Left = 145
        Top = 43
        Width = 113
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GC7DMS.DS07
        TabOrder = 5
        OnClick = DBLCBox08Click
      end
      object ed_insno: TEdit
        Left = 92
        Top = 43
        Width = 51
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        OnKeyPress = ed_insnoKeyPress
      end
      object med_dte_f: TMaskEdit
        Left = 92
        Top = 18
        Width = 83
        Height = 20
        EditMask = '!####/##/##;1;_'
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 10
        TabOrder = 0
        Text = '    -  -  '
      end
      object dtp_f: TDateTimePicker
        Left = 176
        Top = 18
        Width = 21
        Height = 20
        Date = 36446.803543981480000000
        Time = 36446.803543981480000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        OnChange = dtp_fChange
      end
      object med_dte_t: TMaskEdit
        Left = 220
        Top = 19
        Width = 83
        Height = 20
        EditMask = '!####/##/##;1;_'
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 10
        TabOrder = 2
        Text = '    -  -  '
      end
      object dtp_t: TDateTimePicker
        Left = 304
        Top = 18
        Width = 21
        Height = 20
        Date = 36446.803543981480000000
        Time = 36446.803543981480000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
        OnChange = dtp_tChange
      end
      object bbtnDateSelector: TBitBtn
        Left = 327
        Top = 18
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
        TabOrder = 6
        OnClick = bbtnDateSelectorClick
      end
    end
    object cbo_kubun: TComboBox
      Left = 82
      Top = 8
      Width = 223
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 3
      Text = 'cbo_kubun'
      OnChange = cbo_kubunChange
      Items.Strings = (
        #51032#44277#54617#44284'('#51032#47308#51109#48708')'
        #44221#47532#44284'('#51032#47308#51109#48708','#52264#47049#50808' '#51204#52404') ')
    end
    object ed_year: TEdit
      Left = 393
      Top = 8
      Width = 41
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
      Text = '1999'
    end
    object UpDown3: TUpDown
      Left = 434
      Top = 8
      Width = 15
      Height = 21
      Associate = ed_year
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 6
      Thousands = False
    end
    object ed_mon: TEdit
      Left = 451
      Top = 8
      Width = 25
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
      Text = '10'
    end
    object UpDown1: TUpDown
      Left = 476
      Top = 8
      Width = 15
      Height = 21
      Associate = ed_mon
      Min = 1
      Max = 12
      Position = 10
      TabOrder = 8
    end
    object rg_select: TRadioGroup
      Left = 332
      Top = 34
      Width = 127
      Height = 96
      Caption = #49440#53469
      ItemIndex = 0
      Items.Strings = (
        #51204#52404
        #48372#54744#44032#51077
        #48372#54744#48120#44032#51077)
      TabOrder = 9
      OnClick = rg_selectClick
    end
    object Panel4: TPanel
      Left = 580
      Top = 8
      Width = 72
      Height = 25
      BevelOuter = bvLowered
      TabOrder = 10
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 136
    Width = 1013
    Height = 415
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 2
      Top = 3
      Width = 1007
      Height = 405
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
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
          FieldName = 'ASSET_OPER_DEPT'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MODEL_NM'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 190
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_DTE'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#51068#51088
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_PRC'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#44552#50529
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_sum'
          Title.Alignment = taCenter
          Title.Caption = #49345#44033#48708#45572#44228
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A10'
          Title.Alignment = taCenter
          Title.Caption = #48120#49345#44033#51092#50529
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'INS_MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #53076#46300
          Width = 50
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'lu_ins_mgtno'
          Title.Alignment = taCenter
          Title.Caption = #48372#54744#54924#49324#47749
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'INS_FROM'
          Title.Alignment = taCenter
          Title.Caption = #48372#54744#49884#51089#51068
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'INS_TO'
          Title.Alignment = taCenter
          Title.Caption = #48372#54744#51333#47308#51068
          Width = 70
          Visible = True
        end>
    end
    object DBGrid2: TDBGrid
      Left = 2
      Top = 3
      Width = 1007
      Height = 404
      Color = 16056319
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Visible = False
      Columns = <
        item
          Expanded = False
          FieldName = 'MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #44288#47532#48264#54840
          Width = 75
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ASSET_OPER_DEPT'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436
          Width = 36
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 36
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MODEL_NM'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 140
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_DTE'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#51068#51088
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_PRC'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#44552#50529
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_sum'
          Title.Alignment = taCenter
          Title.Caption = #49345#44033#48708#45572#44228
          Width = 86
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_remain'
          Title.Alignment = taCenter
          Title.Caption = #48120#49345#44033#51092#50529
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'INS_MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #53076#46300
          Width = 28
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'lu_ins_mgtno'
          Title.Alignment = taCenter
          Title.Caption = #48372#54744#54924#49324#47749
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'INS_FROM'
          Title.Alignment = taCenter
          Title.Caption = #48372#54744#49884#51089#51068
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'INS_TO'
          Title.Alignment = taCenter
          Title.Caption = #48372#54744#51333#47308#51068
          Width = 80
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 551
    Width = 1013
    Height = 61
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 904
      Top = 9
      Width = 100
      Height = 40
      Caption = #51333#47308
      TabOrder = 0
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
    object Bbt_Preview: TBitBtn
      Left = 11
      Top = 8
      Width = 100
      Height = 40
      Caption = #48120#47532#48372#44592
      TabOrder = 1
      OnClick = Bbt_PreviewClick
      Glyph.Data = {
        4E010000424D4E01000000000000760000002800000012000000120000000100
        040000000000D800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000D000000000000DD00D000000D0FF
        FFFFFFFF0D000D000000D0FFFFFFF0000800DD000000D0FFFFFF0877808DDD00
        0000D0FFFFF0877E880DDD000000D0FFFFF07777870DDD000000D0FFFFF07E77
        870DDD000000D0FFFFF08EE7880DDD000000D0FFFFFF087780DDDD000000D0FF
        FFFFF0000DDDDD000000D0FFFFFFFFFF0DDDDD000000D0FFFFFFF0000DDDDD00
        0000D0FFFFFFF070DDDDDD000000D0FFFFFFF00DDDDDDD000000DD00000000DD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
    end
    object Bbt_Print: TBitBtn
      Left = 112
      Top = 8
      Width = 100
      Height = 40
      Caption = #52636#47141
      TabOrder = 2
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
    object bbt_Excel: TBitBtn
      Left = 212
      Top = 8
      Width = 113
      Height = 40
      Caption = 'EXCEL '#52636#47141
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
  object DS1: TDataSource
    DataSet = CDSET1
    Left = 104
    Top = 185
  end
  object DS2: TDataSource
    DataSet = CDSET2
    Left = 99
    Top = 356
  end
  object CDSET1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    OnCalcFields = CDSET1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      
        '         V1.MGTNO MGTNO,                     V1.SEQNO SEQNO,    ' +
        '    V1.ACCT_CD ACCT_CD,         V1.MODEL_NM  MODEL_NM,'
      
        '         V1.SZ    SZ,                        V1.UNT   UNT,      ' +
        '    V1.ACQ_DTE ACQ_DTE,         V1.INS_MGTNO INS_MGTNO,'
      
        '         V1.CODNAME CODNAME,                 V1.INS_FROM INS_FRO' +
        'M,  V1.INS_TO INS_TO,           V1.GDTE GDTE,'
      
        '         V1.ASSET_OPER_DEPT ASSET_OPER_DEPT, V1.ACQ_PRC ACQ_PRC,' +
        '    V1.DEAL_MONY DEAL_MONY,     V1.PRE_DPRC_SUM PRE_DPRC_SUM,'
      
        '         V1.DPRC01 DPRC01,          V1.DPRC02 DPRC02,       V1.D' +
        'PRC03 DPRC03,        V1.DPRC04 DPRC04,'
      
        '         V1.DPRC05 DPRC05,          V1.DPRC06 DPRC06,       V1.D' +
        'PRC07 DPRC07,        V1.DPRC08 DPRC08,'
      
        '         V1.DPRC09 DPRC09,          V1.DPRC10 DPRC10,       V1.D' +
        'PRC11 DPRC11,        V1.DPRC12 DPRC12,'
      
        '         V1.A1 A1,              V1.A2  A2,           V1.A3  A3, ' +
        '           V1.A4 A4,'
      
        '         V1.A5 A5,              V1.A6  A6,           V1.A7  A7, ' +
        '           V1.A8 A8,'
      
        '         V1.A9 A9,              V1.A10 A10,          V1.A11 A11,' +
        '           V1.A12 A12'
      ' FROM'
      '     ('
      ' SELECT'
      '        A.MGTNO                                MGTNO,'
      '        COUNT(A.SEQNO)                         SEQNO,'
      '        MAX(A.ACCT_CD)                         ACCT_CD,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '#39' '#39' END)  M' +
        'ODEL_NM,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '#39' '#39' END)  S' +
        'Z,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '#39' '#39' END)  U' +
        'NT,'
      
        '        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '#39' '#39' END)  A' +
        'CQ_DTE,'
      '        MAX(B.INS_MGTNO)                       INS_MGTNO,'
      '        '#39' '#39'                                  CODNAME,'
      '        MAX(B.INS_FROM)                        INS_FROM,'
      '        MAX(B.INS_TO)                          INS_TO,'
      '        MAX(B.INS_FROM)+MAX(B.INS_TO)         GDTE,'
      '        MAX(B.ASSET_OPER_DEPT)                 ASSET_OPER_DEPT,'
      '        SUM(A.ACQ_PRC)                         ACQ_PRC,'
      '        SUM(A.DEAL_MONY)                       DEAL_MONY,'
      '        SUM(C.PRE_DPRC_SUM)                    PRE_DPRC_SUM,'
      '        SUM(C.DPRC01)                          DPRC01,'
      '        SUM(C.DPRC02)                          DPRC02,'
      '        SUM(C.DPRC03)                          DPRC03,'
      '        SUM(C.DPRC04)                          DPRC04,'
      '        SUM(C.DPRC05)                          DPRC05,'
      '        SUM(C.DPRC06)                          DPRC06,'
      '        SUM(C.DPRC07)                          DPRC07,'
      '        SUM(C.DPRC08)                          DPRC08,'
      '        SUM(C.DPRC09)                          DPRC09,'
      '        SUM(C.DPRC10)                          DPRC10,'
      '        SUM(C.DPRC11)                          DPRC11,'
      '        SUM(C.DPRC12)                          DPRC12,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 1  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 ELSE  0 END) A1,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 2  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 ELSE 0 END) A2,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 3  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 ELSE 0 END) A3,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 4  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '         C.DPRC04 ELSE 0 END) A4,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 5  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '         C.DPRC04 - C.DPRC05 ELSE 0 END) A5,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 6  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '         C.DPRC04 - C.DPRC05 - C.DPRC06 ELSE 0 END) A6,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 7  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 ELSE 0 END) A' +
        '7,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 8  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 EL' +
        'SE 0 END) A8,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 9  THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '          C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 -' +
        ' C.DPRC09 ELSE 0 END) A9,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 10 THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '          C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 -' +
        ' C.DPRC09 -'
      
        '                                                                ' +
        '          C.DPRC10 ELSE 0 END) A10,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 11 THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 - ' +
        'C.DPRC09 -'
      
        '                                                                ' +
        '         C.DPRC10 - C.DPRC11 ELSE 0 END) A11,'
      
        '        SUM(CASE CONVERT(INTEGER, '#39'6'#39') WHEN 12 THEN  A.ACQ_PRC -' +
        ' C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -'
      
        '                                                                ' +
        '         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 - ' +
        'C.DPRC09 -'
      
        '                                                                ' +
        '         C.DPRC10 - C.DPRC11 - C.DPRC12 ELSE 0 END) A12'
      '   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C'
      '  WHERE'
      '        B.MGTNO        = A.MGTNO'
      '    AND A.MGTNO        *= C.MGTNO'
      '    AND A.SEQNO        *= C.SEQNO'
      '    AND A.ACQ_DTE   <= '#39'20040631'#39
      '    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > '#39'20040631'#39' )'
      '    AND B.ACCT_CD   = '#39'2251'#39
      '    AND C.FIS_YR    = '#39'2004'#39
      '    AND 1=1'
      '    AND 1=1'
      '    AND 1=1'
      '    AND A.ACQ_PRC > 10000000'
      '  GROUP BY A.MGTNO ) V1'
      '  WHERE   V1.A6  >= 5000000')
    Left = 56
    Top = 176
    object CDSET1MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSET1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSET1MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 50
    end
    object CDSET1SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSET1UNT: TStringField
      FieldName = 'UNT'
    end
    object CDSET1ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSET1INS_MGTNO: TStringField
      FieldName = 'INS_MGTNO'
    end
    object CDSET1ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET1ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET1DEAL_MONY: TFloatField
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSET1PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC01: TFloatField
      FieldName = 'DPRC01'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC02: TFloatField
      FieldName = 'DPRC02'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC03: TFloatField
      FieldName = 'DPRC03'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC04: TFloatField
      FieldName = 'DPRC04'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC05: TFloatField
      FieldName = 'DPRC05'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC06: TFloatField
      FieldName = 'DPRC06'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC07: TFloatField
      FieldName = 'DPRC07'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC08: TFloatField
      FieldName = 'DPRC08'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC09: TFloatField
      FieldName = 'DPRC09'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC10: TFloatField
      FieldName = 'DPRC10'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC11: TFloatField
      FieldName = 'DPRC11'
      DisplayFormat = '#,##0'
    end
    object CDSET1DPRC12: TFloatField
      FieldName = 'DPRC12'
      DisplayFormat = '#,##0'
    end
    object CDSET1A1: TFloatField
      FieldName = 'A1'
      DisplayFormat = '#,##0'
    end
    object CDSET1A2: TFloatField
      FieldName = 'A2'
      DisplayFormat = '#,##0'
    end
    object CDSET1A3: TFloatField
      FieldName = 'A3'
      DisplayFormat = '#,##0'
    end
    object CDSET1A4: TFloatField
      FieldName = 'A4'
      DisplayFormat = '#,##0'
    end
    object CDSET1A5: TFloatField
      FieldName = 'A5'
      DisplayFormat = '#,##0'
    end
    object CDSET1A6: TFloatField
      FieldName = 'A6'
      DisplayFormat = '#,##0'
    end
    object CDSET1A7: TFloatField
      FieldName = 'A7'
      DisplayFormat = '#,##0'
    end
    object CDSET1A8: TFloatField
      FieldName = 'A8'
      DisplayFormat = '#,##0'
    end
    object CDSET1A9: TFloatField
      FieldName = 'A9'
      DisplayFormat = '#,##0'
    end
    object CDSET1A10: TFloatField
      FieldName = 'A10'
      DisplayFormat = '#,##0'
    end
    object CDSET1A11: TFloatField
      FieldName = 'A11'
      DisplayFormat = '#,##0'
    end
    object CDSET1A12: TFloatField
      FieldName = 'A12'
      DisplayFormat = '#,##0'
    end
    object CDSET1ca_sum: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET1INS_FROM: TStringField
      FieldName = 'INS_FROM'
      EditMask = '####/##/##;0;_'
    end
    object CDSET1INS_TO: TStringField
      FieldName = 'INS_TO'
      EditMask = '####/##/##;0;_'
    end
    object CDSET1ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET1GDTE: TStringField
      FieldName = 'GDTE'
    end
    object CDSET1CODNAME: TStringField
      FieldName = 'CODNAME'
    end
    object CDSET1lu_ins_mgtno: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_ins_mgtno'
      LookupDataSet = CDsetComm
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'INS_MGTNO'
      Lookup = True
    end
  end
  object CDSET2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    OnCalcFields = CDSET2CalcFields
    Parameters = <>
    Left = 64
    Top = 352
    object CDSET2MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET2SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSET2ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSET2INS_MGTNO: TStringField
      FieldName = 'INS_MGTNO'
    end
    object CDSET2ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET2MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 50
    end
    object CDSET2SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSET2UNT: TStringField
      FieldName = 'UNT'
    end
    object CDSET2ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSET2ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET2DEAL_MONY: TFloatField
      FieldName = 'DEAL_MONY'
    end
    object CDSET2PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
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
    object CDSET2INS_FROM: TStringField
      FieldName = 'INS_FROM'
      EditMask = '####/##/##;0;_'
    end
    object CDSET2INS_TO: TStringField
      FieldName = 'INS_TO'
      EditMask = '####/##/##;0;_'
    end
    object CDSET2ca_sum: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET2GDTE: TStringField
      FieldName = 'GDTE'
    end
    object CDSET2lu_ins_mgtno: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_ins_mgtno'
      LookupDataSet = CDsetComm
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'INS_MGTNO'
      Lookup = True
    end
  end
  object CDsetComm: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 208
    Top = 192
    object CDsetCommCCD: TStringField
      FieldName = 'CCD'
    end
    object CDsetCommCODNAME: TStringField
      FieldName = 'CODNAME'
      Size = 60
    end
  end
  object DsComm: TDataSource
    DataSet = CDsetComm
    Left = 251
    Top = 188
  end
end
