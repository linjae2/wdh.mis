object GB6600S: TGB6600S
  Left = 252
  Top = 360
  BorderStyle = bsSingle
  Caption = 'GB6600S-'#44256#50857#48372#54744' '#52712#46301#49888#44256#49436' '#44288#47532
  ClientHeight = 544
  ClientWidth = 971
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 971
    Height = 66
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object gbx_Date: TGroupBox
      Left = 202
      Top = 8
      Width = 375
      Height = 43
      TabOrder = 2
      object Label3: TLabel
        Left = 234
        Top = 16
        Width = 12
        Height = 12
        Caption = #8764
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dtp_Fdt: TDateTimePicker
        Left = 120
        Top = 13
        Width = 108
        Height = 20
        Date = 36161.643500462960000000
        Time = 36161.643500462960000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 0
      end
      object dtp_Tdt: TDateTimePicker
        Left = 254
        Top = 13
        Width = 108
        Height = 20
        Date = 36161.643500462960000000
        Time = 36161.643500462960000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
      end
      object RzPanel1: TRzPanel
        Left = 8
        Top = 12
        Width = 109
        Height = 22
        Caption = #51077#49324#51068' '#44592#44036
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
    object bbt_Query: TBitBtn
      Left = 788
      Top = 8
      Width = 90
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_QueryClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
        CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9
        C993ABBE598FBD508ABAFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCB5CADE6C9ECC92B9DE5088B9FFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F3EEEEDBCBE6C6ABE6C5A9DFBB9CB6A3
        979CB8D36397C8B6CCE0FFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE7
        D3C1F2DCC9F8E3CEF7E0C7F8E2CBF3D1B3B2A39997ADC3FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE5C4A8F5E5D6F4DAC1F3D8BDF3D8BDF8E3
        CCD9B69AC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE0
        BD9EF8EADCF4DDC6F4DCC4F3D8BDF8E2CDE4C1A4C9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE6C6AAF3E4D6F6E0CAF5DEC6F5DEC5F8E6
        D3E0C2A8C9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE1
        D2C2E9CDB4F5E7DBF8ECDFF2DDC9EBD0B8E2CFBDC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFCFCE2D3C1DAC6ACE1BFA0E5C4A7E3CD
        B6F5F9FAC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
        FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
        E6FCFCFCC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
        F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
        F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
        F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFFFFFFFFFFFFFFFFFFCCCCCC
        F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
        DFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
        C9C9C9C9C9C9C9C9C9C9C9DFDFDFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_Exit: TBitBtn
      Left = 879
      Top = 8
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_ExitClick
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
    object BitBtn1: TBitBtn
      Left = 879
      Top = 35
      Width = 90
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = BitBtn1Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF5786585786585786585786585786585786585786
        58578658578658578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658EC
        F4EDEBF3ECE9F2E8E7F0E6E0ECE0D9E8DADAE9DBD8E7D9578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658E1FEE4E3FAE4E2F8E5E0F6E378B27B1E59
        27304E35D0EED5578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658E4
        FFE7768D77354B38354B38326C3556915F3B5940D0EED5578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658F3F9F4F1F7F26296676AB16F75C4812764
        328BAA8DD3F2D5578658FFFFFF52483E52483E52483E52483E52483E578658F8
        FBF9F7FAF8DBFFDC44834B569D5EBDFFBEE3EEE4E0EBE1578658FFFFFF52483E
        D1B8A8D1B8A8D1B8A8D1B8A8578658FAFDFBF9FCFA57865895D49C3C83440E5C
        0FE5F0E6E3EEE4578658FFFFFF52483EFFEBDBFFFAE9A38873FFEBDB578658E7
        FFE97DA37F6BA87066A36BDBFFE0478A4C578257D5FED8578658FFFFFF52483E
        FDEDE0FFFAE9A38873FDEDE0578658FFFEFFFDFCFEFEFEFEFCFCFCF6F9F77646
        2EEEF5EEECF3EC578658FFFFFF52483EFFF2E5C4AB9B98877AFFF2E557865857
        865857865857865857865876462E76462E76462E578658578658FFFFFF52483E
        FFFFF7FFFEFEFFFEFDFFFDFDFFFEFEFFF6E252483EFFFFFF76462EFBAE87FBAE
        87FBAE8776462EFFFFFFFFFFFF52483EFFFFF7FFFEFDFFFCF952483E52483E52
        483E52483E76462E76462E76462EFBAE8776462E76462E76462EFFFFFF52483E
        FFFFF8DDCFC3FFFDF652483EF3DECFE7D5C452483EFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483EFFFFF9FFFFF4FFFDF652483EF3DECF52
        483EFFFFFFFFFFFFFFFFFFFBAE87FBAE8776462EFFFFFFFFFFFFFFFFFF52483E
        FFFFF7FFFFF7FFFEF252483E52483EFFFFFFFFFFFFFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483E52483E52483E52483E52483EFFFFFFFF
        FFFF76462E76462E76462E76462E76462EFFFFFFFFFFFFFFFFFF}
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 66
    Width = 971
    Height = 459
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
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
    Columns = <
      item
        Color = clYellow
        FieldName = 'ID'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'OLD_ID'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'OLD_RET_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'SSN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'IN_HOSPI_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'CAREER_YN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'KNOWPOWER'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 74
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'JUSOJUNG'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'RECRUIT_PTH'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'HDC_TYPE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'HDC_CD'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'JOB_CODE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'GO_GAIN_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        Color = clYellow
        FieldName = 'Lu_PosrkNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 92
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'NEW_PYSTEP'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 48
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 525
    Width = 971
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 104
    Top = 360
    Width = 817
    Height = 113
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 56
    Top = 136
  end
  object Svdlg_File: TSaveDialog
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 449
    Top = 80
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT      A.ID             ID         ,'
      '            A.OLD_ID         OLD_ID     ,'
      '            R.RET_DT     OLD_RET_DT ,'
      '            A.NM             NM         ,'
      '            A.SSN            SSN        ,'
      '            A.JOB_CODE       JOB_CODE   ,'
      '            A.IN_HOSPI_DT    IN_HOSPI_DT,'
      
        '          CASE  ISNULL(D.CAREER_CNT,0) WHEN 0 THEN '#39'1'#39' ELSE '#39'2'#39' ' +
        'END    CAREER_YN,'
      '                                   B.KNOWPOWER      KNOWPOWER  ,'
      '          CASE  A.JOBTYPE1_CD WHEN  '#39'4'#39' THEN  A.JUSOJUNG'
      '                              ELSE  '#39'44'#39' END    JUSOJUNG ,'
      '          CASE A.JOB_CODE WHEN '#39'61'#39' THEN '#39'5'#39
      '                            WHEN '#39'62'#39' THEN '#39'5'#39
      '                            WHEN '#39'63'#39' THEN '#39'5'#39
      '                            WHEN '#39'71'#39' THEN '#39'5'#39
      '                            WHEN '#39'72'#39' THEN '#39'5'#39
      '                            WHEN '#39'73'#39' THEN '#39'5'#39
      '                            WHEN '#39'74'#39' THEN '#39'5'#39
      '                            WHEN '#39'75'#39' THEN '#39'5'#39
      '                            WHEN '#39'76'#39' THEN '#39'5'#39
      '                            WHEN '#39'77'#39' THEN '#39'5'#39
      '                            WHEN '#39'81'#39' THEN '#39'5'#39
      
        '                            ELSE '#39'1'#39' END           RECRUIT_PTH  ' +
        ' ,'
      
        '                                   C.HDC_TYPE       HDC_TYPE    ' +
        '  ,'
      
        '                                   C.HDC_CD         HDC_CD      ' +
        '  ,'
      
        '                                   A.GO_GAIN_DT     GO_GAIN_DT  ' +
        '  ,'
      
        '                                   A.GO_LOSE_DT     GO_LOSE_DT  ' +
        '  ,'
      
        '                                   A.POSRK_CD       POSRK_CD    ' +
        '  ,'
      '                A.NEW_PYSTEP     NEW_PYSTEP'
      '  FROM  ( SELECT E.ID                ID     ,'
      '                 E.OLD_ID            OLD_ID ,'
      '                 E.NM                NM     ,'
      '                 E.SSN               SSN    ,'
      '                 E.IN_HOSPI_DT       IN_HOSPI_DT    ,'
      '                 E.JOBTYPE_CD        JOBTYPE_CD     ,'
      '                 CASE E.JOBTYPE_CD WHEN '#39'04'#39' THEN '#39'1'#39
      '                                   WHEN '#39'31'#39' THEN '#39'4'#39
      '                                   WHEN '#39'71'#39' THEN '#39'4'#39
      '                                   WHEN '#39'38'#39' THEN '#39'4'#39
      '                                   WHEN '#39'47'#39' THEN '#39'4'#39
      '                                   WHEN '#39'40'#39' THEN '#39'9'#39
      '                                   WHEN '#39'43'#39' THEN '#39'9'#39
      '                                   WHEN '#39'48'#39' THEN '#39'9'#39
      '                                   WHEN '#39'61'#39' THEN '#39'9'#39
      '                                   WHEN '#39'62'#39' THEN '#39'9'#39
      '                                   WHEN '#39'63'#39' THEN '#39'9'#39
      '                                   WHEN '#39'81'#39' THEN '#39'9'#39
      
        '                                   ELSE  '#39'2'#39' END          JOB_CO' +
        'DE,'
      
        '                 E.JOBTYPE1_CD                            JOBTYP' +
        'E1_CD ,   /* '#54028#53944'  */'
      '                 CASE F.PTM_WKTM WHEN 170 THEN '#39'42'#39
      '                                 WHEN 150 THEN '#39'37'#39
      '                                 WHEN 125 THEN '#39'31'#39
      '                                 WHEN  35 THEN  '#39'1'#39
      '                                 WHEN  25 THEN  '#39'1'#39
      
        '                                 ELSE  CAST(F.PTM_WKTM/30 AS CHA' +
        'R) END  JUSOJUNG,'
      
        '                 E.POSRK_CD                                POSRK' +
        '_CD,'
      
        '                 E.NEW_PYSTEP                              NEW_P' +
        'YSTEP,'
      
        '                 E.GO_GAIN_DT                              GO_GA' +
        'IN_DT,'
      
        '                 E.GO_LOSE_DT                              GO_LO' +
        'SE_DT  '
      '            FROM GBSALBCT E ,'
      '                 GAINSAMT F'
      
        '           WHERE E.JOBTYPE_CD NOT in ( '#39'01'#39','#39'10'#39','#39'11'#39','#39'12'#39','#39'20'#39',' +
        #39'21'#39')'
      '             AND E.IN_HOSPI_DT IS NOT NULL'
      '             AND E.IN_HOSPI_DT BETWEEN :IN_DT_F'
      '                                   AND :IN_DT_T'
      '             AND F.ID = E.ID'
      '        ) A ,'
      '        ( SELECT C.ID           ID,'
      
        '                 CASE ISNULL(C.SCHOLAR_CLS_CD,'#39'89'#39')  WHEN '#39'10'#39' T' +
        'HEN '#39'1'#39
      
        '                                                     WHEN '#39'11'#39' T' +
        'HEN '#39'1'#39
      
        '                                                     WHEN '#39'13'#39' T' +
        'HEN '#39'1'#39
      
        '                                                     WHEN '#39'14'#39' T' +
        'HEN '#39'1'#39
      
        '                                                     WHEN '#39'21'#39' T' +
        'HEN '#39'2'#39
      
        '                                                     WHEN '#39'22'#39' T' +
        'HEN '#39'2'#39
      
        '                                                     WHEN '#39'23'#39' T' +
        'HEN '#39'2'#39
      
        '                                                     WHEN '#39'24'#39' T' +
        'HEN '#39'2'#39
      
        '                                                     WHEN '#39'31'#39' T' +
        'HEN '#39'3'#39
      
        '                                                     WHEN '#39'32'#39' T' +
        'HEN '#39'3'#39
      
        '                                                     WHEN '#39'33'#39' T' +
        'HEN '#39'3'#39
      
        '                                                     WHEN '#39'34'#39' T' +
        'HEN '#39'3'#39
      
        '                                                     WHEN '#39'41'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'42'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'43'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'44'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'51'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'52'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'53'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'54'#39' T' +
        'HEN '#39'4'#39
      
        '                                                     WHEN '#39'61'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'62'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'63'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'64'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'71'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'72'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'73'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'81'#39' T' +
        'HEN '#39'6'#39
      
        '                                                     WHEN '#39'82'#39' T' +
        'HEN '#39'5'#39
      
        '                                                     WHEN '#39'83'#39' T' +
        'HEN '#39'6'#39
      
        '                                                     WHEN '#39'84'#39' T' +
        'HEN '#39'6'#39
      
        '                                                     WHEN '#39'89'#39' T' +
        'HEN '#39'6'#39
      
        '                                                     ELSE '#39'?'#39'  E' +
        'ND    KNOWPOWER'
      '           FROM  ('
      '                     SELECT A.ID     ID, '
      '                            A.SCHOLAR_CLS_CD   SCHOLAR_CLS_CD, '
      '                            B.SCHOLAR_SDTE     SCHOLAR_SDTE'
      '                       FROM GASCHOLT A,'
      
        '                            (SELECT ID,MAX(SCHOLAR_SDTE) SCHOLAR' +
        '_SDTE FROM GASCHOLT GROUP BY ID) B'
      
        '                      WHERE A.ID = B.ID AND A.SCHOLAR_SDTE = B.S' +
        'CHOLAR_SDTE'
      '                 ) C '
      '        ) B ,'
      '        ('
      '            SELECT A.ID              ID,'
      '                   A.HDC_CD          HDC_CD,'
      
        '                   CAST( CAST(A.HDC_TYPE AS INT) AS CHAR )     H' +
        'DC_TYPE'
      '              FROM GAINSAMT A'
      '             WHERE A.HDC_TYPE IS NOT NULL'
      '               AND A.IN_DTE IS NOT NULL'
      '               AND A.IN_DTE BETWEEN :IN_DT_F'
      '                                AND :IN_DT_T'
      '        ) C ,'
      '        ( SELECT ID,'
      '                 COUNT(ID)     CAREER_CNT'
      '            FROM GAWOIWKT'
      '           WHERE WKAT_NM NOT LIKE '#39#44400#48373#47924'%'#39
      '             AND WKAT_NM NOT LIKE '#39#44400#48373#47924'%'#39
      '             AND WKAT_NM NOT LIKE '#39#50977#12288#44400'%'#39
      '             AND WKAT_NM NOT LIKE '#39#50977#44400'%'#39
      '             AND WKAT_NM NOT LIKE '#39#44277#44400'%'#39
      '             AND WKAT_NM NOT LIKE '#39#44400#44221#47141'%'#39
      '             AND WKAT_NM NOT LIKE '#39#44400#48373'%'#39
      '             AND WKAT_NM NOT LIKE '#39#44397#48169#48512'%'#39
      '           GROUP BY ID'
      '        ) D ,     '
      '        GBSALBCT R'
      ' WHERE  B.ID  =*  A.ID'
      '   AND  C.ID  =*  A.ID'
      '   AND  D.ID  =*  A.ID'
      '   AND  R.ID  =*  A.OLD_ID')
    Left = 56
    Top = 96
    object CDSet1Ca_Serial: TStringField
      Alignment = taCenter
      DisplayLabel = #49692#48264
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Ca_Serial'
      Calculated = True
    end
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      DisplayLabel = #51452#48124#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1OLD_ID: TStringField
      DisplayLabel = #51204' '#48264#54840
      DisplayWidth = 8
      FieldName = 'OLD_ID'
    end
    object CDSet1OLD_RET_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #51060#51204' '#53748#51649#51068
      DisplayWidth = 12
      FieldName = 'OLD_RET_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1JOB_CODE: TStringField
      Alignment = taCenter
      DisplayLabel = #51649#51333
      DisplayWidth = 4
      FieldName = 'JOB_CODE'
    end
    object CDSet1IN_HOSPI_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1CAREER_YN: TStringField
      Alignment = taCenter
      DisplayLabel = #44221#47141
      DisplayWidth = 4
      FieldName = 'CAREER_YN'
    end
    object CDSet1KNOWPOWER: TStringField
      Alignment = taCenter
      DisplayLabel = #54617#47141
      DisplayWidth = 4
      FieldName = 'KNOWPOWER'
    end
    object CDSet1JUSOJUNG: TStringField
      Alignment = taCenter
      DisplayLabel = #51452#49548#51221#44540#47196#49884#44036
      DisplayWidth = 14
      FieldName = 'JUSOJUNG'
    end
    object CDSet1RECRUIT_PTH: TStringField
      Alignment = taCenter
      DisplayLabel = #52292#50857#44221#47196
      DisplayWidth = 8
      FieldName = 'RECRUIT_PTH'
    end
    object CDSet1HDC_TYPE: TStringField
      Alignment = taCenter
      DisplayLabel = #51109#50528#50976#54805
      DisplayWidth = 8
      FieldName = 'HDC_TYPE'
    end
    object CDSet1HDC_CD: TStringField
      Alignment = taCenter
      DisplayLabel = #51109#50528#46321#44553
      DisplayWidth = 8
      FieldName = 'HDC_CD'
    end
    object CDSet1GO_GAIN_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #52712#46301#49888#44256#51068
      DisplayWidth = 10
      FieldName = 'GO_GAIN_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1GO_LOSE_DT: TStringField
      FieldName = 'GO_LOSE_DT'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1Lu_PosrkNm: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_PosrkNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1NEW_PYSTEP: TStringField
      Alignment = taCenter
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 327
    Top = 106
  end
end
