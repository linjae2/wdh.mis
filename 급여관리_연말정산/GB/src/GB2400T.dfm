object GB2400S: TGB2400S
  Left = 0
  Top = 226
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GB2400S-'#44553#50668#45236#50669' '#51200#51109
  ClientHeight = 538
  ClientWidth = 930
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 96
    Width = 930
    Height = 423
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGridEH1TitleClick
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 930
    Height = 96
    Align = alTop
    BevelInner = bvSpace
    BevelOuter = bvNone
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label5: TLabel
      Left = 761
      Top = 21
      Width = 77
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = 'PC'#50640' '#51200#51109#46104#45716' '#54028#51068#47749
      Color = clTeal
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object ed_SaveFile: TEdit
      Left = 760
      Top = 47
      Width = 79
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Visible = False
    end
    object Search_1: TPanel
      Left = 1
      Top = 1
      Width = 488
      Height = 94
      Align = alLeft
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 1
      object Label4: TLabel
        Left = 108
        Top = 38
        Width = 59
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51648#44553#45380#50900
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label42: TLabel
        Left = 108
        Top = 63
        Width = 59
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51648#44553#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label45: TLabel
        Left = 198
        Top = 63
        Width = 56
        Height = 13
        Caption = #51648#44553#48337#50896
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 279
        Top = 62
        Width = 59
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48337#50896#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object mskYM: TMaskEdit
        Left = 169
        Top = 34
        Width = 61
        Height = 20
        Cursor = crIBeam
        Color = clWhite
        EditMask = '!9999-!99;0;_'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        ParentFont = False
        TabOrder = 0
        Text = '199907'
        OnEnter = mskYMEnter
        OnKeyDown = mskYMKeyDown
      end
      object spbt_YM: TSpinButton
        Left = 228
        Top = 35
        Width = 15
        Height = 19
        DownGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0300E03DE03DE03D
          E03D0000E03DE03DE03DE03D0004E03DE03DE03D000000000000E03DE03DE03D
          B602E03DE03D00000000000000000000E03DE03DD400E03D0000000000000000
          000000000000E03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC681}
        TabOrder = 1
        UpGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0500E03D00000000
          00000000000000000000E03DE800E03DE03D00000000000000000000E03DE03D
          6B00E03DE03DE03D000000000000E03DE03DE03D0800E03DE03DE03DE03D0000
          E03DE03DE03DE03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC781}
        OnDownClick = spbt_YMDownClick
        OnUpClick = spbt_YMUpClick
      end
      object cbxList: TComboBox
        Left = 244
        Top = 34
        Width = 240
        Height = 20
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Style = csDropDownList
        DropDownCount = 15
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnChange = cbxListChange
        OnEnter = cbxListEnter
        OnKeyDown = cbxListKeyDown
      end
      object dblcbx_Pycd: TDBLookupComboBox
        Left = 169
        Top = 59
        Width = 110
        Height = 20
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ListSource = GBDMS.DS_Py_Kind
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = dblcbx_PycdClick
        OnKeyDown = dblcbx_PycdKeyDown
      end
      object dblcbx_Hospi_Cls: TDBLookupComboBox
        Left = 340
        Top = 59
        Width = 144
        Height = 20
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource101
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        OnClick = dblcbx_Hospi_ClsClick
        OnKeyDown = dblcbx_Hospi_ClsKeyDown
      end
      object rg_File: TRzRadioGroup
        Left = 5
        Top = 14
        Width = 98
        Height = 75
        Ctl3D = True
        FlatColor = clNavy
        FlatColorAdjustment = 130
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        GradientColorStyle = gcsMSOffice
        ItemFrameColor = 8409372
        ItemHotTrack = True
        ItemHighlightColor = 2203937
        ItemIndex = 0
        Items.Strings = (
          #44553#50668'DATA'
          #49548#44553'DATA'
          #52264#50529'DATA')
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 5
        OnClick = rg_File1Click
      end
      object RzPanel3: TRzPanel
        Left = 4
        Top = 2
        Width = 90
        Height = 22
        Caption = #44396#48516
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
      end
    end
    object rg_JobType: TRzRadioGroup
      Left = 493
      Top = 16
      Width = 412
      Height = 35
      Columns = 5
      Ctl3D = True
      FlatColor = clNavy
      FlatColorAdjustment = 130
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      GradientColorStyle = gcsMSOffice
      ItemFrameColor = 8409372
      ItemHotTrack = True
      ItemHighlightColor = 2203937
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#51649
        #53945#49688#52824#47308#49324
        #45800#49884#44036' I('#47560#52712#44284')'
        #45800#49884#44036' II'
        #55148#47581#44540#47196)
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 2
      OnClick = rg_File1Click
    end
    object RzPanel1: TRzPanel
      Left = 492
      Top = 2
      Width = 90
      Height = 22
      Caption = #51649#51333#44396#48516
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object BitBtn2: TBitBtn
      Left = 492
      Top = 61
      Width = 90
      Height = 25
      Caption = #54637#47785#49444#51221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = BitBtn21Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFD6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE94D6DBDBFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFD6DBDB6BAE9493CBB76BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B2A1EDD986C9B26B
        AE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
        6BAE9482C8B18AE8D082E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B28CE8D179E5C974E3C778E4C988
        E7CF82C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE9493CBB8
        A6EDDB8AE8D07DE5CB79E5C979E5C97DE5CB8AE8D082C8B16BAE94D6DBDBFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF6BAE948ACAB4A0ECD97DC7AF6BAE9478C6AD84
        E7CE82E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        6BAE949ECCBB6BAE94FFFFFF6BAE9496C9B7CCEDE5C9ECE3CCEDE597CAB76BAE
        94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFF6B
        AE949BCAB9D8F0EAD5EFE9D9F1EB9DCBBA6BAE94D6DBDBFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE949FCCBCE5F5F1E5F5F1EBF7
        F4A3CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF6BAE94A3CEBEF3FAF9A4CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94A7CFBF6BAE
        94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFFFFFFFF}
      Spacing = 2
    end
    object bbt_Query: TBitBtn
      Left = 582
      Top = 61
      Width = 90
      Height = 25
      Caption = #51312#54924
      TabOrder = 5
      OnClick = bbt_Query1Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F4F994A9
        CBF9FAFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFB6C7E0335CA54880B94B73B3EFF2F8FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8C9E15184BC7DB5D77FB5
        D65691C34572B1F5F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFB9CBE2588EC18FC5DFA0D3E793C7E0619BC9466197F7F9FCFFFFFFFFFFFF
        D8E5F183ABD15A8FC14D87BE4C85BD5286BB4C81BB87BFDBA3D5E8A5D7E980BB
        DA3F65ACEDF1F7FFFFFFFFFFFFB9D1E6609AC86FA0CAA6C3DEE2EBF4E2EBF4A4
        BEDC538DC179B4D699CCE38DC4DE4F83BCEDF1F8FFFFFFFFFFFFD9E7F2659FCA
        A3C4DEFEFBF9FCF8F3FBF5EFFBF5EFFCF8F4FEFCFA5894C46FABD24073BEBBCD
        E3FFFFFFFFFFFFFFFFFF8BB9D876AAD1FDFBF9FBF5EFFAF4ECFAF4ECFAF4EDFA
        F4EDFBF6F0FEFCFA4F85BB6B95C5FFFFFFFFFFFFFFFFFFFFFFFF68A7CDACCCE4
        FCF7F1FAF3EBFAF3EBFAF3EBFAF4ECFAF4ECFAF4EDFCF8F3A5BFDC5589BEFFFF
        FFFFFFFFFFFFFFFFFFFF62A6CDE4EFF6FAF3ECFAF2EAFAF2EAFAF3EBFAF3EBFA
        F3ECFAF4ECFBF5EFE2EBF44D87BEFFFFFFFFFFFFFFFFFFFFFFFF63A8CFE5EFF7
        FAF3EBFAF2E9FAF2EAFAF2EAFAF3EBFAF3EBFAF3ECFBF5EEE2EBF4508BBFFFFF
        FFFFFFFFFFFFFFFFFFFF6CADD2AED1E6FBF6F0F9F1E8F9F2E9FAF2E9FAF2EAFA
        F3EBFAF3EBFCF7F2A7C4DF5B92C3FFFFFFFFFFFFFFFFFFFFFFFF91C2DD7DB6D7
        FDFAF7FAF3EBF9F1E8F9F2E9FAF2E9FAF2EAFBF5EEFDFBF971A4CD84AED2FFFF
        FFFFFFFFFFFFFFFFFFFFDCECF470B0D4A9CFE5FDFAF7FBF5EFFAF2EAFAF3EBFB
        F6F1FDFBF9A3C5DF639BC9D8E6F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFDCEC
        70B0D47DB7D7AFD1E6E5F0F7E4EFF6ACCEE477ADD267A1CCBAD3E7FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCECF491C3DD6DAED265A9CF63A7CE6A
        A8D08CBBD9DAE8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object spbt_SaveFile: TBitBtn
      Left = 672
      Top = 61
      Width = 90
      Height = 25
      Caption = #54028#51068#47196#51200#51109
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = spbt_SaveFile1Click
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
        3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
        0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
        00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
        23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
        FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
        FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
        23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
        3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      Spacing = 2
    end
    object bbt_Exit: TBitBtn
      Left = 818
      Top = 61
      Width = 90
      Height = 25
      Caption = #45803#44592
      TabOrder = 7
      OnClick = bbt_Exit1Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
        C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
        474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
        585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
        D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
        A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
        606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
        C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
        A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
        84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
        D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
        904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
        91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
        D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
        9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
        7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
        DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
        9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
        7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
        E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
        7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
        D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 519
    Width = 930
    Height = 19
    Panels = <>
  end
  object stgd_Data: TAdvStringGrid
    Left = 0
    Top = 96
    Width = 930
    Height = 423
    Cursor = crDefault
    Align = alClient
    ColCount = 10
    DefaultRowHeight = 21
    FixedCols = 7
    RowCount = 6
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 3
    OnDrawCell = stgd_DataDrawCell
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'MS Sans Serif'
    ActiveCellFont.Style = [fsBold]
    AutoNumAlign = True
    Filter = <>
    FixedColWidth = 15
    FixedRowAlways = True
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FloatFormat = '%.2f'
    Look = glClassic
    PrintSettings.DateFormat = 'dd/mm/yyyy'
    PrintSettings.Font.Charset = DEFAULT_CHARSET
    PrintSettings.Font.Color = clWindowText
    PrintSettings.Font.Height = -11
    PrintSettings.Font.Name = 'MS Sans Serif'
    PrintSettings.Font.Style = []
    PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
    PrintSettings.FixedFont.Color = clWindowText
    PrintSettings.FixedFont.Height = -11
    PrintSettings.FixedFont.Name = 'MS Sans Serif'
    PrintSettings.FixedFont.Style = []
    PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
    PrintSettings.HeaderFont.Color = clWindowText
    PrintSettings.HeaderFont.Height = -11
    PrintSettings.HeaderFont.Name = 'MS Sans Serif'
    PrintSettings.HeaderFont.Style = []
    PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
    PrintSettings.FooterFont.Color = clWindowText
    PrintSettings.FooterFont.Height = -11
    PrintSettings.FooterFont.Name = 'MS Sans Serif'
    PrintSettings.FooterFont.Style = []
    PrintSettings.PageNumSep = '/'
    ScrollWidth = 16
    SearchFooter.FindNextCaption = 'Find &next'
    SearchFooter.FindPrevCaption = 'Find &previous'
    SearchFooter.Font.Charset = DEFAULT_CHARSET
    SearchFooter.Font.Color = clWindowText
    SearchFooter.Font.Height = -11
    SearchFooter.Font.Name = 'MS Sans Serif'
    SearchFooter.Font.Style = []
    SearchFooter.HighLightCaption = 'Highlight'
    SearchFooter.HintClose = 'Close'
    SearchFooter.HintFindNext = 'Find next occurence'
    SearchFooter.HintFindPrev = 'Find previous occurence'
    SearchFooter.HintHighlight = 'Highlight occurences'
    SearchFooter.MatchCaseCaption = 'Match case'
    Version = '3.5.5.0'
    ColWidths = (
      15
      64
      64
      64
      64
      64
      64
      64
      64
      64)
    RowHeights = (
      21
      21
      21
      21
      21
      21)
    object Comm_List: TPanel
      Left = 591
      Top = 0
      Width = 224
      Height = 422
      BevelInner = bvLowered
      TabOrder = 2
      Visible = False
      object Panel3: TPanel
        Left = 2
        Top = 2
        Width = 220
        Height = 41
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object RadioButton1: TRadioButton
          Left = 4
          Top = 5
          Width = 77
          Height = 12
          Caption = #51204#52404#49440#53469
          Checked = True
          TabOrder = 0
          TabStop = True
          OnClick = RadioButton1Click
        end
        object RadioButton2: TRadioButton
          Left = 4
          Top = 22
          Width = 77
          Height = 12
          Caption = #51204#52404#54644#51228
          TabOrder = 1
          OnClick = RadioButton2Click
        end
        object BitBtn1: TBitBtn
          Left = 122
          Top = 8
          Width = 90
          Height = 25
          Caption = #54869#51064
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = BitBtn21Click
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFD6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE94D6DBDBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFD6DBDB6BAE9493CBB76BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B2A1EDD986C9B26B
            AE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
            6BAE9482C8B18AE8D082E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B28CE8D179E5C974E3C778E4C988
            E7CF82C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE9493CBB8
            A6EDDB8AE8D07DE5CB79E5C979E5C97DE5CB8AE8D082C8B16BAE94D6DBDBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFF6BAE948ACAB4A0ECD97DC7AF6BAE9478C6AD84
            E7CE82E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            6BAE949ECCBB6BAE94FFFFFF6BAE9496C9B7CCEDE5C9ECE3CCEDE597CAB76BAE
            94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFF6B
            AE949BCAB9D8F0EAD5EFE9D9F1EB9DCBBA6BAE94D6DBDBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE949FCCBCE5F5F1E5F5F1EBF7
            F4A3CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF6BAE94A3CEBEF3FAF9A4CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94A7CFBF6BAE
            94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFFFFFFFF}
          Spacing = 2
        end
      end
      object StatusBar2: TStatusBar
        Left = 2
        Top = 401
        Width = 220
        Height = 19
        Panels = <>
      end
      object FieldList_Grid: TAdvStringGrid
        Left = 2
        Top = 43
        Width = 220
        Height = 358
        Cursor = crDefault
        Align = alClient
        ColCount = 6
        DefaultRowHeight = 21
        RowCount = 5
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 2
        OnDrawCell = FieldList_GridDrawCell
        OnCanEditCell = FieldList_GridCanEditCell
        OnCheckBoxClick = FieldList_GridCheckBoxClick
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        Filter = <>
        FixedColWidth = 20
        FixedColAlways = True
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
        Look = glClassic
        MouseActions.CheckAllCheck = True
        MouseActions.PreciseCheckBoxCheck = True
        PrintSettings.DateFormat = 'dd/mm/yyyy'
        PrintSettings.Font.Charset = DEFAULT_CHARSET
        PrintSettings.Font.Color = clWindowText
        PrintSettings.Font.Height = -11
        PrintSettings.Font.Name = 'MS Sans Serif'
        PrintSettings.Font.Style = []
        PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
        PrintSettings.FixedFont.Color = clWindowText
        PrintSettings.FixedFont.Height = -11
        PrintSettings.FixedFont.Name = 'MS Sans Serif'
        PrintSettings.FixedFont.Style = []
        PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
        PrintSettings.HeaderFont.Color = clWindowText
        PrintSettings.HeaderFont.Height = -11
        PrintSettings.HeaderFont.Name = 'MS Sans Serif'
        PrintSettings.HeaderFont.Style = []
        PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
        PrintSettings.FooterFont.Color = clWindowText
        PrintSettings.FooterFont.Height = -11
        PrintSettings.FooterFont.Name = 'MS Sans Serif'
        PrintSettings.FooterFont.Style = []
        PrintSettings.PageNumSep = '/'
        ScrollWidth = 16
        SearchFooter.FindNextCaption = 'Find &next'
        SearchFooter.FindPrevCaption = 'Find &previous'
        SearchFooter.Font.Charset = DEFAULT_CHARSET
        SearchFooter.Font.Color = clWindowText
        SearchFooter.Font.Height = -11
        SearchFooter.Font.Name = 'MS Sans Serif'
        SearchFooter.Font.Style = []
        SearchFooter.HighLightCaption = 'Highlight'
        SearchFooter.HintClose = 'Close'
        SearchFooter.HintFindNext = 'Find next occurence'
        SearchFooter.HintFindPrev = 'Find previous occurence'
        SearchFooter.HintHighlight = 'Highlight occurences'
        SearchFooter.MatchCaseCaption = 'Match case'
        Version = '3.5.5.0'
        ColWidths = (
          20
          25
          162
          64
          64
          64)
      end
    end
    object Memo1: TMemo
      Left = 72
      Top = 224
      Width = 457
      Height = 177
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 3
      Visible = False
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 197
    Top = 140
  end
  object Svdlg_File: TSaveDialog
    Filter = 'Text_File(*.txt)|*.txt|*.TXT'
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 512
    Top = 88
  end
  object CDSet_List: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 312
    Top = 208
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        '                  SELECT   /*'#44553#50668#51068'              */        PY_DT   ' +
        '     ,'
      
        '                           /*'#44060#51064#48264#54840'            */        ID       ' +
        '    ,'
      
        '                           /*'#49457#47749'                */        NM     ' +
        '      ,'
      
        '                           /*'#51452#48124#48264#54840'            */        SSN      ' +
        '    ,'
      
        '                           /*'#51649#51333'                */        JOBTYPE' +
        '_CD   ,'
      
        '                           /*'#51649#44553'                */        POSRK_C' +
        'D     ,'
      
        '                           /*'#54840#48393'                */        NEW_PYS' +
        'TEP   ,'
      
        '                           /*'#48512#49436'                */        DEPT_NM' +
        '      ,'
      
        '                           /*'#51077#49324#51068'              */        IN_HOSPI' +
        '_DT  ,'
      
        '                           /*'#48376#48393'100%            */        PYMT_HU' +
        'ND    ,'
      
        '                           /*'#48376#48393'                */        PYMT_BO' +
        'N     ,'
      
        '                           /*'#51649#52293#49688#45817'            */        DUTY_ALW ' +
        '    ,'
      
        '                           /*'#51649#47924#49688#45817'            */        JOB_ALW  ' +
        '    ,'
      
        '                           /*'#51652#47308#49688#45817'            */        TRT_ALW  ' +
        '    ,'
      
        '                           /*'#51648#51221#51652#47308#49688#45817'        */        PRTRT_ALW  ' +
        '  ,'
      
        '                           /*'#44592#49696#49688#45817'            */        TECH_ALW ' +
        '    ,'
      
        '                           /*'#44592#49696#49688#45817'            */        JD_ALW   ' +
        '    ,'
      
        '                           /*'#52636#45225#49688#45817'            */        MNTR_ALW ' +
        '    ,'
      
        '                           /*'#48324#51221#49688#45817'            */        SPEC_ALW ' +
        '    ,'
      
        '                           /*'#44048#49324#49688#45817'            */        AUDT_ALW ' +
        '    ,'
      
        '                           /*'#48708#49436#49688#45817'            */        SEC_ALW  ' +
        '    ,'
      
        '                           /*'#48152#51109#49688#45817'            */        LDR_ALW  ' +
        '    ,'
      
        '                           /*'#51221#50529#49688#45817'            */        FXMN_ALW ' +
        '    ,'
      
        '                           /*'#51109#44592#44540#49549#49688#45817'        */        LTERM_ALW  ' +
        '  ,'
      
        '                           /*'#44032#44228#48372#51312#49688#45817'        */        LVSPRT_ALW ' +
        '  ,'
      
        '                           /*'#44553#49885#48372#51312#48708'          */        MEAL_SPRT_' +
        'M  ,'
      
        '                           /*'#44368#53685#48372#51312#48708'          */        TRAF_SPRT_' +
        'M  ,'
      
        '                           /*'#44032#51313#49688#45817'            */        FAMLY_ALW' +
        '    ,'
      
        '                           /*'#50948#54744#49688#45817'            */        DNGR_ALW ' +
        '    ,'
      
        '                           /*'#45824#50864#49688#45817'            */        DWOO_ALW ' +
        '    ,'
      
        '                           /*'#44592#53440#49688#45817'1           */        OTH1_ALW ' +
        '    ,'
      
        '                           /*'#44592#53440#49688#45817'2           */        OTH2_ALW ' +
        '    ,'
      
        '                           /*'#44592#53440#49688#45817'3           */        OTH3_ALW ' +
        '    ,'
      
        '                           /*'#44592#53440#51648#44553'1           */        OTHER_PY1' +
        '    ,'
      
        '                           /*'#44592#53440#51648#44553'2           */        OTHER_PY2' +
        '    ,'
      
        '                           /*'#51473#44256#54617#51088#44552'          */        TEEN_FEE  ' +
        '   ,'
      
        '                           /*'#45824#54617#54617#48708#48372#51312'        */        UNIV_SPRT  ' +
        '  ,'
      
        '                           /*'#50629#47924#48372#51312#48708'          */        PRMT_ALW  ' +
        '   ,'
      
        '                           /*'#55092#51068#44540#47924#49688#45817'        */        HOLI_ALW   ' +
        '  ,'
      
        '                           /*'#49884#44036#50808#49688#45817'          */        OT_ALW    ' +
        '   ,'
      
        '                           /*'#50556#44036#44540#47924#49688#45817'        */        NGT_ALW    ' +
        '  ,'
      
        '                           /*'#53685#49345#50556#44540#49688#45817'        */        NNGT_ALW   ' +
        '  ,'
      
        '                           /*'#49884#44036#51228#49884#44036#44553'        */        PTM_PTMPY  ' +
        '  ,'
      
        '                           /*'#49884#44036#51228#65327#65332#49688#45817'      */        PTM_OTPY    ' +
        ' ,'
      
        '                           /*'#49345#50668#44552'              */        BNS     ' +
        '     ,'
      
        '                           /*'#53945#48324#49345#50668#44552'          */        SPC_BNS   ' +
        '   ,'
      
        '                           /*'#52404#47141#45800#47144#48708'          */        PTRAIN_MN ' +
        '   ,'
      
        '                           /*'#51221#44540#49688#45817'            */        ATT_ALW  ' +
        '    ,'
      
        '                           /*'#49457#44284#44553'              */        INCNTIV ' +
        '     ,'
      
        '                           /*'#50672#50900#52264#49688#45817'          */        NOREST_ALW' +
        '   ,'
      
        '                           (PY_GATAX_C + BNS_GATAX_C)      GATAX' +
        '_PAY    ,'
      
        '                           (PY_RES_TAX + BNS_RES_TAX)      RES_T' +
        'AX      ,'
      
        '                           /*'#44553#50668#44592#44552#52636#50672#44552'      */        PY_FUND_MN  ' +
        ' ,'
      
        '                           /*'#49345#50668#44592#44552#52636#50672'        */        BNS_FUND_MN' +
        '  ,'
      
        '                           /*'#51116#54805#51200#52629'            */        JAEH_SVG ' +
        '    ,'
      
        '                           /*'#44540#47196#51088#51109#44592#51200#52629'      */        WKER_SVG    ' +
        ' ,'
      
        '                           /*'#45453#50612#52492#53945#48324#49464'        */        RURAL_TAX  ' +
        '  ,'
      
        '                           /*'#48708#44284#49464'              */        EXEMPT  ' +
        '     ,'
      
        '                           /*'#44368#50896#44277#51228#44552'          */        TEACH_MN  ' +
        '   ,'
      
        '                           /*'#44368#50896#44277#51228#45824#52636'        */        TEACH_LND  ' +
        '  ,'
      
        '                           /*'#44397#48124#50672#44552'            */        NPEN_MONY' +
        '    ,'
      
        '                                                           NPEN_' +
        'DCSN    , '
      
        '                           /*'#51032#47308#48372#54744#47308'          */        CAREINS_MN' +
        '   ,'
      
        '                           /*'#47560#51012#44552#44256#49345#54872'        */        VILBNK_RPY ' +
        '  ,'
      
        '                           /*'#45432#51312#54924#48708'            */        UNFEE_DED' +
        '    ,'
      
        '                           /*'#44592#49689#49324#48708'            */        DON_DED  ' +
        '    ,'
      
        '                           /*'#51109#44592#48156#51204#44592#44552'        */        LFUND_DED  ' +
        '  ,'
      
        '                           /*'#44036#54840#54801#54924#48708'          */        ASCN_DED  ' +
        '   ,'
      
        '                           /*'#54632#49688#54924#48708'            */        HAMSU_DED' +
        '    ,'
      
        '                           /*'#51452#52264#50836#44552'            */        PARKI_DED' +
        '    ,'
      
        '                           /*'#51008#54665#45824#52636#49345#54872'        */        BNKLN_DED  ' +
        '  ,'
      
        '                           /*'#44592#48512#44552'              */        DONAT_MO' +
        'NY   ,'
      
        '                           /*'#44592#53440#53580#45768#49828'          */        OTH_TENNIS' +
        '   ,'
      
        '                           /*'#44592#53440#51032#44397'            */        OTH_DR   ' +
        '    ,'
      
        '                           /*'#44592#53440#45236#44284#51076#49345'        */        OTH_INLAB  ' +
        '  ,'
      
        '                           /*'#44592#53440#44277#51228#44552#50529'1       */        OTH_D_MN1  ' +
        '  ,'
      
        '                           /*'#44592#53440#44277#51228#44552#50529'2       */        OTH_D_MN2  ' +
        '  ,'
      
        '                           /*'#51221#49328#50696#52824#44552'          */        DEPOSIT   ' +
        '   ,'
      
        '                           /*'#46020#49436#51105#51648#45824'          */        BOOK_MAGA ' +
        '   ,'
      
        '                           /*'#44256#50857#48372#54744'            */        EMP_INS  ' +
        '    ,'
      
        '                           /*'#49328#51116#48372#54744'            */        INDI_INS ' +
        '    ,'
      
        '                           /*'#44277#51228#50529#44228'            */        D_MONY_SU' +
        'M   ,'
      
        '                           /*'#44553#50668#52509#50529'            */        PY_T_SUM ' +
        '    ,'
      
        '                           /*'#49892#49688#47161#50529'            */        NETINCOM ' +
        '    ,'
      
        '                           /*'#52292#44428#44032#50517#47448'          */        CREDIT_FS ' +
        '   ,'
      
        '                           /*'#45817#51649#48708'              */        ONWTCH_M' +
        'N    ,'
      
        '                           /*'#47749#51208#55092#44032#48708'          */        TVAC_BON  ' +
        '   ,'
      
        '                           /*'#50672#44396#48372#51312#48708'          */        RSRCH_ALW ' +
        '   ,'
      
        '                           /*'#44397#44256#44368#50896#48372#51312'        */        NT_TEACH_S ' +
        '  ,'
      
        '                           /*'#51221#50529#44368#50977#51648#50896#48708'      */        FX_EDU_S    ' +
        ' ,'
      
        '                           /*'#44368#51116#50672#44396#48708'          */        TEXT_RSRCH' +
        '   ,'
      
        '                           /*'#44368#49688#51649#50672#44396#48708'        */        PROF_RSRCH ' +
        '  ,'
      
        '                           /*'#44368#49688#51649#52824#44284#49457#44284#44553'    */        PROF_DENBN   ' +
        ','
      
        '                           /*'#47749#51208#44540#47924#49688#45817'        */        TVAC_WKALW ' +
        '  ,'
      
        '                           /*'#48324#51221#51649#52293#49688#45817'        */        SP_C_ALW   ' +
        '  ,'
      
        '                           /*'#48324#51221#50629#47924#48372#51312#49688#45817'    */        SP_P_ALW     ' +
        ','
      
        '                           /*'#48324#51221#51204#47928#51649#49688#45817'      */        SP_E_ALW    ' +
        ' ,'
      
        '                           /*'#53685#49345#51076#44552'            */        NORMAL_SA' +
        'L   ,'
      
        '                                                           UNIV_' +
        'FEE     ,'
      
        '                                                           OT_HO' +
        'L_WK    ,'
      
        '                                                           OT_OV' +
        'R_TM    ,'
      
        '                                                           OT_NG' +
        'T_TM    ,'
      
        '                                                           OT_NO' +
        'RMAL    ,'
      
        '                                                           OT_TM' +
        '1       ,'
      
        '                                                           OT_TM' +
        '3       ,'
      
        '                                                           OT_TM' +
        '2       ,'
      
        '                                                           OT_PT' +
        'M_WTM   ,'
      
        '                                                           OT_PT' +
        'M_OTM   ,'
      
        '                                                           COO_T' +
        'RT_ALW'
      '                    FROM GBMOSALT A,CCDEPART B'
      '                    where ID = '#39'51145'#39
      '                    AND A.COST_UNT_CD *= B.DEPT_CD')
    Left = 160
    Top = 144
  end
end
