object GE8202S0: TGE8202S0
  Left = 280
  Top = 144
  Width = 958
  Height = 562
  Caption = 'GE8202S0-'#44144#47000#52376#51312#54924
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 65
    Width = 445
    Height = 405
    Align = alLeft
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGrid1TitleClick
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'VENDOR_CD'
        Title.Alignment = taCenter
        Title.Caption = #44144#47000#52376' '#53076#46300
        Width = 79
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'VENDOR_NM'
        Title.Alignment = taCenter
        Title.Caption = #44144#47000#52376' '#47749
        Width = 225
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
  object pc_Dealer: TPageControl
    Left = 445
    Top = 65
    Width = 505
    Height = 405
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 2
    OnChange = pc_DealerChange
    object TabSheet1: TTabSheet
      Caption = #44144#47000#52376' '#51221#48372
      object Label3: TLabel
        Left = 210
        Top = 22
        Width = 71
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44144#47000#52376' '#47749
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 24
        Top = 71
        Width = 98
        Height = 13
        Alignment = taRightJustify
        Caption = #49324#50629#51088#46321#47197#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 299
        Top = 71
        Width = 71
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #45824#54364#51088
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 59
        Top = 172
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = #51204#54868#48264#54840'1'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 261
        Top = 172
        Width = 71
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51204#54868#48264#54840'2'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 261
        Top = 201
        Width = 71
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'FAX'#48264#54840'2'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 94
        Top = 245
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = #50629#51333
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 94
        Top = 131
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = #51452#49548
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 66
        Top = 201
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'FAX'#48264#54840'1'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 246
        Top = 245
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #50629#53468
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 45
        Top = 22
        Width = 77
        Height = 13
        Alignment = taRightJustify
        Caption = #44144#47000#52376' '#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 31
        Top = 300
        Width = 91
        Height = 13
        Alignment = taRightJustify
        Caption = #44288#47532#48512#49436' '#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 66
        Top = 107
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #50864#54200#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object DBEdit1: TDBEdit
        Left = 126
        Top = 18
        Width = 60
        Height = 21
        Color = clBtnFace
        DataField = 'VENDOR_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object DBEdit3: TDBEdit
        Left = 126
        Top = 67
        Width = 158
        Height = 21
        Color = clBtnFace
        DataField = 'BIZSNO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
      object DBEdit4: TDBEdit
        Left = 126
        Top = 127
        Width = 329
        Height = 21
        Color = clBtnFace
        DataField = 'ADDR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
      end
      object DBEdit5: TDBEdit
        Left = 126
        Top = 168
        Width = 107
        Height = 21
        Color = clBtnFace
        DataField = 'PHONE1'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
      end
      object DBEdit6: TDBEdit
        Left = 126
        Top = 197
        Width = 107
        Height = 21
        Color = clBtnFace
        DataField = 'FAX1'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
      end
      object DBEdit7: TDBEdit
        Left = 126
        Top = 241
        Width = 107
        Height = 21
        Color = clBtnFace
        DataField = 'BIZ_CLS'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
      end
      object DBEdit9: TDBEdit
        Left = 286
        Top = 18
        Width = 170
        Height = 21
        Color = clBtnFace
        DataField = 'VENDOR_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 6
      end
      object DBEdit11: TDBEdit
        Left = 375
        Top = 71
        Width = 80
        Height = 21
        Color = clBtnFace
        DataField = 'PRESI'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 7
      end
      object DBEdit12: TDBEdit
        Left = 336
        Top = 168
        Width = 107
        Height = 21
        Color = clBtnFace
        DataField = 'PHONE2'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 8
      end
      object DBEdit13: TDBEdit
        Left = 336
        Top = 197
        Width = 107
        Height = 21
        Color = clBtnFace
        DataField = 'FAX2'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 9
      end
      object DBEdit14: TDBEdit
        Left = 336
        Top = 241
        Width = 107
        Height = 21
        Color = clBtnFace
        DataField = 'BIZ_TYPE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 10
      end
      object DBEdit16: TDBEdit
        Left = 126
        Top = 103
        Width = 63
        Height = 21
        Color = clBtnFace
        DataField = 'ZIPCODE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 11
      end
      object meDept: TMemo
        Left = 126
        Top = 296
        Width = 319
        Height = 49
        Color = clSilver
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 12
        WantTabs = True
      end
    end
    object TabSheet2: TTabSheet
      Caption = #44144#47000' '#47932#54408' '#51221#48372
      object DBGrid2: TDBGrid
        Left = 0
        Top = 0
        Width = 497
        Height = 377
        Align = alClient
        DataSource = DS2
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = DBGrid2TitleClick
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_CD'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 59
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_SUBCD'
            Title.Alignment = taCenter
            Title.Caption = 'SUB'
            Width = 25
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_NM_KOR'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 229
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'SZ'
            Title.Alignment = taCenter
            Title.Caption = #44508#44201
            Width = 114
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'UNT'
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Width = 35
            Visible = True
          end>
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 950
    Height = 65
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label10: TLabel
      Left = 48
      Top = 12
      Width = 28
      Height = 13
      Caption = #51312#44148
    end
    object Label11: TLabel
      Left = 432
      Top = 12
      Width = 83
      Height = 13
      Caption = #44144#47000#52376' '#53076#46300
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 434
      Top = 36
      Width = 68
      Height = 13
      Caption = #44144#47000#52376' '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object rdoMgt: TRadioGroup
      Left = 84
      Top = 4
      Width = 121
      Height = 53
      ItemIndex = 0
      Items.Strings = (
        #54644#45817#44288#47532#48512#49436
        #51204#51228)
      TabOrder = 0
      OnClick = rdoMgtClick
    end
    object Panel3: TPanel
      Left = 212
      Top = 12
      Width = 205
      Height = 41
      BevelOuter = bvNone
      TabOrder = 1
      object Label17: TLabel
        Left = 12
        Top = 3
        Width = 60
        Height = 13
        Caption = #44288#47532#48512#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dblupDept: TDBLookupComboBox
        Left = 12
        Top = 17
        Width = 181
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'MGT_DEPT_CD'
        ListField = 'MGT_DEPT_CD;DEPT_NM'
        ListFieldIndex = 1
        ListSource = DM3.DSTact
        TabOrder = 0
        OnClick = dblupDeptClick
      end
    end
    object edtCode: TEdit
      Left = 516
      Top = 8
      Width = 51
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 2
      OnKeyDown = edtCodeKeyDown
    end
    object edtName: TEdit
      Left = 516
      Top = 32
      Width = 241
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 60
      TabOrder = 3
      OnKeyDown = edtCodeKeyDown
    end
    object bbt_Query: TBitBtn
      Left = 828
      Top = 11
      Width = 101
      Height = 46
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 470
    Width = 950
    Height = 65
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object BitBtn1: TBitBtn
      Left = 834
      Top = 7
      Width = 101
      Height = 50
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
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
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 253
    Top = 174
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 256
    Top = 228
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'VENDOR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'VENDOR_NM'
        Size = -1
        Value = Null
      end
      item
        Name = 'MANA_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select '
      'A.VENDOR_CD             VENDOR_CD   ,'
      'A.VENDOR_NM             VENDOR_NM  , '
      'A.BIZSNO                BIZSNO     , '
      'A.PRESI                 PRESI       ,'
      'A.ZIPCODE               ZIPCODE ,    '
      'A.ADDR                  ADDR        ,'
      'A.PHONE1                PHONE1    ,  '
      'A.PHONE2                PHONE2     , '
      'A.FAX1                  FAX1        ,'
      'A.FAX2                  FAX2        ,'
      'A.BIZ_CLS               BIZ_CLS   ,  '
      'A.BIZ_TYPE              BIZ_TYPE    '
      'from  GEVNDIFT A, GEMDVNDT B              '
      'where  A.VENDOR_CD        = B.VENDOR_CD'
      ' and A.VENDOR_CD      like :VENDOR_CD'
      ' and A.VENDOR_NM      like :VENDOR_NM'
      ' and B.MANA_DEPT_CD   like :MANA_DEPT_CD'
      ' and (A.VALID <> '#39'N'#39' OR A.VALID IS NULL)')
    Left = 48
    Top = 128
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <>
    Left = 48
    Top = 192
  end
  object CDSet4: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <>
    Left = 48
    Top = 256
  end
end
