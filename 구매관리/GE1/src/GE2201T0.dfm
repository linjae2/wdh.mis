object GE2201S0: TGE2201S0
  Left = 240
  Top = 254
  BorderStyle = bsSingle
  Caption = 'GE2201S0  '#45225#54408#51648#49884#49436' '#44288#47532
  ClientHeight = 654
  ClientWidth = 1042
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label12: TLabel
    Left = 48
    Top = 21
    Width = 72
    Height = 12
    Caption = #51077#44256#51648#49884#48264#54840
  end
  object Label14: TLabel
    Left = 281
    Top = 19
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Label15: TLabel
    Left = 191
    Top = 19
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Label16: TLabel
    Left = 353
    Top = 20
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 1042
    Height = 602
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 2
    Caption = ' '
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 3
      Top = 595
      Width = 1036
      Height = 4
      Cursor = crVSplit
      Align = alBottom
      Beveled = True
    end
    object dbgd_SendOrder: TDBGrid
      Left = 3
      Top = 142
      Width = 1036
      Height = 342
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS_SendOrder
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgd_SendOrderColExit
      OnEditButtonClick = dbgd_SendOrderEditButtonClick
      OnEnter = dbgd_SendOrderEnter
      OnKeyDown = dbgd_SendOrderKeyDown
      Columns = <
        item
          Expanded = False
          FieldName = 'A_MTR_CD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 69
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MTR_SUBCD'
          Title.Alignment = taCenter
          Title.Caption = 'SUB'
          Width = 21
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'C_MTR_NM_KOR'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 193
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'C_SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 69
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14013909
          Expanded = False
          FieldName = 'C_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 58
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'CASE_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #54252#51109#45800#50948
          Visible = False
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'D_CURR_STCK_QTY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #54788#51116#44256
          Width = 48
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'D_SOME_STCK'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51201#51221#51116#44256
          Width = 49
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'D_MON_AVR_USE'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #50900#49324#50857#47049
          Width = 51
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_CONT_POINT_QTY'
          Title.Alignment = taCenter
          Title.Caption = #51452#47928#49688#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 54
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'A_PRC'
          Title.Alignment = taCenter
          Title.Caption = #45800#44032
          Width = 67
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'A_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 93
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'caPRE_NON_IN_QTY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48120#51077#44256
          Width = 43
          Visible = True
        end
        item
          Color = 14013909
          Expanded = False
          FieldName = 'EZTRAN'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 19
          Visible = True
        end
        item
          ButtonStyle = cbsEllipsis
          Color = 15794160
          Expanded = False
          FieldName = 'C_ACCT_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clGreen
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 69
          Visible = True
        end
        item
          Color = 15794160
          Expanded = False
          FieldName = 'BUD_Money'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clGreen
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 88
          Visible = True
        end>
    end
    object Panel2: TPanel
      Left = 3
      Top = 3
      Width = 1036
      Height = 116
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 377
        Top = 67
        Width = 54
        Height = 12
        Caption = #47932#54408' '#44148#49688
      end
      object Label13: TLabel
        Left = 17
        Top = 18
        Width = 54
        Height = 12
        Caption = #44288#47532' '#48512#49436
      end
      object Label8: TLabel
        Left = 377
        Top = 18
        Width = 54
        Height = 12
        Caption = #48156#54665' '#51068#51088
      end
      object Label6: TLabel
        Left = 377
        Top = 43
        Width = 54
        Height = 12
        Caption = #54633#44228' '#44552#50529
      end
      object Label5: TLabel
        Left = 17
        Top = 67
        Width = 54
        Height = 12
        Caption = #45225#54408' '#51068#51088
      end
      object Label4: TLabel
        Left = 17
        Top = 43
        Width = 54
        Height = 12
        Caption = #44144' '#47000'  '#52376
      end
      object Label11: TLabel
        Left = 754
        Top = 18
        Width = 36
        Height = 12
        Caption = 'EZ'#51204#49569
      end
      object Label17: TLabel
        Left = 559
        Top = 18
        Width = 54
        Height = 12
        Caption = #51088#49328' '#44396#48516
      end
      object Label18: TLabel
        Left = 280
        Top = 0
        Width = 42
        Height = 12
        Caption = 'Label18'
        Visible = False
      end
      object stx_Dept: TStaticText
        Left = 636
        Top = 59
        Width = 54
        Height = 21
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = 'PHM'
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 11
      end
      object combx_MgtDept: TComboBox
        Left = 74
        Top = 14
        Width = 97
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 0
        OnClick = combx_MgtDeptClick
        OnExit = combx_MgtDeptClick
        OnKeyPress = combx_MgtDeptKeyPress
      end
      object dtp_SendDte: TDateTimePicker
        Left = 74
        Top = 63
        Width = 97
        Height = 20
        Date = 2958465.425363542000000000
        Time = 2958465.425363542000000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        OnChange = dtp_SendDteChange
      end
      object dtp_ConDte: TDateTimePicker
        Left = 435
        Top = 14
        Width = 99
        Height = 20
        Date = 36098.425363541670000000
        Time = 36098.425363541670000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
        OnChange = dtp_ConDteChange
      end
      object stx_MtrCnt: TStaticText
        Left = 435
        Top = 63
        Width = 97
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        ParentColor = False
        TabOrder = 4
      end
      object stx_SumMony: TStaticText
        Left = 435
        Top = 39
        Width = 97
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        ParentColor = False
        TabOrder = 5
      end
      object stx_MgtDeptNm: TStaticText
        Left = 173
        Top = 14
        Width = 155
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        ParentColor = False
        TabOrder = 6
      end
      object combx_Vendor: TComboBox
        Left = 74
        Top = 39
        Width = 97
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 1
        OnClick = combx_VendorExit
        OnEnter = combx_VendorEnter
        OnExit = combx_VendorExit
        OnKeyPress = combx_VendorKeyPress
      end
      object DBNavigator1: TDBNavigator
        Left = 1
        Top = 95
        Width = 1034
        Height = 20
        DataSource = DS_SendOrder
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
        Align = alBottom
        ConfirmDelete = False
        TabOrder = 7
      end
      object Panel3: TPanel
        Left = 553
        Top = 44
        Width = 315
        Height = 41
        BevelInner = bvLowered
        Color = 16769505
        TabOrder = 8
        object Label9: TLabel
          Left = 10
          Top = 13
          Width = 77
          Height = 15
          Caption = #45225#54408' '#48264#54840
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clPurple
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label23: TLabel
          Left = 243
          Top = 13
          Width = 8
          Height = 16
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label24: TLabel
          Left = 177
          Top = 13
          Width = 8
          Height = 16
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label25: TLabel
          Left = 110
          Top = 13
          Width = 8
          Height = 16
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object stxt_Cls: TLabel
          Left = 96
          Top = 9
          Width = 11
          Height = 24
          AutoSize = False
          Caption = 'R'
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object ed_Seq: TEdit
          Left = 255
          Top = 9
          Width = 52
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          TabOrder = 2
          OnKeyDown = ed_SeqKeyDown
        end
        object ed_Yr: TEdit
          Left = 189
          Top = 9
          Width = 52
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 1
          Text = '1999'
        end
        object ed_Dept: TEdit
          Left = 122
          Top = 9
          Width = 52
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          TabOrder = 0
          OnChange = ed_DeptChange
        end
      end
      object Bbt_Search: TBitBtn
        Left = 873
        Top = 48
        Width = 80
        Height = 37
        Caption = #51312#54924'(&F)'
        TabOrder = 9
        TabStop = False
        OnClick = Bbt_SearchClick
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
      object stx_VendorNm: TStaticText
        Left = 173
        Top = 63
        Width = 155
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        ParentColor = False
        TabOrder = 10
        Visible = False
      end
      object ed_Trans_Result: TStaticText
        Left = 793
        Top = 14
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        ParentColor = False
        TabOrder = 12
      end
      object bbt_allMtrcd: TBitBtn
        Left = 330
        Top = 42
        Width = 34
        Height = 43
        Hint = #44144#47000#52376#51032' '#45800#44032#44228#50557#46108' '#47932#54408#51204#52404#47484' '#46321#47197#54633#45768#45796'.'
        Caption = #51068#44292
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        WordWrap = True
        OnClick = bbt_allMtrcdClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000000
          055557777777777775F508888888888880557F5FFFFFFFFFF75F080000000000
          88057577777777775F755080FFFFFF05088057F7FFFFFF7575F70000000000F0
          F08077777777775757F70FFFFFFFFF0F008075F5FF5FF57577F750F00F00FFF0
          F08057F775775557F7F750FFFFFFFFF0F08057FF5555555757F7000FFFFFFFFF
          0000777FF5FFFFF577770900F00000F000907F775777775777F7090FFFFFFFFF
          00907F7F555555557757000FFFFFFFFF0F00777F5FFF5FF57F77550F000F00FF
          0F05557F777577557F7F550FFFFFFFFF0005557F555FFFFF7775550FFF000000
          05555575FF777777755555500055555555555557775555555555}
        Layout = blGlyphBottom
        Margin = 1
        NumGlyphs = 2
      end
      object combx_vendornm: TComboBox
        Left = 173
        Top = 39
        Width = 157
        Height = 20
        DropDownCount = 15
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 14
        OnClick = combx_vendornmClick
        OnEnter = combx_VendorEnter
        OnExit = combx_vendornmClick
        OnKeyDown = combx_vendornmKeyDown
      end
      object Combx_AsstCls: TComboBox
        Left = 616
        Top = 14
        Width = 39
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        MaxLength = 1
        TabOrder = 15
        Text = '1'
        OnChange = Combx_AsstClsChange
        OnClick = Combx_AsstClsChange
        OnExit = Combx_AsstClsExit
        Items.Strings = (
          '1'
          '4')
      end
      object stx_AsstCls: TStaticText
        Left = 657
        Top = 14
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        ParentColor = False
        TabOrder = 16
      end
    end
    object mmCOMMENTS: TMemo
      Left = 3
      Top = 514
      Width = 1036
      Height = 81
      Align = alBottom
      BorderStyle = bsNone
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        '')
      TabOrder = 2
    end
    object Panel4: TPanel
      Left = 3
      Top = 119
      Width = 1036
      Height = 23
      Align = alTop
      Alignment = taLeftJustify
      BorderWidth = 8
      Caption = 
        #47932#54408#53076#46300#50640' '#46384#47480' '#54644#45817' '#48516#44592#51032' '#44228#51221#44284#47785#48324' '#50696#49328#48176#51221#51092#50529' '#48276#50948#45236#50640#49436' '#45225#54408#51648#49884#47484' '#51089#49457#54616#49892' '#49688' '#51080#49845#45768#45796'.('#51088#49464#54620' '#49324#54637#51008' '#44592#54925 +
        #44221#50689#54016#51004#47196' '#47928#51032' '#48148#46989#45768#45796'.)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 24064
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object pnlComments: TPanel
      Left = 3
      Top = 484
      Width = 1036
      Height = 30
      Align = alBottom
      Alignment = taLeftJustify
      Caption = '  '#52280#44256#49324#54637'(EZ'#51204#49569#49884' '#50629#52404#52280#51312' '#45236#50857')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 602
    Width = 1042
    Height = 52
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object Label7: TLabel
      Left = 390
      Top = 28
      Width = 6
      Height = 12
      Caption = '-'
    end
    object Label3: TLabel
      Left = 581
      Top = 28
      Width = 6
      Height = 12
      Caption = '~'
    end
    object Label2: TLabel
      Left = 455
      Top = 28
      Width = 6
      Height = 12
      Caption = '-'
    end
    object Label10: TLabel
      Left = 514
      Top = 28
      Width = 6
      Height = 12
      Caption = '-'
    end
    object BitBtn8: TBitBtn
      Left = 819
      Top = 6
      Width = 76
      Height = 41
      Caption = #51200#51109'(&S)'
      TabOrder = 4
      OnClick = BitBtn8Click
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
      Left = 895
      Top = 6
      Width = 77
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
    object bbt_Delete: TBitBtn
      Left = 741
      Top = 6
      Width = 78
      Height = 41
      Caption = #49325#51228'(&D)'
      TabOrder = 1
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
    object cbx_SeqDelete: TCheckBox
      Left = 374
      Top = 5
      Width = 187
      Height = 17
      Caption = #45225#54408#48264#54840'(from ~ to)'#49325#51228
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object Bbt_Preview: TBitBtn
      Left = 90
      Top = 5
      Width = 90
      Height = 41
      Caption = #52636' '#47141
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = Bbt_PreviewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333FFF333333333333000333333333
        3333777FFF3FFFFF33330B000300000333337F777F777773F333000E00BFBFB0
        3333777F773333F7F333000E0BFBF0003333777F7F3337773F33000E0FBFBFBF
        0333777F7F3333FF7FFF000E0BFBF0000003777F7F3337777773000E0FBFBFBF
        BFB0777F7F33FFFFFFF7000E0BF000000003777F7FF777777773000000BFB033
        33337777773FF733333333333300033333333333337773333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object bbt_Insert: TBitBtn
      Left = 663
      Top = 6
      Width = 78
      Height = 41
      Caption = #52628#44032'(&N)'
      TabOrder = 5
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
    object ed_YrDelete: TEdit
      Left = 465
      Top = 24
      Width = 46
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      ParentFont = False
      TabOrder = 6
      Text = '2005'
    end
    object StaticText1: TStaticText
      Left = 374
      Top = 24
      Width = 13
      Height = 20
      BorderStyle = sbsSunken
      Caption = 'R'
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 7
    end
    object ed_DeptDelete: TEdit
      Left = 400
      Top = 24
      Width = 52
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 8
    end
    object ned_FromSeq: TNumEdit
      Left = 524
      Top = 24
      Width = 49
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
      Text = '0'
      ErrorMessage = '[No Text]'
    end
    object ned_ToSeq: TNumEdit
      Left = 594
      Top = 24
      Width = 49
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
      Text = '0'
      ErrorMessage = '[No Text]'
    end
    object Bbt_Transmit: TBitBtn
      Left = 180
      Top = 5
      Width = 90
      Height = 41
      Caption = 'EZ'#51204#49569
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnClick = Bbt_TransmitClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
    end
    object Bbt_Cancle: TBitBtn
      Left = 270
      Top = 5
      Width = 90
      Height = 41
      Caption = #51204#49569#52712#49548
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      OnClick = Bbt_CancleClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF33339993707399933333773337F3777FF3399933000339
        9933377333777F3377F3399333707333993337733337333337FF993333333333
        399377F33333F333377F993333303333399377F33337FF333373993333707333
        333377F333777F333333993333101333333377F333777F3FFFFF993333000399
        999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
        99933773FF777F3F777F339993707399999333773F373F77777F333999999999
        3393333777333777337333333999993333333333377777333333}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 3
      Top = 5
      Width = 90
      Height = 41
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 13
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
  object DS_SendOrder: TDataSource
    DataSet = CDSet_SendOrder
    Left = 160
    Top = 192
  end
  object DS_MtrQry: TDataSource
    DataSet = CDSet_MtrQry
    Left = 164
    Top = 228
  end
  object DBSumList_Mony: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'A_MONY'
      end>
    DataSet = CDSet_SendOrder
    SumListChanged = DBSumList_MonySumListChanged
    Left = 163
    Top = 263
  end
  object CDSet_Cloned: TADOQuery
    Parameters = <>
    Left = 120
    Top = 256
  end
  object CDSet_SendOrder: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_SendOrderAfterOpen
    BeforeInsert = CDSet_SendOrderBeforeInsert
    AfterEdit = CDSet_SendOrderAfterEdit
    BeforePost = CDSet_SendOrderBeforePost
    BeforeCancel = CDSet_SendOrderBeforeCancel
    BeforeDelete = CDSet_SendOrderBeforeDelete
    AfterDelete = CDSet_SendOrderAfterDelete
    OnCalcFields = CDSet_SendOrderCalcFields
    OnNewRecord = CDSet_SendOrderNewRecord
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
      'select       '
      ' A.DEPT_CD    A_DEPT_CD   ,'
      ' A.LINE_NO    A_LINE_NO   ,'
      ' A.ASSET_CLS  A_ASSET_CLS   ,'
      ' A.MTR_CD   A_MTR_CD  ,'
      ' A.MTR_SUBCD  A_MTR_SUBCD   ,'
      ' A.CASE_UNT   CASE_UNT   ,'
      ' C.MTR_NM_KOR   C_MTR_NM_KOR  ,'
      ' C.SZ   C_SZ  ,'
      ' C.UNT    C_UNT   ,'
      ' C.ACCT_CD    C_ACCT_CD   ,'
      ' C.MAKER_CD   C_MAKER_CD  ,'
      ' isnull(A.PRC ,0)   A_PRC   ,'
      ' 0.0    D_CURR_STCK_QTY ,'
      ' isnull(D.SOME_STCK ,0) D_SOME_STCK   ,'
      ' isnull(D.MON_AVR_USE ,0) D_MON_AVR_USE ,'
      ' isnull(A.CONT_POINT_QTY ,0)  A_CONT_POINT_QTY  ,'
      ' isnull(A.CONV_QTY ,0)  A_CONV_QTY  ,'
      ' (A.CONT_POINT_QTY-A.PUTIN_SUM_QTY) NON_IN_QTY  ,'
      ' isnull(A.PUTIN_SUM_QTY ,0) PUTIN_SUM_QTY ,'
      ' A.PUTIN_END_YN   A_PUTIN_END_YN  ,'
      ' isnull(A.MONY, 0)  A_MONY  ,'
      ' B.VENDOR_CD    B_VENDOR_CD ,'
      ' B.MTR_CNT    B_MTR_CNT ,'
      ' B.CONT_DTE   B_CONT_DTE  ,'
      ' B.CONT_EDTE    B_CONT_EDTE ,'
      ' B.COMMENTS     COMMENTS    ,'
      ' '#39' '#39'    StateFlag,'
      ' '#39'N'#39'           EZTRAN  '
      '  from GECDDETT A,GECDCMNT B, GEMTCDIT C, GEMDPSRT D '
      ' Where A.CONT_SEND_CD = B.CONT_SEND_CD   '
      '  And  A.DEPT_CD  = B.DEPT_CD    '
      '  And  A.YR   = B.YR     '
      '  And  A.SEQ  = B.SEQ    '
      '  And  A.ASSET_CLS  = C.ASSET_CLS    '
      '  And  A.MTR_CD = C.MTR_CD   '
      '  And  A.MTR_SUBCD  = C.MTR_SUBCD    '
      '  And  A.ASSET_CLS  = D.ASSET_CLS    '
      '  And  A.MTR_CD = D.MTR_CD   '
      '  And  A.MTR_SUBCD  = D.MTR_SUBCD    '
      '  And  C.PRC_CONT_YN  = '#39'Y'#39'    '
      '  And  C.BUY_REQ_YN = '#39'Y'#39'    '
      '  And  A.CONT_SEND_CD = '#39'R'#39'    '
      '  And  A.DEPT_CD  = :I_DEPT_CD   '
      '  And  A.YR   = :I_YR    '
      '  And  A.SEQ  = :I_SEQ     ')
    Left = 121
    Top = 160
    object CDSet_SendOrderA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
      Size = 5
    end
    object CDSet_SendOrderA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_SendOrderC_ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'C_ACCT_CD'
      Size = 5
    end
    object CDSet_SendOrderA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSet_SendOrderA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSet_SendOrderA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSet_SendOrderC_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_SendOrderC_SZ: TStringField
      FieldName = 'C_SZ'
      Size = 30
    end
    object CDSet_SendOrderC_UNT: TStringField
      FieldName = 'C_UNT'
      Size = 4
    end
    object CDSet_SendOrderCASE_UNT: TStringField
      FieldName = 'CASE_UNT'
      Size = 4
    end
    object CDSet_SendOrderA_PRC: TBCDField
      DisplayWidth = 10
      FieldName = 'A_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 17
      Size = 3
    end
    object CDSet_SendOrderC_MAKER_CD: TStringField
      FieldName = 'C_MAKER_CD'
      Size = 5
    end
    object CDSet_SendOrderD_CURR_STCK_QTY: TBCDField
      FieldName = 'D_CURR_STCK_QTY'
      DisplayFormat = '#,##0'
      Precision = 2
      Size = 1
    end
    object CDSet_SendOrderD_SOME_STCK: TBCDField
      FieldName = 'D_SOME_STCK'
      Precision = 12
      Size = 2
    end
    object CDSet_SendOrderD_MON_AVR_USE: TBCDField
      FieldName = 'D_MON_AVR_USE'
      Precision = 12
      Size = 2
    end
    object CDSet_SendOrderA_CONT_POINT_QTY: TBCDField
      FieldName = 'A_CONT_POINT_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_SendOrderA_CONV_QTY: TBCDField
      FieldName = 'A_CONV_QTY'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet_SendOrderNON_IN_QTY: TBCDField
      FieldName = 'NON_IN_QTY'
      DisplayFormat = '#,##0'
      Precision = 13
      Size = 2
    end
    object CDSet_SendOrderPUTIN_SUM_QTY: TBCDField
      FieldName = 'PUTIN_SUM_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_SendOrderA_PUTIN_END_YN: TStringField
      FieldName = 'A_PUTIN_END_YN'
      Size = 1
    end
    object CDSet_SendOrderA_MONY: TBCDField
      FieldName = 'A_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet_SendOrderB_VENDOR_CD: TStringField
      FieldName = 'B_VENDOR_CD'
      Size = 5
    end
    object CDSet_SendOrderB_MTR_CNT: TIntegerField
      FieldName = 'B_MTR_CNT'
    end
    object CDSet_SendOrderB_CONT_DTE: TStringField
      FieldName = 'B_CONT_DTE'
      Size = 10
    end
    object CDSet_SendOrderB_CONT_EDTE: TStringField
      FieldName = 'B_CONT_EDTE'
      Size = 10
    end
    object CDSet_SendOrderStateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 1
    end
    object CDSet_SendOrderCOMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 1000
    end
    object CDSet_SendOrdercaPRE_NON_IN_QTY: TFloatField
      FieldKind = fkCalculated
      FieldName = 'caPRE_NON_IN_QTY'
      Calculated = True
    end
    object CDSet_SendOrderEZTRAN: TStringField
      DisplayLabel = 'EZ'
      FieldName = 'EZTRAN'
      Size = 1
    end
    object CDSet_SendOrderBUD_Money: TFloatField
      DisplayLabel = #48176#51221#51092#50529
      FieldKind = fkCalculated
      FieldName = 'BUD_Money'
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' select  A.ASSET_CLS               A_ASSET_CLS    ,'
      '         A.MTR_CD                  A_MTR_CD       ,'
      '         A.MTR_SUBCD               A_MTR_SUBCD    ,'
      '         A.MTR_NM_KOR              A_MTR_NM_KOR   ,'
      '         A.SZ                      A_SZ           ,'
      '         A.UNT                     A_UNT          ,'
      '         A.CASE_UNT                CASE_UNT       ,'
      '         A.MAKER_CD                A_MAKER_CD     ,'
      '         A.ACCT_CD                 A_ACCT_CD      ,'
      '         A.LST_PRC                  PRC  ,'
      '         A.CONV_QTY                A_CONV_QTY     ,'
      '         isnull(C.SOME_STCK,0)     B_SOME_STCK    ,'
      '         isnull(C.MON_AVR_USE,0)   B_MON_AVR_USE  ,'
      '         B.B_M_STCK_QTY            B_CURR_STCK_QTY '
      ' From    GEMTCDIT A, GEMTSTDT B, GEMDPSRT C        '
      ' Where   A.ASSET_CLS = B.ASSET_CLS                 '
      '   And A.MTR_CD       = B.MTR_CD                   '
      '   And A.MTR_SUBCD    = B.MTR_SUBCD                '
      '   And B.ASSET_CLS    = C.ASSET_CLS                '
      '   And B.MTR_CD       = C.MTR_CD                   '
      '   And B.MTR_SUBCD    = C.MTR_SUBCD                '
      '   And A.ASSET_CLS    = '#39'1'#39'                      '
      '   And A.MTR_CD        = :I_MTR_CD                  '
      '   And A.MTR_SUBCD    = :I_MTR_SUBCD               '
      '   And A.VENDOR_CD    = :I_VENDOR_CD               '
      '   And A.PRC_CONT_YN  = '#39'Y'#39'                      '
      '   And A.BUY_REQ_YN   = '#39'Y'#39'                      '
      ' And  B.DTE         = (Select max(AA.DTE)               '
      '                         from GEMTSTDT AA               '
      '                        where AA.ASSET_CLS = A.ASSET_CLS'
      '                          And AA.MTR_CD    = A.MTR_CD   '
      '                          And AA.MTR_SUBCD = A.MTR_SUBCD'
      '                          And AA.DTE       <= :I_DTE   )'
      '                                                        ')
    Left = 120
    Top = 192
  end
  object CDSet_GetCurrQty: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 120
    Top = 224
  end
end
