object GB5100S: TGB5100S
  Left = 61
  Top = 162
  BorderStyle = bsSingle
  Caption = 'GB5100S '#49888#44256#49436' '#51089#49457
  ClientHeight = 728
  ClientWidth = 1109
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poOwnerFormCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1109
    Height = 123
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 168
      Top = 35
      Width = 14
      Height = 12
      AutoSize = False
      Caption = #45380
    end
    object Label2: TLabel
      Left = 221
      Top = 35
      Width = 15
      Height = 12
      AutoSize = False
      Caption = #50900
    end
    object Label3: TLabel
      Left = 400
      Top = 35
      Width = 14
      Height = 12
      AutoSize = False
      Caption = #45380
    end
    object Label4: TLabel
      Left = 453
      Top = 35
      Width = 15
      Height = 12
      AutoSize = False
      Caption = #50900
    end
    object Label5: TLabel
      Left = 641
      Top = 35
      Width = 14
      Height = 12
      AutoSize = False
      Caption = #45380
    end
    object Label6: TLabel
      Left = 694
      Top = 35
      Width = 15
      Height = 12
      AutoSize = False
      Caption = #50900
    end
    object lbl_END_YN: TLabel
      Left = 609
      Top = 68
      Width = 223
      Height = 12
      AutoSize = False
      Caption = #47560#44048#46108' '#51088#47308#51077#45768#45796'!!'
      Color = clBtnFace
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Visible = False
    end
    object Label7: TLabel
      Left = 132
      Top = 96
      Width = 186
      Height = 12
      AutoSize = False
      Caption = #50672#47568#51221#49328' '#54252#54632
      Color = clBtnFace
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object RzPanel1: TRzPanel
      Left = 23
      Top = 27
      Width = 90
      Height = 22
      Caption = #49888#44256#45380#50900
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
      Left = 255
      Top = 27
      Width = 90
      Height = 22
      Caption = #51648#44553#45380#50900
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object RzPanel3: TRzPanel
      Left = 496
      Top = 27
      Width = 90
      Height = 22
      Caption = #44480#49549#45380#50900
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object sedt_S_Y: TSpinEdit
      Left = 114
      Top = 28
      Width = 53
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 3000
      MinValue = 1900
      ParentFont = False
      TabOrder = 3
      Value = 2003
    end
    object sedt_S_M: TSpinEdit
      Left = 183
      Top = 28
      Width = 37
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 4
      Value = 1
    end
    object sedt_P_Y: TSpinEdit
      Left = 346
      Top = 28
      Width = 53
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 3000
      MinValue = 1900
      ParentFont = False
      TabOrder = 5
      Value = 2003
    end
    object sedt_P_M: TSpinEdit
      Left = 415
      Top = 28
      Width = 37
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 6
      Value = 1
    end
    object sedt_R_Y: TSpinEdit
      Left = 587
      Top = 28
      Width = 53
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 3000
      MinValue = 1900
      ParentFont = False
      TabOrder = 7
      Value = 2003
    end
    object sedt_R_M: TSpinEdit
      Left = 656
      Top = 28
      Width = 37
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 8
      Value = 1
    end
    object BitBtn5: TBitBtn
      Left = 827
      Top = 25
      Width = 90
      Height = 25
      Caption = #51312#54924
      Default = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnClick = BitBtn5Click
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
    object BitBtn6: TBitBtn
      Left = 918
      Top = 25
      Width = 90
      Height = 25
      Caption = #51333#47308
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnClick = BitBtn6Click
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
      Left = 731
      Top = 94
      Width = 90
      Height = 25
      Caption = #51200#51109
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnClick = BitBtn1Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFCA8A61C38458D38B68E18F70DC8D6CDA8B6DD78A
        6ECD8B6CAB6D44A65F2EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC68355EF
        CEBADDFFFF87EEC7A2F4D7A2F6D78CEEC7E0FFFFDDA285AB6A3EDFB493D59D74
        D19668CE9263CB8E5EC98A5BC37F51EFB69AEAF3E851BF846FC99871C99954BF
        84E4F4E9DD9C7BAA693AD7A175F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEC48154EA
        B697F3F3EAEDF1E6EFF1E6EFF0E6EDF1E5F3F5EDD59C79B07044D9A47AF9F3EE
        EBD2BEFFFFFFEBD3BFFFFFFFC98B61E6B592E2A781E1A781DEA37DDCA17BDB9F
        79D99E77D49A73BB7E57DDA87EF9F3EFEBD0BAEBD0BBEBD0BBEBD0BBCA8D65EA
        B899DDA57EDDA680DBA37CD9A07AD9A079D89F78D89E78BF845DDFAA82F9F3EF
        EACEB7FFFFFFEBD0BBFFFFFFC8885DEFBFA1FDFCFAFEFCFBFEFDFDFEFDFCFDFB
        FAFDFCFBDDA885C17F53E1AE87FAF4F0EACBB2EACCB3EACCB3EACCB3C7865BEF
        C09EFFFFFFCC936EFFFFFFFFFFFFFFFBF7FFF8F1E4AF8CC78A61E3B18CFAF6F1
        EAC9AEFFFFFFEAC9B0FFFFFFCC8D65F3CDB0FFFFFFE3C7B3FFFFFFFFFFFFFFFF
        FFFFFFFFEABFA1C98960E5B48FFAF6F2E9C6AAE9C6ACEAC7ACE9C7ADD4976ED4
        9E7BD09871D6A482CD8E68CD9069D09A75D19973C88B62EEDCD0E7B794FBF7F4
        E9C3A6FFFFFFE8C4A9FFFFFFFFFFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1
        EBCB8F5FFFFFFFFFFFFFE9BA98FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9
        C3A6E9C3A6E9C3A6E9C3A6E9C3A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7
        F4D1976AFFFFFFFFFFFFECBF9EFBF7F49CD5A598D3A194D09D90CE988BCB9387
        C98E82C6897EC3847AC18076BE7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4
        FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7
        F4D8A378FFFFFFFFFFFFF7E1D2F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6
        B590E4B28CE2AF88E0AC84DDA980DCA57DE2B696FFFFFFFFFFFF}
    end
    object BitBtn2: TBitBtn
      Left = 918
      Top = 94
      Width = 90
      Height = 25
      Caption = #47560#44048#52712#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      Visible = False
      OnClick = BitBtn2Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF276C2CFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF2B712F286D2CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFADCDB05A995F357F3B317B374C945149914E286E2DFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF4ED69A96F5BA56375BB7B7E
        C3857CC28279C18077BF7E4A924F296E2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF6FB17669B27187C98F7DC48482C6897FC4877EC3847BC2824D96532C73
        31FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB6DABA69B5728ECC968BCB9388CA8F5D
        A7653D8B4458A05E549D5A337D39FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        6FB97789C9928BCB938BCA92499B5185BA8AFFFFFF3E8C453A8741FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF58B16398D3A196D19E72BA7BA4CFA8FF
        FFFFFFFFFF429149FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        5CB6669CD4A499D3A276BE7EA6D1AAFFFFFFFFFFFFA9CEAC42924A3F8D463B89
        4238843EFFFFFFFFFFFFFFFFFFFFFFFF77C58194D19D96D2A096D19E54AB5EA6
        D2AAA4CFA94B9D5386C78D8CCB947DC0845A9B60FFFFFFFFFFFFFFFFFFFFFFFF
        BDE4C27BC785A0D7A99ED6A797D1A077C08175BC7E8ECC9793CF9B90CE9861AB
        69AFD0B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF82CC8B82CA8CA1D8AB99D4A29C
        D5A69BD4A492D09B96D19E71B8796DAE74FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFEFF9F082CC8C7CC88796D3A1A0D8AA9ED6A790CE9970BA7873B67AEDF5
        EEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEE5C278C6825E
        B9695BB56672BD7BB8DDBCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object BitBtn3: TBitBtn
      Left = 822
      Top = 94
      Width = 90
      Height = 25
      Caption = #47560#44048
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      Visible = False
      OnClick = BitBtn3Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF95C4E355A7D9529BD1B5CCE1FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFAFAEBEBEB6ABBE586
        E9F94DD9F54397CEAFC5DBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3F3
        C5C5C5A5A5A5A1A1A1ABABAB5AAAD6A1E6F838D2F247D6F64298CFAAC0D8F3F6
        FBF3F7FCFFFFFFFFFFFFE5E5E5A9A9A9CECECEEDEDEDF4F4F4F5F5F5ADD3EB5D
        AEE099E2F653DCF546D9F63F94CD478ED3488FD6B6CBE2FFFFFFB0B0B0DEDEDE
        F3F3F3DBDBDBD2D2D2DBDBDBD6D6D6A2B7C561B0DC63BEE55ED9F24EDBF65BDD
        F755D8F53584CFB1C5DFB3B3B3F0F0F0DEDEDED4D4D4D2D2D2DBDBDBD6D6D6BF
        BFBFB0B0B070A5C789DDF46AE0F673E2F75FDFF655DAF64185CFB5B5B5F2F2F2
        E2E2E2D8D8D8D5D5D5DCDCDCD8D8D8C0C0C0B3B3B362A8D1A9EEF97EE6F89AE8
        F87ED1F080E2F64A9EDBB7B7B7F3F3F3E7E7E7DDDDDDD9D9D9E0E0E0DBDBDBC4
        C4C4B8B8B883ACC75EC1EAA3F0FB80D4F07EC7EC57A7DEB2CCE6B8B8B8F4F4F4
        EAEAEAE1E1E1DDDDDDE3E3E3DEDEDEC9C9C9BDBDBDBFBFBF91BEDE6FC9ECC9F3
        FB63BFE9C1DDF1FFFFFFBABABAF5F5F5EEEEEEE6E6E6E2E2E2E6E6E6E1E1E1CD
        CDCDC2C2C2C2C2C2E2E2E368A0C36CBCE7ADD6F1FFFFFFFFFFFFBBBBBBF6F6F6
        EBEBEBDEDEDED6D6D6D5D5D5D1D1D1C3C3C3BCBCBCC0C0C0E5E5E5ABABABFFFF
        FFFFFFFFFFFFFFFFFFFFBDBDBDF7F7F7E7E7E7EFEFEFF6F6F6FBFBFBFAFAFAF0
        F0F0DEDEDEC3C3C3E6E6E6ACACACFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFF8F8F8
        FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBEAEAEAAEAEAEFFFF
        FFFFFFFFFFFFFFFFFFFFCBCBCBE1E1E1FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFBFBFBCFCFCFC9C9C9FFFFFFFFFFFFFFFFFFFFFFFFF4F4F4C7C7C7
        D0D0D0E8E8E8F3F3F3FDFDFDFCFCFCEDEDEDE0E0E0C2C2C2C0C0C0F6F6F6FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDE8E8E8D0D0D0C3C3C3B8B8B8B8B8B8C3
        C3C3CDCDCDEAEAEAFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_clear: TBitBtn
      Left = 640
      Top = 94
      Width = 90
      Height = 25
      Caption = ' '#51088#47308#49373#49457
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 14
      OnClick = bbt_clearClick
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
    object BitBtn4: TBitBtn
      Left = 828
      Top = 63
      Width = 90
      Height = 25
      Caption = #52636#47141
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 15
      Visible = False
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFC89662CA9865CA9765CA9765CA9765CA9764C99764C99764CA9865C895
        62FFFFFFFFFFFFFFFFFFA1A1A17A7A7A585858C79561F9F7F6F9F1ECF9F1EBF8
        F0E9F7EDE6F4EAE1F2E8DEFAF8F6C794612424244B4B4B9696966B6B6BA7A7A7
        B5B5B5818181AFACAAC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDADAAA82C2C
        2CB5B5B59B9B9B232323707070B5B5B5B5B5B59595958181818181817979796E
        6E6E6161615252524343434242426E6E6EB5B5B5B5B5B5252525757575BBBBBB
        BBBBBB8D8D8DD4D4D4B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9D3D3D38383
        83BBBBBBBBBBBB2A2A2A7A7A7AD7D7D7D7D7D7979797D8D8D8BFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFD7D7D78E8E8ED7D7D7D7D7D73F3F3F7E7E7EF9F9F9
        F9F9F9ABABABDFDFDFCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBDFDFDFA3A3
        A3F9F9F9F9F9F9616161848484FCFCFCFCFCFCCBCBCBF2F2F2F2F2F2F2F2F2F2
        F2F2F2F2F2F2F2F2F2F2F2F2F2F2C6C6C6FCFCFCFCFCFC717171979797D2D2D2
        E8E8E87D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D
        7DE8E8E8C4C4C46D6D6DDDDDDD9A9A9ACCCCCCC78B4EF9F4EDFEE8D8FEE8D7FD
        E5D3FCE4D1FAE0C7F9DDC3FAF4EDC7854AC3C3C3747474CDCDCDFFFFFFCECECE
        878787C5894CF9F4EFFEE7D7FDE7D5FCE6D2FBE1CCF8DCC2F6DABDFAF4EFC483
        48616161BCBCBCFFFFFFFFFFFFFFFFFFFBFBFBC68C4FF9F4F0FCE6D3FDE7D3FB
        E3CDFAE0C8F5D6BBF3D4B5F8F4F0C4854AF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC88D51F9F5F1FCE3CFFCE4CFFAE1CAF9DDC4F4E9DFF7F2ECF5EFE9C380
        48FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC88D52F9F5F1FCE3CDFBE3CDF9
        E0C8F8DCC2FDFBF8FCE6CDE2B684D5A884FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC5884DF7F2ECF8F4EEF8F3EDF8F3EDF8F2ECF2E6D7E2B27DDB9569FDFB
        FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8CEB9D7AA7CC88C50C88C4FCA
        9155CB9055C5894DDDAF8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object rg_P_CLS: TRzRadioGroup
      Left = 115
      Top = 58
      Width = 107
      Height = 36
      Columns = 6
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
        #47588#50900
        #48152#44592)
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 16
    end
    object RzPanel4: TRzPanel
      Left = 23
      Top = 63
      Width = 90
      Height = 22
      Caption = #49888#44256#44396#48516
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 17
    end
    object RzPanel5: TRzPanel
      Left = 496
      Top = 63
      Width = 90
      Height = 22
      Caption = #47560#44048#50668#48512
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 18
      Visible = False
    end
    object ck_END_YN: TCheckBox
      Left = 591
      Top = 65
      Width = 18
      Height = 17
      Enabled = False
      TabOrder = 19
      Visible = False
    end
    object rg_G_CLS: TRzRadioGroup
      Left = 225
      Top = 58
      Width = 107
      Height = 36
      Columns = 6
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
        #51221#44592
        #49688#51221)
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 20
    end
    object Button1: TButton
      Left = 918
      Top = 64
      Width = 90
      Height = 25
      Caption = #51204#49328#47588#52404
      TabOrder = 21
      Visible = False
    end
    object BitBtn7: TBitBtn
      Left = 549
      Top = 94
      Width = 90
      Height = 25
      Caption = #49888#44508
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 22
      OnClick = BitBtn7Click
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
    object CheckBox1: TCheckBox
      Left = 114
      Top = 94
      Width = 18
      Height = 17
      TabOrder = 23
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 123
    Width = 1109
    Height = 605
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 3
    TabOrder = 1
    object Panel3: TPanel
      Left = 3
      Top = 3
      Width = 1103
      Height = 490
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object AdvColumnGrid1: TAdvColumnGrid
        Left = 0
        Top = 0
        Width = 1103
        Height = 490
        Cursor = crDefault
        Align = alClient
        ColCount = 12
        DefaultRowHeight = 21
        FixedCols = 3
        RowCount = 23
        FixedRows = 3
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
        OnGetCellColor = AdvColumnGrid1GetCellColor
        OnCanEditCell = AdvColumnGrid1CanEditCell
        OnEditCellDone = AdvColumnGrid1EditCellDone
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #49548#46301#51088' '#49548#46301#44396#48516
          ''
          #53076#46300
          #50896#52380#51669#49688#47749#12613#54756
          #50896#52380#51669#49688#47749#12613#54756
          ''
          ''
          ''
          #45817#50900#51312#51221#54872#44553#49464#50529
          #45225#48512#49464#50529
          #45225#48512#49464#50529
          #51452#48124#49464)
        Filter = <>
        FixedColWidth = 50
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.0n'
        Look = glStandard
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
        SelectionColor = 14807551
        VAlignment = vtaCenter
        Version = '3.1.0.5'
        Columns = <
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #49548#46301#51088' '#49548#46301#44396#48516
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 50
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 100
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #53076#46300
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 50
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #50896#52380#51669#49688#47749#12613#54756
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 60
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #50896#52380#51669#49688#47749#12613#54756
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 130
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 100
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 100
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 100
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #45817#50900#51312#51221#54872#44553#49464#50529
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 100
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #45225#48512#49464#50529
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 120
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #45225#48512#49464#50529
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 90
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = ' %.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51452#48124#49464
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 97
          end>
        FilterDropDown.Color = clWindow
        FilterDropDown.ColumnWidth = False
        FilterDropDown.Font.Charset = DEFAULT_CHARSET
        FilterDropDown.Font.Color = clWindowText
        FilterDropDown.Font.Height = -11
        FilterDropDown.Font.Name = 'MS Sans Serif'
        FilterDropDown.Font.Style = []
        FilterDropDown.Height = 200
        FilterDropDown.Width = 200
        ColWidths = (
          50
          100
          50
          60
          130
          100
          100
          100
          100
          120
          90
          97)
        RowHeights = (
          21
          21
          21
          21
          21
          22
          21
          23
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21)
      end
    end
    object Panel4: TPanel
      Left = 3
      Top = 493
      Width = 1103
      Height = 109
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object AdvColumnGrid2: TAdvColumnGrid
        Left = 0
        Top = 0
        Width = 1103
        Height = 109
        Cursor = crDefault
        Align = alClient
        ColCount = 10
        DefaultRowHeight = 21
        FixedCols = 0
        RowCount = 5
        FixedRows = 4
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #49548#46301#51088' '#49548#46301#44396#48516
          ''
          #53076#46300
          #50896#52380#51669#49688#47749#12613#54756
          #50896#52380#51669#49688#47749#12613#54756
          ''
          ''
          ''
          #45817#50900#51312#51221#54872#44553#49464#50529
          #45225#48512#49464#50529)
        Filter = <>
        FixedColWidth = 95
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.0n'
        Look = glStandard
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
        SelectionColor = 14807551
        VAlignment = vtaCenter
        Version = '3.1.0.5'
        Columns = <
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Header = #49548#46301#51088' '#49548#46301#44396#48516
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Header = #53076#46300
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Header = #50896#52380#51669#49688#47749#12613#54756
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'MS Sans Serif'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            Header = #50896#52380#51669#49688#47749#12613#54756
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 130
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            Header = #45817#50900#51312#51221#54872#44553#49464#50529
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 95
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taRightJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNumeric
            FilterCaseSensitive = False
            Fixed = False
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            Header = #45225#48512#49464#50529
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = #44404#47548
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 109
          end>
        FilterDropDown.Color = clWindow
        FilterDropDown.ColumnWidth = False
        FilterDropDown.Font.Charset = DEFAULT_CHARSET
        FilterDropDown.Font.Color = clWindowText
        FilterDropDown.Font.Height = -11
        FilterDropDown.Font.Name = 'MS Sans Serif'
        FilterDropDown.Font.Style = []
        FilterDropDown.Height = 200
        FilterDropDown.Width = 200
        ColWidths = (
          95
          95
          95
          95
          95
          95
          130
          95
          95
          109)
        RowHeights = (
          21
          21
          21
          21
          21)
      end
    end
  end
  object CdSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 624
    Top = 209
  end
end
