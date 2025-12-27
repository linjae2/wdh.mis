object GE2101S0: TGE2101S0
  Left = 160
  Top = 228
  BorderStyle = bsSingle
  Caption = 'GE2101S0  '#51116#44256#51088#49328' '#51068#48152#44228#50557' '#44396#47588#50836#44396' '#44288#47532
  ClientHeight = 612
  ClientWidth = 967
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
  object Label17: TLabel
    Left = 63
    Top = 14
    Width = 90
    Height = 13
    Caption = #44396#47588#50836#44396#48264#54840
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label18: TLabel
    Left = 296
    Top = 12
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label19: TLabel
    Left = 206
    Top = 12
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label20: TLabel
    Left = 365
    Top = 13
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label5: TLabel
    Left = 712
    Top = 56
    Width = 63
    Height = 13
    Caption = #54633#44228' '#44552#50529
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 967
    Height = 571
    Align = alClient
    Caption = 'K'
    TabOrder = 0
    object dbgd_ConAsk: TDBGrid
      Left = 1
      Top = 131
      Width = 965
      Height = 439
      Align = alClient
      DataSource = DS_OldQry
      FixedColor = 12176070
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColEnter = dbgd_ConAskColEnter
      OnColExit = dbgd_ConAskColExit
      OnKeyDown = dbgd_ConAskKeyDown
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'A_MTR_CD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 96
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MTR_SUBCD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Caption = 'SUB'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 34
          Visible = True
        end
        item
          Color = 13744781
          Expanded = False
          FieldName = 'C_MTR_NM_KOR'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932' '#54408' '#47749
          Width = 219
          Visible = True
        end
        item
          Color = 13744781
          Expanded = False
          FieldName = 'C_SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508' '#44201
          Width = 103
          Visible = True
        end
        item
          Color = 13744781
          Expanded = False
          FieldName = 'C_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 50
          Visible = True
        end
        item
          Color = 13744781
          Expanded = False
          FieldName = 'A_CASE_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #54252#51109
          Width = 51
          Visible = True
        end
        item
          Color = 13744781
          Expanded = False
          FieldName = 'A_CURR_STCK_QTY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #54788#51116#44256#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MGT_CLS'
          Title.Caption = #44288#47532#44400
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_REQ_QTY'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #50836#44396#49688#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 72
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_MAYB_PRC'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #52628#51221#45800#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 89
          Visible = True
        end
        item
          Color = 13744781
          Expanded = False
          FieldName = 'A_MONY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44552' '#50529
          Width = 107
          Visible = True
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
          FieldName = 'C_ACCT_CD'
          Title.Caption = #44228#51221#44284#47785
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'A_CONV_QTY'
          Title.Caption = #54872#49328#49688#47049
          Visible = False
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 965
      Height = 130
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 654
        Top = 80
        Width = 63
        Height = 13
        Caption = #47932#54408' '#44148#49688
      end
      object Label9: TLabel
        Left = 51
        Top = 17
        Width = 90
        Height = 13
        Caption = #44396#47588#50836#44396#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 238
        Top = 17
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label3: TLabel
        Left = 167
        Top = 17
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label4: TLabel
        Left = 297
        Top = 17
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label8: TLabel
        Left = 386
        Top = 53
        Width = 68
        Height = 13
        Caption = #50836#44396' '#51068#51088
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 654
        Top = 56
        Width = 63
        Height = 13
        Caption = #54633#44228' '#44552#50529
      end
      object Label7: TLabel
        Left = 73
        Top = 79
        Width = 68
        Height = 13
        Caption = #44396#47588' '#49324#50976
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 73
        Top = 50
        Width = 68
        Height = 13
        Caption = #51088#49328' '#48512#49436
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 654
        Top = 29
        Width = 63
        Height = 13
        Caption = #51217#49688' '#48264#54840
      end
      object Label11: TLabel
        Left = 654
        Top = 8
        Width = 84
        Height = 13
        Caption = #50696#49328#54633#51032#48264#54840
      end
      object Label12: TLabel
        Left = 73
        Top = 106
        Width = 68
        Height = 13
        Caption = #50696#49328' '#44396#48516
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object Label22: TLabel
        Left = 318
        Top = 106
        Width = 60
        Height = 13
        Caption = #50696#49328#54805#53468
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object Label14: TLabel
        Left = 500
        Top = 6
        Width = 40
        Height = 12
        Caption = 'EZ'#51204#49569
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label15: TLabel
        Left = 500
        Top = 26
        Width = 40
        Height = 12
        Caption = #48152'  '#47140
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object StaticText1: TStaticText
        Left = 145
        Top = 13
        Width = 13
        Height = 20
        BorderStyle = sbsSunken
        Caption = 'K'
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
      object stx_MtrCnt: TStaticText
        Left = 741
        Top = 76
        Width = 105
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 8
      end
      object Bbt_Search: TBitBtn
        Left = 384
        Top = 5
        Width = 89
        Height = 36
        Caption = ' '#51312#54924'(&F)'
        TabOrder = 1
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
      object ed_Yr: TEdit
        Left = 250
        Top = 13
        Width = 42
        Height = 21
        TabStop = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        Text = '2002'
      end
      object ed_Seq: TEdit
        Left = 310
        Top = 13
        Width = 47
        Height = 21
        TabStop = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 0
        OnKeyPress = ed_SeqKeyPress
      end
      object DBNavigator1: TDBNavigator
        Left = 1
        Top = 104
        Width = 963
        Height = 25
        DataSource = DS_OldQry
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
        Align = alBottom
        ConfirmDelete = False
        TabOrder = 9
        BeforeAction = DBNavigator1BeforeAction
      end
      object stx_SumMony: TStaticText
        Left = 741
        Top = 52
        Width = 105
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 10
      end
      object dtp_Dte: TDateTimePicker
        Left = 461
        Top = 48
        Width = 97
        Height = 21
        Date = 36241.627307523100000000
        Time = 36241.627307523100000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
        OnChange = dtp_DteChange
      end
      object ed_BuyRsn: TEdit
        Left = 144
        Top = 74
        Width = 500
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 100
        TabOrder = 6
        OnEnter = ed_BuyRsnEnter
        OnExit = ed_BuyRsnExit
        OnKeyPress = ed_BuyRsnKeyPress
      end
      object Combx_MgtDept: TComboBox
        Left = 144
        Top = 45
        Width = 73
        Height = 21
        Style = csSimple
        Enabled = False
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 4
        OnExit = Combx_MgtDeptExit
        OnKeyDown = Combx_MgtDeptKeyDown
      end
      object stx_Dept: TStaticText
        Left = 182
        Top = 14
        Width = 50
        Height = 19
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
      object ed_Dept: TEdit
        Left = 180
        Top = 13
        Width = 53
        Height = 21
        TabStop = False
        CharCase = ecUpperCase
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 3
        OnChange = ed_DeptChange
        OnExit = ed_DeptExit
        OnKeyDown = ed_DeptKeyDown
      end
      object dblcombx_hospi: TDBLookupComboBox
        Left = 144
        Top = 103
        Width = 149
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        TabOrder = 13
        Visible = False
      end
      object Combobox1: TComboBox
        Left = 387
        Top = 103
        Width = 145
        Height = 21
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 14
        Visible = False
        Items.Strings = (
          #45817#54644#45380#46020
          #51204#45380#46020#51060#50900#50529)
      end
      object Combx_MgtDeptnm: TComboBox
        Left = 219
        Top = 46
        Width = 138
        Height = 21
        Style = csDropDownList
        Color = clInfoBk
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 15
        OnClick = Combx_MgtDeptnmClick
      end
      object stx_MgtDeptNm: TStaticText
        Left = 219
        Top = 46
        Width = 139
        Height = 21
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 12
      end
      object Bbt_Cancel_Reason: TBitBtn
        Left = 566
        Top = 22
        Width = 26
        Height = 20
        BiDiMode = bdLeftToRight
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentBiDiMode = False
        ParentFont = False
        TabOrder = 16
        TabStop = False
        OnClick = Bbt_Cancel_ReasonClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          777777770070070070077770BB0BB0BB0BB07770BB0BB0BB0BB0777700700700
          70077770BB07777777777770BB07777777777770BBB07777777777770BBB0777
          7777777770BBB07777777700770BB077777770BB000BB077777770BBBBBBB077
          7777770BBBBB0777777777700000777777777777777777777777}
      end
      object ed_Trans_Result: TEdit
        Left = 544
        Top = 2
        Width = 47
        Height = 19
        TabStop = False
        AutoSize = False
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 17
        OnKeyPress = ed_SeqKeyPress
      end
      object ed_Cancel_Result: TEdit
        Left = 544
        Top = 22
        Width = 19
        Height = 19
        TabStop = False
        AutoSize = False
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 18
        OnKeyPress = ed_SeqKeyPress
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 571
    Width = 967
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 862
      Top = 2
      Width = 96
      Height = 35
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      TabStop = False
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
    object bbt_Save: TBitBtn
      Left = 765
      Top = 2
      Width = 96
      Height = 35
      Caption = #51200#51109'(&S)'
      TabOrder = 4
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
    object bbt_Insert: TBitBtn
      Left = 573
      Top = 2
      Width = 96
      Height = 35
      Caption = #52628#44032'(&N)'
      TabOrder = 2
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
    end
    object Bbt_Delete: TBitBtn
      Left = 669
      Top = 2
      Width = 96
      Height = 35
      Caption = #49325#51228'(&D)'
      TabOrder = 3
      TabStop = False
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
    object BitBtn6: TBitBtn
      Left = 13
      Top = 2
      Width = 124
      Height = 35
      Caption = #47932#54408#53076#46300' '#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      TabStop = False
      OnClick = BitBtn6Click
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
      Left = 147
      Top = 2
      Width = 96
      Height = 35
      Caption = #52636#47141'(&P)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = False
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
      Left = 243
      Top = 2
      Width = 96
      Height = 35
      Caption = #48120#47532#48372#44592
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = False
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
    object Bbt_Transmit: TBitBtn
      Left = 362
      Top = 2
      Width = 96
      Height = 35
      Caption = 'EZ'#51204#49569
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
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
    object bbt_EZ_Print: TBitBtn
      Left = 458
      Top = 2
      Width = 96
      Height = 35
      Caption = 'EZ'#52636#47141
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      TabStop = False
      OnClick = bbt_EZ_PrintClick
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
  object stx_AcptNo: TStaticText
    Left = 742
    Top = 28
    Width = 149
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = 14942207
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
    TabOrder = 2
  end
  object stx_BudAgreNo: TStaticText
    Left = 742
    Top = 4
    Width = 105
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = 14942207
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
    TabOrder = 3
  end
  object DS_OldQry: TDataSource
    DataSet = CDSet_OldQry
    Left = 200
    Top = 208
  end
  object DBSumList_Mony: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'A_MONY'
      end>
    DataSet = CDSet_OldQry
    SumListChanged = DBSumList_MonySumListChanged
    Left = 889
    Top = 57
  end
  object CDSet_OldQry: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_OldQryAfterOpen
    AfterClose = CDSet_OldQryAfterClose
    BeforeInsert = CDSet_OldQryBeforeInsert
    AfterEdit = CDSet_OldQryAfterEdit
    BeforePost = CDSet_OldQryBeforePost
    BeforeCancel = CDSet_OldQryBeforeCancel
    BeforeDelete = CDSet_OldQryBeforeDelete
    AfterDelete = CDSet_OldQryAfterDelete
    OnNewRecord = CDSet_OldQryNewRecord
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
        Size = 16
        Value = 0
      end>
    SQL.Strings = (
      ' select '
      '        A.ASSET_CLS               A_ASSET_CLS     ,   '
      '        A.MTR_CD                  A_MTR_CD        , '
      '        A.MTR_SUBCD               A_MTR_SUBCD     , '
      '        A.LINE_NO                 A_LINE_NO       , '
      '        A.DEPT_CD                 A_DEPT_CD       , '
      '        B.DTE                     B_DTE           , '
      '        A.REQ_DTE                 A_REQ_DTE       , '
      '        A.MGT_CLS                 A_MGT_CLS       , '
      '        B.BUY_REQ_RSN             B_BUY_REQ_RSN   , '
      '        isnull(B.TOT_MONY,0)      B_TOT_MONY      ,'
      '        B.MTR_CNT                 B_MTR_CNT       ,'
      '        C.MTR_NM_KOR              C_MTR_NM_KOR    ,'
      '        C.MGT_DEPT                C_MGT_DEPT      ,'
      '        C.SZ                      C_SZ            ,'
      '        C.UNT                     C_UNT           ,'
      '        C.ACCT_CD                 C_ACCT_CD       ,'
      '        A.CASE_UNT                A_CASE_UNT      ,'
      '        B.ACPTNO                  B_ACPTNO        ,'
      '        B.BUD_AGRE_NO             B_BUD_AGRE_NO   ,'
      '        A.CONV_QTY                A_CONV_QTY      ,'
      '        isnull(A.CURR_STCK_QTY,0) A_CURR_STCK_QTY ,'
      '        isnull(A.AUTH_QTY,0)      A_REQ_QTY       ,'
      '        isnull(A.MAYB_PRC,0)      A_MAYB_PRC      ,'
      '        isnull(A.MONY,0)          A_MONY          ,'
      '        convert(varchar,'#39#39')       StateFlag       ,'
      '        B.HOSPI                   B_HOSPI         ,'
      '        B.BUD_SEQNO               B_BUD_SEQNO'
      '   from GEBRDEST A, GEBRCMST B, GEMTCDIT C'
      '  Where A.BUY_CLS      =  B.BUY_CLS'
      '   And  A.DEPT_CD      =  B.DEPT_CD'
      '   And  A.YR           =  B.YR    '
      '   And  A.SEQ          =  B.SEQ '
      '   And  A.ASSET_CLS    =  C.ASSET_CLS'
      '   And  A.MTR_CD       =  C.MTR_CD  '
      '   And  A.MTR_SUBCD    =  C.MTR_SUBCD'
      '   And  C.BUY_REQ_YN   =  '#39'Y'#39'   '
      '   And  B.REG_CD       =  '#39'2'#39'                                  '
      '   And  B.BUY_REQ_CLS  =  '#39'1'#39'                                  '
      '   And  A.BUY_CLS      =  '#39'K'#39
      '   And  A.DEPT_CD      = :I_DEPT_CD'
      '   And  A.YR           = :I_YR'
      '   And  A.SEQ          = :I_SEQ')
    Left = 136
    Top = 208
    object CDSet_OldQryA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSet_OldQryA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSet_OldQryA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSet_OldQryA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_OldQryA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
      Size = 5
    end
    object CDSet_OldQryB_DTE: TStringField
      FieldName = 'B_DTE'
      Size = 10
    end
    object CDSet_OldQryA_REQ_DTE: TStringField
      FieldName = 'A_REQ_DTE'
      Size = 10
    end
    object CDSet_OldQryA_MGT_CLS: TStringField
      FieldName = 'A_MGT_CLS'
      Size = 4
    end
    object CDSet_OldQryB_BUY_REQ_RSN: TStringField
      FieldName = 'B_BUY_REQ_RSN'
      Size = 50
    end
    object CDSet_OldQryB_TOT_MONY: TBCDField
      FieldName = 'B_TOT_MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet_OldQryB_MTR_CNT: TIntegerField
      FieldName = 'B_MTR_CNT'
    end
    object CDSet_OldQryC_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_OldQryC_MGT_DEPT: TStringField
      FieldName = 'C_MGT_DEPT'
      Size = 5
    end
    object CDSet_OldQryC_SZ: TStringField
      FieldName = 'C_SZ'
      Size = 40
    end
    object CDSet_OldQryC_UNT: TStringField
      FieldName = 'C_UNT'
      Size = 4
    end
    object CDSet_OldQryC_ACCT_CD: TStringField
      FieldName = 'C_ACCT_CD'
      Size = 5
    end
    object CDSet_OldQryA_CASE_UNT: TStringField
      FieldName = 'A_CASE_UNT'
      Size = 4
    end
    object CDSet_OldQryB_ACPTNO: TStringField
      FieldName = 'B_ACPTNO'
      Size = 15
    end
    object CDSet_OldQryB_BUD_AGRE_NO: TStringField
      FieldName = 'B_BUD_AGRE_NO'
      Size = 15
    end
    object CDSet_OldQryA_CONV_QTY: TBCDField
      FieldName = 'A_CONV_QTY'
      DisplayFormat = '###,##0.##'
      Precision = 10
      Size = 0
    end
    object CDSet_OldQryA_CURR_STCK_QTY: TBCDField
      FieldName = 'A_CURR_STCK_QTY'
      DisplayFormat = '###,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_OldQryA_REQ_QTY: TBCDField
      FieldName = 'A_REQ_QTY'
      DisplayFormat = '###,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_OldQryA_MAYB_PRC: TBCDField
      FieldName = 'A_MAYB_PRC'
      DisplayFormat = '###,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_OldQryA_MONY: TBCDField
      FieldName = 'A_MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet_OldQryStateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 30
    end
    object CDSet_OldQryB_HOSPI: TStringField
      FieldName = 'B_HOSPI'
      Size = 1
    end
    object CDSet_OldQryB_BUD_SEQNO: TIntegerField
      FieldName = 'B_BUD_SEQNO'
    end
  end
  object CDSet_Cloned: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 368
    Top = 208
  end
  object CDSet_NewQry: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 112
    Top = 280
  end
end
