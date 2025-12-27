object GB6010S: TGB6010S
  Left = 453
  Top = 170
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'GB6010S-'#53748#51649' '#52649#45817#44552' '#49328#51221' '#52376#47532
  ClientHeight = 373
  ClientWidth = 576
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 86
    Width = 576
    Height = 268
    Align = alClient
    TabOrder = 2
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 213
      Height = 266
      Align = alLeft
      TabOrder = 0
      object rg_GB: TRadioGroup
        Left = 12
        Top = 5
        Width = 199
        Height = 55
        Caption = #49328#51221#44396#48516
        Columns = 2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #51076#49884#49328#51221
          #51221#44508#49328#51221)
        ParentFont = False
        TabOrder = 0
        OnClick = rg_GBClick
      end
      object GroupBox1: TGroupBox
        Left = 12
        Top = 60
        Width = 199
        Height = 91
        TabOrder = 1
        object Label4: TLabel
          Left = 17
          Top = 28
          Width = 56
          Height = 13
          Caption = #44592' '#48376' '#44553
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 125
          Top = 28
          Width = 42
          Height = 13
          Caption = '/10 '#65285
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 17
          Top = 58
          Width = 56
          Height = 13
          Caption = #51228' '#49688' '#45817
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object ed_BasicRate: TEdit
          Left = 84
          Top = 24
          Width = 37
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 4
          TabOrder = 0
        end
        object ed_PlusMony: TNumEdit
          Left = 84
          Top = 52
          Width = 108
          Height = 21
          BiDiMode = bdRightToLeft
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentBiDiMode = False
          TabOrder = 1
          Text = '             0'
          ErrorMessage = '[No Text]'
        end
      end
      object GroupBox2: TGroupBox
        Left = 12
        Top = 153
        Width = 199
        Height = 109
        Caption = #52376#47532#44208#44284
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        object Label10: TLabel
          Left = 18
          Top = 18
          Width = 70
          Height = 13
          Caption = #51068'  '#48152'  '#51649
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label13: TLabel
          Left = 18
          Top = 40
          Width = 70
          Height = 13
          Caption = #51204'  '#44277'  '#51032
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label14: TLabel
          Left = 18
          Top = 62
          Width = 70
          Height = 13
          Caption = #44368'  '#49688'  '#51649
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label15: TLabel
          Left = 18
          Top = 84
          Width = 70
          Height = 13
          Caption = #45800'  '#49884'  '#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object pn_1: TPanel
          Left = 120
          Top = 14
          Width = 55
          Height = 21
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 5
          Caption = '0'
          Color = clSilver
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object pn_2: TPanel
          Left = 120
          Top = 36
          Width = 55
          Height = 21
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 5
          Caption = '0'
          Color = clSilver
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object pn_3: TPanel
          Left = 120
          Top = 58
          Width = 55
          Height = 21
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 5
          Caption = '0'
          Color = clSilver
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object pn_4: TPanel
          Left = 120
          Top = 80
          Width = 55
          Height = 21
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 5
          Caption = '0'
          Color = clSilver
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
      end
    end
    object Panel3: TPanel
      Left = 214
      Top = 1
      Width = 361
      Height = 266
      Align = alClient
      TabOrder = 1
      object GroupBox3: TGroupBox
        Left = 1
        Top = 222
        Width = 359
        Height = 43
        Align = alBottom
        TabOrder = 0
        object Label1: TLabel
          Left = 18
          Top = 17
          Width = 17
          Height = 15
          Caption = #52509
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 139
          Top = 17
          Width = 17
          Height = 15
          Caption = #45224
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 253
          Top = 17
          Width = 17
          Height = 15
          Caption = #45376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lb_Cnt_1_1: TLabel
          Left = 42
          Top = 16
          Width = 49
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          Color = clWhite
          ParentColor = False
          Layout = tlCenter
        end
        object lb_Cnt_1_2: TLabel
          Left = 162
          Top = 16
          Width = 49
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          Color = clWhite
          ParentColor = False
          Layout = tlCenter
        end
        object lb_Cnt_1_3: TLabel
          Left = 276
          Top = 16
          Width = 49
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          Color = clWhite
          ParentColor = False
          Layout = tlCenter
        end
      end
      object DBGEH_CNT: TDBGridEH
        Left = 1
        Top = 1
        Width = 359
        Height = 221
        Align = alClient
        Color = clSilver
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        FooterRowCount = 0
        FrozenCols = 0
        TitleHeight = 0
        TitleLines = 0
        RowsHeight = 0
        RowLines = 0
        DrawMemoText = False
        Columns = <
          item
            FieldName = 'JOBNAME'
            Title.Alignment = taCenter
            Title.Caption = #51649'  '#51333
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 133
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'TOT_CNT'
            Title.Alignment = taCenter
            Title.Caption = #52509#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 60
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'M_CNT'
            Title.Alignment = taCenter
            Title.Caption = #45224#51088#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 60
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'F_CNT'
            Title.Alignment = taCenter
            Title.Caption = #50668#51088#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 60
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end>
      end
      object Memo1: TMemo
        Left = 32
        Top = 128
        Width = 297
        Height = 89
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        Lines.Strings = (
          'Memo1')
        TabOrder = 2
        Visible = False
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 576
    Height = 44
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label6: TLabel
      Left = 203
      Top = 14
      Width = 56
      Height = 13
      Caption = #49328#51221#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 17
      Top = 14
      Width = 56
      Height = 13
      Caption = #44592#51456#45380#50900
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dtp_DT2: TDateTimePicker
      Left = 267
      Top = 10
      Width = 100
      Height = 21
      Date = 36076.659805787040000000
      Time = 36076.659805787040000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object bbt_Exit: TBitBtn
      Left = 486
      Top = 6
      Width = 82
      Height = 30
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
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
    object bbt_Act: TBitBtn
      Left = 395
      Top = 6
      Width = 82
      Height = 30
      Caption = #49328#51221
      TabOrder = 2
      OnClick = bbt_ActClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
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
    object sped_Year: TSpinEdit
      Left = 80
      Top = 9
      Width = 53
      Height = 22
      EditorEnabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxLength = 4
      MaxValue = 2100
      MinValue = 1900
      ParentFont = False
      TabOrder = 3
      Value = 1999
    end
    object cb_Mon: TComboBox
      Left = 136
      Top = 9
      Width = 40
      Height = 21
      Style = csDropDownList
      DropDownCount = 12
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 4
      Items.Strings = (
        '01'
        '02'
        '03'
        '04'
        '05'
        '06'
        '07'
        '08'
        '09'
        '10'
        '11'
        '12')
    end
  end
  object rg_RecProcess: TRadioGroup
    Left = 0
    Top = 44
    Width = 576
    Height = 42
    Align = alTop
    Caption = #52376#47532#51649#51333
    Columns = 5
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      #51204'  '#52404
      #51068#48152#51649
      #51204#44277#51032
      #44368#49688#51649
      #49884#44036#51228)
    ParentFont = False
    TabOrder = 1
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 354
    Width = 576
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 382
    Top = 268
  end
  object DBSL_1: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'TOT_CNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'M_CNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'F_CNT'
      end>
    DataSet = CDSet1
    SumListChanged = DBSL_1SumListChanged
    Left = 424
    Top = 268
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 334
    Top = 271
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1TOT_CNT: TIntegerField
      FieldName = 'TOT_CNT'
    end
    object CDSet1M_CNT: TIntegerField
      FieldName = 'M_CNT'
    end
    object CDSet1F_CNT: TIntegerField
      FieldName = 'F_CNT'
    end
    object CDSet1JOBNAME: TStringField
      FieldKind = fkLookup
      FieldName = 'JOBNAME'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
  end
end
