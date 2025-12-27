object GB6220S: TGB6220S
  Left = 472
  Top = 374
  BorderStyle = bsSingle
  Caption = 'GB6220S-'#53748#51649#51088' '#44033#51333#47749#49464#49436' '#52636#47141
  ClientHeight = 426
  ClientWidth = 497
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object gb_Adjmt: TGroupBox
    Left = 0
    Top = 121
    Width = 249
    Height = 41
    TabOrder = 3
    object Label1: TLabel
      Left = 17
      Top = 15
      Width = 48
      Height = 12
      Caption = #51089#50629#51068#51088
    end
    object dtp_DT: TDateTimePicker
      Left = 84
      Top = 11
      Width = 97
      Height = 20
      Date = 36416.659805787050000000
      Time = 36416.659805787050000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 404
    Width = 497
    Height = 3
    Align = alBottom
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object pn_Personal: TPanel
    Left = 0
    Top = 160
    Width = 497
    Height = 145
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    object lb_Jobtype: TLabel
      Left = 244
      Top = 85
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51649'    '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lb_PosrkCd: TLabel
      Left = 244
      Top = 106
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51649'    '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lb_NewPystep: TLabel
      Left = 61
      Top = 82
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #54840'    '#48393
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object lb_CostUntNm: TLabel
      Left = 244
      Top = 127
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #48512'    '#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lb_Id: TLabel
      Left = 146
      Top = 32
      Width = 64
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label81: TLabel
      Left = 61
      Top = 64
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #49457'    '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lb_Ssn: TLabel
      Left = 244
      Top = 64
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51452#48124#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 61
      Top = 85
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51077' '#49324' '#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 61
      Top = 106
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #53748' '#51649' '#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object ed_Id: TEdit
      Left = 213
      Top = 29
      Width = 63
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      ParentFont = False
      TabOrder = 0
      OnChange = ed_IdChange
      OnKeyDown = ed_IdKeyDown
    end
    object bbt_Id: TBitBtn
      Left = 278
      Top = 27
      Width = 74
      Height = 25
      Caption = #44060#51064#54869#51064
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_IdClick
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
    end
    object StatusBar1: TStatusBar
      Left = 0
      Top = 0
      Width = 497
      Height = 19
      Align = alTop
      Color = clWhite
      Panels = <>
      SimplePanel = True
      SimpleText = #44060#51064#48324#47196' '#52636#47141#54616#49892#46416' '#44060#51064#48264#54840#47484' '#51077#47141#54616#49901#49884#50836
    end
    object DBEdit1: TDBEdit
      Left = 122
      Top = 61
      Width = 85
      Height = 20
      Color = clBtnFace
      DataField = 'NM'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 3
    end
    object DBEdit2: TDBEdit
      Left = 122
      Top = 82
      Width = 85
      Height = 20
      Color = clBtnFace
      DataField = 'PYSTEP'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 4
      Visible = False
    end
    object DBEdit3: TDBEdit
      Left = 122
      Top = 82
      Width = 85
      Height = 20
      Color = clBtnFace
      DataField = 'IN_HOSPI_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
    end
    object DBEdit4: TDBEdit
      Left = 122
      Top = 103
      Width = 85
      Height = 20
      Color = clBtnFace
      DataField = 'RET_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 6
    end
    object DBEdit5: TDBEdit
      Left = 305
      Top = 61
      Width = 150
      Height = 20
      Color = clBtnFace
      DataField = 'SSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
    end
    object DBEdit6: TDBEdit
      Left = 305
      Top = 82
      Width = 150
      Height = 20
      Color = clBtnFace
      DataField = 'Lu_JikJong'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 8
    end
    object DBEdit7: TDBEdit
      Left = 305
      Top = 103
      Width = 150
      Height = 20
      Color = clBtnFace
      DataField = 'Lu_JikGub'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 9
    end
    object DBEdit8: TDBEdit
      Left = 305
      Top = 124
      Width = 150
      Height = 20
      Color = clBtnFace
      DataField = 'Lu_CostUntNm'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
    end
  end
  object gb_Select: TGroupBox
    Left = 0
    Top = 305
    Width = 497
    Height = 99
    Align = alBottom
    Caption = #52636#47141#49692' '#49440#53469
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object lb_PrintSort: TLabel
      Left = 247
      Top = 47
      Width = 108
      Height = 12
      Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
    end
    object lb_Temp1: TLabel
      Left = 81
      Top = 45
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lb_Temp2: TLabel
      Left = 159
      Top = 45
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object cbx_Jobtype_Cd: TCheckBox
      Left = 18
      Top = 19
      Width = 62
      Height = 17
      Hint = 'JOBTYPE_CD'
      Caption = #51649'  '#51333
      TabOrder = 0
      OnClick = cbx_Jobtype_CdClick
    end
    object cbx_Id: TCheckBox
      Left = 223
      Top = 19
      Width = 80
      Height = 17
      Hint = 'ID'
      Caption = #44060#51064#48264#54840
      TabOrder = 1
      OnClick = cbx_Jobtype_CdClick
    end
    object pn_Seq1: TPanel
      Left = 18
      Top = 42
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object pn_Seq2: TPanel
      Left = 96
      Top = 42
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object pn_Seq3: TPanel
      Left = 174
      Top = 42
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object cbx_Nm: TCheckBox
      Left = 79
      Top = 19
      Width = 62
      Height = 17
      Hint = 'NM'
      Caption = #49457'  '#47749
      TabOrder = 5
      OnClick = cbx_Jobtype_CdClick
    end
    object cbx_Ret_Dt: TCheckBox
      Left = 141
      Top = 19
      Width = 80
      Height = 17
      Hint = 'RET_DT'
      Caption = #53748#51649#51068#51088
      TabOrder = 6
      OnClick = cbx_Jobtype_CdClick
    end
    object cbx_Ssn: TCheckBox
      Left = 300
      Top = 19
      Width = 80
      Height = 17
      Hint = 'SSN'
      Caption = #51452#48124#48264#54840
      TabOrder = 7
      OnClick = cbx_Jobtype_CdClick
    end
    object bbt_Cancel: TBitBtn
      Left = 397
      Top = 18
      Width = 90
      Height = 25
      Caption = #49440#53469#52712#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = bbt_CancelClick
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
    object bbt_Preview: TBitBtn
      Left = 397
      Top = 44
      Width = 90
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnClick = bbt_PrintClick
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
      Spacing = 2
    end
    object bbt_Print: TBitBtn
      Left = 397
      Top = 69
      Width = 90
      Height = 25
      Caption = #51064#49604'(&P)'
      TabOrder = 10
      OnClick = bbt_PrintClick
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
  end
  object gb_Receipt: TGroupBox
    Left = 0
    Top = 121
    Width = 249
    Height = 41
    TabOrder = 4
    Visible = False
    object Label4: TLabel
      Left = 21
      Top = 15
      Width = 96
      Height = 12
      Caption = #50896#52380#51669#49688#48372#44256#51068#51088
    end
    object dtp_ReceiptDT: TDateTimePicker
      Left = 144
      Top = 11
      Width = 97
      Height = 20
      Date = 36416.659805787050000000
      Time = 36416.659805787050000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
  end
  object gb_Rate: TGroupBox
    Left = 248
    Top = 121
    Width = 249
    Height = 41
    TabOrder = 5
    Visible = False
    object Label5: TLabel
      Left = 18
      Top = 16
      Width = 56
      Height = 13
      Caption = #51201#47549#48708#50984
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 168
      Top = 16
      Width = 14
      Height = 13
      Caption = #65285
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object ed_Rate: TEdit
      Left = 84
      Top = 12
      Width = 79
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 0
    end
  end
  object StatusBar2: TStatusBar
    Left = 0
    Top = 407
    Width = 497
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = -56
    Top = 192
    Width = 393
    Height = 121
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 7
    Visible = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 497
    Height = 125
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 8
    object rg_Print_Sel: TRzRadioGroup
      Left = 6
      Top = 34
      Width = 484
      Height = 80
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
        #44060#51064#48324' '#53748#51649#44552' '#49328#52636#45236#50669#49436'                         '
        #44060#51064#48324' '#53748#51649#44552' '#45236#50669#49436'('#48156#49569')'
        #53748#51649#49548#46301#50896#52380#51669#49688' '#50689#49688#51613
        #53748#51649#44552' '#51648#44553#47749#49464#49436
        #53748#51649#48372#54744' '#53748#51649#48372#54744#44552' '#52397#44396#49436
        #51648#44553#51312#49436)
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      OnClick = rg_Print_Sel1Click
    end
    object RzPanel4: TRzPanel
      Left = 4
      Top = 21
      Width = 90
      Height = 22
      Caption = #52636#47141#47932' '#49440#53469
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object bbt_Exit: TBitBtn
      Left = 400
      Top = 5
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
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
  end
  object DS1: TDataSource
    DataSet = CDSet_ID
    Left = 332
    Top = 94
  end
  object CDSet_ID: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 296
    Top = 93
    object CDSet_IDLu_JikJong: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_IDLu_JikGub: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet_IDLu_CostUntNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet_IDID: TStringField
      FieldName = 'ID'
    end
    object CDSet_IDRET_DT: TStringField
      FieldName = 'RET_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet_IDADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
    end
    object CDSet_IDMID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
    end
    object CDSet_IDJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_IDNM: TStringField
      FieldName = 'NM'
    end
    object CDSet_IDSSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet_IDJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_IDPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_IDCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet_IDCU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
    end
    object CDSet_IDPYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSet_IDIN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      EditMask = '9999-99-99;0;_'
    end
  end
end
