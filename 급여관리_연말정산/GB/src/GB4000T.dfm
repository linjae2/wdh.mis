object GB4000S: TGB4000S
  Left = 408
  Top = 217
  BorderStyle = bsSingle
  Caption = 'GB4000S-'#44553#50668#45572#51201'MASTER '#44288#47532
  ClientHeight = 342
  ClientWidth = 499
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
  object gbx_Print: TGroupBox
    Left = 0
    Top = 77
    Width = 499
    Height = 213
    Align = alClient
    Caption = #52636'  '#47141
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    Visible = False
    object Label4: TLabel
      Left = 16
      Top = 16
      Width = 56
      Height = 13
      Caption = #52636#47141#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object sped_Year2: TSpinEdit
      Left = 76
      Top = 12
      Width = 57
      Height = 22
      EditorEnabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 3000
      MinValue = 1900
      ParentFont = False
      TabOrder = 0
      Value = 1998
    end
    object gbx_1200B: TGroupBox
      Left = 6
      Top = 35
      Width = 485
      Height = 131
      Caption = #52636#47141#49692' '#49440#53469
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object Label8: TLabel
        Left = 324
        Top = 84
        Width = 126
        Height = 13
        Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
      end
      object Label9: TLabel
        Left = 81
        Top = 81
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
      object Label11: TLabel
        Left = 159
        Top = 81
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
        Left = 237
        Top = 81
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
        Left = 15
        Top = 33
        Width = 80
        Height = 17
        Hint = 'JOBTYPE_CD'
        Caption = #51649'    '#51333
        TabOrder = 0
        OnClick = cbx_Jobtype_CdClick
      end
      object cbx_Nm: TCheckBox
        Left = 198
        Top = 33
        Width = 80
        Height = 17
        Hint = 'NM'
        Caption = #49457'    '#47749
        TabOrder = 3
        OnClick = cbx_Jobtype_CdClick
      end
      object cbx_Id: TCheckBox
        Left = 106
        Top = 33
        Width = 80
        Height = 17
        Hint = 'ID'
        Caption = #44060#51064#48264#54840
        TabOrder = 2
        OnClick = cbx_Jobtype_CdClick
      end
      object pn_Seq1: TPanel
        Left = 18
        Top = 78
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
        TabOrder = 5
      end
      object pn_Seq2: TPanel
        Left = 96
        Top = 78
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
        TabOrder = 6
      end
      object pn_Seq3: TPanel
        Left = 174
        Top = 78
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
        TabOrder = 7
      end
      object cbx_Cost_Unt_CD: TCheckBox
        Left = 383
        Top = 33
        Width = 80
        Height = 17
        Hint = 'COST_UNT_CD'
        Caption = #54924#44228#45800#50948
        TabOrder = 1
        OnClick = cbx_Jobtype_CdClick
      end
      object cbx_New_Pystep: TCheckBox
        Left = 291
        Top = 33
        Width = 80
        Height = 17
        Hint = 'NEW_PYSTEP'
        Caption = #54840'    '#48393
        TabOrder = 4
        OnClick = cbx_Jobtype_CdClick
      end
      object pn_Seq4: TPanel
        Left = 252
        Top = 78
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
        TabOrder = 8
      end
    end
    object bbt_Preview: TBitBtn
      Left = 194
      Top = 170
      Width = 91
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
    object bbt_1200R: TBitBtn
      Left = 290
      Top = 170
      Width = 91
      Height = 34
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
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
    object bbt_Cancel: TBitBtn
      Left = 386
      Top = 170
      Width = 91
      Height = 34
      Caption = #49440#53469#52712#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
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
  end
  object gbx_Money: TGroupBox
    Left = 0
    Top = 77
    Width = 499
    Height = 213
    Align = alClient
    Caption = #45572'  '#51201
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object Label1: TLabel
      Left = 114
      Top = 20
      Width = 56
      Height = 13
      Caption = #52376#47532#45380#50900
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 336
      Top = 20
      Width = 7
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 240
      Top = 20
      Width = 14
      Height = 13
      Caption = #45380
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 396
      Top = 20
      Width = 14
      Height = 13
      Caption = #50900
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 318
      Top = 20
      Width = 14
      Height = 13
      Caption = #50900
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object bbt_Act: TBitBtn
      Left = 410
      Top = 9
      Width = 82
      Height = 34
      Caption = #45572#51201#52376#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_ActClick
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
    object DBGEH_CNT: TDBGridEH
      Left = 136
      Top = 44
      Width = 358
      Height = 169
      Color = clSilver
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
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
          FieldName = 'Lu_JobNm'
          Title.Alignment = taCenter
          Title.Caption = #51649'  '#51333
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 107
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'CNT_TOT'
          Title.Alignment = taCenter
          Title.Caption = #52509#51064#50896
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 60
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'CNT_M'
          Title.Alignment = taCenter
          Title.Caption = #45224#51088#51064#50896
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 60
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'CNT_F'
          Title.Alignment = taCenter
          Title.Caption = #50668#51088#51064#50896
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 60
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object sped_Year1: TSpinEdit
      Left = 180
      Top = 16
      Width = 55
      Height = 22
      EditorEnabled = False
      MaxValue = 3000
      MinValue = 1900
      TabOrder = 2
      Value = 1999
    end
    object sped_MonFrom: TSpinEdit
      Left = 270
      Top = 16
      Width = 43
      Height = 22
      EditorEnabled = False
      MaxValue = 12
      MinValue = 1
      TabOrder = 3
      Value = 1
    end
    object sped_MonTo: TSpinEdit
      Left = 348
      Top = 16
      Width = 43
      Height = 22
      EditorEnabled = False
      MaxValue = 12
      MinValue = 1
      TabOrder = 4
      Value = 12
    end
    object GroupBox1: TGroupBox
      Left = 2
      Top = 40
      Width = 133
      Height = 174
      Caption = #52376#47532#44208#44284
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      object Label10: TLabel
        Left = 18
        Top = 25
        Width = 42
        Height = 13
        Caption = #51068#48152#51649
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 18
        Top = 55
        Width = 42
        Height = 13
        Caption = #51204#44277#51032
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 18
        Top = 82
        Width = 42
        Height = 13
        Caption = #44368#49688#51649
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 18
        Top = 108
        Width = 42
        Height = 13
        Caption = #45800#49884#44036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 18
        Top = 135
        Width = 42
        Height = 13
        Caption = #54633'  '#44228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object pn_1: TPanel
        Left = 66
        Top = 23
        Width = 50
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 5
        Caption = '0'
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object pn_2: TPanel
        Left = 66
        Top = 51
        Width = 50
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 5
        Caption = '0'
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object pn_3: TPanel
        Left = 66
        Top = 78
        Width = 50
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 5
        Caption = '0'
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object pn_4: TPanel
        Left = 66
        Top = 105
        Width = 50
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 5
        Caption = '0'
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object pn_5: TPanel
        Left = 66
        Top = 132
        Width = 50
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 5
        Caption = '0'
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
    end
    object Memo1: TMemo
      Left = 160
      Top = 144
      Width = 297
      Height = 65
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 6
      Visible = False
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 290
    Width = 499
    Height = 52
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
      Left = 409
      Top = 9
      Width = 82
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
  object rg_WorkSel: TRadioGroup
    Left = 0
    Top = 0
    Width = 499
    Height = 39
    Align = alTop
    Caption = #51089#50629#49440#53469
    Columns = 2
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      #44553#50668#44552#50529' '#45572#51201#52376#47532
      #44553#50668' '#45572#51201#54637#47785#47749#49464#49436' '#52636#47141)
    ParentFont = False
    TabOrder = 1
    OnClick = rg_WorkSelClick
  end
  object rg_Jobtype1: TRadioGroup
    Left = 0
    Top = 39
    Width = 499
    Height = 38
    Align = alTop
    Caption = #45824#49345#51649#51333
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
    TabOrder = 4
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 326
    Top = 162
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 324
    Top = 110
    object CDSet1Lu_JobNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1CNT_TOT: TIntegerField
      FieldName = 'CNT_TOT'
    end
    object CDSet1CNT_M: TIntegerField
      FieldName = 'CNT_M'
    end
    object CDSet1CNT_F: TIntegerField
      FieldName = 'CNT_F'
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 64
    Top = 64
  end
end
