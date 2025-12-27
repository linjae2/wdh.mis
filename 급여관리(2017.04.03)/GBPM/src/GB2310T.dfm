object GB2310S: TGB2310S
  Left = 426
  Top = 182
  BorderStyle = bsSingle
  Caption = 'GB2310S-'#44553#50668'DATA '#54637#47785#48324' '#44552#50529' '#48320#44221
  ClientHeight = 523
  ClientWidth = 572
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
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object stgd_List: TStringGrid
    Left = 0
    Top = 220
    Width = 572
    Height = 240
    TabStop = False
    Align = alClient
    ColCount = 4
    DefaultRowHeight = 19
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 4
    OnKeyPress = stgd_ListKeyPress
    OnSelectCell = stgd_ListSelectCell
    ColWidths = (
      73
      129
      170
      164)
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 141
    Width = 572
    Height = 79
    Align = alTop
    Caption = '< '#48320#44221#54637#47785' >'
    Ctl3D = True
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 0
    DesignSize = (
      572
      79)
    object Label3: TLabel
      Left = 11
      Top = 18
      Width = 60
      Height = 13
      Caption = #44553#50668#54637#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 424
      Top = 25
      Width = 132
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #51068#44292' '#48320#44221' '#44552#50529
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
    object Label85: TLabel
      Left = 11
      Top = 52
      Width = 60
      Height = 13
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cb_Item: TComboBox
      Left = 75
      Top = 14
      Width = 224
      Height = 21
      Style = csDropDownList
      DropDownCount = 30
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 1
      OnChange = cb_ItemChange
      Items.Strings = (
        ' 1 - '#48376#48393'100%                                                '
        ' 2 - '#48376#48393'                                                    '
        ' 3 - '#51649#52293#49688#45817'                                                '
        ' 4 - '#51649#47924#49688#45817'                                                '
        ' 5 - '#51652#47308#49688#45817'                                                '
        ' 6 - '#51648#51221#51652#47308#49688#45817'                                            '
        ' 7 - '#44592#49696#49688#45817'                                                '
        ' 8 - '#52636#45225#49688#45817'                                                '
        ' 9 - '#48324#51221#49688#45817'                                                '
        '10 - '#44048#49324#49688#45817'                                                '
        '11 - '#48708#49436#49688#45817'                                                '
        '12 - '#48152#51109#49688#45817'                                                '
        '13 - '#51221#50529#49688#45817'                                                '
        '14 - '#51109#44592#44540#49549#49688#45817'                                            '
        '15 - '#44032#44228#48372#51312#49688#45817'                                            '
        '16 - '#44553#49885#48372#51312#48708'                                              '
        '17 - '#44368#53685#48372#51312#48708'                                              '
        '18 - '#44032#51313#49688#45817'                                                '
        '19 - '#50948#54744#49688#45817'                                                '
        '20 - '#45824#50864#49688#45817'                                                '
        '21 - '#45824#48124#51648#50896#48708'                                              '
        '22 - '#48372#44148#49688#45817'                                                '
        '23 - '#44592#53440#49688#45817'                                                '
        '24 - '#44048#51221#49688#45817'                                                '
        '25 - '#44592#53440#51648#44553'2                                               '
        '26 - '#51473#44256#54617#51088#44552'                                              '
        '27 - '#45824#54617#54617#48708#48372#51312'                                            '
        '28 - '#50629#47924#48372#51312#48708'                                              '
        '29 - '#55092#51068#44540#47924#49688#45817'                                            '
        '30 - '#49884#44036#50808#49688#45817'                                              '
        '31 - '#50556#44036#44540#47924#49688#45817'                                            '
        '32 - '#53685#49345#50556#44540#49688#45817'                                            '
        '33 - '#49884#44036#51228#49884#44036#44553'                                            '
        '34 - '#49884#44036#51228#65327#65332#49688#45817'                                          '
        '35 - '#49345#50668#44552'                                                  '
        '36 - '#53945#48324#49345#50668#44552'                                              '
        '37 - '#44032#44228#51648#50896#48708'                                              '
        '38 - '#51221#44540#49688#45817'                                                '
        '39 - '#49457#44284#44553'                                                  '
        '40 - '#50672#50900#52264#49688#45817'                                              '
        '41 - '#44553#50668#44049#44540#49464'                                              '
        '42 - '#44553#50668#49464#50529#44277#51228'                                            '
        '43 - '#44553#50668#44592#44552#52636#50672#44552'                                          '
        '44 - '#44049#44540#49464#51669#49688#50529'                                            '
        '45 - '#44553#50668#51452#48124#49464'                                              '
        '46 - '#49345#50668#44049#44540#49464'                                              '
        '47 - '#49345#50668#49464#50529#44277#51228'                                            '
        '48 - '#49345#50668#44592#44552#52636#50672'                                            '
        '49 - '#49345#50668#44049#44540#49464#51669#49688'                                          '
        '50 - '#49345#50668#51452#48124#49464'                                              '
        '51 - '#51116#54805#51200#52629'                                                '
        '52 - '#44540#47196#51088#51109#44592#51200#52629'                                          '
        '53 - '#45453#50612#52492#53945#48324#49464'                                            '
        '54 - '#48708#44284#49464'                                                  '
        '55 - '#44368#50896#44277#51228#44552'                                              '
        '56 - '#44368#50896#44277#51228#45824#52636'                                            '
        '57 - '#44397#48124#50672#44552'                                                '
        '58 - '#51032#47308#48372#54744#47308'                                              '
        '59 - '#47560#51012#44552#44256#49345#54872'                                            '
        '60 - '#45432#51312#54924#48708'                                                '
        '61 - '#44592#49689#49324#48708'                                                '
        '62 - '#51109#44592#48156#51204#44592#44552'                                            '
        '63 - '#44036#54840#54801#54924#48708'                                              '
        '64 - '#54632#49688#54924#48708'                                                '
        '65 - '#51452#52264#50836#44552'                                                '
        '66 - '#51008#54665#45824#52636#49345#54872'                                            '
        '67 - '#44592#48512#44552'                                                  '
        '68 - '#44592#53440#53580#45768#49828
        '69 - '#52264#50529#48372#51204#44552'                                              '
        '70 - '#49345#51312#54924#48708
        '71 - '#44592#53440#44277#51228#44552#50529'                                            '
        '72 - '#49373#55092#44277#51228'                                             '
        '73 - '#51221#49328#50696#52824#44552'                                              '
        '74 - '#46020#49436#51105#51648#45824'                                              '
        '75 - '#44256#50857#48372#54744'                                                '
        '76 - '#49328#51116#48372#54744'                                                '
        '77 - '#44277#51228#50529#44228'                                                '
        '78 - '#44553#50668#52509#50529'                                                '
        '79 - '#49892#49688#47161#50529'                                                '
        '80 - '#52292#44428#44032#50517#47448'                                              '
        '81 - '#45817#51649#48708'                                                  '
        '82 - '#47749#51208#55092#44032#48708'                                              '
        '83 - '#50672#44396#48372#51312#48708'                                              '
        '84 - '#44397#44256#44368#50896#48372#51312'                                            '
        '85 - '#51221#50529#44368#50977#51648#50896#48708'                                          '
        '86 - '#44368#51116#50672#44396#48708'                                              '
        '87 - '#44368#49688#51649#50672#44396#48708'                                            '
        '88 - '#44368#49688#51649#52824#44284#49457#44284#44553'                                        '
        '89 - '#47749#51208#44540#47924#49688#45817'                                            '
        '90 - '#48324#51221#51649#52293#49688#45817'                                            '
        '91 - '#48324#51221#50629#47924#48372#51312#49688#45817'                                        '
        '92 - '#48324#51221#51204#47928#51649#49688#45817'                                          '
        '93 - '#53685#49345#51076#44552'                                                '
        '94 - '#50556#44036#44032#49328#44552)
    end
    object ed_Money: TEdit
      Left = 424
      Top = 46
      Width = 133
      Height = 21
      Anchors = [akTop, akRight]
      BiDiMode = bdLeftToRight
      Ctl3D = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 999999999
      ParentBiDiMode = False
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 2
      OnExit = ed_MoneyExit
      OnKeyPress = ed_MoneyKeyPress
    end
    object bbt_Id_Insert: TBitBtn
      Left = 129
      Top = 43
      Width = 82
      Height = 30
      Caption = #44060#51064#52628#44032
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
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
    object bbt_Delete_Id: TBitBtn
      Left = 212
      Top = 43
      Width = 82
      Height = 30
      Caption = #44060#51064#49325#51228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_Delete_IdClick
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
    object ed_ID: TEdit
      Left = 76
      Top = 47
      Width = 49
      Height = 19
      AutoSize = False
      Ctl3D = True
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      TabOrder = 0
      OnExit = ed_IDExit
      OnKeyDown = ed_IDKeyDown
    end
    object bbt_Delete_All: TBitBtn
      Left = 295
      Top = 43
      Width = 82
      Height = 30
      Caption = #51204#52404#49325#51228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = bbt_Delete_AllClick
      Kind = bkRetry
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 572
    Height = 97
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 3
    object Label5: TLabel
      Left = 189
      Top = 68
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
    object Label7: TLabel
      Left = 376
      Top = 68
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
    object Label8: TLabel
      Left = 8
      Top = 68
      Width = 56
      Height = 13
      Caption = #44553#50668#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object rg_File: TRadioGroup
      Left = 8
      Top = 8
      Width = 223
      Height = 43
      Caption = '< '#44552#50529#48320#44221' FILE '#44396#48516' >'
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #50900#48324'DATA'
        #45572#51201'DATA')
      ParentFont = False
      TabOrder = 0
      OnClick = rg_FileClick
    end
    object rg_JobType: TRadioGroup
      Left = 236
      Top = 8
      Width = 328
      Height = 43
      Caption = '<'#48320#44221' '#45824#49345' '#51649#51333' >'
      Columns = 4
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
      ParentFont = False
      TabOrder = 1
      OnClick = rg_FileClick
    end
    object dblcbx_Pycd: TDBLookupComboBox
      Left = 248
      Top = 63
      Width = 120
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
      TabOrder = 2
      OnClick = rg_FileClick
    end
    object dblcbx_Hospi_Cls: TDBLookupComboBox
      Left = 436
      Top = 63
      Width = 120
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GBDMS.DataSource101
      ParentFont = False
      TabOrder = 3
      OnClick = rg_FileClick
    end
    object dtp_Pydt: TDateTimePicker
      Left = 69
      Top = 63
      Width = 110
      Height = 21
      Date = 36284.494093518520000000
      Time = 36284.494093518520000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 4
      OnClick = rg_FileClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 460
    Width = 572
    Height = 44
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object bbt_Exit: TBitBtn
      Left = 460
      Top = 7
      Width = 100
      Height = 30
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
    object bbt_Cancel: TBitBtn
      Left = 239
      Top = 7
      Width = 100
      Height = 30
      Caption = #52712#49548'(&R)'
      TabOrder = 1
      OnClick = bbt_CancelClick
      Kind = bkRetry
    end
    object bbt_Save: TBitBtn
      Left = 350
      Top = 7
      Width = 100
      Height = 30
      Caption = #51200#51109'(&S)'
      TabOrder = 2
      OnClick = bbt_SaveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
        7700333333337777777733333333008088003333333377F73377333333330088
        88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
        000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
        FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
        99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
    end
  end
  object Pnl_Progress: TPanel
    Left = 149
    Top = 261
    Width = 291
    Height = 61
    BevelInner = bvLowered
    BevelWidth = 2
    TabOrder = 2
    Visible = False
    object Label9: TLabel
      Left = 14
      Top = 12
      Width = 114
      Height = 13
      Caption = #52376#47532#51473#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PgBar: TProgressBar
      Left = 13
      Top = 32
      Width = 265
      Height = 16
      TabOrder = 0
    end
  end
  object gbx_mosalt: TGroupBox
    Left = 0
    Top = 97
    Width = 572
    Height = 44
    Align = alTop
    Caption = #50900#48324#44553#50668' '#48320#44221#49884' '#44228#49328' '#54637#47785
    TabOrder = 5
    object cbx_Change_Careins: TCheckBox
      Left = 142
      Top = 20
      Width = 78
      Height = 17
      Caption = #51032#47308#48372#54744
      TabOrder = 0
    end
    object cbx_Change_Npen: TCheckBox
      Left = 3
      Top = 20
      Width = 78
      Height = 17
      Caption = #44397#48124#50672#44552
      TabOrder = 1
    end
    object cbx_Change_Emp: TCheckBox
      Left = 281
      Top = 20
      Width = 78
      Height = 17
      Caption = #44256#50857#48372#54744
      TabOrder = 2
    end
    object cbx_Credit: TCheckBox
      Left = 420
      Top = 20
      Width = 78
      Height = 17
      Caption = #52292#44428#50517#47448
      TabOrder = 3
    end
  end
  object Memo1: TMemo
    Left = 56
    Top = 344
    Width = 297
    Height = 81
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 6
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 504
    Width = 572
    Height = 19
    Panels = <>
  end
  object lb_List: TListBox
    Left = 376
    Top = 136
    Width = 161
    Height = 305
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    ItemHeight = 13
    TabOrder = 8
  end
  object DS2: TDataSource
    DataSet = CDSet1
    Left = 81
    Top = 284
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 40
    Top = 280
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1PYMT_HUND: TFloatField
      FieldName = 'PYMT_HUND'
    end
    object CDSet1PYMT_BON: TFloatField
      FieldName = 'PYMT_BON'
    end
    object CDSet1DUTY_ALW: TFloatField
      FieldName = 'DUTY_ALW'
    end
    object CDSet1JOB_ALW: TFloatField
      FieldName = 'JOB_ALW'
    end
    object CDSet1TRT_ALW: TFloatField
      FieldName = 'TRT_ALW'
    end
    object CDSet1PRTRT_ALW: TFloatField
      FieldName = 'PRTRT_ALW'
    end
    object CDSet1TECH_ALW: TFloatField
      FieldName = 'TECH_ALW'
    end
    object CDSet1MNTR_ALW: TFloatField
      FieldName = 'MNTR_ALW'
    end
    object CDSet1SPEC_ALW: TFloatField
      FieldName = 'SPEC_ALW'
    end
    object CDSet1AUDT_ALW: TFloatField
      FieldName = 'AUDT_ALW'
    end
    object CDSet1SEC_ALW: TFloatField
      FieldName = 'SEC_ALW'
    end
    object CDSet1LDR_ALW: TFloatField
      FieldName = 'LDR_ALW'
    end
    object CDSet1FXMN_ALW: TFloatField
      FieldName = 'FXMN_ALW'
    end
    object CDSet1LTERM_ALW: TFloatField
      FieldName = 'LTERM_ALW'
    end
    object CDSet1LVSPRT_ALW: TFloatField
      FieldName = 'LVSPRT_ALW'
    end
    object CDSet1MEAL_SPRT_M: TFloatField
      FieldName = 'MEAL_SPRT_M'
    end
    object CDSet1TRAF_SPRT_M: TFloatField
      FieldName = 'TRAF_SPRT_M'
    end
    object CDSet1FAMLY_ALW: TFloatField
      FieldName = 'FAMLY_ALW'
    end
    object CDSet1DNGR_ALW: TFloatField
      FieldName = 'DNGR_ALW'
    end
    object CDSet1DWOO_ALW: TFloatField
      FieldName = 'DWOO_ALW'
    end
    object CDSet1OTH1_ALW: TFloatField
      FieldName = 'OTH1_ALW'
    end
    object CDSet1OTH2_ALW: TFloatField
      FieldName = 'OTH2_ALW'
    end
    object CDSet1OTH3_ALW: TFloatField
      FieldName = 'OTH3_ALW'
    end
    object CDSet1OTHER_PY1: TFloatField
      FieldName = 'OTHER_PY1'
    end
    object CDSet1OTHER_PY2: TFloatField
      FieldName = 'OTHER_PY2'
    end
    object CDSet1TEEN_FEE: TFloatField
      FieldName = 'TEEN_FEE'
    end
    object CDSet1UNIV_SPRT: TFloatField
      FieldName = 'UNIV_SPRT'
    end
    object CDSet1PRMT_ALW: TFloatField
      FieldName = 'PRMT_ALW'
    end
    object CDSet1HOLI_ALW: TFloatField
      FieldName = 'HOLI_ALW'
    end
    object CDSet1OT_ALW: TFloatField
      FieldName = 'OT_ALW'
    end
    object CDSet1NGT_ALW: TFloatField
      FieldName = 'NGT_ALW'
    end
    object CDSet1NNGT_ALW: TFloatField
      FieldName = 'NNGT_ALW'
    end
    object CDSet1PTM_PTMPY: TFloatField
      FieldName = 'PTM_PTMPY'
    end
    object CDSet1PTM_OTPY: TFloatField
      FieldName = 'PTM_OTPY'
    end
    object CDSet1BNS: TFloatField
      FieldName = 'BNS'
    end
    object CDSet1SPC_BNS: TFloatField
      FieldName = 'SPC_BNS'
    end
    object CDSet1PTRAIN_MN: TFloatField
      FieldName = 'PTRAIN_MN'
    end
    object CDSet1ATT_ALW: TFloatField
      FieldName = 'ATT_ALW'
    end
    object CDSet1INCNTIV: TFloatField
      FieldName = 'INCNTIV'
    end
    object CDSet1NOREST_ALW: TFloatField
      FieldName = 'NOREST_ALW'
    end
    object CDSet1PY_GATAX: TFloatField
      FieldName = 'PY_GATAX'
    end
    object CDSet1PY_TAX_D: TFloatField
      FieldName = 'PY_TAX_D'
    end
    object CDSet1PY_FUND_MN: TFloatField
      FieldName = 'PY_FUND_MN'
    end
    object CDSet1PY_GATAX_C: TFloatField
      FieldName = 'PY_GATAX_C'
    end
    object CDSet1PY_RES_TAX: TFloatField
      FieldName = 'PY_RES_TAX'
    end
    object CDSet1BNS_GATAX: TFloatField
      FieldName = 'BNS_GATAX'
    end
    object CDSet1BNS_TAX_D: TFloatField
      FieldName = 'BNS_TAX_D'
    end
    object CDSet1BNS_FUND_MN: TFloatField
      FieldName = 'BNS_FUND_MN'
    end
    object CDSet1BNS_GATAX_C: TFloatField
      FieldName = 'BNS_GATAX_C'
    end
    object CDSet1BNS_RES_TAX: TFloatField
      FieldName = 'BNS_RES_TAX'
    end
    object CDSet1JAEH_SVG: TFloatField
      FieldName = 'JAEH_SVG'
    end
    object CDSet1WKER_SVG: TFloatField
      FieldName = 'WKER_SVG'
    end
    object CDSet1RURAL_TAX: TFloatField
      FieldName = 'RURAL_TAX'
    end
    object CDSet1EXEMPT: TFloatField
      FieldName = 'EXEMPT'
    end
    object CDSet1TEACH_MN: TFloatField
      FieldName = 'TEACH_MN'
    end
    object CDSet1TEACH_LND: TFloatField
      FieldName = 'TEACH_LND'
    end
    object CDSet1NPEN_MONY: TFloatField
      FieldName = 'NPEN_MONY'
    end
    object CDSet1CAREINS_MN: TFloatField
      FieldName = 'CAREINS_MN'
    end
    object CDSet1VILBNK_RPY: TFloatField
      FieldName = 'VILBNK_RPY'
    end
    object CDSet1UNFEE_DED: TFloatField
      FieldName = 'UNFEE_DED'
    end
    object CDSet1DON_DED: TFloatField
      FieldName = 'DON_DED'
    end
    object CDSet1LFUND_DED: TFloatField
      FieldName = 'LFUND_DED'
    end
    object CDSet1ASCN_DED: TFloatField
      FieldName = 'ASCN_DED'
    end
    object CDSet1HAMSU_DED: TFloatField
      FieldName = 'HAMSU_DED'
    end
    object CDSet1PARKI_DED: TFloatField
      FieldName = 'PARKI_DED'
    end
    object CDSet1BNKLN_DED: TFloatField
      FieldName = 'BNKLN_DED'
    end
    object CDSet1DONAT_MONY: TFloatField
      FieldName = 'DONAT_MONY'
    end
    object CDSet1OTH_TENNIS: TFloatField
      FieldName = 'OTH_TENNIS'
    end
    object CDSet1OTH_DR: TFloatField
      FieldName = 'OTH_DR'
    end
    object CDSet1OTH_INLAB: TFloatField
      FieldName = 'OTH_INLAB'
    end
    object CDSet1OTH_D_MN1: TFloatField
      FieldName = 'OTH_D_MN1'
    end
    object CDSet1OTH_D_MN2: TFloatField
      FieldName = 'OTH_D_MN2'
    end
    object CDSet1DEPOSIT: TFloatField
      FieldName = 'DEPOSIT'
    end
    object CDSet1BOOK_MAGA: TFloatField
      FieldName = 'BOOK_MAGA'
    end
    object CDSet1EMP_INS: TFloatField
      FieldName = 'EMP_INS'
    end
    object CDSet1INDI_INS: TFloatField
      FieldName = 'INDI_INS'
    end
    object CDSet1D_MONY_SUM: TFloatField
      FieldName = 'D_MONY_SUM'
    end
    object CDSet1PY_T_SUM: TFloatField
      FieldName = 'PY_T_SUM'
    end
    object CDSet1NETINCOM: TFloatField
      FieldName = 'NETINCOM'
    end
    object CDSet1CREDIT_FS: TFloatField
      FieldName = 'CREDIT_FS'
    end
    object CDSet1ONWTCH_MN: TFloatField
      FieldName = 'ONWTCH_MN'
    end
    object CDSet1TVAC_BON: TFloatField
      FieldName = 'TVAC_BON'
    end
    object CDSet1RSRCH_ALW: TFloatField
      FieldName = 'RSRCH_ALW'
    end
    object CDSet1NT_TEACH_S: TFloatField
      FieldName = 'NT_TEACH_S'
    end
    object CDSet1FX_EDU_S: TFloatField
      FieldName = 'FX_EDU_S'
    end
    object CDSet1TEXT_RSRCH: TFloatField
      FieldName = 'TEXT_RSRCH'
    end
    object CDSet1PROF_RSRCH: TFloatField
      FieldName = 'PROF_RSRCH'
    end
    object CDSet1PROF_DENBN: TFloatField
      FieldName = 'PROF_DENBN'
    end
    object CDSet1TVAC_WKALW: TFloatField
      FieldName = 'TVAC_WKALW'
    end
    object CDSet1SP_C_ALW: TFloatField
      FieldName = 'SP_C_ALW'
    end
    object CDSet1SP_P_ALW: TFloatField
      FieldName = 'SP_P_ALW'
    end
    object CDSet1SP_E_ALW: TFloatField
      FieldName = 'SP_E_ALW'
    end
    object CDSet1NORMAL_SAL: TFloatField
      FieldName = 'NORMAL_SAL'
    end
    object CDSet1COO_TRT_ALW: TFloatField
      FieldName = 'COO_TRT_ALW'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
  end
end
