object GC8910S: TGC8910S
  Left = 103
  Top = 74
  Width = 1006
  Height = 704
  Caption = 'GC8910S '#51204#46020#44552' '#51648#52636#52376#47532' '#51312#54924
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 998
    Height = 628
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label10: TLabel
      Left = 612
      Top = 11
      Width = 56
      Height = 13
      Caption = #51068#47144#48264#54840
    end
    object Label24: TLabel
      Left = 706
      Top = 11
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object Label30: TLabel
      Left = 768
      Top = 36
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object Label4: TLabel
      Left = 91
      Top = 13
      Width = 56
      Height = 13
      Caption = #51089#49457#48512#49436
    end
    object Label8: TLabel
      Left = 373
      Top = 12
      Width = 56
      Height = 13
      Caption = #44208#51032#44396#48516
    end
    object Label13: TLabel
      Left = 372
      Top = 35
      Width = 56
      Height = 13
      Caption = #50696#49328#54805#53468
    end
    object Label14: TLabel
      Left = 91
      Top = 35
      Width = 56
      Height = 13
      Caption = #50696#49328#44396#48516
    end
    object DBGrid3: TDBGrid
      Left = 1
      Top = 57
      Width = 996
      Height = 570
      Align = alBottom
      DataSource = DS3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGrid3DblClick
      Columns = <
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'REGDTE'
          Title.Alignment = taCenter
          Title.Caption = #46321#47197#51068#51088
          Width = 96
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #51068#47144#48264#54840
          Width = 62
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'CaSAC'
          Title.Alignment = taCenter
          Title.Caption = #54924#44228#52376#47532#45800#44228
          Width = 93
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'TITLE'
          Title.Alignment = taCenter
          Title.Caption = #51201#50836
          Width = 528
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'D_SUM'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 175
          Visible = True
        end>
    end
    object pnl_Hospi: TPanel
      Left = 724
      Top = 222
      Width = 78
      Height = 17
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Visible = False
    end
    object pnl_Dept: TPanel
      Left = 802
      Top = 222
      Width = 185
      Height = 17
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Visible = False
    end
    object Med_StNo: TMaskEdit
      Left = 677
      Top = 8
      Width = 34
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 3
      OnKeyPress = EnterKeyPress
    end
    object Med_EdNo: TMaskEdit
      Left = 724
      Top = 8
      Width = 34
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 4
      OnKeyPress = EnterKeyPress
    end
    object RBtnReg: TRadioButton
      Left = 597
      Top = 35
      Width = 78
      Height = 17
      Caption = #46321#47197#51068#51088
      Checked = True
      TabOrder = 10
      TabStop = True
      OnKeyPress = EnterKeyPress
    end
    object Dtp_Start: TDateTimePicker
      Left = 679
      Top = 32
      Width = 97
      Height = 21
      Date = 36311.398309606480000000
      Time = 36311.398309606480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
      OnChange = Dtp_StartChange
      OnKeyPress = EnterKeyPress
    end
    object Dtp_End: TDateTimePicker
      Left = 786
      Top = 32
      Width = 98
      Height = 21
      Date = 36311.400886805550000000
      Time = 36311.400886805550000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 904
      Top = 8
      Width = 85
      Height = 27
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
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
    object pn_Dept: TPanel
      Left = 147
      Top = 0
      Width = 203
      Height = 32
      BevelOuter = bvNone
      Caption = ' '
      TabOrder = 11
      object dblcombx_Dept: TDBLookupComboBox
        Left = 46
        Top = 9
        Width = 139
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 1
        OnKeyDown = BackKeyDown
        OnKeyPress = EnterKeyPress
      end
      object Edt_Dept: TEdit
        Left = 3
        Top = 9
        Width = 43
        Height = 21
        CharCase = ecUpperCase
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 0
        OnChange = Edt_DeptChange
        OnKeyPress = EnterKeyPress
      end
    end
    object Panel6: TPanel
      Left = 6
      Top = 7
      Width = 58
      Height = 44
      BevelInner = bvRaised
      Caption = #51312#54924
      Color = clAqua
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
    end
    object DBLCBox06: TDBLookupComboBox
      Left = 430
      Top = 8
      Width = 131
      Height = 21
      Color = 14342874
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS06
      TabOrder = 13
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_Hospi: TDBLookupComboBox
      Left = 150
      Top = 31
      Width = 181
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 5
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object ComboBox1: TComboBox
      Left = 430
      Top = 32
      Width = 131
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 6
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #45817#54644#45380#46020
        #51204#45380#46020#51060#50900#50529)
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 638
    Width = 998
    Height = 39
    Align = alBottom
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 906
      Top = 4
      Width = 85
      Height = 32
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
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
    object BitBtn2: TBitBtn
      Left = 11
      Top = 5
      Width = 187
      Height = 29
      Hint = #44228#51221#44284#47785#53076#46300#47484' '#47784#47476#49892' '#44221#50864' '#49440#53469#54644#51452#49901#49884#50836
      Caption = #51204#46020#44552#51221#49328#48372#44256#49436#51089#49457
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtn2Click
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
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 48
    Top = 152
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      '        select  /*+ index_asc(b PK_GCPSLPFT) */'
      '                a.DEPT_CD       DEPT_CD,'
      '                a.SLP_ACT_CD    SLP_ACT_CD,'
      '                b.FIS_DTE       FIS_DTE,'
      '                a.REGDTE        REGDTE,'
      '                a.SLP_CD        SLP_CD,'
      '                a.SEQNO         SEQNO,'
      '                b.FUNDS_KND_CD  FUNDS_KND_CD,'
      
        '                case a.COUNTS when 0 THEN b.TITLE else b.TITLE E' +
        'ND TITLE,'
      '                a.D_SUM          D_SUM,'
      '                a.C_SUM          C_SUM,'
      '                b.VENDOR        VENDOR'
      '          from  ('
      '                select  DEPT_CD,'
      '                        max(SLP_ACT_CD) SLP_ACT_CD,'
      '                        REGDTE  ,'
      '                        SLP_CD  ,'
      '                        SEQNO   ,'
      '                        max(ACCT_CD)    ACCT_CD,'
      '                        min(FIS_DTE)    FIS_DTE,'
      
        '                        SUM(case SLP_CD + '#39' '#39' + ACCT_CD WHEN '#39'1 ' +
        '1113'#39' THEN 0 else 1 END)   COUNTS,'
      '                        sum(D_MONY)     D_SUM,'
      '                        sum(C_MONY)     C_SUM'
      '                  from GCPSLPFT'
      '                 where FIS_DTE between '#39'0'#39' AND '#39'9'#39
      '                   and SLP_CD = '#39'1'#39
      '                   and SEQNO between  '#39'0'#39' AND '#39'9'#39
      '                   and SLP_ACT_CD between  '#39'0'#39' AND '#39'9'#39
      '                   and REGDTE between  '#39'0'#39' AND '#39'9'#39
      
        '                   and ( (COST_UNT IS NULL) OR (COST_UNT like rt' +
        'rim('#39#39') + '#39'%'#39') )'
      
        '                   and ( (DEPT_CD IS NULL)  OR (DEPT_CD  like rt' +
        'rim('#39#39') + '#39'%'#39') )'
      '                   and HOSPI like rtrim('#39#39') + '#39'%'#39
      '                   and BUD_SEQNO = 0'
      '                   and ISNULL(GUBUN, '#39'1'#39') <> '#39'2'#39
      '                 group by DEPT_CD, REGDTE, SLP_CD, SEQNO'
      '                ) a, GCPSLPFT b'
      '          where a.FIS_DTE     = b.FIS_DTE'
      '            and a.SLP_CD      = b.SLP_CD'
      '            and a.SEQNO       = b.SEQNO'
      '            and a.REGDTE      = b.REGDTE'
      '            and b.EXENM       = '#39'GC2'#39
      '            and b.ACCT_CD     = '#39'1294'#39
      '            and b.SEQNO       = (select MIN(SEQNO) from GCPSLPFT'
      '                                  where FIS_DTE  = b.FIS_DTE'
      '                                    and SLP_CD   = b.SLP_CD'
      '                                    and SEQNO    = b.SEQNO'
      '                                    and REGDTE   = b.REGDTE)'
      
        '            and (a.FIS_DTE + a.SLP_CD + a.SEQNO + a.REGDTE) not ' +
        'in'
      
        '               (select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.RE' +
        'GDTE'
      '                  from GCPSLPFT  aa, GCCACCTT bb'
      '                 where aa.FIS_DTE     = b.FIS_DTE'
      '                   and aa.SLP_CD      = '#39'2'#39
      '                   and aa.SEQNO       = b.SEQNO'
      '                   and aa.REGDTE      = b.REGDTE'
      '                   and aa.ACCT_CD     = bb.ACCT_CD'
      
        '                   and ( bb.PASS_YN = '#39'Y'#39' or bb.LEASE_YN = '#39'Y'#39' o' +
        'r bb.RENT_YN = '#39'Y'#39'))'
      '            and not exists (select '#39'x'#39
      #9#9'                      from GCPSLPFT cc'
      
        '                             where cc.GUBUN1 = (b.REGDTE + b.SLP' +
        '_CD + b.SEQNO + b.FIS_DTE))'
      '          order by b.FIS_DTE, a.SLP_CD, a.SEQNO, a.SLP_ACT_CD')
    Left = 24
    Top = 152
    object CDSet3LuSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuSAC'
      LookupDataSet = GCCmnDMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_ACT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3LuFKC: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuFKC'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_KND_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet3PRESI: TStringField
      FieldKind = fkLookup
      FieldName = 'PRESI'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'PRESI'
      KeyFields = 'VENDOR'
      LookupCache = True
      Lookup = True
    end
    object CDSet3LuDEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3LuSLP_CD: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuSLP_CD'
      LookupDataSet = GCCmnDMS.CDSet06
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet3CaSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'CaSAC'
      Calculated = True
    end
    object CDSet3c_TITLE: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_TITLE'
      Calculated = True
    end
    object CDSet3c_SheetNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_SheetNo'
      Calculated = True
    end
    object CDSet3c_MONEY: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_MONEY'
      Size = 60
      Calculated = True
    end
    object CDSet3c_DEPT: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_DEPT'
      Calculated = True
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet3SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet3FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;'
      Size = 8
    end
    object CDSet3REGDTE: TStringField
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSet3SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet3SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet3FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet3TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet3D_SUM: TBCDField
      FieldName = 'D_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3C_SUM: TBCDField
      FieldName = 'C_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet3VENDOR: TStringField
      FieldName = 'VENDOR'
    end
  end
end
