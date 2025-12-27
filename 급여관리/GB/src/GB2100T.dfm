object GB2100S: TGB2100S
  Left = 237
  Top = 203
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GB2100S-'#51649#51333#48324' '#44553#50668#49345#50668' '#44228#49328' '#52376#47532
  ClientHeight = 603
  ClientWidth = 990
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
  object pn_1: TPanel
    Left = 0
    Top = 0
    Width = 990
    Height = 88
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvNone
    TabOrder = 0
    object lb_Pydt: TLabel
      Left = 12
      Top = 13
      Width = 75
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #44553#50668#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_Pycd: TLabel
      Left = 215
      Top = 13
      Width = 75
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#44553#53076#46300
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label11: TLabel
      Left = 469
      Top = 6
      Width = 70
      Height = 13
      Caption = #49345#50668#50900#44036#44201
    end
    object dtp_Pay_Dt: TDateTimePicker
      Left = 86
      Top = 13
      Width = 108
      Height = 21
      Date = 36076.659805787040000000
      Time = 36076.659805787040000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 8
      Visible = False
      OnExit = dtp_Pay_DtExit
    end
    object dblcbx_Pycd: TDBLookupComboBox
      Left = 290
      Top = 12
      Width = 108
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'SMAGRP_CD'
      ListField = 'KOR_NM'
      ListSource = GBDMS.DS_Py_Kind
      ParentFont = False
      TabOrder = 1
    end
    object rg_JobType: TRadioGroup
      Left = 10
      Top = 40
      Width = 389
      Height = 38
      Caption = #44553#50668' '#52376#47532' '#45824#49345
      Color = clBtnFace
      Columns = 4
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
      ParentColor = False
      ParentFont = False
      TabOrder = 2
      OnClick = rg_JobTypeClick
    end
    object ed_Pay_Dt: TEdit
      Left = 86
      Top = 13
      Width = 90
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
      OnEnter = ed_Pay_DtEnter
    end
    object bbt_Delete: TBitBtn
      Left = 603
      Top = 25
      Width = 76
      Height = 60
      Hint = #44060#51064#48324' '#49325#51228#49884#45716' '#44060#51064#48324' '#52376#47532#50640#49436' '#44060#51064#48264#54840#47484' '#51077#47141#54616#49901#49884#50836
      Caption = #44553#50668#49325#51228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbt_DeleteClick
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
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_GBA_P_01: TBitBtn
      Left = 425
      Top = 25
      Width = 76
      Height = 60
      Caption = #44553#50668#44228#49328
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_GBA_P_01Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_GBX_P_01: TBitBtn
      Left = 514
      Top = 33
      Width = 76
      Height = 52
      Caption = #49464#44552#44228#49328
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_GBX_P_01Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_2310: TBitBtn
      Left = 692
      Top = 25
      Width = 76
      Height = 60
      Caption = #44552#50529#48320#44221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = bbt_2310Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        55555FFFFFFF5F55FFF5777777757559995777777775755777F7555555555550
        305555555555FF57F7F555555550055BB0555555555775F777F55555550FB000
        005555555575577777F5555550FB0BF0F05555555755755757F555550FBFBF0F
        B05555557F55557557F555550BFBF0FB005555557F55575577F555500FBFBFB0
        B05555577F555557F7F5550E0BFBFB00B055557575F55577F7F550EEE0BFB0B0
        B05557FF575F5757F7F5000EEE0BFBF0B055777FF575FFF7F7F50000EEE00000
        B0557777FF577777F7F500000E055550805577777F7555575755500000555555
        05555777775555557F5555000555555505555577755555557555}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_End_Cls: TBitBtn
      Left = 781
      Top = 25
      Width = 76
      Height = 60
      Caption = #44553#50668#47560#44048
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = bbt_End_ClsClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
        333333333F777773FF333333008888800333333377333F3773F3333077870787
        7033333733337F33373F3308888707888803337F33337F33337F330777880887
        7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
        7703337F33377733337F33088888888888033373FFFFFFFFFF73333000000000
        00333337777777777733333308033308033333337F7F337F7F33333308033308
        033333337F7F337F7F33333308033308033333337F73FF737F33333377800087
        7333333373F77733733333333088888033333333373FFFF73333333333000003
        3333333333777773333333333333333333333333333333333333}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_Exit: TBitBtn
      Left = 878
      Top = 26
      Width = 89
      Height = 58
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = bbt_ExitClick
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
      Layout = blGlyphTop
    end
    object cbx_Jan: TCheckBox
      Left = 836
      Top = 5
      Width = 76
      Height = 17
      Hint = #51452#51032'! '#49464#44552#52376#47532' '#49692#49436#47484' '#51648#53412#49901#49884#50836'.'
      Caption = #51092#50529#44228#49328
      TabOrder = 10
      Visible = False
    end
    object Edit1: TEdit
      Left = 542
      Top = 8
      Width = 44
      Height = 21
      BiDiMode = bdRightToLeft
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentBiDiMode = False
      TabOrder = 11
      Text = '0'
    end
    object CheckBox1: TCheckBox
      Left = 602
      Top = 6
      Width = 183
      Height = 17
      Caption = #45432#51312#54924#48708#44277#51228#50668#48512
      Checked = True
      State = cbChecked
      TabOrder = 12
    end
  end
  object pn_2: TPanel
    Left = 326
    Top = 88
    Width = 664
    Height = 496
    Align = alRight
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 1
    object pn_JobCls: TPanel
      Left = 1
      Top = 1
      Width = 662
      Height = 229
      Align = alTop
      TabOrder = 1
      object pn_Professor: TPanel
        Left = 4
        Top = 5
        Width = 646
        Height = 215
        TabOrder = 0
        object gbx_Ipwon: TGroupBox
          Left = 61
          Top = 114
          Width = 524
          Height = 81
          Caption = #51077#50896#53945#51652#47308
          Color = clBtnFace
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          object Label10: TLabel
            Left = 28
            Top = 25
            Width = 70
            Height = 13
            Caption = #49892#49688#45225#44552#50529
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 28
            Top = 57
            Width = 70
            Height = 13
            Caption = #51312#51221#48156#49373#50529
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 298
            Top = 41
            Width = 42
            Height = 13
            Caption = #51648#44553#50984
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label12: TLabel
            Left = 24
            Top = 41
            Width = 266
            Height = 13
            Caption = '------------------------------ '#215'100 ='
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object pn_Jiyul: TPanel
            Left = 344
            Top = 37
            Width = 106
            Height = 21
            BevelOuter = bvLowered
            Color = clSilver
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object ed_Silsu: TNumEdit
            Left = 100
            Top = 21
            Width = 121
            Height = 21
            BiDiMode = bdRightToLeft
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ParentBiDiMode = False
            TabOrder = 1
            Text = '               0'
            OnChange = ed_SilsuChange
            OnExit = ed_SilsuExit
            ErrorMessage = '[No Text]'
          end
          object ed_Jojung: TNumEdit
            Left = 100
            Top = 51
            Width = 121
            Height = 21
            AutoSelect = False
            BiDiMode = bdRightToLeft
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ParentBiDiMode = False
            TabOrder = 2
            Text = '               0'
            OnChange = ed_JojungChange
            OnExit = ed_JojungExit
            ErrorMessage = '[No Text]'
          end
        end
        object rg_Acc_Bonus: TRadioGroup
          Left = 61
          Top = 24
          Width = 524
          Height = 76
          Caption = #49345#50668#52376#47532
          Columns = 2
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Items.Strings = (
            '3. '#47749#51208#55092#44032#48708' ('#49444#45216')'
            '4. '#47749#51208#55092#44032#48708' ('#52628#49437')'
            '7. '#49345#50668#52376#47532' SKIP'
            '9. '#44553#50668#52376#47532' SKIP')
          ParentFont = False
          TabOrder = 1
          OnClick = rg_Acc_BonusClick
        end
        object bbt_Cancel4: TBitBtn
          Left = 550
          Top = 44
          Width = 29
          Height = 25
          Hint = #44592#53440#52376#47532'1 '#49440#53469#51012' '#52712#49548#54633#45768#45796'.'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = bbt_Cancel4Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF33339993707399933333773337F3777FF3399933000339
            9933377333777F3377F3399333707333993337733337333337FF993333333333
            399377F33333F333377F993333303333399377F33337FF333373993333707333
            333377F333777F333333993333101333333377F333777F3FFFFF993333000399
            999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
            99933773FF777F3F777F339993707399999333773F373F77777F333999999999
            3393333777333777337333333999993333333333377777333333}
          Layout = blGlyphTop
          NumGlyphs = 2
        end
      end
      object pn_Bonus: TPanel
        Left = 1
        Top = 3
        Width = 653
        Height = 220
        BevelInner = bvLowered
        TabOrder = 1
        object rg_Act_Bonus: TRadioGroup
          Left = 6
          Top = 1
          Width = 608
          Height = 94
          Caption = #49345#50668#52376#47532
          Color = clBtnFace
          Columns = 3
          ItemIndex = 0
          Items.Strings = (
            '1. '#51068#48152#49345#50668
            '2. '#53945#48324#49345#50668
            '3. '#44032#44228#51648#50896#48708
            '4. '#50672#50900#52264'('#49324#50857#48520#44032')'
            '5. '#48708#51221#44508#49345#50668
            '6. '#51221#44540#49688#45817
            '7. '#44553#50668#52376#47532'(SKIP)'
            '8. '#51204#44277#51032'(2'#50900#44553#50668')'
            '9. '#49345#50668#52376#47532'(SKIP)')
          ParentColor = False
          TabOrder = 1
          OnClick = rg_Act_BonusClick
        end
        object pn_Spc_Rate: TPanel
          Left = 244
          Top = 41
          Width = 146
          Height = 25
          Alignment = taLeftJustify
          BevelOuter = bvNone
          Caption = #48708#51221#44508#49345#50668#50984'      %'
          Color = clYellow
          TabOrder = 0
          Visible = False
          object ed_Spc_Rate: TEdit
            Left = 87
            Top = 2
            Width = 100
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 10
            ParentFont = False
            TabOrder = 0
            Text = '0'
            OnKeyPress = ed_Spc_RateKeyPress
          end
        end
        object rg_Kita1: TRadioGroup
          Left = 6
          Top = 95
          Width = 608
          Height = 56
          Caption = #44592#53440#52376#47532'1'
          Color = clBtnFace
          Columns = 3
          Items.Strings = (
            '1. '#44592#48512#44552' 1%'#44277#51228
            '2. '#49345#50668#47564' '#51648#44553
            '3. '#54952#46020#55092#44032#48708'('#49444#45216')'
            '4. '#54952#46020#55092#44032#48708'('#52628#49437')'
            '5. '#54952#46020#55092#44032#48708#47564' '#51648#44553'('#49444#45216')'
            '6. '#54952#46020#55092#44032#48708#47564' '#51648#44553'('#52628#49437')')
          ParentColor = False
          TabOrder = 2
        end
        object rg_Kita2: TRadioGroup
          Left = 6
          Top = 152
          Width = 609
          Height = 55
          Caption = #44592#53440#52376#47532'2'
          Color = clBtnFace
          Columns = 2
          ItemIndex = 2
          Items.Strings = (
            '1. '#51068#44292#51648#44553
            '2. '#44592#53440#44277#51228
            '3. '#44592#53440#52376#47532'SKIP'
            '4. '#50672#47568#51221#49328#44208#51221#49464#50529#54252#54632'('#44049#44540#49464')')
          ParentColor = False
          TabOrder = 3
        end
        object bbt_Cancel1: TBitBtn
          Left = 615
          Top = 8
          Width = 29
          Height = 25
          Hint = #49345#50668#52376#47532' '#49440#53469#51012' '#52712#49548#54633#45768#45796'.'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          OnClick = bbt_Cancel1Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF33339993707399933333773337F3777FF3399933000339
            9933377333777F3377F3399333707333993337733337333337FF993333333333
            399377F33333F333377F993333303333399377F33337FF333373993333707333
            333377F333777F333333993333101333333377F333777F3FFFFF993333000399
            999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
            99933773FF777F3F777F339993707399999333773F373F77777F333999999999
            3393333777333777337333333999993333333333377777333333}
          Layout = blGlyphTop
          NumGlyphs = 2
        end
        object bbt_Cancel2: TBitBtn
          Left = 615
          Top = 101
          Width = 29
          Height = 25
          Hint = #44592#53440#52376#47532'1 '#49440#53469#51012' '#52712#49548#54633#45768#45796'.'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 5
          OnClick = bbt_Cancel2Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF33339993707399933333773337F3777FF3399933000339
            9933377333777F3377F3399333707333993337733337333337FF993333333333
            399377F33333F333377F993333303333399377F33337FF333373993333707333
            333377F333777F333333993333101333333377F333777F3FFFFF993333000399
            999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
            99933773FF777F3F777F339993707399999333773F373F77777F333999999999
            3393333777333777337333333999993333333333377777333333}
          Layout = blGlyphTop
          NumGlyphs = 2
        end
        object bbt_Cancel3: TBitBtn
          Left = 616
          Top = 159
          Width = 29
          Height = 25
          Hint = #44592#53440#52376#47532'2 '#49440#53469#51012' '#52712#49548#54633#45768#45796'.'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 6
          OnClick = bbt_Cancel3Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF33339993707399933333773337F3777FF3399933000339
            9933377333777F3377F3399333707333993337733337333337FF993333333333
            399377F33333F333377F993333303333399377F33337FF333373993333707333
            333377F333777F333333993333101333333377F333777F3FFFFF993333000399
            999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
            99933773FF777F3F777F339993707399999333773F373F77777F333999999999
            3393333777333777337333333999993333333333377777333333}
          Layout = blGlyphTop
          NumGlyphs = 2
        end
      end
    end
    object PageControl1: TPageControl
      Left = 1
      Top = 230
      Width = 662
      Height = 265
      Cursor = crHandPoint
      ActivePage = TabSheet1
      Align = alClient
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = #44060#51064#48324' '#44553#50668' '#52376#47532
        object DBGrid1: TDBGrid
          Left = 0
          Top = 41
          Width = 654
          Height = 196
          Align = alClient
          Color = clSilver
          DataSource = DS2
          FixedColor = clTeal
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ParentShowHint = False
          ReadOnly = True
          ShowHint = False
          TabOrder = 1
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clAqua
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'ID'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NM'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_JikJong'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_JikGub'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NEW_PYSTEP'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IN_HOSPI_DT'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_CostUntCd'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_Lg_Jobtype'
              Visible = True
            end>
        end
        object pn_PersonAct: TPanel
          Left = 0
          Top = 0
          Width = 654
          Height = 41
          Align = alTop
          BevelOuter = bvLowered
          TabOrder = 0
          object bbt_Id_Insert: TBitBtn
            Left = 159
            Top = 6
            Width = 82
            Height = 30
            Hint = #44060#51064#48324' '#52376#47532#50640' '#44060#51064#51012' '#52628#44032#54633#45768#45796'.'
            Caption = #44060#51064#52628#44032
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = bbt_Id_InsertClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333033333
              33333333373F33333333333330B03333333333337F7F33333333333330F03333
              333333337F7FF3333333333330B00333333333337F773FF33333333330F0F003
              333333337F7F773F3333333330B0B0B0333333337F7F7F7F3333333300F0F0F0
              333333377F73737F33333330B0BFBFB03333337F7F33337F33333330F0FBFBF0
              3333337F7333337F33333330BFBFBFB033333373F3333373333333330BFBFB03
              33333337FFFFF7FF3333333300000000333333377777777F333333330EEEEEE0
              33333337FFFFFF7FF3333333000000000333333777777777F33333330000000B
              03333337777777F7F33333330000000003333337777777773333}
            NumGlyphs = 2
          end
          object bbt_Id_Delete: TBitBtn
            Left = 252
            Top = 6
            Width = 82
            Height = 30
            Hint = #44060#51064#48324' '#52376#47532#50640#49436' '#44060#51064#51012' '#49325#51228#54633#45768#45796'.'
            Caption = #44060#51064#49325#51228
            Enabled = False
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = bbt_Id_DeleteClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
              333333777777777F33333330B00000003333337F7777777F3333333000000000
              333333777777777F333333330EEEEEE033333337FFFFFF7F3333333300000000
              333333377777777F3333333330BFBFB03333333373333373F33333330BFBFBFB
              03333337F33333F7F33333330FBFBF0F03333337F33337F7F33333330BFBFB0B
              03333337F3F3F7F7333333330F0F0F0033333337F7F7F773333333330B0B0B03
              3333333737F7F7F333333333300F0F03333333337737F7F33333333333300B03
              333333333377F7F33333333333330F03333333333337F7F33333333333330B03
              3333333333373733333333333333303333333333333373333333}
            NumGlyphs = 2
          end
          object ed_Id: TEdit
            Left = 94
            Top = 10
            Width = 49
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 2
            OnExit = ed_IdExit
            OnKeyDown = ed_IdKeyDown
          end
          object Panel4: TPanel
            Left = 24
            Top = 10
            Width = 67
            Height = 23
            BevelInner = bvRaised
            Caption = #44060#51064#48264#54840
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
          object bbt_Clear: TBitBtn
            Left = 346
            Top = 6
            Width = 100
            Height = 30
            Hint = #44060#51064#48324' '#44228#49328' '#52376#47532#50640#49436' '#51204#52404' '#49325#51228#54633#45768#45796'.'
            Caption = #51204#52404'Clear'
            Enabled = False
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 4
            OnClick = bbt_ClearClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
              333333777777777F33333330B00000003333337F7777777F3333333000000000
              333333777777777F333333330EEEEEE033333337FFFFFF7F3333333300000000
              333333377777777F3333333330BFBFB03333333373333373F33333330BFBFBFB
              03333337F33333F7F33333330FBFBF0F03333337F33337F7F33333330BFBFB0B
              03333337F3F3F7F7333333330F0F0F0033333337F7F7F773333333330B0B0B03
              3333333737F7F7F333333333300F0F03333333337737F7F33333333333300B03
              333333333377F7F33333333333330F03333333333337F7F33333333333330B03
              3333333333373733333333333333303333333333333373333333}
            NumGlyphs = 2
          end
          object Panel1: TPanel
            Left = 448
            Top = 6
            Width = 145
            Height = 29
            BevelInner = bvRaised
            Caption = '3'#50900#49345#50668'('#51204#44277#51032')'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnClick = Panel1Click
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = #49892#49688#47161#50529' MINUS '#54869#51064
        ImageIndex = 1
        object pn_MinusView: TPanel
          Left = 0
          Top = 0
          Width = 654
          Height = 40
          Align = alTop
          TabOrder = 0
          object bbt_Result_Minus: TBitBtn
            Left = 15
            Top = 7
            Width = 151
            Height = 25
            Cursor = crHandPoint
            Hint = #54644#45817' '#44553#50668#51648#44553#51068#51088#51032' '#44553#50668#51648#44553#51088' '#51473#50640#49436' '#49892#49688#47161#50529#51060' '#47560#51060#45320#49828#51064' '#51649#50896#51012' '#54869#51064#54633#45768#45796'.'
            Caption = 'MINUS '#44552#50529#51088' '#54869#51064
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = bbt_Result_MinusClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000130B0000130B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
              300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
              330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
              333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
              339977FF777777773377000BFB03333333337773FF733333333F333000333333
              3300333777333333337733333333333333003333333333333377333333333333
              333333333333333333FF33333333333330003333333333333777333333333333
              3000333333333333377733333333333333333333333333333333}
            NumGlyphs = 2
          end
        end
        object DBGridEH2: TDBGridEH
          Left = 0
          Top = 40
          Width = 654
          Height = 197
          Align = alClient
          Color = clSilver
          DataSource = DS_Minus
          FixedColor = clTeal
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clAqua
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          FooterRowCount = 0
          FrozenCols = 2
          TitleHeight = 0
          TitleLines = 0
          RowsHeight = 0
          RowLines = 0
          DrawMemoText = False
          Columns = <
            item
              FieldName = 'ID'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'NM'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'Lu_JikJong'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'Lu_JikGub'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'NEW_PYSTEP'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'Lu_CostUntCd'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'PY_T_SUM'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'D_MONY_SUM'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'CREDIT_FS'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'NETINCOM'
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end>
        end
      end
    end
  end
  object pn_3: TPanel
    Left = 0
    Top = 88
    Width = 324
    Height = 496
    Align = alLeft
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 2
    object PageControl2: TPageControl
      Left = 1
      Top = 1
      Width = 322
      Height = 494
      ActivePage = TabSheet3
      Align = alClient
      TabOrder = 0
      object TabSheet3: TTabSheet
        Caption = #50900#48324' '#44553#50668' '#51064#50896' '#54869#51064
        object Label1: TLabel
          Left = 147
          Top = 10
          Width = 17
          Height = 15
          Caption = #52509
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 246
          Top = 10
          Width = 17
          Height = 15
          Caption = #47749
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 147
          Top = 33
          Width = 17
          Height = 15
          Caption = #45224
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 231
          Top = 33
          Width = 17
          Height = 15
          Caption = #45376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBGEH_Mon: TDBGridEH
          Left = 0
          Top = 54
          Width = 314
          Height = 412
          Align = alBottom
          Color = clSilver
          DataSource = DS_Result
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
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
              Alignment = taCenter
              FieldName = 'JOBNAME'
              Title.Alignment = taCenter
              Title.Caption = #51649#51333#47749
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
              FieldName = 'END_CLS'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 50
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'ACOUNT'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'MAN'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 46
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'WOMAN'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 46
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end>
        end
        object bbt_Result: TBitBtn
          Left = 6
          Top = 5
          Width = 137
          Height = 44
          Cursor = crHandPoint
          Hint = #54644#45817' '#44553#50668#51648#44553#51068#51088#51032' '#44553#50668#51648#44553#45236#50669#51012' '#54869#51064#54633#45768#45796'.'
          Caption = #44553#50668' '#44208#44284' '#54869#51064
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = bbt_ResultClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
            300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
            330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
            333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
            339977FF777777773377000BFB03333333337773FF733333333F333000333333
            3300333777333333337733333333333333003333333333333377333333333333
            333333333333333333FF33333333333330003333333333333777333333333333
            3000333333333333377733333333333333333333333333333333}
          NumGlyphs = 2
        end
        object st_Result: TStaticText
          Left = 168
          Top = 6
          Width = 71
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object st_Result_W: TStaticText
          Left = 251
          Top = 32
          Width = 52
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object st_Result_M: TStaticText
          Left = 167
          Top = 32
          Width = 52
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
      end
      object TabSheet4: TTabSheet
        Caption = #45380#48324' '#44553#50668' '#51064#50896' '#54869#51064
        ImageIndex = 1
        object Label7: TLabel
          Left = 133
          Top = 44
          Width = 17
          Height = 15
          Caption = #52509
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label8: TLabel
          Left = 255
          Top = 44
          Width = 17
          Height = 15
          Caption = #47749
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label9: TLabel
          Left = 8
          Top = 11
          Width = 102
          Height = 15
          Caption = #44553#50668#51648#44553#45380#46020
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 133
          Top = 69
          Width = 17
          Height = 15
          Caption = #45224
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 222
          Top = 69
          Width = 17
          Height = 15
          Caption = #45376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBGEH_Year: TDBGridEH
          Left = 0
          Top = 91
          Width = 314
          Height = 375
          Align = alBottom
          Color = clSilver
          DataSource = DS_Y_Result
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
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
              FieldName = 'PY_DT'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 80
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'JOBNAME'
              Title.Alignment = taCenter
              Title.Caption = #51649#51333
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 62
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'END_CLS'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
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
              FieldName = 'ACOUNT'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 58
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'MAN'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 46
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'WOMAN'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 46
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end>
        end
        object bbt_Y_Result: TBitBtn
          Left = 6
          Top = 40
          Width = 121
          Height = 45
          Cursor = crHandPoint
          Hint = #54644#45817' '#44553#50668#51648#44553#45380#46020#51032' '#44553#50668#51648#44553#51064#50896#51012' '#54869#51064#54633#45768#45796'.'
          Caption = #45380#48324#44553#50668#44208#44284
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = bbt_Y_ResultClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
            300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
            330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
            333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
            339977FF777777773377000BFB03333333337773FF733333333F333000333333
            3300333777333333337733333333333333003333333333333377333333333333
            333333333333333333FF33333333333330003333333333333777333333333333
            3000333333333333377733333333333333333333333333333333}
          NumGlyphs = 2
        end
        object st_Y_Result: TStaticText
          Left = 152
          Top = 41
          Width = 98
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object sped_Year: TSpinEdit
          Left = 115
          Top = 8
          Width = 56
          Height = 22
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          MaxValue = 0
          MinValue = 0
          ParentFont = False
          TabOrder = 3
          Value = 1000
        end
        object st_Y_Result_W: TStaticText
          Left = 241
          Top = 68
          Width = 64
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
        object st_Y_Result_M: TStaticText
          Left = 152
          Top = 68
          Width = 64
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 5
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 584
    Width = 990
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 416
    Top = 416
    Width = 329
    Height = 121
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 4
    Visible = False
  end
  object ListBox1: TListBox
    Left = 13
    Top = 208
    Width = 260
    Height = 345
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    ItemHeight = 13
    TabOrder = 5
    Visible = False
  end
  object DS_Id: TDataSource
    DataSet = CDSet_id
    Left = 451
    Top = 421
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 449
    Top = 469
  end
  object DS_Result: TDataSource
    DataSet = CDSet_Result
    Left = 112
    Top = 234
  end
  object DBSL_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'ACOUNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'MAN'
      end
      item
        GroupOperation = goSum
        FieldName = 'WOMAN'
      end>
    DataSet = CDSet_Result
    SumListChanged = DBSL_ResultSumListChanged
    Left = 151
    Top = 251
  end
  object DS_Minus: TDataSource
    DataSet = CDSet_Minus
    Left = 747
    Top = 443
  end
  object DS_Y_Result: TDataSource
    DataSet = CDSetY_Result
    Left = 120
    Top = 292
  end
  object DBSL_Y_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'ACOUNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'MAN'
      end
      item
        GroupOperation = goSum
        FieldName = 'WOMAN'
      end>
    DataSet = CDSetY_Result
    SumListChanged = DBSL_Y_ResultSumListChanged
    Left = 175
    Top = 215
  end
  object DS_End: TDataSource
    DataSet = CDSet_End
    Left = 432
    Top = 48
  end
  object CDSet_End: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 392
    Top = 52
    object CDSet_EndEND_COUNT: TIntegerField
      FieldName = 'END_COUNT'
    end
  end
  object CDSet_Result: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT /*'#51649#51333#53076#46300'    */ JOBTYPE_CD                        JOBTYPE_C' +
        'D, '
      
        '        /*'#47560#44048#50668#48512'    */ END_CLS                           END_CLS, ' +
        '   '
      
        '        /*'#45224#51088' '#51064#50896#49688' */ SUM( CASE SUBSTRING(SSN,7,1) WHEN '#39'1'#39' THEN 1' +
        ' ELSE 0 END )   MAN, '
      
        '        /*'#50668#51088' '#51064#50896#49688' */ SUM( CASE SUBSTRING(SSN,7,1) WHEN '#39'2'#39' THEN 0' +
        ' ELSE 1 END ) WOMAN, '
      
        '        /*'#51064#50896#49688'      */ COUNT(*)                              ACOU' +
        'NT '
      '  FROM GBMOSALT       '
      '  WHERE PY_DT = '#39'20040125'#39'  '
      '    AND PY_CD = '#39'1'#39'  '
      '    AND JOBTYPE1_CD = '#39'1'#39'  '
      '  GROUP BY JOBTYPE_CD, END_CLS       ')
    Left = 45
    Top = 233
    object CDSet_ResultJOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333#47749
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet_ResultEND_CLS: TStringField
      DisplayLabel = #47560#44048
      FieldName = 'END_CLS'
      Size = 1
    end
    object CDSet_ResultMAN: TIntegerField
      DisplayLabel = #45224
      FieldName = 'MAN'
      DisplayFormat = '#,##0'
    end
    object CDSet_ResultWOMAN: TIntegerField
      DisplayLabel = #50668
      FieldName = 'WOMAN'
      DisplayFormat = '#,##0'
    end
    object CDSet_ResultACOUNT: TIntegerField
      DisplayLabel = #51064#50896#49688
      FieldName = 'ACOUNT'
      DisplayFormat = '#,##0'
    end
    object CDSet_ResultJOBNAME: TStringField
      FieldKind = fkLookup
      FieldName = 'JOBNAME'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Size = 30
      Lookup = True
    end
  end
  object CDSetY_Result: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        '  SELECT /*'#44553#50668#51648#44553#51068'  */    PY_DT                                  P' +
        'Y_DT,  '
      
        '         /*'#45824#48516#51649#51333'    */    JOBTYPE1_CD                      JOBTYP' +
        'E1_CD,  '
      
        '         /*'#47560#44048#50668#48512'     */   END_CLS                              EN' +
        'D_CLS,  '
      
        '         /*'#45224#51088' '#51064#50896#49688'*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN '#39'1'#39' TH' +
        'EN 1 ELSE 0 END )   MAN,'
      
        '         /*'#50668#51088' '#51064#50896#49688'*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN '#39'2'#39' TH' +
        'EN 0 ELSE 1 END ) WOMAN,'
      
        '         /*'#51064#50896#49688'     */     COUNT(*)                             A' +
        'COUNT   '
      '   FROM GBMOSALT                           '
      '   WHERE PY_DT LIKE ISNULL('#39'2004%'#39',PY_DT)     '
      '     AND PY_CD = ISNULL('#39'1'#39', PY_CD ) '
      '    AND JOBTYPE1_CD = '#39'1'#39'  '
      '   GROUP BY PY_DT, JOBTYPE1_CD, END_CLS    ')
    Left = 45
    Top = 297
    object CDSetY_ResultPY_DT: TStringField
      DisplayLabel = #44553#50668#51648#44553#51068
      FieldName = 'PY_DT'
      KeyFields = 'JOBTYPE1_CD'
      EditMask = '!0000-!90-90;0;_'
      Size = 8
    end
    object CDSetY_ResultJOBTYPE1_CD: TStringField
      DisplayLabel = #51649#51333#47749
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSetY_ResultEND_CLS: TStringField
      DisplayLabel = #47560#44048
      FieldName = 'END_CLS'
      Size = 1
    end
    object CDSetY_ResultMAN: TIntegerField
      DisplayLabel = #45224
      FieldName = 'MAN'
      DisplayFormat = '#,##0'
    end
    object CDSetY_ResultWOMAN: TIntegerField
      DisplayLabel = #50668
      FieldName = 'WOMAN'
      DisplayFormat = '#,##0'
    end
    object CDSetY_ResultACOUNT: TIntegerField
      DisplayLabel = #51064#50896#49688
      FieldName = 'ACOUNT'
      DisplayFormat = '#,##0'
    end
    object CDSetY_ResultJOBNAME: TStringField
      FieldKind = fkLookup
      FieldName = 'JOBNAME'
      LookupDataSet = GBDMS.CDSet_JobNm
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      Size = 30
      Lookup = True
    end
  end
  object CDSet_id: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 406
    Top = 426
    object CDSet_idID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet_idNM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet_idLu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_idLu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_idNEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_idIN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_idLu_CostUntCd: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntCd'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_CD'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_idLu_Lg_Jobtype: TStringField
      DisplayLabel = #54028#53944#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'Lu_Lg_Jobtype'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      Lookup = True
    end
    object CDSet_idJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Visible = False
    end
    object CDSet_idJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Visible = False
    end
    object CDSet_idPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Visible = False
    end
    object CDSet_idCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Visible = False
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 406
    Top = 474
    object CDSet2ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet2NM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet2Lu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2NEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet2IN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet2Lu_CostUntCd: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntCd'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_Lg_Jobtype: TStringField
      DisplayLabel = #54028#53944#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'Lu_Lg_Jobtype'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Visible = False
    end
    object CDSet2JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Visible = False
    end
    object CDSet2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Visible = False
    end
    object CDSet2COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Visible = False
    end
  end
  object CDSet_Minus: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 659
    Top = 438
    object CDSet_MinusID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet_MinusNM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet_MinusLu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_MinusLu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_MinusNEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_MinusLu_CostUntCd: TStringField
      DisplayLabel = #48512#49436
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntCd'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_CD'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_MinusPY_T_SUM: TFloatField
      DisplayLabel = #44553#50668#52509#50529
      DisplayWidth = 14
      FieldName = 'PY_T_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet_MinusD_MONY_SUM: TFloatField
      DisplayLabel = #44277#51228#50529#44228
      DisplayWidth = 14
      FieldName = 'D_MONY_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet_MinusCREDIT_FS: TFloatField
      DisplayLabel = #52292#44428#50517#47448#44552
      DisplayWidth = 14
      FieldName = 'CREDIT_FS'
      DisplayFormat = '#,##0'
    end
    object CDSet_MinusNETINCOM: TFloatField
      DisplayLabel = #49892#49688#47161#50529
      DisplayWidth = 10
      FieldName = 'NETINCOM'
      DisplayFormat = '#,##0'
    end
    object CDSet_MinusJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Visible = False
    end
    object CDSet_MinusCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Visible = False
    end
    object CDSet_MinusPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Visible = False
    end
  end
end
