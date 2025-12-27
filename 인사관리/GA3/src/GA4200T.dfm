object GA4200S: TGA4200S
  Left = 236
  Top = 117
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4200S '#44368#50977#44284#51221#44288#47532
  ClientHeight = 585
  ClientWidth = 954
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
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 326
    Width = 954
    Height = 240
    Align = alClient
    TabOrder = 1
    object DBGridEH2: TDBGridEH
      Left = 290
      Top = 14
      Width = 657
      Height = 221
      DataSource = DS_GAEDCAPT
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 3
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
          FieldName = 'Lu_JOBTYPE_CD'
          Title.Alignment = taCenter
          Title.Caption = #51649#51333
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 129
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'CcSEX'
          Title.Alignment = taCenter
          Title.Caption = #45224#45376#44396#48516
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 61
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'Lu_POSRK_CD'
          Title.Alignment = taCenter
          Title.Caption = #51649#44553
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 105
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'Lu_JOB_CD'
          Title.Alignment = taCenter
          Title.Caption = #51649#47924
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 114
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'Lu_DEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #49548#49549#48512#49436
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 99
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'EDU_CAPA'
          Title.Alignment = taCenter
          Title.Caption = #44368#50977#51221#50896
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 52
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'ATT_NUM'
          Title.Alignment = taCenter
          Title.Caption = #52280#49437#51064#50896
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 53
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object GroupBox2: TGroupBox
      Left = 5
      Top = 14
      Width = 231
      Height = 221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label17: TLabel
        Left = 11
        Top = 28
        Width = 46
        Height = 13
        Caption = #51649'  '#51333
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 11
        Top = 51
        Width = 60
        Height = 13
        Caption = #45224#45376#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label19: TLabel
        Left = 11
        Top = 74
        Width = 60
        Height = 13
        Caption = #49548#49549#48512#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label21: TLabel
        Left = 11
        Top = 98
        Width = 46
        Height = 13
        Caption = #51649'  '#44553
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label22: TLabel
        Left = 11
        Top = 121
        Width = 46
        Height = 13
        Caption = #51649'  '#47924
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label20: TLabel
        Left = 11
        Top = 144
        Width = 60
        Height = 13
        Caption = #44368#50977#51221#50896
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label23: TLabel
        Left = 11
        Top = 168
        Width = 60
        Height = 13
        Caption = #52280#49437#51064#50896
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object cbb_Dept: TComboBox
        Left = 72
        Top = 69
        Width = 145
        Height = 21
        Color = 14548991
        DropDownCount = 30
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        TabStop = False
        OnExit = cbb_DeptExit
        OnKeyPress = cbb_DeptKeyPress
      end
      object DBLCBox099: TDBLookupComboBox
        Left = 72
        Top = 69
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS099
        TabOrder = 2
        OnEnter = DBLCBox099Enter
        OnKeyDown = DBLCBox099KeyDown
      end
      object Combx_Sex: TComboBox
        Left = 72
        Top = 46
        Width = 59
        Height = 19
        Style = csOwnerDrawFixed
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 1
        Items.Strings = (
          #45224
          #50668
          #51204#52404)
      end
      object SpinEd_capa: TSpinEdit
        Left = 72
        Top = 139
        Width = 57
        Height = 22
        MaxLength = 4
        MaxValue = 999
        MinValue = 0
        TabOrder = 6
        Value = 0
      end
      object DBLCBox007: TDBLookupComboBox
        Left = 72
        Top = 93
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS007
        TabOrder = 4
        OnKeyDown = DBLCBox007KeyDown
      end
      object DBLCBox005: TDBLookupComboBox
        Left = 72
        Top = 22
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS005
        TabOrder = 0
        OnKeyDown = DBLCBox005KeyDown
      end
      object DBLCBox009: TDBLookupComboBox
        Left = 72
        Top = 116
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS009
        TabOrder = 5
        OnKeyDown = DBLCBox009KeyDown
      end
      object SpinEd_att: TSpinEdit
        Left = 72
        Top = 163
        Width = 57
        Height = 22
        MaxLength = 4
        MaxValue = 999
        MinValue = 0
        TabOrder = 7
        Value = 0
        Visible = False
      end
      object bbt_clear: TBitBtn
        Left = 73
        Top = 189
        Width = 75
        Height = 26
        Caption = #54637#47785'&Clear'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
        OnClick = bbt_clearClick
      end
      object Panel3: TPanel
        Left = 85
        Top = -2
        Width = 145
        Height = 19
        AutoSize = True
        BevelOuter = bvNone
        Caption = #52628#44032#49324#54637' '#49440#53469#54637#47785
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
      end
    end
    object bbt_new: TBitBtn
      Left = 240
      Top = 87
      Width = 46
      Height = 26
      TabOrder = 1
      OnClick = bbt_newClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333FF3333333333333447333333333333377FFF33333333333744473333333
        333337773FF3333333333444447333333333373F773FF3333333334444447333
        33333373F3773FF3333333744444447333333337F333773FF333333444444444
        733333373F3333773FF333334444444444733FFF7FFFFFFF77FF999999999999
        999977777777777733773333CCCCCCCCCC3333337333333F7733333CCCCCCCCC
        33333337F3333F773333333CCCCCCC3333333337333F7733333333CCCCCC3333
        333333733F77333333333CCCCC333333333337FF7733333333333CCC33333333
        33333777333333333333CC333333333333337733333333333333}
      NumGlyphs = 2
    end
    object StaticText1: TStaticText
      Left = 248
      Top = 117
      Width = 32
      Height = 17
      Caption = #52628#44032
      TabOrder = 4
    end
    object StaticText2: TStaticText
      Left = 248
      Top = 167
      Width = 32
      Height = 17
      Caption = #49325#51228
      TabOrder = 5
    end
    object bbt_del: TBitBtn
      Left = 241
      Top = 137
      Width = 46
      Height = 26
      TabOrder = 2
      OnClick = bbt_delClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF3333333333333744333333333333F773333333333337
        44473333333333F777F3333333333744444333333333F7733733333333374444
        4433333333F77333733333333744444447333333F7733337F333333744444444
        433333F77333333733333744444444443333377FFFFFFF7FFFFF999999999999
        9999733777777777777333CCCCCCCCCC33333773FF333373F3333333CCCCCCCC
        C333333773FF3337F333333333CCCCCCC33333333773FF373F3333333333CCCC
        CC333333333773FF73F33333333333CCCCC3333333333773F7F3333333333333
        CCC333333333333777FF33333333333333CC3333333333333773}
      NumGlyphs = 2
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 77
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #44368#50977#51221#50896
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 0
    Width = 954
    Height = 50
    Align = alTop
    TabOrder = 2
    object Label3: TLabel
      Left = 668
      Top = 25
      Width = 60
      Height = 13
      Caption = #44368#50977#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 284
      Top = 25
      Width = 75
      Height = 13
      Caption = #44368#50977#44284#51221#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 16
      Top = 25
      Width = 60
      Height = 13
      Caption = #44368#50977#44396#48516
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object SpinEd_Yr: TSpinEdit
      Left = 727
      Top = 20
      Width = 57
      Height = 22
      MaxLength = 4
      MaxValue = 2090
      MinValue = 1980
      TabOrder = 2
      Value = 2004
    end
    object DBLCBox037: TDBLookupComboBox
      Left = 75
      Top = 20
      Width = 200
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DS037
      TabOrder = 0
      OnClick = DBLCBox037Click
    end
    object DBLCBox_edu: TDBLookupComboBox
      Left = 360
      Top = 20
      Width = 300
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'EDU_CRSE_CD'
      ListField = 'EDU_CRSE_NM'
      ListSource = DS_edu
      TabOrder = 1
    end
    object bbt_find: TBitBtn
      Left = 786
      Top = 17
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_findClick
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
    object bbt_close: TBitBtn
      Left = 867
      Top = 17
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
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
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 77
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
  end
  object GroupBox4: TGroupBox
    Left = 0
    Top = 50
    Width = 954
    Height = 276
    Align = alTop
    TabOrder = 0
    object Label15: TLabel
      Left = 372
      Top = 73
      Width = 120
      Height = 13
      Caption = #44256#50857#48372#54744#51201#50857#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 313
      Top = 98
      Width = 30
      Height = 13
      Caption = #51092#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 185
      Top = 98
      Width = 30
      Height = 13
      Caption = #51648#52636
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 57
      Top = 98
      Width = 30
      Height = 13
      Caption = #50696#49328
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 29
      Top = 73
      Width = 60
      Height = 13
      Caption = #44368#50977#51109#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 43
      Top = 48
      Width = 45
      Height = 13
      Caption = #44053#49324#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label50: TLabel
      Left = 157
      Top = 22
      Width = 60
      Height = 13
      Caption = #44368#50977#44592#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 334
      Top = 22
      Width = 8
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 466
      Top = 22
      Width = 30
      Height = 13
      Caption = #44620#51648
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 514
      Top = 22
      Width = 60
      Height = 13
      Caption = #44368#50977#49884#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 416
      Top = 48
      Width = 75
      Height = 13
      Caption = #44368#50977#45812#45817#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 689
      Top = 48
      Width = 90
      Height = 13
      Caption = #44368#50977#52280#49437#51064#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object Label8: TLabel
      Left = 696
      Top = 22
      Width = 83
      Height = 13
      Caption = #52509' '#44368#50977#51221#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 29
      Top = 22
      Width = 60
      Height = 13
      Caption = #44368#50977#52264#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBGridEH1: TDBGridEH
      Left = 3
      Top = 119
      Width = 949
      Height = 154
      DataSource = DS_GAEDCHAT
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 17
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnKeyPress = DBGridEH1KeyPress
      FooterRowCount = 0
      FrozenCols = 0
      TitleHeight = 0
      TitleLines = 0
      RowsHeight = 0
      RowLines = 0
      DrawMemoText = False
      Columns = <
        item
          FieldName = 'Lu_EDU_CLS_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 99
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'Lu_EDU_CRSE_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 127
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'EDU_YR'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 35
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Alignment = taLeftJustify
          FieldName = 'EDU_ORD_NUM'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 30
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'EDU_SDTE'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'EDU_EDTE'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 71
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Alignment = taLeftJustify
          FieldName = 'T_EDU_CAPA'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 73
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Alignment = taLeftJustify
          FieldName = 'T_ATT_NUM'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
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
          FieldName = 'LECT_NM'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 118
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'EDU_PLACE'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 153
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Alignment = taLeftJustify
          FieldName = 'EDU_TIM'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 62
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object DateTimePicker2: TDateTimePicker
      Left = 221
      Top = 18
      Width = 97
      Height = 21
      Date = 38139.410973611110000000
      Time = 38139.410973611110000000
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = DateTimePicker2Change
    end
    object DateTimePicker3: TDateTimePicker
      Left = 362
      Top = 18
      Width = 97
      Height = 21
      Date = 38139.411126851850000000
      Time = 38139.411126851850000000
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = DateTimePicker3Change
    end
    object SpinEdit5: TSpinEdit
      Left = 581
      Top = 17
      Width = 49
      Height = 22
      Enabled = False
      MaxValue = 100
      MinValue = 1
      TabOrder = 3
      Value = 1
      OnExit = SpinEdit5Exit
    end
    object SpinEdit3: TSpinEdit
      Left = 783
      Top = 17
      Width = 57
      Height = 22
      Enabled = False
      MaxLength = 4
      MaxValue = 100
      MinValue = 0
      TabOrder = 4
      Value = 0
      OnExit = SpinEdit3Exit
    end
    object SpinEdit4: TSpinEdit
      Left = 783
      Top = 43
      Width = 57
      Height = 22
      Enabled = False
      MaxLength = 4
      MaxValue = 100
      MinValue = 0
      TabOrder = 7
      Value = 0
      Visible = False
      OnExit = SpinEdit4Exit
    end
    object DBEd_LECT_NM: TDBEdit
      Left = 91
      Top = 44
      Width = 261
      Height = 21
      DataField = 'LECT_NM'
      DataSource = DS_GAEDCHAT
      DragCursor = crDefault
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object DBEd_PLACE: TDBEdit
      Left = 91
      Top = 69
      Width = 261
      Height = 21
      DataField = 'EDU_PLACE'
      DataSource = DS_GAEDCHAT
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
    end
    object DBEd_BUD: TDBEdit
      Left = 91
      Top = 93
      Width = 81
      Height = 21
      DataField = 'BUD'
      DataSource = DS_GAEDCHAT
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 10
      OnChange = DBEd_BUDChange
    end
    object DBEd_MONY_REAL: TDBEdit
      Left = 220
      Top = 93
      Width = 71
      Height = 21
      DataField = 'MONY_REAL'
      DataSource = DS_GAEDCHAT
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 11
      OnChange = DBEd_BUDChange
    end
    object DBEd_DID: TDBEdit
      Left = 497
      Top = 44
      Width = 183
      Height = 21
      DataField = 'EDU_DID'
      DataSource = DS_GAEDCHAT
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object DBEd_INS_AMT: TDBEdit
      Left = 497
      Top = 68
      Width = 81
      Height = 21
      DataField = 'EMP_INS_AMT'
      DataSource = DS_GAEDCHAT
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 9
    end
    object SpinEd_Chasu: TSpinEdit
      Left = 91
      Top = 19
      Width = 44
      Height = 22
      MaxLength = 4
      MaxValue = 100
      MinValue = 1
      TabOrder = 0
      Value = 1
      OnChange = SpinEd_ChasuChange
    end
    object NumEdit1: TNumEdit
      Left = 360
      Top = 93
      Width = 91
      Height = 21
      TabStop = False
      Color = clSilver
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 12
      Text = '            '
      DisplayFormat = '###,###,###'
      ErrorMessage = '[No Text]'
    end
    object bbt_input: TBitBtn
      Left = 496
      Top = 91
      Width = 80
      Height = 25
      Caption = #52628#44032'(&N)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 13
      OnClick = bbt_inputClick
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
    object bbt_delete: TBitBtn
      Left = 577
      Top = 91
      Width = 80
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
      OnClick = bbt_deleteClick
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
    object bbt_save: TBitBtn
      Left = 657
      Top = 91
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 15
      OnClick = bbt_saveClick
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
    object bbt_print: TBitBtn
      Left = 839
      Top = 91
      Width = 80
      Height = 25
      Caption = #51064#49604'(&P)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 16
      Visible = False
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
    object pl_Wait2: TPanel
      Left = 339
      Top = 115
      Width = 253
      Height = 56
      BevelInner = bvLowered
      BevelWidth = 2
      Color = 8421631
      TabOrder = 19
      Visible = False
      object Label24: TLabel
        Left = 77
        Top = 23
        Width = 160
        Height = 13
        Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Animate1: TAnimate
        Left = 17
        Top = 5
        Width = 16
        Height = 16
        Active = True
        CommonAVI = aviFindComputer
        StopFrame = 8
      end
    end
    object btn_EXCEL: TBitBtn
      Left = 738
      Top = 91
      Width = 100
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 20
      OnClick = btn_EXCELClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 77
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #52264#49688#48324
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 18
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 566
    Width = 954
    Height = 19
    Panels = <>
  end
  object DS_GAEDCHAT: TDataSource
    DataSet = CDSet_GAEDCHAT
    OnStateChange = DS_GAEDCHATStateChange
    OnDataChange = DS_GAEDCHATDataChange
    Left = 385
    Top = 243
  end
  object DS_GAEDCAPT: TDataSource
    DataSet = CDSet_GAEDCAPT
    Left = 633
    Top = 425
  end
  object DS_edu: TDataSource
    DataSet = CDSet_edu
    Left = 495
    Top = 65520
  end
  object CDSet037: TADOQuery
    Active = True
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    CCD,'#9
      '    CODEGUBN,'
      '    CODNAME,'#9
      '    ETC,'
      '    ISNULL(SORT,0) SORT,'
      '    YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'037'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT, CCD')
    Left = 158
    Top = 65525
    object CDSet037CCD: TStringField
      DisplayWidth = 10
      FieldName = 'CCD'
      Size = 10
    end
    object CDSet037CODEGUBN: TStringField
      DisplayWidth = 3
      FieldName = 'CODEGUBN'
      Size = 3
    end
    object CDSet037CODNAME: TStringField
      DisplayWidth = 50
      FieldName = 'CODNAME'
      Size = 50
    end
    object CDSet037ETC: TStringField
      FieldName = 'ETC'
      Size = 100
    end
    object CDSet037SORT: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object CDSet037YN: TStringField
      DisplayWidth = 1
      FieldName = 'YN'
      Size = 1
    end
  end
  object DS037: TDataSource
    DataSet = CDSet037
    Left = 204
    Top = 65524
  end
  object CDSet_edu: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    EDU_CRSE_CD,'
      '    EDU_CRSE_NM,'
      '    EDU_CLS_CD,'
      '    EDU_CTNT,'
      '    EDU_PTS,'
      '    PERSN_CON,'
      '    NEC_CLS,'
      '    REGDTE,'
      '    CHA_DTE,'
      '    YN_YN,'
      '    RE_YN'
      'FROM GAEDCURT')
    Left = 440
    Top = 65520
    object CDSet_eduEDU_CRSE_CD: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_CRSE_CD'
      Size = 8
    end
    object CDSet_eduEDU_CRSE_NM: TStringField
      DisplayWidth = 100
      FieldName = 'EDU_CRSE_NM'
      Size = 100
    end
  end
  object CDSet_GAEDCHAT: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_GAEDCHATAfterOpen
    AfterEdit = CDSet_GAEDCHATAfterEdit
    BeforePost = CDSet_GAEDCHATBeforePost
    BeforeDelete = CDSet_GAEDCHATBeforeDelete
    AfterScroll = CDSet_GAEDCHATAfterScroll
    Parameters = <>
    SQL.Strings = (
      'Select A.*, B.EDU_CLS_CD EDU_CLS_CD'
      'From GAEDCHAT A, GAEDCURT B        '
      'where A.EDU_CRSE_CD = B.EDU_CRSE_CD')
    Left = 280
    Top = 209
    object CDSet_GAEDCHATEDU_YR: TStringField
      Tag = 1
      DisplayLabel = #45380#46020
      DisplayWidth = 4
      FieldName = 'EDU_YR'
      Size = 4
    end
    object CDSet_GAEDCHATLu_EDU_CLS_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44396#48516
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CLS_CD'
      LookupDataSet = CDSet037
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'EDU_CLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet_GAEDCHATLu_EDU_CRSE_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#47749
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE_CD'
      LookupDataSet = GADMCOS.CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Size = 100
      Lookup = True
    end
    object CDSet_GAEDCHATCa_JANAK: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_JANAK'
      Calculated = True
    end
    object CDSet_GAEDCHATEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
      Size = 10
    end
    object CDSet_GAEDCHATEDU_ORD_NUM: TIntegerField
      Tag = 1
      DisplayLabel = #52264#49688
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_GAEDCHATT_EDU_CAPA: TIntegerField
      Tag = 1
      DisplayLabel = #52509#44368#50977#51221#50896
      FieldName = 'T_EDU_CAPA'
    end
    object CDSet_GAEDCHATT_ATT_NUM: TIntegerField
      Tag = 1
      DisplayLabel = #52280#49437#51064#50896
      FieldName = 'T_ATT_NUM'
    end
    object CDSet_GAEDCHATEDU_PLACE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#51109#49548
      FieldName = 'EDU_PLACE'
      Size = 100
    end
    object CDSet_GAEDCHATEDU_SDTE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#49884#51089#51068
      FieldName = 'EDU_SDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet_GAEDCHATEDU_EDTE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#51333#47308#51068
      FieldName = 'EDU_EDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet_GAEDCHATLECT_NM: TStringField
      Tag = 1
      DisplayLabel = #44053#49324#47749
      FieldName = 'LECT_NM'
      Size = 100
    end
    object CDSet_GAEDCHATEDU_DID: TStringField
      FieldName = 'EDU_DID'
    end
    object CDSet_GAEDCHATBUD: TBCDField
      FieldName = 'BUD'
      DisplayFormat = '###,##0'
      Precision = 12
      Size = 0
    end
    object CDSet_GAEDCHATMONY_REAL: TBCDField
      FieldName = 'MONY_REAL'
      DisplayFormat = '###,##0'
      Precision = 12
      Size = 0
    end
    object CDSet_GAEDCHATEMP_INS_AMT: TBCDField
      FieldName = 'EMP_INS_AMT'
      DisplayFormat = '###,##0'
      Precision = 12
      Size = 0
    end
    object CDSet_GAEDCHATEDU_TIM: TBCDField
      Tag = 1
      DisplayLabel = #44368#50977#49884#44036
      FieldName = 'EDU_TIM'
      Precision = 12
      Size = 0
    end
    object CDSet_GAEDCHATEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet_GAEDCHATEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet_GAEDCHATEDU_CLS_CD: TStringField
      FieldName = 'EDU_CLS_CD'
      Size = 2
    end
  end
  object CDSet_Chk1: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 280
    Top = 266
    object CDSet_Chk1EDU_CLS_CD: TStringField
      DisplayWidth = 4
      FieldName = 'EDU_CLS_CD'
      Size = 4
    end
    object CDSet_Chk1EDU_CRSE_CD: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_CRSE_CD'
      Size = 8
    end
    object CDSet_Chk1EDU_YR: TStringField
      DisplayWidth = 4
      FieldName = 'EDU_YR'
      Size = 4
    end
    object CDSet_Chk1EDU_ORD_NUM: TIntegerField
      DisplayWidth = 2
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_Chk1T_EDU_CAPA: TIntegerField
      DisplayWidth = 4
      FieldName = 'T_EDU_CAPA'
    end
    object CDSet_Chk1T_ATT_NUM: TIntegerField
      DisplayWidth = 4
      FieldName = 'T_ATT_NUM'
    end
    object CDSet_Chk1EDU_PLACE: TStringField
      DisplayWidth = 100
      FieldName = 'EDU_PLACE'
      Size = 100
    end
    object CDSet_Chk1EDU_SDTE: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_SDTE'
      Size = 8
    end
    object CDSet_Chk1EDU_EDTE: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_EDTE'
      Size = 8
    end
    object CDSet_Chk1LECT_NM: TStringField
      DisplayWidth = 50
      FieldName = 'LECT_NM'
      Size = 50
    end
    object CDSet_Chk1EDU_DID: TStringField
      DisplayWidth = 30
      FieldName = 'EDU_DID'
      Size = 30
    end
    object CDSet_Chk1BUD: TFloatField
      DisplayWidth = 16
      FieldName = 'BUD'
      DisplayFormat = '###,###,###'
    end
    object CDSet_Chk1MONY_REAL: TFloatField
      DisplayWidth = 16
      FieldName = 'MONY_REAL'
      DisplayFormat = '###,###,###'
    end
    object CDSet_Chk1EMP_INS_AMT: TFloatField
      DisplayWidth = 16
      FieldName = 'EMP_INS_AMT'
      DisplayFormat = '###,###,###'
    end
    object CDSet_Chk1Ca_JANAK: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_JANAK'
      Calculated = True
    end
    object CDSet_Chk1Lu_EDU_CLS_CD: TStringField
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CLS_CD'
      LookupDataSet = CDSet037
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'EDU_CLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet_Chk1Lu_EDU_CRSE_CD: TStringField
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE_CD'
      LookupDataSet = GADMCOS.CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Size = 100
      Lookup = True
    end
    object CDSet_Chk1EDU_TIM: TBCDField
      FieldName = 'EDU_TIM'
      Precision = 12
      Size = 0
    end
    object CDSet_Chk1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet_Chk1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
  object CDSet_GAEDCAPT: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    AfterOpen = CDSet_GAEDCAPTAfterOpen
    BeforePost = CDSet_GAEDCAPTBeforePost
    OnCalcFields = CDSet_GAEDCAPTCalcFields
    Parameters = <>
    SQL.Strings = (
      'Select * From GAEDCAPT')
    Left = 520
    Top = 421
    object CDSet_GAEDCAPTEDU_CRSE_CD: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_CRSE_CD'
      Size = 8
    end
    object CDSet_GAEDCAPTEDU_YR: TStringField
      DisplayWidth = 4
      FieldName = 'EDU_YR'
      Size = 4
    end
    object CDSet_GAEDCAPTEDU_ORD_NUM: TIntegerField
      DisplayWidth = 2
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_GAEDCAPTJOBTYPE_CD: TStringField
      DisplayWidth = 4
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet_GAEDCAPTSEX: TStringField
      DisplayWidth = 1
      FieldName = 'SEX'
      Size = 1
    end
    object CDSet_GAEDCAPTPOSRK_CD: TStringField
      DisplayWidth = 4
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet_GAEDCAPTBLNDEPT: TStringField
      DisplayWidth = 5
      FieldName = 'BLNDEPT'
      Size = 5
    end
    object CDSet_GAEDCAPTJOB_CD: TStringField
      DisplayWidth = 4
      FieldName = 'JOB_CD'
      Size = 4
    end
    object CDSet_GAEDCAPTEDU_CAPA: TIntegerField
      DisplayWidth = 4
      FieldName = 'EDU_CAPA'
    end
    object CDSet_GAEDCAPTATT_NUM: TIntegerField
      DisplayWidth = 4
      FieldName = 'ATT_NUM'
    end
    object CDSet_GAEDCAPTLu_DEPT_CD: TStringField
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BLNDEPT'
      Size = 50
      Lookup = True
    end
    object CDSet_GAEDCAPTLu_JOBTYPE_CD: TStringField
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Size = 50
      Lookup = True
    end
    object CDSet_GAEDCAPTLu_POSRK_CD: TStringField
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Size = 50
      Lookup = True
    end
    object CDSet_GAEDCAPTLu_JOB_CD: TStringField
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Size = 50
      Lookup = True
    end
    object CDSet_GAEDCAPTCcSEX: TStringField
      FieldKind = fkCalculated
      FieldName = 'CcSEX'
      Calculated = True
    end
    object CDSet_GAEDCAPTEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet_GAEDCAPTEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet_GAEDCAPTAPPT_FROM: TStringField
      FieldName = 'APPT_FROM'
      Size = 10
    end
    object CDSet_GAEDCAPTAPPT_TO: TStringField
      FieldName = 'APPT_TO'
      Size = 10
    end
  end
  object CDSet_Chk2: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 520
    Top = 485
    object CDSet_Chk2EDU_CRSE_CD: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_CRSE_CD'
      Size = 8
    end
    object CDSet_Chk2EDU_YR: TStringField
      DisplayWidth = 4
      FieldName = 'EDU_YR'
      Size = 4
    end
    object CDSet_Chk2EDU_ORD_NUM: TIntegerField
      DisplayWidth = 2
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_Chk2JOBTYPE_CD: TStringField
      DisplayWidth = 4
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet_Chk2SEX: TStringField
      DisplayWidth = 1
      FieldName = 'SEX'
      Size = 1
    end
    object CDSet_Chk2POSRK_CD: TStringField
      DisplayWidth = 4
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet_Chk2BLNDEPT: TStringField
      DisplayWidth = 5
      FieldName = 'BLNDEPT'
      Size = 5
    end
    object CDSet_Chk2JOB_CD: TStringField
      DisplayWidth = 4
      FieldName = 'JOB_CD'
      Size = 4
    end
    object CDSet_Chk2EDU_CAPA: TIntegerField
      DisplayWidth = 4
      FieldName = 'EDU_CAPA'
    end
    object CDSet_Chk2ATT_NUM: TIntegerField
      DisplayWidth = 4
      FieldName = 'ATT_NUM'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 871
    Top = 74
  end
end
