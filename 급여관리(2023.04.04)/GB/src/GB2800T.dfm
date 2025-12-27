object GB2800S: TGB2800S
  Left = 238
  Top = 113
  BorderStyle = bsSingle
  Caption = 'GB2800S-'#54637#47785#48324' '#44552#50529' '#50900#48324' CROSS CHECK'
  ClientHeight = 539
  ClientWidth = 954
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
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
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 954
    Height = 115
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label7: TLabel
      Left = 104
      Top = 16
      Width = 129
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #48708#44368#54624' '#44552#50529' '#54637#47785
      Color = clBlue
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object bbt_Query: TBitBtn
      Left = 809
      Top = 31
      Width = 65
      Height = 64
      Caption = #51312#54924'(&F)'
      TabOrder = 1
      OnClick = bbt_QueryClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
        0000333377777777777733330FFFFFFFFFF033337F3FFF3F3FF733330F000F0F
        00F033337F777373773733330FFFFFFFFFF033337F3FF3FF3FF733330F00F00F
        00F033337F773773773733330FFFFFFFFFF033337FF3333FF3F7333300FFFF00
        F0F03333773FF377F7373330FB00F0F0FFF0333733773737F3F7330FB0BF0FB0
        F0F0337337337337373730FBFBF0FB0FFFF037F333373373333730BFBF0FB0FF
        FFF037F3337337333FF700FBFBFB0FFF000077F333337FF37777E0BFBFB000FF
        0FF077FF3337773F7F37EE0BFB0BFB0F0F03777FF3733F737F73EEE0BFBF00FF
        00337777FFFF77FF7733EEEE0000000003337777777777777333}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_Exit: TBitBtn
      Left = 883
      Top = 31
      Width = 65
      Height = 64
      Caption = #51333#47308'(&X)'
      TabOrder = 2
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
    object cbx_Gongje: TComboBox
      Left = 235
      Top = 15
      Width = 145
      Height = 21
      Style = csDropDownList
      DropDownCount = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 3
      OnClick = cbx_GongjeClick
      OnEnter = cbx_GongjeEnter
      Items.Strings = (
        #48376#48393'100%           PYMT_HUND  '
        #48376#48393'               PYMT_BON   '
        #51649#52293#49688#45817'           DUTY_ALW   '
        #51649#47924#49688#45817'           JOB_ALW    '
        #51652#47308#49688#45817'           TRT_ALW    '
        #51648#51221#51652#47308#49688#45817'       PRTRT_ALW  '
        #44592#49696#49688#45817'           TECH_ALW   '
        #52636#45225#49688#45817'           MNTR_ALW   '
        #48324#51221#49688#45817'           SPEC_ALW   '
        #44048#49324#49688#45817'           AUDT_ALW   '
        #48708#49436#49688#45817'           SEC_ALW    '
        #48152#51109#49688#45817'           LDR_ALW    '
        #51221#50529#49688#45817'           FXMN_ALW   '
        #51109#44592#44540#49549#49688#45817'       LTERM_ALW  '
        #44032#44228#48372#51312#49688#45817'       LVSPRT_ALW '
        #44553#49885#48372#51312#48708'         MEAL_SPRT_M'
        #44368#53685#48372#51312#48708'         TRAF_SPRT_M'
        #44032#51313#49688#45817'           FAMLY_ALW  '
        #50948#54744#49688#45817'           DNGR_ALW   '
        #45824#50864#49688#45817'           DWOO_ALW   '
        #44592#53440#49688#45817'1          OTH1_ALW   '
        #44592#53440#49688#45817'2          OTH2_ALW   '
        #44592#53440#49688#45817'3          OTH3_ALW   '
        #44592#53440#51648#44553'1          OTHER_PY1  '
        #44592#53440#51648#44553'2          OTHER_PY2  '
        #51473#44256#54617#51088#44552'         TEEN_FEE   '
        #45824#54617#54617#48708#48372#51312'       UNIV_SPRT  '
        #50629#47924#48372#51312#48708'         PRMT_ALW   '
        #55092#51068#44540#47924#49688#45817'       HOLI_ALW   '
        #49884#44036#50808#49688#45817'         OT_ALW     '
        #50556#44036#44540#47924#49688#45817'       NGT_ALW    '
        #53685#49345#50556#44540#49688#45817'       NNGT_ALW   '
        #49884#44036#51228#49884#44036#44553'       PTM_PTMPY  '
        #49884#44036#51228#65327#65332#49688#45817'     PTM_OTPY   '
        #49345#50668#44552'             BNS        '
        #53945#48324#49345#50668#44552'         SPC_BNS    '
        #52404#47141#45800#47144#48708'         PTRAIN_MN  '
        #51221#44540#49688#45817'           ATT_ALW    '
        #49457#44284#44553'             INCNTIV    '
        #50672#50900#52264#49688#45817'         NOREST_ALW '
        #44553#50668#44049#44540#49464'         PY_GATAX   '
        #44553#50668#49464#50529#44277#51228'       PY_TAX_D   '
        #44553#50668#44592#44552#52636#50672#44552'     PY_FUND_MN '
        #44553#50668#44049#44540#49464#51669#49688#50529'   PY_GATAX_C '
        #44553#50668#51452#48124#49464'         PY_RES_TAX '
        #49345#50668#44049#44540#49464'         BNS_GATAX  '
        #49345#50668#49464#50529#44277#51228'       BNS_TAX_D  '
        #49345#50668#44592#44552#52636#50672#44552'     BNS_FUND_MN'
        #49345#50668#44049#44540#49464#51669#49688#50529'   BNS_GATAX_C'
        #49345#50668#51452#48124#49464'         BNS_RES_TAX'
        #51116#54805#51200#52629'           JAEH_SVG   '
        #44540#47196#51088#51109#44592#51200#52629'     WKER_SVG   '
        #45453#50612#52492#53945#48324#49464'       RURAL_TAX  '
        #48708#44284#49464'             EXEMPT     '
        #44368#50896#44277#51228#44552'         TEACH_MN   '
        #44368#50896#44277#51228#45824#52636'       TEACH_LND  '
        #44397#48124#50672#44552'           NPEN_MONY  '
        #51032#47308#48372#54744#47308'         CAREINS_MN '
        #47560#51012#44552#44256#49345#54872'       VILBNK_RPY '
        #45432#51312#54924#48708'           UNFEE_DED  '
        #44592#49689#49324#48708'           DON_DED    '
        #51109#44592#48156#51204#44592#44552'       LFUND_DED  '
        #44036#54840#54801#54924#48708'         ASCN_DED   '
        #54632#49688#54924#48708'           HAMSU_DED  '
        #51452#52264#50836#44552'           PARKI_DED  '
        #51008#54665#45824#52636#49345#54872'       BNKLN_DED  '
        #44592#48512#44552'             DONAT_MONY '
        #44592#53440#53580#45768#49828'         OTH_TENNIS '
        #44592#53440#51032#44397'           OTH_DR     '
        #44592#53440#45236#44284#51076#49345'       OTH_INLAB  '
        #44592#53440#44277#51228#44552#50529'1      OTH_D_MN1  '
        #44592#53440#44277#51228#44552#50529'2      OTH_D_MN2  '
        #51221#49328#50696#52824#44552'         DEPOSIT    '
        #46020#49436#51105#51648#45824'         BOOK_MAGA  '
        #44256#50857#48372#54744'           EMP_INS    '
        #49328#51116#48372#54744'           INDI_INS   '
        #44277#51116#50529#44228'           D_MONY_SUM'
        #44553#50668#52509#50529'           PY_T_SUM  '
        #49892#49688#47161#50529'           NETINCOM  '
        #52292#44428#44032#50517#47448'         CREDIT_FS '
        #45817#51649#48708'             ONWTCH_MN '
        #47749#51208#55092#44032#48708'         TVAC_BON  '
        #50672#44396#48372#51312#48708'         RSRCH_ALW '
        #44397#44256#44368#50896#48372#51312'       NT_TEACH_S'
        #51221#50529#44368#50977#51648#50896#48708'     FX_EDU_S  '
        #44368#51116#50672#44396#48708'         TEXT_RSRCH'
        #44368#49688#51649#50672#44396#48708'       PROF_RSRCH'
        #44368#49688#51649#52824#44284#49457#44284#44553'   PROF_DENBN'
        #47749#51208#44540#47924#49688#45817'       TVAC_WKALW'
        #48324#51221#51649#52293#49688#45817'       SP_C_ALW  '
        #48324#51221#50629#47924#48372#51312#49688#45817'   SP_P_ALW  '
        #48324#51221#51204#47928#51649#49688#45817'     SP_E_ALW  '
        #53685#49345#51076#44552'           NORMAL_SAL')
    end
    object gbx_Conditon2: TGroupBox
      Left = 409
      Top = 42
      Width = 396
      Height = 67
      Caption = #48708#44368' '#51312#44148' 2'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      object Label1: TLabel
        Left = 8
        Top = 46
        Width = 56
        Height = 13
        Caption = #51648#44553#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 184
        Top = 46
        Width = 56
        Height = 13
        Caption = #51648#44553#48337#50896
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 7
        Top = 24
        Width = 56
        Height = 13
        Caption = #51648#44553#45380#50900
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dblcbx_Hospi_Cls2: TDBLookupComboBox
        Left = 243
        Top = 42
        Width = 145
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource101
        ParentFont = False
        TabOrder = 1
        OnClick = dblcbx_Hospi_Cls2Click
        OnKeyDown = dblcbx_Hospi_Cls2KeyDown
      end
      object dblcbx_Pycd2: TDBLookupComboBox
        Left = 67
        Top = 42
        Width = 111
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ListSource = GBDMS.DS_Py_Kind
        ParentFont = False
        TabOrder = 0
        OnClick = dblcbx_Pycd2Click
        OnKeyDown = dblcbx_Pycd2KeyDown
      end
      object mskYM2: TMaskEdit
        Left = 68
        Top = 20
        Width = 61
        Height = 21
        Cursor = crIBeam
        EditMask = '!9999-!99;0;_'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        ParentFont = False
        TabOrder = 2
        OnEnter = mskYM2Enter
        OnKeyDown = mskYM2KeyDown
      end
      object spbt_YM2: TSpinButton
        Left = 128
        Top = 21
        Width = 15
        Height = 19
        DownGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0300E03DE03DE03D
          E03D0000E03DE03DE03DE03D0004E03DE03DE03D000000000000E03DE03DE03D
          B602E03DE03D00000000000000000000E03DE03DD400E03D0000000000000000
          000000000000E03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC681}
        TabOrder = 3
        UpGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0500E03D00000000
          00000000000000000000E03DE800E03DE03D00000000000000000000E03DE03D
          6B00E03DE03DE03D000000000000E03DE03DE03D0800E03DE03DE03DE03D0000
          E03DE03DE03DE03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC781}
        OnDownClick = spbt_YM2DownClick
        OnUpClick = spbt_YM2UpClick
      end
      object cbxList2: TComboBox
        Left = 147
        Top = 20
        Width = 241
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Style = csDropDownList
        DropDownCount = 15
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        OnChange = cbxList2Change
        OnEnter = cbxList2Enter
        OnKeyDown = cbxList2KeyDown
      end
    end
    object gbx_Condition1: TGroupBox
      Left = 6
      Top = 42
      Width = 396
      Height = 67
      Caption = #48708#44368' '#51312#44148' 1'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label4: TLabel
        Left = 8
        Top = 24
        Width = 56
        Height = 13
        Caption = #51648#44553#45380#50900
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label42: TLabel
        Left = 8
        Top = 46
        Width = 56
        Height = 13
        Caption = #51648#44553#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label45: TLabel
        Left = 185
        Top = 46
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
      object mskYM1: TMaskEdit
        Left = 69
        Top = 20
        Width = 61
        Height = 21
        Cursor = crIBeam
        EditMask = '!9999-!99;0;_'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        ParentFont = False
        TabOrder = 0
        Text = '199907'
        OnEnter = mskYM1Enter
        OnKeyDown = mskYM1KeyDown
      end
      object spbt_YM1: TSpinButton
        Left = 129
        Top = 21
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
        OnDownClick = spbt_YM1DownClick
        OnUpClick = spbt_YM1UpClick
      end
      object cbxList1: TComboBox
        Left = 148
        Top = 20
        Width = 240
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Style = csDropDownList
        DropDownCount = 15
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnChange = cbxList1Change
        OnEnter = cbxList1Enter
        OnKeyDown = cbxList1KeyDown
      end
      object dblcbx_Pycd1: TDBLookupComboBox
        Left = 68
        Top = 42
        Width = 110
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
        OnClick = dblcbx_Pycd1Click
        OnKeyDown = dblcbx_Pycd1KeyDown
      end
      object dblcbx_Hospi_Cls1: TDBLookupComboBox
        Left = 244
        Top = 42
        Width = 144
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
        OnClick = dblcbx_Hospi_Cls1Click
        OnKeyDown = dblcbx_Hospi_Cls1KeyDown
      end
    end
    object rg_Jobtype: TRadioGroup
      Left = 410
      Top = 6
      Width = 395
      Height = 35
      Hint = #51649#51333#51060' '#45796#47480#45936' '#44553#50668#51068#51088#44032' '#44057#45796#47732' '#54644#45817#46104#45716' '#51649#51333#51012' '#49440#53469#54616#49464#50836'.'
      Caption = #51312#54924#51649#51333
      Columns = 5
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51204'  '#52404
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
      ParentFont = False
      TabOrder = 5
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 115
    Width = 954
    Height = 405
    Align = alClient
    Color = clWhite
    DataSource = DS1
    FixedColor = clTeal
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clAqua
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGridEH1TitleClick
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
        FieldName = 'SSN'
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
        FieldName = 'Lu_CostUntNm'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'IN_HOSPI_DT'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'RET_DT'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'PY_DT_F'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'J_MN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'PY_DT_T'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'D_MN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Ca_Gap'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 520
    Width = 954
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 168
    Top = 216
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    Left = 120
    Top = 224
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
    object CDSet1Lu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1Lu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1NEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet1Lu_CostUntNm: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1IN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068#51088
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1RET_DT: TStringField
      DisplayLabel = #53748#51649#51068#51088
      DisplayWidth = 10
      FieldName = 'RET_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1PY_DT_F: TStringField
      DisplayLabel = #45380#50900'1'
      DisplayWidth = 8
      FieldName = 'PY_DT_F'
    end
    object CDSet1J_MN: TFloatField
      DisplayLabel = #45380#50900'1'#44552#50529
      FieldName = 'J_MN'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
    end
    object CDSet1PY_DT_T: TStringField
      DisplayLabel = #45380#50900'2'
      DisplayWidth = 8
      FieldName = 'PY_DT_T'
    end
    object CDSet1D_MN: TFloatField
      DisplayLabel = #45380#50900'2'#44552#50529
      FieldName = 'D_MN'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
    end
    object CDSet1Ca_Gap: TFloatField
      DisplayLabel = #52264#50529
      FieldKind = fkCalculated
      FieldName = 'Ca_Gap'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
      Calculated = True
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
  end
  object CDSet_List1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 312
    Top = 280
  end
  object CDSet_List2: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 456
    Top = 304
  end
end
