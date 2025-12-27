object GB5410S: TGB5410S
  Left = 178
  Top = 266
  BorderStyle = bsSingle
  Caption = 'GB5410S-'#50672#47568#51221#49328#50857' '#50896#52380#51669#49688#50689#49688#51613' '#52636#47141
  ClientHeight = 292
  ClientWidth = 850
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 91
    Top = 82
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
  object gbx_ReAdjmt_Id: TGroupBox
    Left = 0
    Top = 108
    Width = 648
    Height = 132
    Caption = #44060#51064#48324' '#52376#47532
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    Visible = False
    object pn_PersonAct: TPanel
      Left = 2
      Top = 15
      Width = 644
      Height = 41
      Align = alTop
      BevelOuter = bvLowered
      TabOrder = 0
      object lb_Id: TLabel
        Left = 9
        Top = 10
        Width = 76
        Height = 22
        Alignment = taCenter
        AutoSize = False
        Caption = #44060#51064#48264#54840
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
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
      object ed_Id2: TEdit
        Left = 87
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
        TabOrder = 3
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
    end
    object DBGrid1: TDBGrid
      Left = 2
      Top = 56
      Width = 644
      Height = 74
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
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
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
  end
  object gbx_1310B: TGroupBox
    Left = 0
    Top = 91
    Width = 850
    Height = 132
    Align = alBottom
    Caption = #52636#47141#49692' '#49440#53469
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    object lb_PrintSort: TLabel
      Left = 251
      Top = 84
      Width = 126
      Height = 13
      Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lb_Temp2: TLabel
      Left = 91
      Top = 82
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
    object Label1: TLabel
      Left = 8
      Top = 17
      Width = 76
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label4: TLabel
      Left = 171
      Top = 83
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
      Left = 753
      Top = 35
      Width = 80
      Height = 17
      Hint = 'A.JOBTYPE_CD'
      Caption = #51649'    '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Visible = False
      OnClick = cbx_Jobtype_CdClick
    end
    object cbx_Id: TCheckBox
      Left = 187
      Top = 43
      Width = 80
      Height = 17
      Hint = 'A.ID'
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = cbx_Jobtype_CdClick
    end
    object pn_Seq4: TPanel
      Left = 763
      Top = 63
      Width = 62
      Height = 21
      Hint = 'A.JOBTYPE_CD'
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
      Visible = False
    end
    object pn_Seq1: TPanel
      Left = 28
      Top = 79
      Width = 62
      Height = 21
      Hint = 'DEPT_NM'
      BevelInner = bvLowered
      BevelOuter = bvNone
      Caption = #48512'    '#49436
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object pn_Seq2: TPanel
      Left = 106
      Top = 79
      Width = 62
      Height = 21
      Hint = 'A.NM'
      BevelInner = bvLowered
      BevelOuter = bvNone
      Caption = #49457' '#47749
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
      Left = 12
      Top = 43
      Width = 80
      Height = 17
      Hint = 'DEPT_NM'
      Caption = #48512'    '#49436
      Checked = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 5
      OnClick = cbx_Jobtype_CdClick
    end
    object cbx_Cost_Unt_Cd: TCheckBox
      Left = 359
      Top = 43
      Width = 80
      Height = 17
      Hint = 'A.SEQ1,SEQ2,SEQ3,SEQ4,SEQ5,SEQ6'
      Caption = #54924#44228#45800#50948
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Visible = False
      OnClick = cbx_Jobtype_CdClick
    end
    object cbx_Ssn: TCheckBox
      Left = 104
      Top = 43
      Width = 80
      Height = 17
      Hint = 'A.NM'
      Caption = #49457' '#47749
      Checked = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 7
      OnClick = cbx_Jobtype_CdClick
    end
    object bbt_Cancel: TBitBtn
      Left = 516
      Top = 39
      Width = 85
      Height = 34
      Caption = #49440#53469#52712#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = bbt_CancelClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object ed_Id: TEdit
      Left = 86
      Top = 17
      Width = 83
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 8
      ParentFont = False
      TabOrder = 9
    end
    object pn_Seq3: TPanel
      Left = 186
      Top = 79
      Width = 62
      Height = 21
      Hint = 'A.ID'
      BevelInner = bvLowered
      BevelOuter = bvNone
      Caption = #44060#51064#48264#54840
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 223
    Width = 850
    Height = 50
    Align = alBottom
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object bbt_Exit: TBitBtn
      Left = 718
      Top = 9
      Width = 95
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
    object bbt_Print: TBitBtn
      Left = 623
      Top = 9
      Width = 95
      Height = 34
      Caption = #51064#49604'(&P)'
      TabOrder = 1
      OnClick = bbt_PreviewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object bbt_Preview: TBitBtn
      Left = 528
      Top = 9
      Width = 95
      Height = 34
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_PreviewClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
        000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
        0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
        FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
        FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
        FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
        00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
      Spacing = 2
    end
    object BitBtn1: TBitBtn
      Left = 428
      Top = 9
      Width = 100
      Height = 34
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object rg_Jobtype: TRadioGroup
    Left = 0
    Top = 55
    Width = 850
    Height = 51
    Align = alTop
    Caption = #52636#47141#45824#49345' '#51649#51333
    Columns = 7
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      #51204#51649#51333
      #51068#48152#51649
      #51204#44277#51032
      #44368#49688#51649
      #45800#49884#44036'I'
      #45800#49884#44036'II'
      #51076#49345#48143#52489#53441#44368#49688)
    ParentFont = False
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 850
    Height = 55
    Align = alTop
    Caption = #52636#47141#51312#44148
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object Label2: TLabel
      Left = 598
      Top = 20
      Width = 132
      Height = 25
      Alignment = taCenter
      AutoSize = False
      Caption = #50896#52380#51669#49688#48372#44256#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object dtp_Rep_Dt: TDateTimePicker
      Left = 735
      Top = 22
      Width = 110
      Height = 21
      Date = 36167.722294328710000000
      Time = 36167.722294328710000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object GroupBox2: TGroupBox
      Left = 6
      Top = 15
      Width = 587
      Height = 34
      TabOrder = 1
      object Label5: TLabel
        Left = 6
        Top = 11
        Width = 66
        Height = 17
        Alignment = taCenter
        AutoSize = False
        Caption = #51221#49328#51068#51088
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object rb_all: TRadioButton
        Left = 224
        Top = 13
        Width = 105
        Height = 17
        Caption = #51221#49328#45380#46020' '#51204#52404
        Checked = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        TabStop = True
        OnClick = rb_allClick
      end
      object rb_date: TRadioButton
        Left = 339
        Top = 13
        Width = 94
        Height = 17
        Caption = #51221#49328#51068#51088#48324
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = rb_dateClick
      end
      object rb_mid: TRadioButton
        Left = 434
        Top = 13
        Width = 143
        Height = 17
        Caption = #51221#49328#45380#46020' '#51473#44036#51221#49328
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = rb_midClick
      end
      object dtp_Adj_Dt: TDateTimePicker
        Left = 76
        Top = 11
        Width = 110
        Height = 21
        Date = 36167.722294328710000000
        Time = 36167.722294328710000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 3
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 273
    Width = 850
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 360
    Top = 112
    Width = 345
    Height = 97
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 6
    Visible = False
  end
  object DS_Id: TDataSource
    DataSet = CDSet_Id
    Left = 157
    Top = 231
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 61
    Top = 231
  end
  object CDSet_Id: TADOQuery
    Parameters = <>
    Left = 125
    Top = 231
    object CDSet_IdID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 7
      FieldName = 'ID'
    end
    object CDSet_IdNM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet_IdLu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_IdLu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet_IdNEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_IdIN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_IdLu_CostUntCd: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntCd'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet_IdLu_Lg_Jobtype: TStringField
      DisplayLabel = #54028#53944#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'Lu_Lg_Jobtype'
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      Lookup = True
    end
    object CDSet_IdJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Visible = False
    end
    object CDSet_IdJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Visible = False
    end
    object CDSet_IdPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Visible = False
    end
    object CDSet_IdCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Visible = False
    end
    object CDSet_IdSSN: TStringField
      FieldName = 'SSN'
    end
  end
  object CDSet2: TADOQuery
    Parameters = <>
    Left = 32
    Top = 231
    object CDSet2ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 7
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
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet2Lu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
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
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet2Lu_Lg_Jobtype: TStringField
      DisplayLabel = #54028#53944#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'Lu_Lg_Jobtype'
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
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
    object CDSet2SSN: TStringField
      FieldName = 'SSN'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 93
    Top = 231
  end
end
