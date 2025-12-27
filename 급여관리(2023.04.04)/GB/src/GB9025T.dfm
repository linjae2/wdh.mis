object GB9025S: TGB9025S
  Left = 456
  Top = 149
  BorderStyle = bsSingle
  Caption = 'GB9025S-'#51064#49324#50672#50900#52264' '#51088#47308' '#51060#44288' '#48143' '#44288#47532'_n'
  ClientHeight = 622
  ClientWidth = 951
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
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
    Width = 951
    Height = 603
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 3
    TabOrder = 0
    object RzPageControl1: TRzPageControl
      Left = 3
      Top = 3
      Width = 945
      Height = 597
      ActivePage = TabSheet2
      Align = alClient
      TabIndex = 1
      TabOrder = 0
      FixedDimension = 18
      object TabSheet1: TRzTabSheet
        Caption = #51064#49324' '#50672#50900#52264' '#51088#47308#51060#44288
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 941
          Height = 89
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Label1: TLabel
            Left = 11
            Top = 13
            Width = 445
            Height = 12
            AutoSize = False
            Caption = #51089#50629#45824#49345#45380#46020#47484' '#49440#53469#54616#49888' '#54980' "'#51064#49324' '#50672#50900#52264' '#51088#47308#51060#44288' '#51089#50629'" '#48260#53948#51012' '#45572#47476#49464#50836'.'
            Font.Charset = ANSI_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label2: TLabel
            Left = 381
            Top = 50
            Width = 37
            Height = 12
            AutoSize = False
            Caption = #45380
          end
          object bbt_Act: TGradRoundBtn
            left = 398
            top = 42
            width = 195
            height = 25
            BeginColor = clWhite
            Caption = #51064#49324' '#50672#50900#52264' '#51088#47308' '#51060#44288' '#51089#50629
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            ImageList = ImageList1
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = bbt_ActClick
          end
          object sped_Year1: TSpinEdit
            Left = 314
            Top = 44
            Width = 63
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548
            Font.Style = []
            MaxValue = 3000
            MinValue = 1900
            ParentFont = False
            TabOrder = 0
            Value = 1900
          end
          object RzPanel1: TRzPanel
            Left = 221
            Top = 43
            Width = 90
            Height = 22
            Caption = #51089#50629#45824#49345#45380#46020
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
        object lbx_Error: TListBox
          Left = 0
          Top = 89
          Width = 941
          Height = 486
          Align = alClient
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          ParentFont = False
          TabOrder = 1
        end
      end
      object TabSheet2: TRzTabSheet
        Caption = #50672#50900#52264' '#51088#47308#44288#47532
        object bbt_Query: TGradRoundBtn
          left = 637
          top = 22
          width = 85
          height = 27
          BeginColor = clWhite
          Bitmap.Data = {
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
          Caption = ' '#51312#54924
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 941
          Height = 105
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object bbt_Exit: TGradRoundBtn
            left = 850
            top = 23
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
            Caption = ' '#45803#44592
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = bbt_ExitClick
          end
          object GradRoundBtn1: TGradRoundBtn
            left = 763
            top = 23
            width = 85
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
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
            Caption = ' '#51312#54924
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
          object Bevel1: TBevel
            Left = 0
            Top = 61
            Width = 961
            Height = 2
          end
          object GradRoundBtn7: TGradRoundBtn
            left = 676
            top = 74
            width = 85
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFB5B5B6
              6969696969696969696969696969696969696969696969696B977B134D28134D
              28134D2877A286FFFFFFFFFFFF696969F9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
              FCFCFCFCFC86B196288C5334A26734A26734A267288C5381AE91FEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC134D2834A2673F7557FFFF
              FF3F755734A267134D28FEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
              FBFBFBFBFB134D2834A267FFFFFFFFFFFFFFFFFF34A267134D28FEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFBFBFBFAFAFA18522D34A2673F7557FFFF
              FF3F755734A267134D28FEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFB
              FBFBFBFBFBA5C4B161AB8134A26734A26734A2672D8F5781AE91FEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBABC8B6134D28134D
              28134D287EA18BFEFEFEFEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC
              FCFCFCFCFCFAFAFAF9F9F9F6F6F6F6F6F6FCFCFC696969FEFEFEFEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBF8F8F8F6F6F6F3F3F3F2F2
              F2FCFCFC696969FEFEFEFEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
              FBFBF8F8F8B5B5B6B5B5B6B5B5B6B5B5B6FCFCFC696969FEFEFEFEFEFE696969
              FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F58686878686878686878686
              87FCFCFC696969FEFEFEFEFEFE696969FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
              F6F6B5B5B6868687FCFCFCFCFCFCFCFCFCFCFCFC696969FEFEFEFEFEFE696969
              FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3B5B5B6868687FCFCFCF6F6F6B5B5
              B6696969B5B5B6FFFFFFFFFFFF696969FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
              F1F1B5B5B6868687FCFCFCB5B5B6696969B5B5B6FDFDFDFFFFFFFFFFFF696969
              F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8696969B5B5
              B6FDFDFDFFFFFFFFFFFFFFFFFFB5B5B669696969696969696969696969696969
              6969696969696969696969B5B5B6FDFDFDFFFFFFFFFFFFFFFFFF}
            Caption = ' '#52628#44032
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn7Click
          end
          object GradRoundBtn4: TGradRoundBtn
            left = 763
            top = 74
            width = 85
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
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
            Caption = ' '#51200#51109
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn4Click
          end
          object GradRoundBtn5: TGradRoundBtn
            left = 850
            top = 74
            width = 85
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF95B0E3235CC20543
              BC1F59C186A6DDFFFFFFFFFFFFDFB493D59D74D19668CE9263CB8E5EC98A5BC7
              8756C384526E6D8B2765C72177E60579EA0164DD064EBC86A6DDFFFFFFD7A175
              F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEF1E4DBF0E2D81D56BC639DF4187FFF0076
              F80076EE0368E11E59C0FFFFFFD9A47AF9F3EEEBD2BEFFFFFFEBD3BFFFFFFFFF
              FFFFFFFFFF0543BCAECDFEFFFFFFFFFFFFFFFFFF187FEF0543BCFFFFFFDDA87E
              F9F3EFEBD0BAEBD0BBEBD0BBEBD0BBEBD0BBEBD1BD2256B88DB5F64D92FF1177
              FF2186FF408AEB245CC2FFFFFFDFAA82F9F3EFEACEB7FFFFFFEBD0BBFFFFFFFF
              FFFFFFFFFF8B97BF3D76D28DB5F7B8D6FE72A8F52F6BCA94AFE2FFFFFFE1AE87
              FAF4F0EACBB2EACCB3EACCB3EACCB3EACCB3EACEB7E8C7AC8993B7285BBE0543
              BC1E57BD696784FFFFFFFFFFFFE3B18CFAF6F1EAC9AEFFFFFFEAC9B0FFFFFFFF
              FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF1E5DBC68655FFFFFFFFFFFFE5B48F
              FAF6F2E9C6AAE9C6ACEAC7ACE9C7ADE9C9AEE9C9B0E8C7ACE9C9B0E8C8B0E8CC
              B5F2E7DEC88A59FFFFFFFFFFFFE7B794FBF7F4E9C3A6FFFFFFE8C4A9FFFFFFFF
              FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1EBCB8F5FFFFFFFFFFFFFE9BA98
              FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3
              A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7F4D1976AFFFFFFFFFFFFECBF9E
              FBF7F49CD5A598D3A194D09D90CE988BCB9387C98E82C6897EC3847AC18076BE
              7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FB
              F7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4D8A378FFFFFFFFFFFFF7E1D2
              F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6B590E4B28CE2AF88E0AC84DDA9
              80DCA57DE2B696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = ' '#49325#51228
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn5Click
          end
          object RzPanel2: TRzPanel
            Left = 16
            Top = 26
            Width = 127
            Height = 22
            Caption = #50672#50900#52264#51648#44553#51068#51088
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object dtp_NorestDt: TDateTimePicker
            Left = 145
            Top = 27
            Width = 92
            Height = 20
            Date = 36504.578508449070000000
            Time = 36504.578508449070000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 1
          end
          object ccbDeptCd: TColumnComboBox
            Left = 346
            Top = 27
            Width = 130
            Height = 20
            Color = clWindow
            Version = '1.3.1.1'
            Visible = True
            Ctl3D = True
            Columns = <
              item
                Color = clWindow
                ColumnType = ctText
                Width = 125
                Alignment = taLeftJustify
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
              end
              item
                Color = clWindow
                ColumnType = ctText
                Width = 0
                Alignment = taLeftJustify
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
              end>
            ComboItems = <>
            EditColumn = -1
            EditHeight = 14
            DropWidth = 125
            DropHeight = 200
            Enabled = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            GridLines = True
            ItemIndex = -1
            LookupColumn = 0
            ParentCtl3D = False
            ParentFont = False
            SortColumn = 0
            TabOrder = 2
          end
          object RzPanel3: TRzPanel
            Left = 264
            Top = 26
            Width = 80
            Height = 22
            Caption = #48512#49436#47749
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object RzPanel4: TRzPanel
            Left = 497
            Top = 26
            Width = 102
            Height = 22
            Caption = #44060#51064#48264#54840'/'#49457#47749
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
          end
          object edtID: TEdit
            Left = 601
            Top = 27
            Width = 121
            Height = 20
            ImeName = 'Microsoft IME 2003'
            MaxLength = 7
            TabOrder = 5
          end
        end
        object Panel5: TPanel
          Left = 0
          Top = 512
          Width = 941
          Height = 63
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          object GradRoundBtn2: TGradRoundBtn
            left = 763
            top = 2
            width = 85
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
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
            Caption = '   '#48120#47532#48372#44592
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn2Click
          end
          object GradRoundBtn3: TGradRoundBtn
            left = 850
            top = 2
            width = 85
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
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
            Caption = '   '#50641#49472#48320#54872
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
          object Label13: TLabel
            Left = 9
            Top = 36
            Width = 70
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            Caption = #48372#51316#51068#49688
            Color = 16769505
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object Label9: TLabel
            Left = 180
            Top = 36
            Width = 70
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            Caption = #45572#51652#51068#49688
            Color = 16769505
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object Label20: TLabel
            Left = 350
            Top = 36
            Width = 70
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            Caption = #50672#52264#51068#49688
            Color = 16769505
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object Label15: TLabel
            Left = 518
            Top = 36
            Width = 70
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            Caption = #49324#50857#51068#49688
            Color = 16769505
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object Label19: TLabel
            Left = 687
            Top = 36
            Width = 70
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            Caption = #51648#44553#51068#49688
            Color = 16769505
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object RzPanel5: TRzPanel
            Left = 2
            Top = 2
            Width = 127
            Height = 22
            Caption = #49884#44036#54633#44228
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object st_CMVAC_OCCR: TStaticText
            Left = 80
            Top = 36
            Width = 91
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clWhite
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object st_YMVAC_OCCR: TStaticText
            Left = 251
            Top = 35
            Width = 91
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clWhite
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object st_YRVAC_PYDY: TStaticText
            Left = 421
            Top = 36
            Width = 91
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clWhite
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 3
          end
          object st_YMVAC_USE: TStaticText
            Left = 589
            Top = 36
            Width = 91
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clWhite
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 4
          end
          object st_YMVAC_PYDY: TStaticText
            Left = 758
            Top = 36
            Width = 91
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clWhite
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 5
          end
        end
        object AdvColumnGrid1: TAdvColumnGrid
          Left = 0
          Top = 105
          Width = 941
          Height = 407
          Cursor = crDefault
          Align = alClient
          ColCount = 13
          DefaultRowHeight = 21
          FixedCols = 0
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 2
          OnKeyPress = AdvColumnGrid1KeyPress
          OnCanEditCell = AdvColumnGrid1CanEditCell
          OnCellsChanged = AdvColumnGrid1CellsChanged
          OnEditCellDone = AdvColumnGrid1EditCellDone
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #44060#51064#48264#54840
            #49457#47749
            #51452#48124#48264#54840
            #48372#51316#51068#49688
            #45572#51652#51068#49688
            #50672#52264#51068#49688
            #49324#50857#51068#49688
            #51648#44553#51068#49688
            #44553#50668#52509#50529
            #50672#50900#52264#49688#45817
            #49892#51648#44553#50529)
          Filter = <>
          FixedFont.Charset = ANSI_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -12
          FixedFont.Name = #44404#47548
          FixedFont.Style = []
          FloatFormat = '%.2f'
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
          Version = '3.1.0.5'
          Columns = <
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taLeftJustify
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              Header = #44060#51064#48264#54840
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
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
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 64
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taLeftJustify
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              Header = #49457#47749
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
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
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 64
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              Header = #51452#48124#48264#54840
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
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
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 118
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
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              FloatFormat = ' %.0n'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              Header = #48372#51316#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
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
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 64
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
              Font.Name = #44404#47548
              Font.Style = []
              Header = #45572#51652#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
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
              Width = 64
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
              Font.Name = #44404#47548
              Font.Style = []
              Header = #50672#52264#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 64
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
              Font.Name = #44404#47548
              Font.Style = []
              Header = #49324#50857#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 64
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
              Font.Name = #44404#47548
              Font.Style = []
              Header = #51648#44553#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 64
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
              Font.Name = #44404#47548
              Font.Style = []
              Header = #44553#50668#52509#50529
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 109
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
              Font.Name = #44404#47548
              Font.Style = []
              Header = #50672#50900#52264#49688#45817
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 71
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
              Font.Name = #44404#47548
              Font.Style = []
              Header = #49892#51648#44553#50529
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = True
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
              Alignment = taLeftJustify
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
              Font.Name = #44404#47548
              Font.Style = []
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taLeftJustify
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = #44404#47548
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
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
            64
            64
            118
            64
            64
            64
            64
            64
            109
            71
            120
            0
            0)
          object Memo1: TMemo
            Left = 296
            Top = 248
            Width = 529
            Height = 89
            ImeName = 'Microsoft IME 2003'
            Lines.Strings = (
              'Memo1')
            TabOrder = 4
            Visible = False
          end
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 603
    Width = 951
    Height = 19
    Panels = <>
  end
  object ImageList1: TImageList
    Left = 236
    Top = 112
    Bitmap = {
      494C010103000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF005050FF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000FF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000070000000700000007000000000000000FF005050FF005050FF005050
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FF000000FF000000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000007F7F000000000000000000000000000000000000000000000000002F10
      7000000070000F008F000F00A0004030DF000F0FFF002020FF003F3FFF005050
      FF008080FF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FF000000FF000000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007F7F007F7F
      00000000000000000000000000000000000000000000000000008F8FFF003F30
      8F001F106F002F10800020109F00000000000000FF003F3FFF005F5FFF006060
      F0007F7FF0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      000000FF000000FF000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000007F7F7F0000000000FFFFFF007F7F00000000
      00000000000000000000000000000000000000000000000000008080FF00B0B0
      FF00000000000000000000000000000000005050FF008080FF00000000000000
      00001F107F001F0F600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FF000000FF
      000000FF000000FF000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007F7F000000000000000000000000
      00000000000000000000000000000000000000000000B0B0FF005050FF006060
      FF00A0A0FF006F6FFF000000000000000000000000008080FF00000000000000
      00001F0080000F00600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007F7F7F0000FF000000FF
      0000000000000000000000FF000000FF000000FF000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFFFF00FFFFFF00FFFF00000000000000000000000000000000
      00000000000000000000000000000000000000000000AFAFFF003F3FFF003F3F
      FF002020FF006060FF0000000000000000000000000000000000000000005F40
      C00010009F004F3F9F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007F7F7F0000FF0000000000000000
      000000000000000000000000000000FF000000FF000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000000000007F7F00007F7F0000FFFFFF00000000007F7F7F00000000000000
      00000000000000000000000000000000000000000000000000003030FF002020
      FF001010FF006060FF00000000000000000000000000000000001000BF001000
      BF001F00B0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000FF000000FF000000FF0000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000000000007F7F00000000000000000000000000000000
      000000000000000000000000000000000000000000004040FF000000FF000000
      FF005050FF000000000000000000000000000000000000000000000000000000
      00002000C0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FF000000FF0000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF00007F7F00000000000000000000000000000000
      000000000000000000000000000000000000000000007070FF008080FF008F8F
      FF00000000000F0FFF00000000000000000000000000000000005F4FCF00705F
      D000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FF000000FF00000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFFFF00FFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004F4FFF000F0FFF006060FF0000000000000000005F4FB00010009F001000
      AF00705FD0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007F7F7F0000FF
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFFFF00FFFFFF00FFFF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009F9F
      FF004040FF005F5FFF006060FF007F7FF00000005F0010006F001F0080000F00
      5F00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007F7F
      7F0000FF00000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007070FF007070FF008080FF009090FF000F0050000F005F000F005F000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000FF000000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009F9FFF00A0A0FF00A0A0FF007F70CF000F005F00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFF0000FFFFFFFFFF3F0000
      F9FFFFF3F10F0000F0FFFFE7E0070000F0FFFF8FC1070000E07FE01FCF330000
      C07FEE3F83B30000843FC07F83E300001E3FA83FC3C70000FE1F82BF87F70000
      FF1F80BF8BCF0000FF8F81BFF1870000FFC780FFE00F0000FFE3D3FFF01F0000
      FFF8F0FFF83F0000FFFFFFFFFFFF000000000000000000000000000000000000
      000000000000}
  end
  object AdoQry: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 192
    Top = 168
  end
end
