object GE8201S0: TGE8201S0
  Left = 94
  Top = 160
  BorderStyle = bsSingle
  Caption = 'GE8201S0-'#47932#54408#53076#46300#51312#54924
  ClientHeight = 591
  ClientWidth = 876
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  DesignSize = (
    876
    591)
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 417
    Top = 125
    Height = 415
    Color = clBlue
    ParentColor = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 540
    Width = 876
    Height = 51
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object bbt_Exit: TBitBtn
      Left = 760
      Top = 9
      Width = 85
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 0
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
    end
  end
  object pc_Mulpum: TPageControl
    Left = 416
    Top = 125
    Width = 460
    Height = 415
    Cursor = crHandPoint
    ActivePage = TabSheet1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object TabSheet1: TTabSheet
      Caption = #47932#54408#44592#48376#51221#48372
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Label1: TLabel
        Left = 49
        Top = 14
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #47932#54408#53076#46300
      end
      object Label3: TLabel
        Left = 35
        Top = 49
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #47932#54408#47749'('#54620')'
      end
      object Label4: TLabel
        Left = 35
        Top = 76
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #51068#48152#47749'('#50689')'
      end
      object Label6: TLabel
        Left = 77
        Top = 143
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = #44508#44201
      end
      object Label7: TLabel
        Left = 76
        Top = 170
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = #45800#50948
      end
      object Label8: TLabel
        Left = 291
        Top = 170
        Width = 42
        Height = 13
        Alignment = taRightJustify
        Caption = #54872#49328#47049
      end
      object Label9: TLabel
        Left = 277
        Top = 143
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #47932#54408#48516#47448
      end
      object Label13: TLabel
        Left = 21
        Top = 217
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = #52572#51333#44396#51077#45800#44032
      end
      object Label14: TLabel
        Left = 35
        Top = 104
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #49345#54408#47749'('#50689')'
      end
      object Label15: TLabel
        Left = 169
        Top = 170
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #54252#51109#45800#50948
      end
      object Label16: TLabel
        Left = 263
        Top = 217
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #51204#44396#51077#45800#44032
      end
      object Label26: TLabel
        Left = 35
        Top = 245
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #44144#47000#52376#53076#46300
      end
      object Label27: TLabel
        Left = 21
        Top = 273
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = #51228#51312#54924#49324#53076#46300
      end
      object Label28: TLabel
        Left = 277
        Top = 245
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #44144#47000#52376#47749
      end
      object Label29: TLabel
        Left = 263
        Top = 273
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #51228#51312#54924#49324#47749
      end
      object Label31: TLabel
        Left = 263
        Top = 300
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #49688#51077#54408#44396#48516
      end
      object Label32: TLabel
        Left = 21
        Top = 328
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = #45800#44032#44228#50557#44396#48516
      end
      object Label33: TLabel
        Left = 256
        Top = 328
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = #50896#45236#51228#51228#44396#48516
      end
      object DBText1: TDBText
        Left = 254
        Top = 10
        Width = 65
        Height = 17
        DataField = 'CaAssetNm'
        DataSource = DS1
      end
      object DBEdit1: TDBEdit
        Left = 108
        Top = 10
        Width = 121
        Height = 21
        Color = clSilver
        DataField = 'A_MTR_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Left = 106
        Top = 45
        Width = 339
        Height = 21
        Color = clSilver
        DataField = 'A_MTR_NM_KOR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
      end
      object DBEdit3: TDBEdit
        Left = 106
        Top = 72
        Width = 339
        Height = 21
        Color = clSilver
        DataField = 'A_MTR_NM_ENG2'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 3
      end
      object DBEdit4: TDBEdit
        Left = 107
        Top = 100
        Width = 337
        Height = 21
        Color = clSilver
        DataField = 'A_MTR_NM_ENG1'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 4
      end
      object DBEdit6: TDBEdit
        Left = 108
        Top = 139
        Width = 157
        Height = 21
        Color = clSilver
        DataField = 'A_SZ'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 5
      end
      object DBEdit7: TDBEdit
        Left = 228
        Top = 166
        Width = 37
        Height = 21
        Color = clSilver
        DataField = 'A_CASE_UNT'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 8
      end
      object DBEdit8: TDBEdit
        Left = 108
        Top = 213
        Width = 121
        Height = 21
        Color = clSilver
        DataField = 'A_LST_PRC'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 10
      end
      object DBEdit9: TDBEdit
        Left = 108
        Top = 241
        Width = 121
        Height = 21
        Color = clSilver
        DataField = 'A_VENDOR_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 12
      end
      object DBEdit10: TDBEdit
        Left = 108
        Top = 269
        Width = 121
        Height = 21
        Color = clSilver
        DataField = 'A_MAKER_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 14
      end
      object DBEdit13: TDBEdit
        Left = 229
        Top = 10
        Width = 22
        Height = 21
        Color = clSilver
        DataField = 'A_MTR_SUBCD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit14: TDBEdit
        Left = 341
        Top = 139
        Width = 110
        Height = 21
        Color = clSilver
        DataField = 'A_MTR_FRCT_CLS'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 6
      end
      object DBEdit15: TDBEdit
        Left = 108
        Top = 166
        Width = 37
        Height = 21
        Color = clSilver
        DataField = 'A_UNT'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 7
      end
      object DBEdit16: TDBEdit
        Left = 341
        Top = 166
        Width = 110
        Height = 21
        Color = clSilver
        DataField = 'A_CONV_QTY'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 9
      end
      object DBEdit17: TDBEdit
        Left = 341
        Top = 213
        Width = 110
        Height = 21
        Color = clSilver
        DataField = 'CONT_PRC'
        DataSource = DS2
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 11
      end
      object DBEdit18: TDBEdit
        Left = 341
        Top = 241
        Width = 110
        Height = 21
        Color = clSilver
        DataField = 'C_VENDOR_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 13
      end
      object DBEdit19: TDBEdit
        Left = 341
        Top = 269
        Width = 110
        Height = 21
        Color = clSilver
        DataField = 'B_MAKER_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 15
      end
      object DBEdit20: TDBEdit
        Left = 341
        Top = 296
        Width = 110
        Height = 21
        Color = clSilver
        DataField = 'A_INP_LIST_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 16
      end
      object Panel3: TPanel
        Left = 104
        Top = 320
        Width = 121
        Height = 53
        BevelOuter = bvNone
        Enabled = False
        TabOrder = 17
        object DBRadioGroup1: TDBRadioGroup
          Left = 4
          Top = -4
          Width = 93
          Height = 53
          DataField = 'A_PRC_CONT_YN'
          DataSource = DS1
          Items.Strings = (
            #50696
            #50500#45768#50724)
          TabOrder = 0
          Values.Strings = (
            'Y'
            'N')
        end
      end
      object Panel4: TPanel
        Left = 344
        Top = 323
        Width = 121
        Height = 53
        BevelOuter = bvNone
        Caption = 'Panel4'
        Enabled = False
        TabOrder = 18
        object DBRadioGroup2: TDBRadioGroup
          Left = 4
          Top = -4
          Width = 93
          Height = 53
          DataField = 'A_SELF_PROD_CD'
          DataSource = DS1
          Items.Strings = (
            #50696
            #50500#45768#50724)
          TabOrder = 0
          Values.Strings = (
            'Y'
            'N')
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #52628#44032#51221#48372
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Label10: TLabel
        Left = 11
        Top = 183
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #51201#51221#51116#44256#47049
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 11
        Top = 212
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #50504#51204#51116#44256#47049
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 11
        Top = 241
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #54217#44512#49324#50857#47049
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 25
        Top = 20
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #44228#51221#44284#47785
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 16
        Top = 296
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #44288#47532#44400#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label19: TLabel
        Left = 32
        Top = 44
        Width = 49
        Height = 13
        Alignment = taRightJustify
        Caption = 'EDI'#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label20: TLabel
        Left = 282
        Top = 48
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #48372#54744#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label21: TLabel
        Left = 25
        Top = 68
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #49688#44032#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label22: TLabel
        Left = 254
        Top = 72
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = #49688#44032#51201#50857#51068#51088
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label24: TLabel
        Left = 258
        Top = 296
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #51228#54805#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label25: TLabel
        Left = 30
        Top = 321
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = #50557#54408#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label34: TLabel
        Left = 244
        Top = 344
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = #48372#49324#48512#54952#45733
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label35: TLabel
        Left = 30
        Top = 345
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'SNUH'#54952#45733
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label36: TLabel
        Left = 18
        Top = 104
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = #49440#51221#54924#49324'1'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label37: TLabel
        Left = 275
        Top = 104
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = #49440#51221#54924#49324'2'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label38: TLabel
        Left = 18
        Top = 129
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = #49440#51221#54924#49324'3'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label39: TLabel
        Left = 275
        Top = 129
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = #49440#51221#54924#49324'4'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label40: TLabel
        Left = 18
        Top = 152
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = #49440#51221#54924#49324'5'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label41: TLabel
        Left = 226
        Top = 183
        Width = 112
        Height = 13
        Alignment = taRightJustify
        Caption = #49324#50857#48512#49436#51116#44256#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Shape1: TShape
        Left = 112
        Top = 272
        Width = 357
        Height = 4
        Brush.Color = 10485760
      end
      object Label2: TLabel
        Left = 71
        Top = 269
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = #50557#54408
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBEdit22: TDBEdit
        Left = 88
        Top = 16
        Width = 121
        Height = 21
        Color = clBtnFace
        DataField = 'A_ACCT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit23: TDBEdit
        Left = 88
        Top = 40
        Width = 121
        Height = 21
        Color = clBtnFace
        DataField = 'A_EDI_NO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
      end
      object DBEdit24: TDBEdit
        Left = 88
        Top = 64
        Width = 121
        Height = 21
        Color = clBtnFace
        DataField = 'A_FEECD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 4
      end
      object DBEdit26: TDBEdit
        Left = 88
        Top = 317
        Width = 150
        Height = 21
        Color = clBtnFace
        DataField = 'lupDrugNm'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 7
      end
      object DBEdit27: TDBEdit
        Left = 316
        Top = 340
        Width = 133
        Height = 21
        Color = clBtnFace
        DataField = 'lupPublNm'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 9
      end
      object DBEdit28: TDBEdit
        Left = 88
        Top = 100
        Width = 121
        Height = 21
        Color = clBtnFace
        DataField = 'C_VENDOR_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 10
      end
      object DBEdit31: TDBEdit
        Left = 88
        Top = 179
        Width = 121
        Height = 21
        Color = clBtnFace
        DataField = 'D_SOME_STCK'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 15
      end
      object DBEdit32: TDBEdit
        Left = 88
        Top = 208
        Width = 121
        Height = 21
        Color = clBtnFace
        DataField = 'D_PROT_STCK'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 17
      end
      object DBEdit33: TDBEdit
        Left = 88
        Top = 292
        Width = 150
        Height = 21
        Color = clBtnFace
        DataField = 'lupMgtNm'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit34: TDBEdit
        Left = 344
        Top = 44
        Width = 100
        Height = 21
        Color = clBtnFace
        DataField = 'lupInsNm'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 3
      end
      object DBEdit35: TDBEdit
        Left = 344
        Top = 68
        Width = 100
        Height = 21
        Color = clBtnFace
        DataField = 'A_SUGA_DTE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 5
      end
      object DBEdit36: TDBEdit
        Left = 316
        Top = 292
        Width = 133
        Height = 21
        Color = clBtnFace
        DataField = 'lupFrmNm'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 6
      end
      object DBEdit37: TDBEdit
        Left = 88
        Top = 341
        Width = 150
        Height = 21
        Color = clBtnFace
        DataField = 'lupSnuhNm'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 8
      end
      object DBEdit40: TDBEdit
        Left = 344
        Top = 179
        Width = 100
        Height = 21
        Color = clBtnFace
        DataField = 'A_USE_DEPT_STCK_FLG'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 16
      end
      object DBEdit41: TDBEdit
        Left = 88
        Top = 237
        Width = 121
        Height = 21
        Color = clBtnFace
        DataField = 'D_MON_AVR_USE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 18
      end
      object Edit1: TEdit
        Tag = 1
        Left = 344
        Top = 100
        Width = 100
        Height = 21
        Color = clBtnFace
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 11
      end
      object Edit2: TEdit
        Tag = 1
        Left = 88
        Top = 124
        Width = 121
        Height = 21
        Color = clBtnFace
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 12
      end
      object Edit3: TEdit
        Tag = 1
        Left = 344
        Top = 124
        Width = 100
        Height = 21
        Color = clBtnFace
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 13
      end
      object Edit4: TEdit
        Tag = 1
        Left = 88
        Top = 148
        Width = 121
        Height = 21
        Color = clBtnFace
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 14
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 876
    Height = 125
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Bevel1: TBevel
      Left = 49
      Top = 8
      Width = 679
      Height = 105
      Shape = bsFrame
    end
    object Label43: TLabel
      Left = 65
      Top = 20
      Width = 60
      Height = 13
      Caption = #44288#47532#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 65
      Top = 43
      Width = 60
      Height = 13
      Caption = #44228#51221#44284#47785
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label42: TLabel
      Left = 319
      Top = 43
      Width = 60
      Height = 13
      Caption = #47932#54408#48516#47448
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 65
      Top = 68
      Width = 60
      Height = 13
      Caption = #47932#54408#53076#46300
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object spdKor: TSpeedButton
      Left = 222
      Top = 65
      Width = 77
      Height = 20
      GroupIndex = 1
      Down = True
      Caption = #47932#54408#47749'('#54620')'
      Flat = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = spdKorClick
    end
    object spdEng: TSpeedButton
      Left = 222
      Top = 85
      Width = 77
      Height = 21
      GroupIndex = 1
      Caption = #47932#54408#47749'('#50689')'
      Flat = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = spdKorClick
    end
    object Label30: TLabel
      Left = 65
      Top = 92
      Width = 60
      Height = 13
      Caption = #51088#49328#44396#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label44: TLabel
      Left = 454
      Top = 31
      Width = 210
      Height = 12
      Caption = '* '#52280#44256': '#49440#53469#54637#47785'='#44228#51221#44284#47785', '#47932#54408#48516#47448
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label45: TLabel
      Left = 497
      Top = 48
      Width = 228
      Height = 12
      Caption = ' '#54596#49688#54637#47785'='#47932#54408#53076#46300', '#47932#54408#47749'('#54620','#50689') '#51473' 1'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Memo1: TMemo
      Left = 588
      Top = 20
      Width = 185
      Height = 89
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      Visible = False
    end
    object bbt_Query: TBitBtn
      Left = 740
      Top = 67
      Width = 97
      Height = 46
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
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
      NumGlyphs = 2
    end
    object cboAcct: TComboBox
      Left = 136
      Top = 39
      Width = 173
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 5
      Sorted = True
      TabOrder = 2
      OnClick = cboAcctClick
      OnKeyDown = cboAcctKeyDown
    end
    object cboFrct: TComboBox
      Left = 382
      Top = 39
      Width = 67
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 5
      TabOrder = 3
      OnClick = cboAcctClick
      OnKeyDown = cboAcctKeyDown
    end
    object edtOut: TEdit
      Left = 136
      Top = 14
      Width = 51
      Height = 21
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      OnChange = edtOutChange
      OnExit = edtOutExit
    end
    object stxOut: TStaticText
      Left = 188
      Top = 14
      Width = 259
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object edtKor: TEdit
      Left = 300
      Top = 64
      Width = 309
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 50
      ParentFont = False
      TabOrder = 5
      OnEnter = edtKorEnter
      OnKeyDown = edtMtrKeyDown
    end
    object edtMtr: TEdit
      Left = 136
      Top = 64
      Width = 78
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      ParentFont = False
      TabOrder = 4
      OnEnter = edtMtrEnter
      OnKeyDown = edtMtrKeyDown
    end
    object edtEng: TEdit
      Left = 300
      Top = 85
      Width = 309
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 50
      ParentFont = False
      TabOrder = 6
      OnEnter = edtEngEnter
      OnKeyDown = edtMtrKeyDown
    end
    object Combx_AsstCls: TComboBox
      Left = 136
      Top = 88
      Width = 79
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 9
      TabStop = False
      Text = #51116#44256#51088#49328
      OnClick = Combx_AsstClsExit
      OnExit = Combx_AsstClsExit
      Items.Strings = (
        #51116#44256#51088#49328
        #44256#51221#51088#49328
        #48512#50808#51088#49328
        #51649#51217#48708#50857)
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 125
    Width = 417
    Height = 415
    Align = alLeft
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGrid1TitleClick
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_ACCT_CD'
        Title.Alignment = taCenter
        Title.Caption = #44228#51221
        Width = 48
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'F_CODE_NM'
        Title.Alignment = taCenter
        Title.Caption = #48516#47448
        Width = 31
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_MTR_CD'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Width = 61
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_MTR_SUBCD'
        Title.Caption = 'SUB'
        Width = 10
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_MTR_NM_KOR'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Width = 184
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_MTR_NM_ENG2'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Visible = False
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_SZ'
        Title.Caption = #44508' '#44201
        Width = 57
        Visible = True
      end>
  end
  object bbtSelect: TBitBtn
    Left = 762
    Top = 157
    Width = 95
    Height = 34
    Anchors = [akTop, akRight]
    Caption = #49440#53469
    ModalResult = 1
    TabOrder = 4
    OnClick = bbtSelectClick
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
    NumGlyphs = 2
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 208
    Top = 200
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 220
    Top = 372
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 221
    Top = 439
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = CDSet1AfterOpen
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT A.ASSET_CLS        as A_ASSET_CLS'
      ',A.MTR_CD           as A_MTR_CD'
      ',A.MTR_SUBCD       as A_MTR_SUBCD'
      ',A.MGT_DEPT        as  A_MGT_DEPT'
      ',A.ACCT_CD         as A_ACCT_CD'
      ',A.MTR_FRCT_CLS    as   A_MTR_FRCT_CLS'
      ',A.EDI_NO         as A_EDI_NO'
      ',A.INS_CLS       as   A_INS_CLS'
      ',A.FEECD         as  A_FEECD'
      ',A.SUGA_DTE       as  A_SUGA_DTE'
      ',A.FRM_CLS        as  A_FRM_CLS'
      ',A.DRUG_CLS       as  A_DRUG_CLS'
      ',A.VENDOR_CD      as   A_VENDOR_CD'
      ',A.MAKER_CD       as  A_MAKER_CD'
      ',A.MTR_NM_KOR     as   A_MTR_NM_KOR'
      ',A.MTR_NM_ENG2    as    A_MTR_NM_ENG2'
      ',A.MTR_NM_ENG1    as    A_MTR_NM_ENG1'
      ',A.SZ          as  A_SZ'
      ',A.UNT           as A_UNT'
      ',A.CASE_UNT        as A_CASE_UNT'
      ',isnull(A.CONV_QTY, 0)  as   A_CONV_QTY'
      ',isnull(A.LST_PRC , 0)    as A_LST_PRC'
      ',A.PRC_CONT_YN    as    A_PRC_CONT_YN'
      ',A.INP_LIST_CD    as    A_INP_LIST_CD'
      ',A.SELF_PROD_CD   as    A_SELF_PROD_CD'
      ',A.PUBL_EFT       as  A_PUBL_EFT'
      ',A.SNUH_EFT       as  A_SNUH_EFT'
      ',A.USE_DEPT_STCK_FLG  as   A_USE_DEPT_STCK_FLG'
      ',A.MGT_CLS        as  A_MGT_CLS'
      ',B.MAKER_NM      as   B_MAKER_NM'
      ',C.VENDOR_NM      as   C_VENDOR_NM'
      ',isnull(D.MON_AVR_USE, 0) as   D_MON_AVR_USE'
      ',isnull(D.PROT_STCK , 0)   as D_PROT_STCK'
      ',isnull(D.SOME_STCK , 0)  as  D_SOME_STCK'
      ',D.USE_UNT       as   USE_UNT'
      ',isnull(D.USE_CONV_QTY,1) as   USE_CONV_QTY'
      ',A.AFTER_MTR_YN     as  AFTER_MTR_YN'
      'FROM  GEMTCDIT A'
      '      ,GEMANCOT B'
      '      ,GEVNDIFT C'
      '      ,GEMDPSRT D'
      'WHERE  B.MAKER_CD      =+ A.MAKER_CD'
      'AND C.VENDOR_CD     =+ A.VENDOR_CD'
      'AND D.ASSET_CLS     =+ A.ASSET_CLS'
      'AND D.MTR_CD       = A.MTR_CD'
      'AND D.MTR_SUBCD     = A.MTR_SUBCD'
      'AND A.BUY_REQ_YN     = '#39'Y'#39
      'AND A.MGT_CLS      = '#39'N'#39)
    Left = 168
    Top = 260
    object CDSet1CaAssetNm: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaAssetNm'
      Calculated = True
    end
    object CDSet1A_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSet1A_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSet1A_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSet1A_MGT_DEPT: TStringField
      FieldName = 'A_MGT_DEPT'
      Size = 5
    end
    object CDSet1A_ACCT_CD: TStringField
      DisplayWidth = 6
      FieldName = 'A_ACCT_CD'
      Size = 6
    end
    object CDSet1A_MTR_FRCT_CLS: TStringField
      FieldName = 'A_MTR_FRCT_CLS'
      Size = 6
    end
    object CDSet1A_EDI_NO: TStringField
      FieldName = 'A_EDI_NO'
      Size = 14
    end
    object CDSet1A_INS_CLS: TStringField
      FieldName = 'A_INS_CLS'
      Size = 1
    end
    object CDSet1A_FEECD: TStringField
      FieldName = 'A_FEECD'
      Size = 10
    end
    object CDSet1A_SUGA_DTE: TStringField
      FieldName = 'A_SUGA_DTE'
      Size = 10
    end
    object CDSet1A_FRM_CLS: TStringField
      FieldName = 'A_FRM_CLS'
      Size = 4
    end
    object CDSet1A_DRUG_CLS: TStringField
      FieldName = 'A_DRUG_CLS'
      Size = 1
    end
    object CDSet1A_VENDOR_CD: TStringField
      FieldName = 'A_VENDOR_CD'
      Size = 5
    end
    object CDSet1A_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
      Size = 5
    end
    object CDSet1A_MTR_NM_KOR: TStringField
      FieldName = 'A_MTR_NM_KOR'
      Size = 50
    end
    object CDSet1A_MTR_NM_ENG2: TStringField
      FieldName = 'A_MTR_NM_ENG2'
      Size = 50
    end
    object CDSet1A_MTR_NM_ENG1: TStringField
      FieldName = 'A_MTR_NM_ENG1'
      Size = 50
    end
    object CDSet1A_SZ: TStringField
      FieldName = 'A_SZ'
      Size = 30
    end
    object CDSet1A_UNT: TStringField
      FieldName = 'A_UNT'
      Size = 4
    end
    object CDSet1A_CASE_UNT: TStringField
      FieldName = 'A_CASE_UNT'
      Size = 4
    end
    object CDSet1A_CONV_QTY: TBCDField
      FieldName = 'A_CONV_QTY'
      Precision = 10
      Size = 0
    end
    object CDSet1A_LST_PRC: TBCDField
      FieldName = 'A_LST_PRC'
      Precision = 16
      Size = 2
    end
    object CDSet1A_PRC_CONT_YN: TStringField
      FieldName = 'A_PRC_CONT_YN'
      Size = 1
    end
    object CDSet1A_INP_LIST_CD: TStringField
      FieldName = 'A_INP_LIST_CD'
      Size = 1
    end
    object CDSet1A_SELF_PROD_CD: TStringField
      FieldName = 'A_SELF_PROD_CD'
      Size = 1
    end
    object CDSet1A_PUBL_EFT: TStringField
      FieldName = 'A_PUBL_EFT'
      Size = 3
    end
    object CDSet1A_SNUH_EFT: TStringField
      FieldName = 'A_SNUH_EFT'
      Size = 6
    end
    object CDSet1A_USE_DEPT_STCK_FLG: TStringField
      FieldName = 'A_USE_DEPT_STCK_FLG'
      Size = 1
    end
    object CDSet1A_MGT_CLS: TStringField
      FieldName = 'A_MGT_CLS'
      Size = 1
    end
    object CDSet1B_MAKER_NM: TStringField
      FieldName = 'B_MAKER_NM'
      Size = 40
    end
    object CDSet1C_VENDOR_NM: TStringField
      FieldName = 'C_VENDOR_NM'
      Size = 60
    end
    object CDSet1D_MON_AVR_USE: TBCDField
      FieldName = 'D_MON_AVR_USE'
      Precision = 12
      Size = 2
    end
    object CDSet1D_PROT_STCK: TBCDField
      FieldName = 'D_PROT_STCK'
      Precision = 12
      Size = 2
    end
    object CDSet1D_SOME_STCK: TBCDField
      FieldName = 'D_SOME_STCK'
      Precision = 12
      Size = 2
    end
    object CDSet1USE_UNT: TStringField
      FieldName = 'USE_UNT'
      Size = 4
    end
    object CDSet1USE_CONV_QTY: TBCDField
      FieldName = 'USE_CONV_QTY'
      Precision = 10
      Size = 0
    end
    object CDSet1AFTER_MTR_YN: TStringField
      FieldName = 'AFTER_MTR_YN'
      Size = 1
    end
    object CDSet1lupInsNm: TStringField
      FieldKind = fkLookup
      FieldName = 'lupInsNm'
      LookupDataSet = DM0.CDS160
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'A_INS_CLS'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1lupMgtNm: TStringField
      FieldKind = fkLookup
      FieldName = 'lupMgtNm'
      LookupDataSet = DM0.CDS179
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'A_MGT_CLS'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1lupFrmNm: TStringField
      FieldKind = fkLookup
      FieldName = 'lupFrmNm'
      LookupDataSet = DM0.CDS158
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'A_FRM_CLS'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1lupDrugNm: TStringField
      FieldKind = fkLookup
      FieldName = 'lupDrugNm'
      LookupDataSet = DM0.CDS165
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'A_DRUG_CLS'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1lupSnuhNm: TStringField
      FieldKind = fkLookup
      FieldName = 'lupSnuhNm'
      LookupDataSet = DM0.CDS173
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'A_SNUH_EFT'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1lupPublNm: TStringField
      FieldKind = fkLookup
      FieldName = 'lupPublNm'
      LookupDataSet = DM0.CDS172
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'A_PUBL_EFT'
      LookupCache = True
      Size = 50
      Lookup = True
    end
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      ' select  /*+index(GEBFCSTT pk_GEBFCSTT)*/'
      '         ASSET_CLS'
      '        , MTR_CD'
      '        , MTR_SUBCD'
      '        , CONT_DTE'
      '        , VENDOR_CD'
      '        , MAKER_CD'
      '        , CONT_PRC'
      '        , SDTE'
      '        , EDTE'
      '   from  GEBFCSTT')
    Left = 272
    Top = 376
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_SUBCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select A.MAKER_CD   A_MAKER_CD,'
      'B.MAKER_NM   B_MAKER_NM'
      'from GEDRGCPT A, GEMANCOT B'
      'where A.MAKER_CD  = B.MAKER_CD'
      'and A.ASSET_CLS = :I_ASSET_CLS'
      'and A.MTR_CD    = :I_MTR_CD'
      'and A.MTR_SUBCD = :I_MTR_SUBCD')
    Left = 280
    Top = 440
  end
end
