object GB0170S: TGB0170S
  Left = 301
  Top = 322
  BorderStyle = bsSingle
  Caption = 'GB0170S '#44540#53468#49324#50976#53076#46300#44288#47532
  ClientHeight = 526
  ClientWidth = 880
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object StatusBar1: TStatusBar
    Left = 0
    Top = 507
    Width = 880
    Height = 19
    Panels = <>
  end
  object Panel2: TPanel
    Left = 225
    Top = 0
    Width = 655
    Height = 507
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 5
    TabOrder = 1
    object GroupBox2: TGroupBox
      Left = 5
      Top = 5
      Width = 645
      Height = 497
      Align = alClient
      Caption = #44540#53468#49324#50976
      TabOrder = 0
      object Label1: TLabel
        Left = 95
        Top = 10
        Width = 430
        Height = 15
        AutoSize = False
        Caption = #49324#50976#53076#46300' '#50526#46160#51088#47532#45716' '#44540#53468#44396#48516' '#53076#46300#50752' '#44057#50500#50556#54632
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        WordWrap = True
      end
      object DBGridEH2: TDBGridEH
        Left = 2
        Top = 88
        Width = 641
        Height = 407
        Align = alBottom
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clNavy
        TitleFont.Height = -12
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
            FieldName = 'RSN_CD'
            Title.Alignment = taCenter
            Title.Caption = #53076#46300
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 85
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'RSN_NM'
            Title.Alignment = taCenter
            Title.Caption = #44540#53468#49324#50976
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 237
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'MONY'
            Title.Alignment = taCenter
            Title.Caption = #44221#51312#48708#44396#48516
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 199
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end>
      end
      object bbt_delete: TBitBtn
        Left = 556
        Top = 57
        Width = 80
        Height = 25
        Caption = #49325#51228'(&D)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Visible = False
        OnClick = bbt_deleteClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7178C83B45CB5F67
          C5A2A6D7FFFFFFFFFFFFFFFFFFCC9966CC9966CC9966CC9966A2A6D7A2A6D7CC
          9966CC9966979BD3404BD94850C83D47D16E74C8FFFFFFFFFFFFFFFFFFCC9966
          F9F9FCF9F9FCA2A6D76C73D06B72D3646BC5E7E8F4686FCC3741CCFFFFFF7A81
          CC3A43C7A2A6D7FFFFFFFFFFFFCC9966F9F9FCE5E5E54A53C64A53CF5962C53F
          4ADD555DC0515AC23C46C9FFFFFF9095D13741C8A2A6D7FFFFFFFFFFFFCC9966
          F9F9FCF9F9FC414BC76870C7FFFFFF767CCB4250D2CBA376414FD67076C6525A
          CB4851C6FFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5757BCA3B46CCC7C9E6AE
          B2DB3B48D4DBBD9CEECCA6404CDE3A43D19CA0D5FFFFFFFFFFFFFFFFFFCC9966
          F9F9FCF9F9FCF9F9FC4D55C43C46CF3D48CD3F4CD7D8BC9AF6EAE1CCAD83CC99
          66FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5767DCA55
          5DC87F85CAC9AD87F0E0D0C7AA83CC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966
          F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD5BFA2F6EADDE1CDB4C5AA
          86FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5E5E5E5
          E5E5E5E5E5D6C1A5F1E2D4D0B593F5EBE0FFFFFFFFFFFFFFFFFFFFFFFFCC9966
          F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD7C2A6EEDFCED6C2A7CBB0
          8FE9D8C5D6C3AAFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5E5E5E5
          E5E5F9F9FCD8C5AAE7D5C1EDE5D9F3EEE6CAAF8FDAC4A9E3D5C3FFFFFFCC9966
          F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD9C6ACDEC9AFCC9966FFFF
          FFEFE7DCC8AB86C4A783FFFFFFCC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9
          F9FCF9F9FCDAC8AFD7BFA2FFFFFFFFFFFFFFFFFFEDE5D9BB9A70FFFFFFCC9966
          CC9966CC9966CC9966CC9966CC9966CC9966CC9966DBC9B1D2BA99FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFECE3D5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      end
      object bbt_input: TBitBtn
        Left = 393
        Top = 57
        Width = 80
        Height = 25
        Caption = #52628#44032'(&N)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Visible = False
        OnClick = bbt_inputClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC9966CC9966CC9966CC9966CC9966CC
          9966CC9966CC9966CC9966CC9966CC9966CC9966FFFFFFFFFFFFFFFFFFFFFFFF
          CC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9
          FCCC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5
          E5E5E5E5E5E5E5E5E5E5E5E5E5E5F9F9FCCC9966FFFFFFFFFFFFFFFFFFFFFFFF
          CC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9
          FCCC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5
          E5E5E5E5E5E5E5E5E5E5E5E5E5E5F9F9FCCC9966FFFFFFFFFFFFFFFFFFFFFFFF
          CC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9
          FCCC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5
          E5E5E5E5E5E5E5E5E5E5E5E5E5E5F9F9FCCC9966FFFFFFFFFFFFFFFFFFFFFFFF
          CC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9
          FCCC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5
          E5E5E5E5E5E5E5E5E5E5E5E5E5E5F9F9FCCC9966FFFFFFFFFFFFFFFFFFFFFFFF
          CC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9
          FCCC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5
          E5E5E5E5E5F9F9FCCC9966CC9966CC9966CC9966FFFFFFFFFFFFFFFFFFFFFFFF
          CC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCCC9966E5E5E5CC99
          66FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCF9F9FCF9F9FCF9F9FCF9
          F9FCF9F9FCF9F9FCCC9966CC9966FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          CC9966CC9966CC9966CC9966CC9966CC9966CC9966CC9966CC9966FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      end
      object bbt_save: TBitBtn
        Left = 473
        Top = 57
        Width = 80
        Height = 25
        Caption = #51200#51109'(&S)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        Visible = False
        OnClick = bbt_saveClick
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
      end
      object DBEditCCD: TDBEdit
        Left = 3
        Top = 36
        Width = 49
        Height = 20
        Color = clSilver
        DataField = 'CCD'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 4
      end
      object DBEditCODNAME: TDBEdit
        Left = 56
        Top = 36
        Width = 217
        Height = 20
        Color = clSilver
        DataField = 'CODNAME'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
      end
      object bbt_close: TBitBtn
        Left = 556
        Top = 17
        Width = 80
        Height = 25
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnClick = bbt_closeClick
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
      object RzPanel1: TRzPanel
        Left = 0
        Top = 0
        Width = 90
        Height = 22
        Caption = #44540#53468#49324#50976
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 225
    Height = 507
    Align = alLeft
    BevelOuter = bvNone
    BorderWidth = 5
    TabOrder = 2
    object GroupBox1: TGroupBox
      Left = 5
      Top = 5
      Width = 215
      Height = 497
      Align = alClient
      Caption = #44540#53468#44396#48516
      TabOrder = 0
      object DBGridEH1: TDBGridEH
        Left = 2
        Top = 30
        Width = 211
        Height = 465
        Align = alBottom
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clNavy
        TitleFont.Height = -12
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
            FieldName = 'CCD'
            Title.Alignment = taCenter
            Title.Caption = #44540#53468#53076#46300
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Title.TitleButton = True
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 65
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'CODNAME'
            Title.Alignment = taCenter
            Title.Caption = #44540#53468#44396#48516
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clNavy
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = [fsBold]
            Title.TitleButton = True
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 112
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end>
      end
      object RzPanel2: TRzPanel
        Left = -1
        Top = -1
        Width = 90
        Height = 22
        Caption = #44540#53468#44396#48516
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
  end
  object DS2: TDataSource
    DataSet = CDSet2
    OnDataChange = DS2DataChange
    Left = 496
    Top = 216
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAVACCDT')
    Left = 463
    Top = 216
    object CDSet2CLS_CD: TStringField
      FieldName = 'CLS_CD'
      Size = 3
    end
    object CDSet2RSN_CD: TStringField
      FieldName = 'RSN_CD'
      EditMask = 'AAAA;0;_'
    end
    object CDSet2RSN_NM: TStringField
      FieldName = 'RSN_NM'
    end
    object CDSet2KYUNGJO_NM: TStringField
      FieldName = 'KYUNGJO_NM'
    end
    object CDSet2EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet2EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet2SORT: TBCDField
      FieldName = 'SORT'
      Precision = 12
      Size = 0
    end
    object CDSet2MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '###,##0'
      Precision = 12
      Size = 0
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      #9'CCD     ,'
      #9'CODEGUBN,'
      #9'CODNAME ,'
      #9'ETC     ,'
      #9'ISNULL(SORT, 0)  SORT,'
      #9'YN      ,'
      #9'CODNM2'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'003'#39
      'ORDER BY CONVERT(INTEGER, CCD)')
    Left = 79
    Top = 177
    object CDSet1CCD: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'CCD'
    end
    object CDSet1CODEGUBN: TStringField
      DisplayLabel = #53076#46300#44396#48516
      FieldName = 'CODEGUBN'
    end
    object CDSet1CODNAME: TStringField
      DisplayLabel = #53076#46300#47749
      DisplayWidth = 50
      FieldName = 'CODNAME'
      Size = 50
    end
    object CDSet1ETC: TStringField
      DisplayLabel = #50668#48516
      DisplayWidth = 100
      FieldName = 'ETC'
      Size = 100
    end
    object CDSet1YN: TStringField
      DisplayLabel = #49324#50857#50668#48512
      FieldName = 'YN'
    end
    object CDSet1SORT: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object CDSet1CODNM2: TStringField
      FieldName = 'CODNM2'
      Size = 50
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 123
    Top = 177
  end
end
