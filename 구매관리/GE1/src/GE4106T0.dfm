object GE4106S0: TGE4106S0
  Left = 247
  Top = 121
  BorderStyle = bsSingle
  Caption = 'GE4106S0  '#44592#53440' '#51077#44256#44288#47532
  ClientHeight = 620
  ClientWidth = 970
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
    Width = 970
    Height = 565
    Align = alClient
    Caption = ' '
    TabOrder = 0
    object dbgd_In: TDBGrid
      Left = 1
      Top = 121
      Width = 968
      Height = 443
      Align = alClient
      DataSource = DS_ExtraIn
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgd_InColExit
      OnKeyDown = dbgd_InKeyDown
      Columns = <
        item
          Expanded = False
          FieldName = 'A_MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Width = 99
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MTR_SUBCD'
          Title.Caption = 'SUB'
          Width = 27
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'C_MTR_NM_KOR'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 294
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'C_SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508' '#44201
          Width = 104
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'C_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 41
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QTY'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#49688#47049
          Width = 92
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PUTIN_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552' '#50529
          Width = 99
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'PRC'
          Title.Alignment = taCenter
          Title.Caption = #45800#44032
          Width = 108
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'C_ACCT_CD'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'A_MAKER_CD'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'A_LINE_NO'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'StateFlag'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'CURR_QTY'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'MoreThanCurrFlag'
          Visible = False
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 968
      Height = 120
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 429
        Top = 71
        Width = 63
        Height = 13
        Caption = #47932#54408' '#44148#49688
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 42
        Top = 41
        Width = 56
        Height = 13
        Caption = #44144' '#47000' '#52376
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 219
        Top = 68
        Width = 63
        Height = 13
        Caption = #49688#49888' '#48512#49436
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 35
        Top = 14
        Width = 63
        Height = 13
        Caption = #51077#44256' '#51068#51088
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 589
        Top = 71
        Width = 63
        Height = 13
        Caption = #54633#44228' '#44552#50529
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 35
        Top = 68
        Width = 63
        Height = 13
        Caption = #51077#44256' '#44396#48516
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 212
        Top = 15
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
      object stx_InDeptNm: TStaticText
        Left = 289
        Top = 64
        Width = 95
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 6
      end
      object dtp_Dte: TDateTimePicker
        Left = 107
        Top = 10
        Width = 95
        Height = 21
        Date = 36098.425363541670000000
        Time = 36098.425363541670000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        OnChange = dtp_DteChange
        OnEnter = dtp_DteEnter
      end
      object stx_SumMony: TStaticText
        Left = 662
        Top = 67
        Width = 129
        Height = 21
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 7
      end
      object stx_MtrCnt: TStaticText
        Left = 502
        Top = 67
        Width = 65
        Height = 21
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 8
      end
      object bbt_InSearch: TBitBtn
        Left = 740
        Top = 11
        Width = 80
        Height = 33
        Caption = #51312#54924'(&F)'
        TabOrder = 1
        TabStop = False
        OnClick = bbt_InSearchClick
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
      object Panel3: TPanel
        Left = 395
        Top = 12
        Width = 333
        Height = 30
        BevelInner = bvLowered
        Color = 16769505
        TabOrder = 9
        object Label10: TLabel
          Left = 11
          Top = 8
          Width = 106
          Height = 13
          Caption = #51077#44256' '#51648#49884' '#48264#54840
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 268
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label20: TLabel
          Left = 141
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label23: TLabel
          Left = 213
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object stx_PutinCls: TStaticText
          Left = 124
          Top = 5
          Width = 14
          Height = 20
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = 'A'
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object ed_InSeq: TEdit
          Left = 279
          Top = 4
          Width = 49
          Height = 23
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          TabOrder = 0
          OnKeyDown = ed_InSeqKeyDown
        end
        object ed_InYr: TEdit
          Left = 223
          Top = 4
          Width = 42
          Height = 23
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 1
          Text = '1999'
        end
      end
      object combx_Vendor: TComboBox
        Left = 107
        Top = 37
        Width = 95
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        MaxLength = 5
        TabOrder = 3
        OnChange = combx_VendorChange
        OnClick = combx_VendorExit
        OnEnter = combx_VendorEnter
        OnExit = combx_VendorExit
        OnKeyDown = combx_VendorKeyDown
      end
      object DBNavigator1: TDBNavigator
        Left = 1
        Top = 91
        Width = 966
        Height = 28
        DataSource = DS_ExtraIn
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
        Align = alBottom
        ConfirmDelete = False
        TabOrder = 10
        BeforeAction = DBNavigator1BeforeAction
      end
      object Combx_AsstCls: TComboBox
        Left = 280
        Top = 11
        Width = 39
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        MaxLength = 1
        TabOrder = 5
        TabStop = False
        Text = '1'
        OnChange = Combx_AsstClsChange
        OnClick = Combx_AsstClsClick
        Items.Strings = (
          '1'
          '2'
          '3'
          '4')
      end
      object stx_AsstCls: TStaticText
        Left = 320
        Top = 11
        Width = 64
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 11
      end
      object combx_PutinCls: TComboBox
        Left = 107
        Top = 64
        Width = 95
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 4
        TabStop = False
        Text = #44592' '#53440
        OnChange = combx_PutinClsChange
        OnClick = combx_PutinClsClick
        OnKeyPress = combx_PutinClsKeyPress
        Items.Strings = (
          #44592' '#53440
          #47924' '#49345)
      end
      object stx_Dept: TStaticText
        Left = 548
        Top = 17
        Width = 51
        Height = 21
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = 'PHM'
        Color = 15663103
        ParentColor = False
        TabOrder = 12
      end
      object ed_Dept: TEdit
        Left = 547
        Top = 17
        Width = 54
        Height = 21
        TabStop = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 0
        OnExit = ed_DeptExit
        OnKeyDown = ed_DeptKeyDown
      end
      object combx_vendornm: TComboBox
        Left = 204
        Top = 37
        Width = 179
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
        TabOrder = 13
        OnClick = combx_vendornmClick
        OnExit = combx_vendornmClick
      end
    end
    object sgd_ExtraIn: TStringGrid
      Left = 608
      Top = 272
      Width = 161
      Height = 153
      ColCount = 2
      DefaultRowHeight = 17
      FixedCols = 0
      TabOrder = 2
      Visible = False
      ColWidths = (
        64
        64)
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 565
    Width = 970
    Height = 55
    Align = alBottom
    TabOrder = 1
    object bbt_MtrSearch: TBitBtn
      Left = 6
      Top = 8
      Width = 111
      Height = 41
      Caption = #47932#54408#53076#46300#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = False
      OnClick = bbt_MtrSearchClick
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
    object bbt_Delete: TBitBtn
      Left = 673
      Top = 8
      Width = 93
      Height = 41
      Caption = #49325#51228'(&D)'
      TabOrder = 1
      TabStop = False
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
    object bbt_Save: TBitBtn
      Left = 768
      Top = 8
      Width = 93
      Height = 41
      Caption = #51200#51109'(&S)'
      TabOrder = 2
      TabStop = False
      OnClick = bbt_SaveClick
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
    object BitBtn3: TBitBtn
      Left = 863
      Top = 8
      Width = 93
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      TabStop = False
      OnClick = BitBtn3Click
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
    object bbt_Insert: TBitBtn
      Left = 578
      Top = 8
      Width = 93
      Height = 41
      Caption = #52628#44032'(&N)'
      TabOrder = 4
      TabStop = False
      OnClick = bbt_InsertClick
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
    object Bbt_Preview: TBitBtn
      Left = 274
      Top = 7
      Width = 161
      Height = 42
      Caption = #44144#47000#47749#49464#49436' '#48120#47532#48372#44592
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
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
    object bbt_Print: TBitBtn
      Left = 118
      Top = 7
      Width = 161
      Height = 42
      Caption = #44144#47000#47749#49464#49436' '#52636#47141'(&P)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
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
    object cbUsedDept_IN: TCheckBox
      Left = 459
      Top = 12
      Width = 112
      Height = 33
      Caption = #51088#52404#49324#50857#48512#49436#51077#44256#52376#47532
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 7
      Visible = False
      WordWrap = True
    end
  end
  object DBSumList_Mony: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'PUTIN_MONY'
      end>
    DataSet = CDSet_ExtraIn
    SumListChanged = DBSumList_MonySumListChanged
    Left = 785
    Top = 33
  end
  object DS_MtrQry: TDataSource
    DataSet = CDSet_MtrQry
    Left = 152
    Top = 328
  end
  object DS_ExtraIn: TDataSource
    DataSet = CDSet_ExtraIn
    Left = 296
    Top = 184
  end
  object CDSet_ExtraIn: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_ExtraInAfterOpen
    BeforeInsert = CDSet_ExtraInBeforeInsert
    AfterEdit = CDSet_ExtraInAfterEdit
    BeforePost = CDSet_ExtraInBeforePost
    BeforeDelete = CDSet_ExtraInBeforeDelete
    AfterDelete = CDSet_ExtraInAfterDelete
    OnNewRecord = CDSet_ExtraInNewRecord
    Parameters = <
      item
        Name = 'I_PUTIN_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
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
      
        ' select  A.LINE_NO                         A_LINE_NO           ,' +
        ' '
      
        '         A.ASSET_CLS                       A_ASSET_CLS         ,' +
        ' '
      
        '         A.MTR_CD                          A_MTR_CD            ,' +
        ' '
      
        '         A.MTR_SUBCD                       A_MTR_SUBCD         ,' +
        ' '
      
        '         C.MTR_NM_KOR                      C_MTR_NM_KOR        ,' +
        ' '
      
        '         C.SZ                              C_SZ                ,' +
        ' '
      
        '         C.UNT                             C_UNT               ,' +
        ' '
      
        '         C.ACCT_CD                         C_ACCT_CD           ,' +
        ' '
      
        '         isnull(A.QTY ,0)                  QTY                 ,' +
        ' '
      
        '         isnull(A.PRC ,0)                  PRC                 ,' +
        ' '
      
        '         isnull(A.PUTIN_MONY,0)            PUTIN_MONY          ,' +
        ' '
      
        '         A.MAKER_CD                        A_MAKER_CD          ,' +
        ' '
      
        '         B.VENDOR_CD                       B_VENDOR_CD         ,' +
        ' '
      
        '         B.PUTIN_DTE                       B_PUTIN_DTE         ,' +
        ' '
      
        '         isnull(B.TOT_MONY,0)              TOT_MONY            ,' +
        ' '
      
        '         isnull(B.MTR_CNT ,0)              MTR_CNT             ,' +
        ' '
      
        '         B.PUTIN_CLS_CD                    B_PUTIN_CLS_CD      ,' +
        ' '
      
        '         B.SLP_YN                          SLP_YN              ,' +
        ' '
      '         '#39' '#39'                            StateFlag           ,'
      
        '         isnull(D.B_M_STCK_QTY,0)          CURR_QTY            ,' +
        ' '
      
        '         case sign(A.QTY-D.B_M_STCK_QTY)                        ' +
        ' '
      '             when 1 then '#39'Y'#39
      '             else        '#39'N'#39
      
        '         end                               MoreThanCurrFlag     ' +
        ' '
      
        '   from GEMDPIDT A, GEMDPICT B,                                 ' +
        ' '
      
        '        GEMTCDIT C, GEMTSTDT D                                  ' +
        ' '
      
        '  Where A.PUTIN_CLS     = B.PUTIN_CLS                           ' +
        ' '
      
        '    and A.DEPT_CD       = B.DEPT_CD                             ' +
        ' '
      
        '    and A.YR            = B.YR                                  ' +
        ' '
      
        '    and A.SEQ           = B.SEQ                                 ' +
        ' '
      
        '    and A.ASSET_CLS     = C.ASSET_CLS                           ' +
        ' '
      
        '    and A.MTR_CD        = C.MTR_CD                              ' +
        ' '
      
        '    and A.MTR_SUBCD     = C.MTR_SUBCD                           ' +
        ' '
      
        '    and A.ASSET_CLS    *= D.ASSET_CLS                           ' +
        ' '
      
        '    and A.MTR_CD       *= D.MTR_CD                              ' +
        ' '
      
        '    and A.MTR_SUBCD    *= D.MTR_SUBCD                           ' +
        ' '
      '    and B.PUTIN_CLS_CD  IN ('#39'1'#39','#39'9'#39')'
      '    and C.BUY_REQ_YN    = '#39'Y'#39'                                  '
      
        '    and A.PUTIN_CLS     =:I_PUTIN_CLS                           ' +
        ' '
      
        '    and A.DEPT_CD       =:I_DEPT_CD                             ' +
        ' '
      
        '    and A.YR            =:I_YR                                  ' +
        ' '
      
        '    and A.SEQ           =:I_SEQ                                 ' +
        ' '
      
        '    and B.PUTIN_DTE    *= D.DTE                                 ' +
        ' '
      
        ' order by A.LINE_NO                                             ' +
        ' ')
    Left = 192
    Top = 184
    object CDSet_ExtraInA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_ExtraInA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSet_ExtraInA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSet_ExtraInA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSet_ExtraInC_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_ExtraInC_SZ: TStringField
      FieldName = 'C_SZ'
      Size = 40
    end
    object CDSet_ExtraInC_UNT: TStringField
      FieldName = 'C_UNT'
      Size = 4
    end
    object CDSet_ExtraInC_ACCT_CD: TStringField
      FieldName = 'C_ACCT_CD'
      Size = 9
    end
    object CDSet_ExtraInQTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_ExtraInPRC: TBCDField
      FieldName = 'PRC'
      DisplayFormat = '#,##0.##'
      Precision = 17
      Size = 3
    end
    object CDSet_ExtraInPUTIN_MONY: TBCDField
      FieldName = 'PUTIN_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_ExtraInA_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
      Size = 5
    end
    object CDSet_ExtraInB_VENDOR_CD: TStringField
      FieldName = 'B_VENDOR_CD'
      Size = 5
    end
    object CDSet_ExtraInB_PUTIN_DTE: TStringField
      FieldName = 'B_PUTIN_DTE'
      Size = 10
    end
    object CDSet_ExtraInTOT_MONY: TBCDField
      FieldName = 'TOT_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_ExtraInMTR_CNT: TIntegerField
      FieldName = 'MTR_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet_ExtraInB_PUTIN_CLS_CD: TStringField
      FieldName = 'B_PUTIN_CLS_CD'
      Size = 1
    end
    object CDSet_ExtraInSLP_YN: TStringField
      FieldName = 'SLP_YN'
      Size = 1
    end
    object CDSet_ExtraInStateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 1
    end
    object CDSet_ExtraInCURR_QTY: TBCDField
      FieldName = 'CURR_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_ExtraInMoreThanCurrFlag: TStringField
      FieldName = 'MoreThanCurrFlag'
      Size = 1
    end
    object CDSet_ExtraInIP_SEQ: TIntegerField
      FieldName = 'IP_SEQ'
    end
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 240
    Top = 336
  end
  object CDSet_Cloned: TADOQuery
    LockType = ltReadOnly
    Parameters = <>
    Left = 464
    Top = 272
  end
end
