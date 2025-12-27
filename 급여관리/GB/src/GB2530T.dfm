object GB2530S: TGB2530S
  Left = 266
  Top = 441
  BorderStyle = bsSingle
  Caption = 'GB2530S-'#44553#50668' '#51008#54665#44396#51340' '#51077#44552#47749#49464#49436' '#52636#47141
  ClientHeight = 285
  ClientWidth = 598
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
  object Panel1: TPanel
    Left = 0
    Top = 208
    Width = 598
    Height = 58
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    object Label4: TLabel
      Left = 36
      Top = 9
      Width = 103
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51008#54665' '#51204#49569' '#51068#51088
    end
    object Label3: TLabel
      Left = 36
      Top = 33
      Width = 103
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51077'  '#44552'  '#51068'  '#51088
      Visible = False
    end
    object dtp_Send_Dt: TDateTimePicker
      Left = 141
      Top = 5
      Width = 109
      Height = 21
      Date = 36208.903601851850000000
      Time = 36208.903601851850000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object dtp_RealPay_Dt: TDateTimePicker
      Left = 141
      Top = 29
      Width = 109
      Height = 21
      Date = 36208.903601851850000000
      Time = 36208.903601851850000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
      Visible = False
      OnChange = dtp_RealPay_DtChange
    end
    object bbt_Exit: TBitBtn
      Left = 480
      Top = 25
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
    object bbt_FileSave: TBitBtn
      Left = 264
      Top = 5
      Width = 153
      Height = 25
      Caption = #51008#54665#51077#44552#54028#51068#49373#49457
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_FileSaveClick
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 598
    Height = 89
    Align = alTop
    TabOrder = 1
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 176
      Height = 87
      Align = alLeft
      BevelOuter = bvNone
      BorderWidth = 5
      TabOrder = 0
      object rg_Print_Sel: TRzRadioGroup
        Left = 5
        Top = 14
        Width = 164
        Height = 68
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
          #51008#54665#44396#51340' '#51077#44552' '#47749#49464#49436
          #51008#54665#44396#51340' '#48520#51077' '#47749#49464#49436)
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 1
      end
      object RzPanel4: TRzPanel
        Left = 4
        Top = 0
        Width = 95
        Height = 22
        Caption = #52636#47141#45824#49345' '#54028#51068
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
    end
    object Panel5: TPanel
      Left = 177
      Top = 1
      Width = 420
      Height = 87
      Align = alClient
      BevelOuter = bvNone
      BorderWidth = 5
      TabOrder = 1
      object RzGroupBox1: TRzGroupBox
        Left = 5
        Top = 41
        Width = 410
        Height = 41
        Align = alBottom
        FlatColor = clNavy
        FlatColorAdjustment = 130
        TabOrder = 0
        object Label45: TLabel
          Left = 190
          Top = 18
          Width = 65
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #51648#44553#48337#50896
        end
        object Label42: TLabel
          Left = 18
          Top = 18
          Width = 63
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #51648#44553#53076#46300
        end
        object dblcbx_Pycd: TDBLookupComboBox
          Left = 84
          Top = 14
          Width = 91
          Height = 20
          Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'SMAGRP_CD'
          ListField = 'KOR_NM'
          ListSource = GBDMS.DS_Py_Kind
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = dblcbx_PycdClick
          OnKeyDown = dblcbx_PycdKeyDown
        end
        object dblcbx_Hospi_Cls: TDBLookupComboBox
          Left = 258
          Top = 14
          Width = 115
          Height = 20
          Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GBDMS.DataSource101
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = dblcbx_Hospi_ClsClick
          OnKeyDown = dblcbx_Hospi_ClsKeyDown
        end
      end
      object rg_Jobtype1: TRzRadioGroup
        Left = 5
        Top = 6
        Width = 410
        Height = 35
        Caption = #52636#47141#51649#51333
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
        TabOrder = 1
        OnClick = rg_JobtypeClick
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 89
    Width = 598
    Height = 119
    Align = alClient
    BorderWidth = 5
    Caption = 'Panel3'
    TabOrder = 2
    object Label2: TLabel
      Left = 22
      Top = 15
      Width = 83
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44553#50668#51648#44553#45380#50900
    end
    object mskYM: TMaskEdit
      Left = 108
      Top = 12
      Width = 61
      Height = 20
      Cursor = crIBeam
      EditMask = '!9999-!99;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 0
      Text = '199907'
      OnEnter = mskYMEnter
      OnKeyDown = mskYMKeyDown
    end
    object spbt_YM: TSpinButton
      Left = 169
      Top = 13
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
      Left = 190
      Top = 12
      Width = 283
      Height = 20
      Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
      Style = csDropDownList
      DropDownCount = 15
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnChange = cbxListChange
      OnEnter = cbxListEnter
      OnKeyDown = cbxListKeyDown
    end
    object gbx_3301B: TRzGroupBox
      Left = 5
      Top = 40
      Width = 469
      Height = 72
      Align = alCustom
      Caption = ' '#52636#47141#49692#49436' '#49440#53469' '
      FlatColor = clNavy
      FlatColorAdjustment = 130
      TabOrder = 4
      object Label1: TLabel
        Left = 296
        Top = 47
        Width = 108
        Height = 12
        Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
      end
      object Label11: TLabel
        Left = 126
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
      object Label12: TLabel
        Left = 204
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
        Left = 71
        Top = 20
        Width = 80
        Height = 17
        Hint = 'JOBTYPE_CD'
        Caption = #51649'    '#51333
        Checked = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        State = cbChecked
        TabOrder = 0
        OnClick = cbx_Jobtype_CdClick
      end
      object cbx_Nm: TCheckBox
        Left = 173
        Top = 20
        Width = 80
        Height = 17
        Hint = 'NM'
        Caption = #49457'    '#47749
        Checked = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        State = cbChecked
        TabOrder = 1
        OnClick = cbx_Jobtype_CdClick
      end
      object pn_Seq1: TPanel
        Left = 63
        Top = 43
        Width = 62
        Height = 21
        Hint = 'JOBTYPE_CD'
        BevelInner = bvLowered
        BevelOuter = bvNone
        Caption = #51649'    '#51333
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
        Left = 141
        Top = 43
        Width = 62
        Height = 21
        Hint = 'NM'
        BevelInner = bvLowered
        BevelOuter = bvNone
        Caption = #49457'    '#47749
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
        Left = 219
        Top = 43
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
      object cbx_New_Pystep: TCheckBox
        Left = 275
        Top = 20
        Width = 80
        Height = 17
        Hint = 'NEW_PYSTEP'
        Caption = #54840'    '#48393
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Visible = False
        OnClick = cbx_Jobtype_CdClick
      end
      object cbx_Ssn: TCheckBox
        Left = 275
        Top = 20
        Width = 80
        Height = 17
        Hint = 'SSN'
        Caption = #51452#48124#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnClick = cbx_Jobtype_CdClick
      end
    end
    object bbt_Cancel: TBitBtn
      Left = 481
      Top = 34
      Width = 90
      Height = 25
      Caption = #49440#53469#52712#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = bbt_Cancel1Click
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
      Left = 481
      Top = 60
      Width = 90
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = bbt_2530R1Click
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
    object bbt_2530R: TBitBtn
      Left = 481
      Top = 85
      Width = 90
      Height = 25
      Caption = #51064#49604'(&P)'
      TabOrder = 7
      OnClick = bbt_2530R1Click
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
    object Memo1: TMemo
      Left = 56
      Top = 40
      Width = 321
      Height = 73
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 3
      Visible = False
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 266
    Width = 598
    Height = 19
    Panels = <>
  end
  object Svdlg_File: TSaveDialog
    Filter = 'Text_File(*.txt)|*.txt|*.TXT'
    InitialDir = 'C:\'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 16
    Top = 228
  end
  object CDSet_List: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 139
    Top = 143
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT C.KOR_NM, B.PY_BOOK_1, A.NM, NETINCOM , A.SSN FROM GBMOSA' +
        'LT A, (SELECT SMAGRP_CD,KOR_NM FROM GBCCODET WHERE LARGRP_CD = '#39 +
        'C'#39') C'
      ', GBSALBCT B '
      'WHERE 1 = 1'
      'AND A.ID = B.ID  '
      'AND LTRIM(RTRIM(B.PY_BNK_CD1)) = LTRIM(RTRIM(C.SMAGRP_CD))'
      'AND A.PY_DT       = '#39'20050525'#39'        '
      'AND A.JOBTYPE1_CD = '#39'3'#39'        ')
    Left = 67
    Top = 143
    object CDSet1KOR_NM: TStringField
      DisplayLabel = #51008#54665#47749
      FieldName = 'KOR_NM'
      Size = 40
    end
    object CDSet1PY_BOOK_1: TStringField
      DisplayLabel = #44228#51340#48264#54840
      FieldName = 'PY_BOOK_1'
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1NETINCOM: TBCDField
      DisplayLabel = #49892#51077#44552#50529
      FieldName = 'NETINCOM'
      Precision = 16
      Size = 2
    end
    object CDSet1SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      Size = 13
    end
  end
end
