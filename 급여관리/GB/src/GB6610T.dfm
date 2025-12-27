object GB6610S: TGB6610S
  Left = 316
  Top = 339
  BorderStyle = bsSingle
  Caption = 'GB6610S-'#44256#50857#48372#54744' '#49345#49892#49888#44256#49436' '#44288#47532
  ClientHeight = 560
  ClientWidth = 908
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 908
    Height = 66
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object gbx_Date: TGroupBox
      Left = 186
      Top = 11
      Width = 378
      Height = 43
      TabOrder = 2
      object Label3: TLabel
        Left = 236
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
        Width = 110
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
        Left = 257
        Top = 13
        Width = 110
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
        Caption = #53748#51649#51068' '#44592#44036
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
      Left = 723
      Top = 7
      Width = 90
      Height = 25
      Caption = #51312#54924'(&F)'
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
      Left = 815
      Top = 7
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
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
      Left = 815
      Top = 34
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
    Width = 908
    Height = 475
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGridEH1TitleClick
    FooterRowCount = 0
    FrozenCols = 3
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
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'HOUSE_TEL'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'INFORMATION'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'ADDR_ZIP'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'Lu_ZipNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        Width = 270
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clYellow
        FieldName = 'ADDR'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'REASON'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'DAECHE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'SANGSILIL'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        FieldName = 'GO_GAIN_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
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
        FieldName = 'GO_LOSE_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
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
      end>
  end
  object pn_Save: TPanel
    Left = 390
    Top = 249
    Width = 191
    Height = 59
    BevelInner = bvLowered
    Caption = #51200#51109' '#54616#50688#49845#45768#45796
    Color = clTeal
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 541
    Width = 908
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 168
    Top = 392
    Width = 681
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 4
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 136
    Top = 176
  end
  object Svdlg_File: TSaveDialog
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 577
    Top = 152
  end
  object Timer_Save: TTimer
    Enabled = False
    Interval = 1
    OnTimer = Timer_SaveTimer
    Left = 520
    Top = 226
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT       /* Y */ /*'#44060#51064#48264#54840'*/   A.ID             ID         ,'
      '             /*'#49457#47749'            */   A.NM             NM         ,'
      '             /*'#51452#48124#48264#54840'        */   A.SSN            SSN        ,'
      '             /*('#51064#49324')'#51204#54868#48264#54840'  */   B.HOUSE_TEL      HOUSE_TEL  ,'
      '             /*'#51649#51333'            */   A.JOB_CODE       JOB_CODE   ,'
      '             /*'#50504#45236#50668#48512'        */   '#39'1'#39'            INFORMATION  ,'
      '             /*'#50864#54200#48264#54840'        */   A.ADDR_ZIP       ADDR_ZIP   ,'
      '             /*'#51452#49548'            */   A.ADDR           ADDR       ,'
      '             /*'#49345#49892#49324#50976'        */   B.REASON         REASON     ,'
      '             /*'#45824#52404#51064#47141'        */   '#39'1'#39'              DAECHE     ,'
      '             /*'#49345#49892#51068'          */   A.SANGSILIL      SANGSILIL  ,'
      '             /*'#51088#44201#52712#46301#49888#44256#51068#51088'*/   A.GO_GAIN_DT     GO_GAIN_DT ,'
      '             /*'#51088#44201#49345#49892#49888#44256#51068#51088'*/   A.GO_LOSE_DT     GO_LOSE_DT'
      '  FROM  ( SELECT ID          ,  /*  '#44060#51064#48264#54840'              */'
      '                 NM          ,  /*  '#49457#47749'                  */'
      '                 SSN         ,  /*  '#51452#48124#48264#54840'              */'
      '                 CASE  JOBTYPE_CD  WHEN   '#39'04'#39' THEN  '#39'1'#39
      '                                   WHEN   '#39'13'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'80'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'23'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'14'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'15'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'16'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'17'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'32'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'33'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'34'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'35'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'36'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'37'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'72'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'73'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'74'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'75'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'76'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'77'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'45'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'46'#39' THEN  '#39'2'#39
      '                                   WHEN   '#39'31'#39' THEN  '#39'4'#39
      '                                   WHEN   '#39'71'#39' THEN  '#39'4'#39
      '                                   WHEN   '#39'38'#39' THEN  '#39'4'#39
      '                                   WHEN   '#39'47'#39' THEN  '#39'4'#39
      '                                   WHEN   '#39'40'#39' THEN  '#39'9'#39
      '                                   WHEN   '#39'43'#39' THEN  '#39'9'#39
      '                                   WHEN   '#39'48'#39' THEN  '#39'9'#39
      '                                   WHEN   '#39'61'#39' THEN  '#39'9'#39
      '                                   WHEN   '#39'62'#39' THEN  '#39'9'#39
      '                                   WHEN   '#39'63'#39' THEN  '#39'9'#39
      '                                   WHEN   '#39'81'#39' THEN  '#39'9'#39
      
        '                                   ELSE   '#39'?'#39' END           JOB_' +
        'CODE,'
      '                 ADDR_ZIP    ,  /*  '#50864#54200#48264#54840'              */'
      '                 ADDR        ,  /*  '#51452#49548'('#48264#51648')            */'
      
        '                 CONVERT(VARCHAR(08), DATEADD(DAY, + 1, CONVERT(' +
        'DATE, RET_DT)),112)  SANGSILIL, '
      
        '                 /* TO_CHAR( TO_DATE(RET_DT,'#39'YYYYMMDD'#39') + 1 ,'#39'YY' +
        'YYMMDD'#39')  SANGSILIL, *'#39
      '                  /*'#49345#49892#51068':'#53748#51649#51068'+1'#51068'*/'
      '                 GO_GAIN_DT  ,  /*  '#44256#50857#48372#54744#52712#46301#49888#44256#51068#51088'  */'
      '                 GO_LOSE_DT     /*  '#44256#50857#48372#54744#49345#49892#49888#44256#51068#51088'  */'
      '            FROM GBSALBCT'
      
        '           WHERE JOBTYPE_CD NOT IN ( '#39'01'#39','#39'10'#39','#39'11'#39','#39'12'#39','#39'20'#39','#39'2' +
        '1'#39') '
      
        '                 /* 01:'#50896#51109', 10:'#44216#51649#44368#49688', 11:'#44592#52488#44368#49688', 12:'#50808#47000#44368#49688', 20:'#52824#44284#44216#51649#44368#49688',' +
        ' 21:'#52824#44284#44592#52488#44368#49688#45716' '#51228#50808'*/'
      '             AND RET_DT IS NOT NULL'
      '             AND RET_DT BETWEEN :RET_DT_F'
      '                            AND :RET_DT_T'
      '         ) A ,'
      '         ( SELECT C.ID                             ID,'
      '                  C.RET_DTE                        RET_DTE,   '
      '                  C.HOUSE_TEL                      HOUSE_TEL,'
      '                  D.CLS_CD                         RET_CD,    '
      
        '                  CASE  D.CLS_CD WHEN '#39'44'#39' THEN '#39'31'#39' ELSE '#39'16'#39' E' +
        'ND  REASON'
      '             FROM GAINSAMT C,'
      '                  GAAPOINT D'
      '            WHERE C.RET_DTE IS NOT NULL'
      '              AND C.RET_DTE BETWEEN :RET_DT_F'
      '                                AND :RET_DT_T'
      '              AND D.ID  = C.ID'
      '              AND D.DTE = C.RET_DTE'
      '         ) B'
      ' WHERE  B.ID  =*  A.ID')
    Left = 104
    Top = 144
    object CDSet1Ca_Serial: TStringField
      Alignment = taCenter
      DisplayLabel = #49692#48264
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Ca_Serial'
      Calculated = True
    end
    object CDSet1ID: TStringField
      Alignment = taCenter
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
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1HOUSE_TEL: TStringField
      DisplayLabel = #51064#49324#51204#54868#48264#54840
      DisplayWidth = 18
      FieldName = 'HOUSE_TEL'
    end
    object CDSet1JOB_CODE: TStringField
      Alignment = taCenter
      DisplayLabel = #51649#51333
      DisplayWidth = 4
      FieldName = 'JOB_CODE'
    end
    object CDSet1INFORMATION: TStringField
      Alignment = taCenter
      DisplayLabel = #50504#45236
      DisplayWidth = 4
      FieldName = 'INFORMATION'
    end
    object CDSet1ADDR_ZIP: TStringField
      Alignment = taCenter
      DisplayLabel = #50864#54200#48264#54840
      DisplayWidth = 8
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0'
    end
    object CDSet1Lu_ZipNm: TStringField
      DisplayLabel = #51452#49548#51648'('#44396#46041')'
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_ZipNm'
      LookupDataSet = GBDMS.CDSet_Zip
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet1ADDR: TStringField
      DisplayLabel = #51452#49548
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet1REASON: TStringField
      Alignment = taCenter
      DisplayLabel = #49345#49892#49324#50976
      DisplayWidth = 8
      FieldName = 'REASON'
    end
    object CDSet1DAECHE: TStringField
      Alignment = taCenter
      DisplayLabel = #45824#52404#51064#47141
      DisplayWidth = 8
      FieldName = 'DAECHE'
    end
    object CDSet1SANGSILIL: TStringField
      Alignment = taCenter
      DisplayLabel = #49345#49892#51068
      DisplayWidth = 10
      FieldName = 'SANGSILIL'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1GO_GAIN_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #52712#46301#49888#44256#51068
      DisplayWidth = 10
      FieldName = 'GO_GAIN_DT'
      OnChange = CDSet1GO_GAIN_DTChange
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1GO_LOSE_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #49345#49892#49888#44256#51068
      DisplayWidth = 10
      FieldName = 'GO_LOSE_DT'
      OnChange = CDSet1GO_GAIN_DTChange
      EditMask = '!0000-!90-90;0;_'
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 200
    Top = 144
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 327
    Top = 106
  end
end
