object GC3130S: TGC3130S
  Left = 2511
  Top = 318
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GC3130S '#50696#44552' '#45824#52404#44208#51032#49436#44288#47532
  ClientHeight = 618
  ClientWidth = 1264
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object panel5: TPanel
    Left = 0
    Top = 0
    Width = 1264
    Height = 63
    Align = alTop
    TabOrder = 0
    object pn_input: TPanel
      Left = 10
      Top = 11
      Width = 356
      Height = 43
      TabOrder = 0
      object Label4: TLabel
        Left = 21
        Top = 15
        Width = 48
        Height = 12
        Caption = #44208#51032#48264#54840
      end
      object Label1: TLabel
        Left = 202
        Top = 15
        Width = 48
        Height = 12
        Caption = #50696#44552#45824#52404
      end
      object ed_seqno: TEdit
        Left = 260
        Top = 12
        Width = 38
        Height = 21
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 3
        ParentFont = False
        TabOrder = 1
        OnChange = ed_seqnoChange
        OnKeyDown = ed_seqnoKeyDown
      end
      object dtp_fisdte: TDateTimePicker
        Left = 80
        Top = 12
        Width = 102
        Height = 20
        Date = 36271.357595370370000000
        Time = 36271.357595370370000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnChange = dtp_fisdteChange
      end
      object ed_slpcd: TEdit
        Left = 183
        Top = 12
        Width = 17
        Height = 20
        TabStop = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
        Text = '7'
      end
      object bbt_list: TBitBtn
        Left = 300
        Top = 12
        Width = 27
        Height = 21
        Hint = #44208#51032#51068#51088#50640' '#45824#54620' '#50696#44552#45824#52404#44208#51032' '#52285#51012' '#48372#50668#51469#45768#45796'.'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = bbt_listClick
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
    object bbt_select: TBitBtn
      Left = 973
      Top = 10
      Width = 100
      Height = 35
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_selectClick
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
    object BitBtnReg: TBitBtn
      Left = 1076
      Top = 9
      Width = 99
      Height = 36
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #49888#44508#46321#47197
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnRegClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
        333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
        0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
        0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
        33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
        B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
        3BB33773333773333773B333333B3333333B7333333733333337}
      NumGlyphs = 2
    end
  end
  object pn_sgd_title: TPanel
    Left = 371
    Top = 3
    Width = 114
    Height = 18
    Caption = #51204' '#54364' '#48264' '#54840
    TabOrder = 3
    Visible = False
  end
  object Panel2: TPanel
    Left = 0
    Top = 63
    Width = 1264
    Height = 506
    Align = alClient
    TabOrder = 1
    object pn_data: TPanel
      Left = 1
      Top = 1
      Width = 1262
      Height = 108
      Align = alTop
      TabOrder = 0
      object Bevel1: TBevel
        Left = 570
        Top = 59
        Width = 423
        Height = 21
        Style = bsRaised
      end
      object Label7: TLabel
        Left = 611
        Top = 63
        Width = 78
        Height = 12
        Caption = #52264#48320#44208#51032#44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 41
        Top = 62
        Width = 48
        Height = 12
        Caption = #51201'    '#50836
      end
      object Label6: TLabel
        Left = 41
        Top = 39
        Width = 48
        Height = 12
        Caption = #45812#45817#48512#49436
      end
      object Label3: TLabel
        Left = 41
        Top = 16
        Width = 48
        Height = 12
        Caption = #49324' '#50629' '#51109
        Color = clBtnFace
        ParentColor = False
      end
      object Label8: TLabel
        Left = 744
        Top = 63
        Width = 78
        Height = 12
        Caption = #45824#48320#44208#51032#44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label9: TLabel
        Left = 908
        Top = 63
        Width = 26
        Height = 12
        Caption = #52264#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl_copyacct: TLabel
        Left = 41
        Top = 84
        Width = 48
        Height = 12
        Caption = #44592#48376#44228#51340
        Visible = False
      end
      object pn_csum: TPanel
        Left = 713
        Top = 81
        Width = 140
        Height = 21
        Alignment = taRightJustify
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = 14737632
        Enabled = False
        TabOrder = 7
      end
      object ed_hospi: TEdit
        Left = 102
        Top = 12
        Width = 55
        Height = 20
        CharCase = ecUpperCase
        Color = 14737632
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 1
        TabOrder = 0
        OnChange = ed_hospiChange
      end
      object ed_dept: TEdit
        Left = 102
        Top = 35
        Width = 55
        Height = 20
        CharCase = ecUpperCase
        Color = 14737632
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 2
        OnChange = ed_deptChange
      end
      object ed_comments: TEdit
        Left = 102
        Top = 58
        Width = 428
        Height = 20
        Color = 14737632
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        OnExit = ed_commentsExit
      end
      object pn_dsum: TPanel
        Left = 571
        Top = 81
        Width = 141
        Height = 21
        Alignment = taRightJustify
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = 14737632
        Enabled = False
        TabOrder = 6
      end
      object pn_rslt: TPanel
        Left = 854
        Top = 81
        Width = 140
        Height = 21
        Alignment = taRightJustify
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = 14737632
        Enabled = False
        TabOrder = 8
      end
      object ed_copyacct: TEdit
        Left = 102
        Top = 81
        Width = 256
        Height = 20
        Color = 14737632
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
        Visible = False
        OnExit = ed_copyacctExit
      end
      object dblCombx_hospi: TDBLookupComboBox
        Left = 157
        Top = 12
        Width = 201
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS18
        TabOrder = 1
        OnClick = dblCombx_hospiClick
      end
      object dblCombx_dept_cd: TDBLookupComboBox
        Left = 157
        Top = 36
        Width = 201
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 3
        OnClick = dblCombx_dept_cdClick
      end
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 150
      Width = 1262
      Height = 355
      Align = alClient
      Color = 14737632
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'caRecNo'
          Title.Alignment = taCenter
          Title.Caption = #54665
          Width = 23
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCNO'
          Title.Alignment = taCenter
          Title.Caption = #44228#51340#48264#54840
          Width = 137
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#44284#47785
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acct_cdnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#44284#47785#47749
          Width = 135
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acc_funds_kndnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #51088#44552#51333#47448
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SVG_TRS_CD'
          Title.Caption = #53076#46300
          Width = 31
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'svg_trs_cdnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #50696#44552#52376#47532#44396#48516
          Width = 126
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52264#48320#44552#50529
          Width = 119
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'C_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#48320#44552#50529
          Width = 117
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'COMMENTS'
          Title.Alignment = taCenter
          Title.Caption = #51201#50836
          Width = 419
          Visible = True
        end>
    end
    object Panel1: TPanel
      Left = 23
      Top = 198
      Width = 264
      Height = 137
      Enabled = False
      TabOrder = 1
      Visible = False
      object DBLookupComboBox1: TDBLookupComboBox
        Left = 12
        Top = 41
        Width = 101
        Height = 20
        Color = clWhite
        DataField = 'acc_funds_kndnm_lk'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 0
        TabStop = False
      end
      object DBLookupComboBox2: TDBLookupComboBox
        Left = 12
        Top = 63
        Width = 101
        Height = 20
        Color = clWhite
        DataField = 'acc_svg_nm_lk'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 1
        TabStop = False
      end
      object DBLookupComboBox3: TDBLookupComboBox
        Left = 12
        Top = 85
        Width = 101
        Height = 20
        Color = clWhite
        DataField = 'acc_banknm_lk'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
        TabStop = False
      end
      object dbed_acc_seqno: TDBEdit
        Left = 12
        Top = 106
        Width = 101
        Height = 20
        TabStop = False
        Color = clWhite
        DataField = 'ACC_SEQNO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 3
      end
      object dbed_acc_funds_knd: TDBEdit
        Left = 156
        Top = 36
        Width = 100
        Height = 20
        TabStop = False
        DataField = 'ACC_FUNDS_KND_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        Visible = False
      end
      object dbed_acc_svgcd: TDBEdit
        Left = 156
        Top = 60
        Width = 100
        Height = 20
        TabStop = False
        DataField = 'ACC_SVG_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
        Visible = False
      end
      object dbed_acc_bnkcd: TDBEdit
        Left = 156
        Top = 84
        Width = 100
        Height = 20
        TabStop = False
        DataField = 'ACC_BANK_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 6
        Visible = False
      end
      object dbed_acc_acctcd: TDBEdit
        Left = 155
        Top = 108
        Width = 101
        Height = 20
        TabStop = False
        DataField = 'ACC_ACCT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 7
        Visible = False
      end
      object Edit1: TEdit
        Left = 8
        Top = 8
        Width = 241
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 8
        Text = #50696#44552#44592#48376#51221#48372'('#47749#52845', '#53076#46300') hide'
      end
    end
    object sgd_accnolist: TStringGrid
      Left = 317
      Top = 203
      Width = 509
      Height = 118
      TabStop = False
      ColCount = 6
      DefaultColWidth = 60
      DefaultRowHeight = 18
      RowCount = 6
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      TabOrder = 3
      Visible = False
      OnDblClick = sgd_accnolistDblClick
      OnExit = sgd_accnolistExit
      OnKeyDown = sgd_accnolistKeyDown
      ColWidths = (
        8
        76
        134
        120
        87
        57)
    end
    object pn_SubJob: TPanel
      Left = 1
      Top = 109
      Width = 1262
      Height = 41
      Align = alTop
      Caption = '   '
      TabOrder = 4
      object bbt_Add: TBitBtn
        Left = 4
        Top = 3
        Width = 100
        Height = 35
        Hint = #44208#51032#49436#50640' '#54620#54665#51012' '#52628#44032#54633#45768#45796'.'
        Caption = #54665#52628#44032'&A'
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = bbt_AddClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333FF33333333FF333993333333300033377F3333333777333993333333
          300033F77FFF3333377739999993333333333777777F3333333F399999933333
          33003777777333333377333993333333330033377F3333333377333993333333
          3333333773333333333F333333333333330033333333F33333773333333C3333
          330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
          993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
          333333333337733333FF3333333C333330003333333733333777333333333333
          3000333333333333377733333333333333333333333333333333}
        NumGlyphs = 2
      end
      object bbt_RowDel: TBitBtn
        Left = 103
        Top = 3
        Width = 100
        Height = 35
        Hint = #49440#53469#54620' '#54665#51012' '#49325#51228#54633#45768#45796'.'
        Caption = #54665#49325#51228'&C'
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = bbt_RowDelClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333FF33333333333330003333333333333777333333333333
          300033FFFFFF3333377739999993333333333777777F3333333F399999933333
          3300377777733333337733333333333333003333333333333377333333333333
          3333333333333333333F333333333333330033333F33333333773333C3333333
          330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
          993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
          333333377F33333333FF3333C333333330003333733333333777333333333333
          3000333333333333377733333333333333333333333333333333}
        NumGlyphs = 2
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 569
    Width = 1264
    Height = 49
    Align = alBottom
    TabOrder = 2
    object bbt_print: TBitBtn
      Left = 9
      Top = 7
      Width = 130
      Height = 35
      Caption = #44208#51032#49436#52636#47141'(&P)'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_printClick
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
    object bbt_totprn: TBitBtn
      Left = 140
      Top = 7
      Width = 130
      Height = 35
      Caption = #44208#51032#50836#50557#54364
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = bbt_totprnClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333FFFFFFFFFFFFFFF000000000000000077777777777777770FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07FFFFFFFFFFFFFF70CCCCCCCCCCCCCC07777777777777777088CCCCCCCCC
        C8807FF7777777777FF700000000000000007777777777777777333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object bbt_New: TBitBtn
      Left = 599
      Top = 7
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = 'Clear(&N)'
      TabOrder = 0
      OnClick = bbt_newClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        033333777777777773333330777777703333333773F333773333333330888033
        33333FFFF7FFF7FFFFFF0000000000000003777777777777777F0FFFFFFFFFF9
        FF037F3333333337337F0F78888888887F037F33FFFFFFFFF37F0F7000000000
        8F037F3777777777F37F0F70AAAAAAA08F037F37F3333337F37F0F70ADDDDDA0
        8F037F37F3333337F37F0F70A99A99A08F037F37F3333337F37F0F70A99A99A0
        8F037F37F3333337F37F0F70AAAAAAA08F037F37FFFFFFF7F37F0F7000000000
        8F037F3777777777337F0F77777777777F037F3333333333337F0FFFFFFFFFFF
        FF037FFFFFFFFFFFFF7F00000000000000037777777777777773}
      NumGlyphs = 2
    end
    object bbt_back: TBitBtn
      Left = 270
      Top = 7
      Width = 130
      Height = 35
      Cursor = crHandPoint
      Hint = #44228#51340#50640' '#45824#54620' '#54644#51648#45236#50669' '#51312#54924#48143' '#44288#47532#54868#47732#51004#47196' '#51060#46041#54633#45768#45796'.'
      Caption = #54644#51648#54868#47732#48373#44480
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      OnClick = bbt_backClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300033300000
        00003777FF377777777707070330FFFFFFF077777F37F3FF3FF707370330F00F
        00F077F77F37F773773707370330FFFFFFF077F77F37F3FFFF3707070330F000
        0FF077777337F777733730003330FFFFFFF037773337F3FF3FF733033330F00F
        0000337FFF37F773777733000330FFFF0FF033777FF7F3FF7F3733007030F08F
        0F03337777F7F7737F7330703700FFFF003337773777FFFF7733307333700000
        0333377FF37777777FFF33073070333000033377F777FF37777F333077000307
        7770333777777F7777773333003300003300333377337777FF77333333333307
        7770333333333377777733333333333000033333333333377773}
      NumGlyphs = 2
    end
    object bbt_save: TBitBtn
      Left = 698
      Top = 7
      Width = 100
      Height = 35
      Caption = #51200#51109'(&S)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_saveClick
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
    object bbt_del: TBitBtn
      Left = 797
      Top = 7
      Width = 100
      Height = 35
      Hint = #54644#45817' '#51204#54364#44208#51032#49436#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_delClick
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
    object bbt_close: TBitBtn
      Left = 896
      Top = 7
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      TabOrder = 3
      OnClick = bbt_closeClick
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
  object sgd_Data: TStringGrid
    Left = 370
    Top = 21
    Width = 586
    Height = 155
    ColCount = 6
    DefaultColWidth = 11
    DefaultRowHeight = 18
    RowCount = 15
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ParentFont = False
    TabOrder = 4
    Visible = False
    OnDblClick = sgd_DataDblClick
    OnDrawCell = sgd_DataDrawCell
    OnExit = sgd_DataExit
    ColWidths = (
      11
      56
      23
      29
      329
      111)
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 944
    Top = 236
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <
      item
        Name = 'i_FIS_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_SLP_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_FROM_SEQNO'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_TO_SEQNO'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      ' SELECT A.FIS_DTE             FIS_DTE ,'
      ' '#9#9'A.SLP_CD              SLP_CD  ,'
      ' '#9#9'A.BIL_NO              SEQNO   ,'
      ' '#9#9'A.ROWNO               ROWNO   ,'
      ' '#9#9'A.ACCT_CD             ACCT_CD,'
      #9#9'ISNULL(A.D_MONY, 0)   D_MONY  ,'
      ' '#9#9'ISNULL(A.C_MONY, 0)   C_MONY  ,'
      ' '#9#9'A.FUNDS_CD            FUNDS_CD,'
      ' '#9#9'A.ACCNO               ACCNO   ,'
      ' '#9#9'A.SLP_ACT_CD          SLP_ACT_CD,'
      ' '#9#9'A.SDTE                SDTE    ,'
      ' '#9#9'A.EDTE                EDTE    ,'
      ' '#9#9'A.COMMENTS            COMMENTS ,'
      ' '#9#9'A.SVG_TRS_CD          SVG_TRS_CD,'
      ' '#9#9'A.MGTITEM1            MGTITEM1  ,'
      ' '#9#9'B.FUNDS_KND_CD        ACC_FUNDS_KND_CD,'
      ' '#9#9'B.ACCT_CD             ACC_ACCT_CD,'
      ' '#9#9'B.SVG_CD              ACC_SVG_CD  ,'
      ' '#9#9'B.BNK_CD              ACC_BANK_CD ,'
      ' '#9#9'B.SEQNO               ACC_SEQNO   ,'
      ' '#9#9'A.HOSPI               HOSPI       ,'
      ' '#9#9'A.DEPT_CD             DEPT_CD,'
      '                        '#39' '#39' FLAG'
      '   FROM GCSLIPFT A, GCMSVMBT B'
      '  WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD'
      '    AND B.ACCNO        =* A.ACCNO'
      '    AND B.BNK_CD       =* A.BNK_CD'
      '    AND B.SEQNO        =* A.MGTNO'
      '    AND A.FIS_DTE      = :i_FIS_DTE'
      '    AND A.SLP_CD       = :i_SLP_CD'
      '    AND A.BIL_NO  BETWEEN :i_FROM_SEQNO AND :i_TO_SEQNO'
      '      ORDER BY FIS_DTE, SLP_CD, SEQNO, ROWNO')
    Left = 913
    Top = 232
    object CDSet1acct_cdnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acct_cdnm_lk'
      LookupDataSet = CDSetACC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      OnChange = CDSet1acct_cdnm_lkChange
      Size = 30
      Lookup = True
    end
    object CDSet1svg_trs_cdnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'svg_trs_cdnm_lk'
      LookupDataSet = GCCmnDMS.CDSet10
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SVG_TRS_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1hospi_nm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'hospi_nm_lk'
      LookupDataSet = GCCmnDMS.CDSet18
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1acc_funds_kndnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_funds_kndnm_lk'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ACC_FUNDS_KND_CD'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSet1acc_svg_nm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_svg_nm_lk'
      LookupDataSet = GCCmnDMS.CDSet09
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ACC_SVG_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1acc_banknm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_banknm_lk'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ACC_BANK_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1dept_nm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'dept_nm_lk'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1caRecNo: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'caRecNo'
      LookupCache = True
      ReadOnly = True
      Calculated = True
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1FUNDS_CD: TStringField
      DisplayWidth = 9
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1SLP_ACT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'SLP_ACT_CD'
      Size = 9
    end
    object CDSet1SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1SVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      OnChange = CDSet1svg_trs_cdChange
      Size = 2
    end
    object CDSet1MGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSet1ACC_FUNDS_KND_CD: TStringField
      FieldName = 'ACC_FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1ACC_ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACC_ACCT_CD'
      Size = 9
    end
    object CDSet1ACC_SVG_CD: TStringField
      FieldName = 'ACC_SVG_CD'
      Size = 2
    end
    object CDSet1ACC_BANK_CD: TStringField
      FieldName = 'ACC_BANK_CD'
      Size = 2
    end
    object CDSet1ACC_SEQNO: TStringField
      FieldName = 'ACC_SEQNO'
      Size = 5
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
  object CDSetACC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_NM'
      '')
    Left = 737
    Top = 72
  end
  object CDSet2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 769
    Top = 72
  end
end
