object GB9975S: TGB9975S
  Left = 292
  Top = 266
  BorderStyle = bsSingle
  Caption = '[GB9975S]-'#44553#50668#49548#44553#48516' '#52264#50529' '#44228#49328'_n'
  ClientHeight = 252
  ClientWidth = 468
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poOwnerFormCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 468
    Height = 57
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object rg_JobType: TRzRadioGroup
      Left = 7
      Top = 17
      Width = 454
      Height = 40
      Caption = ' '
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
        #51068#48152#51649'  '
        #53945#49688#52489#53441#51649
        #45800#49884#44036' I('#47560#52712#44284')  '
        #45800#49884#44036' II  '
        #55148#47581#44540#47196)
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
    end
    object RzPanel3: TRzPanel
      Left = 6
      Top = 5
      Width = 90
      Height = 22
      Caption = #44553#50668#52376#47532#45824#49345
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
  object Panel2: TPanel
    Left = 0
    Top = 57
    Width = 468
    Height = 40
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object rrg_group: TRzRadioGroup
      Left = 7
      Top = 0
      Width = 106
      Height = 38
      Columns = 2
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
        #51204#52404
        #44060#51064)
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      OnClick = rrg_groupClick
    end
    object RzGroupBox1: TRzGroupBox
      Left = 117
      Top = 0
      Width = 344
      Height = 38
      FlatColor = clNavy
      FlatColorAdjustment = 130
      TabOrder = 1
      Visible = False
      object Label1: TLabel
        Left = 7
        Top = 16
        Width = 53
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44060#51064#48264#54840
      end
      object Label2: TLabel
        Left = 149
        Top = 16
        Width = 51
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #49457'    '#47749
      end
      object redtID: TRzEdit
        Left = 64
        Top = 13
        Width = 81
        Height = 18
        Ctl3D = False
        ImeName = 'Microsoft IME 2003'
        MaxLength = 7
        ParentCtl3D = False
        TabOrder = 0
      end
      object redtNm: TRzEdit
        Left = 203
        Top = 13
        Width = 126
        Height = 18
        Color = clInfoBk
        Ctl3D = False
        ImeName = 'Microsoft IME 2003'
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 1
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 97
    Width = 468
    Height = 136
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object GradRoundBtn6: TGradRoundBtn
      left = 200
      top = 85
      width = 85
      height = 27
      BeginColor = clWhite
      Bitmap.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84B094257341196B
        3725734184B094FFFFFFFFFFFFDFB493D59D74D19668CE9263CB8E5EC98A5BC7
        8756C384526B7744288C5364BA8D95D2B264BA8D288C5381AE91FFFFFFD7A175
        F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEF1E4DBF0E2D8216F3D62BA8B60BA87FFFF
        FF60B98767BC8F20703DFFFFFFD9A47AF9F3EEEBD2BEFFFFFFEBD3BFFFFFFFEB
        D3C0FFFFFF317B4C9CD4B6FFFFFFFFFFFFFFFFFF95D2B2196B37FFFFFFDDA87E
        F9F3EFEBD0BAEBD0BB75B57A75B57A75B57AEBD1BD49896090D3B192D6B1FFFF
        FF65BC8C67BC8F20703DFFFFFFDFAA82F9F3EFEACEB7FFFFFF75B57A94D49B74
        B579FFFFFF9DAF9161AB8195D4B4BAE6D06ABB8F2D8F5781AE91FFFFFFE1AE87
        FAF4F0EACBB2EACCB375B57A74B57973B478EACEB770B37564A37259956E4F8E
        6649885F7B7F4FFFFFFFFFFFFFE3B18CFAF6F1EAC9AEFFFFFFEAC9B0FFFFFFE9
        CBB3FFFFFF6FB1738ED2956BAF6FFFFFFFF1E5DBC68655FFFFFFFFFFFFE5B48F
        FAF6F2E9C6AAE9C6ACEAC7ACE9C7ADE9C9AEE9C9B06CB0716AAF6E68AD6DE8CC
        B5F2E7DEC88A59FFFFFFFFFFFFE7B794FBF7F4E9C3A6FFFFFFE8C4A9FFFFFFE9
        C6AAFFFFFFE8C7ACFFFFFFE8C8B0FFFFFFF7F1EBCB8F5FFFFFFFFFFFFFE9BA98
        FBF7F465A4FF64A3FF62A2FF61A1FF5F9FFF5C9DFF5A9AFF5798FF5495FF5294
        FFFBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F464A4FF79BDFF75BBFF71B9FF6D
        B8FF68B3FF61B0FF5AABFF54A7FF3B7DFFFBF7F4D1976AFFFFFFFFFFFFECBF9E
        FBF7F465A4FF64A3FF60A0FF5D9EFF5899FF5496FF4D90FF478BFF4284FF3D7F
        FFFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FB
        F7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4D8A378FFFFFFFFFFFFF7E1D2
        F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6B590E4B28CE2AF88E0AC84DDA9
        80DCA57DE2B696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      Caption = '   '#52264#50529#44228#49328
      HighLightLineColor = clWhite
      ShadowLineColor = clBlack
      EndColor = 12961221
      GradType = gtVert
      ImageIndex = 0
      RoundDegree = 3
      TextOffSetX = 0
      MouseInBeginColor = clWhite
      MouseInEndColor = 9803157
      OnClick = GradRoundBtn6Click
    end
    object GradRoundBtn3: TGradRoundBtn
      left = 286
      top = 85
      width = 85
      height = 27
      BeginColor = clWhite
      Bitmap.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000E0F4FB82CFEC
        41B4E117A0D841AEDD80C8E8E0F1F9FFFFFFFFFFFFE0F2FB80C8EB3EA9DF1492
        D53DA2DA7FC1E5E0EFF898DBF25FCBED8AE0F688E3F96FDAF447C1E64FB4E040
        ACDD1596D42BA5DD4AC3EC72DAF571DEF757D3F339B8E595CCEB65CCEE8EDDF4
        9EE6FC85DEFA7BDDFA6CD3F224A9DF61D1F172DEF92CB6EC7EDAF5B5EEFEA7EB
        FE8FE3FB58CFF15FB6E416B7E9BFF1FD74D9F75BD1F644CBF58EE6FC12A2DC47
        C7F42EB6F113AFEED6F7FFBDEFFFABEBFF9FE7FFAEF0FE0F98DC18BBECBDEFFC
        99E3FB89DFFA74D9F963DAF813A8E05BD2F944C9F716B5F1C2F0FDCEF4FFC6F4
        FFB8EFFE89E0F631ABE619C0EFAAEAFB78DAF861D4F644CDF566DBF814ADE436
        C1F22BB7F11AB1F21BB7F414B3F113AFF019AEED3FB9EEB5E3F81BC4F1CFF5FE
        C3F0FEBDEFFEA2E7FC99E8FC15B3E75ED3F948CCF836C2F561D3F812A1DCFFFF
        FFFFFFFFFFFFFFFFFFFF1BC8F4DAF7FED1F4FFC3F1FFB7EEFFBFF2FE17B7EB3A
        C4F32DBBF220B0EF51C7F412A5DFFFFFFFFFFFFFFFFFFFFFFFFF86E3FA91E1FA
        DFF8FFD7F7FFCCF4FFA9E9FA2AC2F064D6F94CCFF83BC6F668D6F914AAE2FFFF
        FFFFFFFFFFFFFFFFFFFFF3FCFF35D1F81ECBF61BC8F520C7F41AC2F279DCF83C
        C7F430BFF323B5F06CD7F914AFE5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF19C3F1A2E9FC69D9FA51D2F93EC9F75ACCF515B3E8FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1BC6F387E2FA40
        CBF534C4F325BAF15CCDF617B7EBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF1CC9F4BAF0FDAAEAFEA2E9FE79DDFB7BDFFB17BBEDFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1CCCF6D6F7FFBC
        EFFFABEBFF9AE6FFA7EDFD18BFF0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF29D1F7A2E7FBD3F6FFC7F4FFBBF1FFA2E9FB39CBF4FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFF9FE36D4F921
        CFF71CCCF622CBF547D3F6B8EDFCFFFFFFFFFFFFFFFFFFFFFFFF}
      Caption = '   '#44553#50668#48152#50689
      HighLightLineColor = clWhite
      ShadowLineColor = clBlack
      EndColor = 12961221
      GradType = gtVert
      ImageIndex = 0
      RoundDegree = 3
      TextOffSetX = 0
      MouseInBeginColor = clWhite
      MouseInEndColor = 9803157
      OnClick = GradRoundBtn3Click
    end
    object GradRoundBtn1: TGradRoundBtn
      left = 376
      top = 85
      width = 85
      height = 27
      BeginColor = clWhite
      Bitmap.Data = {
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
      Caption = '   '#45803#44592
      HighLightLineColor = clWhite
      ShadowLineColor = clBlack
      EndColor = 12961221
      GradType = gtVert
      ImageIndex = 0
      RoundDegree = 3
      TextOffSetX = 0
      MouseInBeginColor = clWhite
      MouseInEndColor = 9803157
      OnClick = GradRoundBtn1Click
    end
    object Gauge1: TGauge
      Left = 0
      Top = 120
      Width = 468
      Height = 16
      Align = alBottom
      ForeColor = clBlue
      Progress = 0
    end
    object RzGroupBox2: TRzGroupBox
      Left = 7
      Top = 0
      Width = 454
      Height = 79
      FlatColor = clNavy
      FlatColorAdjustment = 130
      TabOrder = 0
      object Label3: TLabel
        Left = 214
        Top = 20
        Width = 9
        Height = 12
        Caption = '~'
      end
      object RzPanel1: TRzPanel
        Left = 6
        Top = 14
        Width = 90
        Height = 22
        Caption = #51201#50857#44592#44036
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object RzPanel2: TRzPanel
        Left = 6
        Top = 43
        Width = 90
        Height = 22
        Caption = #51648#44553#51068#51088
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object SE_FYear: TSpinEdit
        Left = 99
        Top = 15
        Width = 61
        Height = 21
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        MaxLength = 4
        MaxValue = 5000
        MinValue = 1900
        ParentFont = False
        TabOrder = 2
        Value = 2005
      end
      object SE_FMonth: TSpinEdit
        Left = 161
        Top = 15
        Width = 42
        Height = 21
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        MaxLength = 2
        MaxValue = 12
        MinValue = 1
        ParentFont = False
        TabOrder = 3
        Value = 1
      end
      object SE_LYear: TSpinEdit
        Left = 235
        Top = 15
        Width = 61
        Height = 21
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        MaxLength = 4
        MaxValue = 5000
        MinValue = 1900
        ParentFont = False
        TabOrder = 4
        Value = 2005
      end
      object SE_LMonth: TSpinEdit
        Left = 297
        Top = 15
        Width = 42
        Height = 21
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        MaxLength = 2
        MaxValue = 12
        MinValue = 1
        ParentFont = False
        TabOrder = 5
        Value = 1
      end
      object Pay_dte: TDateTimePicker
        Left = 99
        Top = 45
        Width = 105
        Height = 20
        Date = 38621.494876145840000000
        Time = 38621.494876145840000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ParentFont = False
        TabOrder = 6
      end
    end
    object Memo1: TMemo
      Left = 8
      Top = 124
      Width = 257
      Height = 381
      ImeName = 'Microsoft IME 2003'
      TabOrder = 1
      Visible = False
    end
    object ListBox1: TListBox
      Left = 280
      Top = 120
      Width = 161
      Height = 169
      ImeName = 'Microsoft IME 2003'
      ItemHeight = 12
      TabOrder = 2
      Visible = False
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 233
    Width = 468
    Height = 19
    Panels = <>
  end
end
