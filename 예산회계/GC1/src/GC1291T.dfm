object GC1291S: TGC1291S
  Left = 111
  Top = 211
  Width = 987
  Height = 540
  ActiveControl = dtp_from
  Caption = 'GC1291S '#48708#50857#44228#51221' '#50696#49328#54633#51032#51088#47308' '#51312#54924
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 979
    Height = 513
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object Panel2: TPanel
      Left = 9
      Top = 9
      Width = 961
      Height = 66
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 95
        Top = 13
        Width = 48
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #54633#51032#51068#51088
      end
      object Label7: TLabel
        Left = 240
        Top = 8
        Width = 18
        Height = 12
        Caption = ' - '
      end
      object Label3: TLabel
        Left = 95
        Top = 38
        Width = 48
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #54200#49457
      end
      object Label2: TLabel
        Left = 379
        Top = 13
        Width = 30
        Height = 12
        Caption = #48512' '#49436
      end
      object Label4: TLabel
        Left = 379
        Top = 38
        Width = 30
        Height = 12
        Caption = #44228' '#51221
      end
      object dblcombx_BudCd: TDBLookupComboBox
        Left = 152
        Top = 33
        Width = 96
        Height = 20
        Enabled = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS03
        TabOrder = 0
        TabStop = False
        OnKeyPress = EnterKeyPress
      end
      object dtp_from: TDateTimePicker
        Left = 152
        Top = 8
        Width = 96
        Height = 21
        Date = 36081.560772685200000000
        Time = 36081.560772685200000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        OnKeyPress = EnterKeyPress
      end
      object dtp_to: TDateTimePicker
        Left = 256
        Top = 8
        Width = 96
        Height = 21
        Date = 36081.560868055600000000
        Time = 36081.560868055600000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        OnKeyPress = EnterKeyPress
      end
      object ed_DEPT: TEdit
        Left = 417
        Top = 8
        Width = 49
        Height = 20
        CharCase = ecUpperCase
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 3
        OnChange = ed_DEPTChange
        OnKeyPress = EnterKeyPress
      end
      object dblcombx_dept_cd: TDBLookupComboBox
        Left = 474
        Top = 8
        Width = 144
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 4
        OnClick = dblcombx_dept_cdClick
        OnKeyDown = dblcombx_KeyDown
        OnKeyPress = EnterKeyPress
      end
      object ed_Acct: TEdit
        Left = 417
        Top = 33
        Width = 49
        Height = 20
        CharCase = ecUpperCase
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 6
        TabOrder = 5
        OnChange = ed_AcctChange
        OnKeyPress = EnterKeyPress
      end
      object dblcombx_acct_cd: TDBLookupComboBox
        Left = 474
        Top = 33
        Width = 144
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'ACCT_CD'
        ListField = 'ACCT_NM'
        ListSource = DSAC
        TabOrder = 6
        OnClick = dblcombx_acct_cdClick
        OnKeyDown = dblcombx_KeyDown
        OnKeyPress = EnterKeyPress
      end
      object cbx_AllCheck: TCheckBox
        Left = 5
        Top = 46
        Width = 81
        Height = 17
        Caption = #51204#52404#49440#53469
        TabOrder = 7
        OnClick = cbx_AllCheckClick
      end
      object bbt_NoneProcess: TBitBtn
        Left = 765
        Top = 10
        Width = 178
        Height = 43
        Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
        Caption = #50696#49328#54633#51032#51088#47308' '#51312#54924'(&F)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 8
        OnClick = bbt_ProcessClick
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
      object rg_ProcessGubun: TRadioGroup
        Left = 634
        Top = 4
        Width = 119
        Height = 50
        ItemIndex = 0
        Items.Strings = (
          #48120#52376#47532#44148
          #52376#47532#44148)
        TabOrder = 9
        OnClick = rg_ProcessGubunClick
      end
      object bbtnDateSelector: TBitBtn
        Left = 353
        Top = 8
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
        TabOrder = 10
        OnClick = bbtnDateSelectorClick
      end
    end
    object Panel3: TPanel
      Left = 9
      Top = 445
      Width = 961
      Height = 59
      Align = alBottom
      TabOrder = 1
      object bbt_Exit: TBitBtn
        Left = 834
        Top = 10
        Width = 120
        Height = 41
        Cursor = crHandPoint
        Caption = #45803#44592'(&C)'
        TabOrder = 0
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
      object bbtn_Trans: TBitBtn
        Left = 9
        Top = 10
        Width = 221
        Height = 41
        Caption = #48708#50857#44228#51221' '#51077#44256#51088#47308#47196' '#51204#49569
        Enabled = False
        TabOrder = 1
        OnClick = bbtn_TransClick
      end
    end
    object lv_BudData: TListView
      Left = 9
      Top = 75
      Width = 961
      Height = 370
      Align = alClient
      BorderStyle = bsNone
      Checkboxes = True
      Columns = <>
      GridLines = True
      ReadOnly = True
      SmallImages = ImageList1
      TabOrder = 2
      ViewStyle = vsReport
    end
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39' '
      '  AND BUD_CD LIKE '#39'2%'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 16
    Top = 261
  end
  object CDSetCU: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'ACCT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'select DISTINCT a.MGT_DEPT_CD DEPT_CD, b.DEPT_NM DEPT_NM'
      '  from GEMGTACT a, CCDEPART b'
      ' where a.ASSET_CLS = '#39'4'#39
      '   And a.MGT_DEPT_CD = b.DEPT_CD'
      '   and a.ACCT_CD LIKE  rtrim(:ACCT_CD)  +  '#39'%'#39
      'ORDER BY b.DEPT_NM')
    Left = 16
    Top = 320
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 59
    Top = 263
  end
  object ImageList1: TImageList
    Height = 18
    Width = 18
    Left = 186
    Top = 146
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT   A.BUD_DTE                        FIS_DTE   ,    '
      '          CONVERT(VARCHAR(10), A.BUD_SEQ)  BUD_SEQ   ,    '
      '          CONVERT(VARCHAR(8), GETDATE(),112) ORDER_DTE   ,    '
      '          A.FIS_YR                         FIS_YR    ,    '
      '          A.HOSPI                          HOSPI     ,    '
      '          A.COST_UNT                       COST_UNT  ,    '
      '          A.BUD_CD                         BUD_CD    ,    '
      '          A.ACCT_CD                        ACCT_CD   ,    '
      '          CONVERT(VARCHAR(10), A.BUD_SEQNO) BUD_SEQNO ,    '
      '          A.FIS_MONTH                      FIS_MONTH ,    '
      '          A.REGDTE                         REGDTE    ,    '
      '          A.BUD_REQ_NO                     BUD_REQ_NO,    '
      '          A.ROWNO                          ROWNO     ,    '
      '          A.AGRE_STEP                      AGRE_STEP ,    '
      '          CONVERT(VARCHAR(10), A.AGRENO)   AGRENO    ,    '
      '          A.VENDOR                         VENDOR    ,    '
      '          A.VENDOR                         VENDOR_CD    ,    '
      '          ISNULL(SUM(A.ESTI_MONY),0)       ESTI_MONY,     '
      '          ISNULL(SUM(A.USED_MONY),0)       MONY,     '
      '          A.TITLE TEXT, '
      '         convert(varchar(30),'#39#39')   GCSLNPYT_NO,'
      '         A.BUD_DTE + '#39'                       '#39'       BUD_KEY,'
      '          '#39'Q'#39'                            NEWUP           '
      '     FROM GCBGAGRT A                                       '
      '    WHERE A.BUD_DTE BETWEEN '#39'20050401'#39' AND '#39'20050414'#39' ')
    Left = 84
    Top = 157
    object CDSet1REGDTE: TStringField
      DisplayLabel = #46321#47197#51068#51088
      DisplayWidth = 10
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0;'
    end
    object CDSet1FIS_DTE: TStringField
      Tag = 1
      DisplayLabel = #54633#51032#51068#51088
      FieldName = 'FIS_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object CDSet1FIS_YR: TStringField
      DisplayLabel = #54924#44228#45380#46020
      DisplayWidth = 4
      FieldName = 'FIS_YR'
    end
    object CDSet1COST_UNT: TStringField
      Tag = 1
      DisplayLabel = #48512#49436
      DisplayWidth = 5
      FieldName = 'COST_UNT'
    end
    object CDSet1LuCOST_UNT: TStringField
      Tag = 1
      DisplayLabel = #48512#49436#47749
      DisplayWidth = 12
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1BUD_CD: TStringField
      DisplayLabel = #54200#49457
      DisplayWidth = 4
      FieldName = 'BUD_CD'
    end
    object CDSet1ACCT_CD: TStringField
      Tag = 1
      DisplayLabel = #44228#51221#44284#47785
      DisplayWidth = 20
      FieldName = 'ACCT_CD'
    end
    object CDSet1LuACCT_CD: TStringField
      Tag = 1
      DisplayLabel = #44228#51221#44284#47785#47749
      DisplayWidth = 12
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1VENDOR_CD: TStringField
      Tag = 1
      DisplayLabel = #52292#51452#53076#46300'('#49324#50629#51088#46321#47197#48264#54840')'
      FieldName = 'VENDOR_CD'
    end
    object CDSet1VENDOR: TStringField
      Tag = 1
      DisplayLabel = #52292#51452#47749#52845
      FieldName = 'VENDOR'
    end
    object CDSet1FIS_MONTH: TStringField
      DisplayLabel = #50900
      DisplayWidth = 2
      FieldName = 'FIS_MONTH'
    end
    object CDSet1ESTI_MONY: TFloatField
      DisplayLabel = #52628#49328#50529
      DisplayWidth = 15
      FieldName = 'ESTI_MONY'
      currency = True
    end
    object CDSet1MONY: TFloatField
      Tag = 1
      DisplayLabel = #51665#54665#50529
      FieldName = 'MONY'
      currency = True
    end
    object CDSet1TEXT: TStringField
      Tag = 1
      DisplayLabel = #51201#50836
      FieldName = 'TEXT'
      Size = 100
    end
    object CDSet1GCSLNPYT_NO: TStringField
      DisplayLabel = #48708#50857#44228#51221' '#51077#44256#51088#47308' '#48264#54840
      FieldName = 'GCSLNPYT_NO'
      Size = 18
    end
    object CDSet1BUD_KEY: TStringField
      DisplayLabel = #50696#49328' '#54633#51032#51088#47308' '#48264#54840
      FieldName = 'BUD_KEY'
      Size = 27
    end
    object CDSet1ORDER_DTE: TStringField
      Tag = 1
      DisplayLabel = #45225#54408#51648#49884#51068'('#51076#51032')'
      FieldName = 'ORDER_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
  end
end
