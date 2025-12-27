object GB2520S: TGB2520S
  Left = 701
  Top = 148
  BorderStyle = bsSingle
  Caption = 'GB2520S_'#44553#50668#47749#49464#49436' '#52636#47141
  ClientHeight = 466
  ClientWidth = 571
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
  object Panel4: TPanel
    Left = 0
    Top = 190
    Width = 571
    Height = 162
    Align = alClient
    TabOrder = 5
    object pn_Cost: TPanel
      Left = 1
      Top = 50
      Width = 569
      Height = 101
      BevelOuter = bvLowered
      TabOrder = 2
      Visible = False
      object Label8: TLabel
        Left = 79
        Top = 50
        Width = 90
        Height = 13
        Caption = #52293#51076#54924#44228#45800#50948
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Panel6: TPanel
        Left = 1
        Top = 1
        Width = 567
        Height = 18
        Align = alTop
        Alignment = taLeftJustify
        Caption = ' '#48512#49436#48324#47196' '#52636#47141#54616#49892#46416' '#48512#49436#47484' '#49440#53469#54616#49901#49884#50836
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object cbx_CostNm: TComboBox
        Left = 180
        Top = 46
        Width = 283
        Height = 21
        DropDownCount = 20
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnKeyPress = cbx_CostNmKeyPress
      end
    end
    object Panel7: TPanel
      Left = 1
      Top = 50
      Width = 569
      Height = 110
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      object gbx_1310B: TGroupBox
        Left = 0
        Top = 0
        Width = 452
        Height = 110
        Align = alLeft
        Caption = #52636#47141#49692' '#49440#53469
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object lb_PrintSort: TLabel
          Left = 270
          Top = 68
          Width = 126
          Height = 13
          Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
        end
        object lb_Temp1: TLabel
          Left = 104
          Top = 66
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
          Left = 182
          Top = 66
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
          Top = 27
          Width = 80
          Height = 17
          Hint = 'JOBTYPE_CD'
          Caption = #51649'    '#51333
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = cbx_Jobtype_CdClick
        end
        object cbx_Id: TCheckBox
          Left = 278
          Top = 27
          Width = 80
          Height = 17
          Hint = 'ID'
          Caption = #44060#51064#48264#54840
          TabOrder = 1
          OnClick = cbx_Jobtype_CdClick
        end
        object pn_Seq1: TPanel
          Left = 41
          Top = 63
          Width = 62
          Height = 21
          Hint = 'SERIALNO'
          BevelInner = bvLowered
          BevelOuter = bvNone
          Caption = #54924#44228#45800#50948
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
          Left = 119
          Top = 63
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
          TabOrder = 3
        end
        object pn_Seq3: TPanel
          Left = 197
          Top = 63
          Width = 62
          Height = 21
          Hint = 'DEPT_CD'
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
          TabOrder = 4
        end
        object cbx_New_Pystep: TCheckBox
          Left = 103
          Top = 27
          Width = 80
          Height = 17
          Hint = 'DEPT_CD'
          Caption = #48512'    '#49436
          Checked = True
          State = cbChecked
          TabOrder = 5
          OnClick = cbx_Jobtype_CdClick
        end
        object cbx_Cost_Unt_Cd: TCheckBox
          Left = 365
          Top = 27
          Width = 80
          Height = 17
          Hint = 'SERIALNO'
          Caption = #54924#44228#45800#50948
          Checked = True
          State = cbChecked
          TabOrder = 6
          OnClick = cbx_Jobtype_CdClick
        end
        object cbx_Ssn: TCheckBox
          Left = 190
          Top = 27
          Width = 80
          Height = 17
          Hint = 'NM'
          Caption = #49457' '#47749
          TabOrder = 7
          OnClick = cbx_Jobtype_CdClick
        end
      end
      object bbt_Cancel: TBitBtn
        Left = 474
        Top = 22
        Width = 85
        Height = 34
        Caption = #49440#53469#52712#49548
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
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
      object bbt_NmEdit: TBitBtn
        Left = 474
        Top = 70
        Width = 85
        Height = 34
        Caption = #54637#47785#49444#51221
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = bbt_NmEditClick
        Glyph.Data = {
          F2010000424DF201000000000000760000002800000024000000130000000100
          0400000000007C01000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333334433333
          3333333333388F3333333333000033334224333333333333338338F333333333
          0000333422224333333333333833338F33333333000033422222243333333333
          83333338F3333333000034222A22224333333338F33F33338F33333300003222
          A2A2224333333338F383F3338F33333300003A2A222A222433333338F8333F33
          38F33333000034A22222A22243333338833333F3338F333300004222A2222A22
          2433338F338F333F3338F3330000222A3A2224A22243338F3838F338F3338F33
          0000A2A333A2224A2224338F83338F338F3338F300003A33333A2224A2224338
          333338F338F3338F000033333333A2224A2243333333338F338F338F00003333
          33333A2224A2233333333338F338F83300003333333333A2224A333333333333
          8F338F33000033333333333A222433333333333338F338F30000333333333333
          A224333333333333338F38F300003333333333333A223333333333333338F8F3
          000033333333333333A3333333333333333383330000}
        NumGlyphs = 2
      end
    end
    object pn_Personal: TPanel
      Left = -23
      Top = 48
      Width = 569
      Height = 110
      BevelOuter = bvLowered
      TabOrder = 1
      Visible = False
      object lb_Jobtype: TLabel
        Left = 320
        Top = 47
        Width = 56
        Height = 13
        Caption = #51649'    '#51333
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object lb_PosrkCd: TLabel
        Left = 320
        Top = 69
        Width = 56
        Height = 13
        Caption = #51649'    '#44553
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object lb_NewPystep: TLabel
        Left = 154
        Top = 69
        Width = 56
        Height = 13
        Caption = #54840'    '#48393
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object lb_CostUntNm: TLabel
        Left = 154
        Top = 91
        Width = 56
        Height = 13
        Caption = #48512'    '#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object lb_Id: TLabel
        Left = 13
        Top = 26
        Width = 60
        Height = 13
        Caption = #44060#51064#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label81: TLabel
        Left = 154
        Top = 25
        Width = 56
        Height = 13
        Caption = #49457'    '#47749
      end
      object lb_Ssn: TLabel
        Left = 320
        Top = 25
        Width = 56
        Height = 13
        Caption = #51452#48124#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 154
        Top = 47
        Width = 56
        Height = 13
        Caption = #51077' '#49324' '#51068
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object ed_Id: TEdit
        Left = 76
        Top = 22
        Width = 53
        Height = 21
        CharCase = ecUpperCase
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        ParentFont = False
        TabOrder = 0
        OnChange = ed_IdChange
        OnExit = ed_IDExit
        OnKeyDown = ed_IDKeyDown
      end
      object bbt_Id: TBitBtn
        Left = 34
        Top = 51
        Width = 95
        Height = 25
        Caption = #44060#51064#54869#51064
        TabOrder = 1
        OnClick = bbt_IdClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          5000555555555555577755555555555550B0555555555555F7F7555555555550
          00B05555555555577757555555555550B3B05555555555F7F557555555555000
          3B0555555555577755755555555500B3B0555555555577555755555555550B3B
          055555FFFF5F7F5575555700050003B05555577775777557555570BBB00B3B05
          555577555775557555550BBBBBB3B05555557F555555575555550BBBBBBB0555
          55557F55FF557F5555550BB003BB075555557F577F5575F5555577B003BBB055
          555575F7755557F5555550BB33BBB0555555575F555557F555555507BBBB0755
          55555575FFFF7755555555570000755555555557777775555555}
        NumGlyphs = 2
      end
      object pn_Ssn: TPanel
        Left = 379
        Top = 21
        Width = 150
        Height = 21
        Alignment = taLeftJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object pn_Nm: TPanel
        Left = 213
        Top = 21
        Width = 88
        Height = 21
        Alignment = taLeftJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object pn_JobNm: TPanel
        Left = 379
        Top = 43
        Width = 150
        Height = 21
        Alignment = taLeftJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object pn_PosrkNm: TPanel
        Left = 379
        Top = 65
        Width = 150
        Height = 21
        Alignment = taLeftJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object pn_Pystep: TPanel
        Left = 213
        Top = 65
        Width = 40
        Height = 21
        Alignment = taLeftJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object pn_CostUntNm: TPanel
        Left = 213
        Top = 87
        Width = 316
        Height = 21
        Alignment = taLeftJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object pn_InHospiDt: TPanel
        Left = 213
        Top = 43
        Width = 88
        Height = 21
        Alignment = taLeftJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object Panel5: TPanel
        Left = 1
        Top = 1
        Width = 567
        Height = 18
        Align = alTop
        Alignment = taLeftJustify
        Caption = ' '#44060#51064#48324#47196' '#52636#47141#54616#49892#46416' '#44060#51064#48264#54840#47484' '#51077#47141#54616#49901#49884#50836
        Color = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 9
      end
    end
    object gb_Type: TRadioGroup
      Left = 1
      Top = 1
      Width = 569
      Height = 49
      Align = alTop
      Caption = #52636#47141#50976#54805
      Columns = 3
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #54028#53944#48324#52636#47141
        #48512#49436#48324#52636#47141
        #44060#51064#48324#52636#47141)
      ParentFont = False
      TabOrder = 0
      OnClick = gb_TypeClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 397
    Width = 571
    Height = 50
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    object bbt_Preview: TsBitBtn
      Left = 125
      Top = 5
      Width = 100
      Height = 40
      sStyle.GroupIndex = 0
      sStyle.SkinSection = 'TsBitBtn'
      sStyle.Painting.Color = clBtnFace
      sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
      sStyle.HotStyle.HotBackground.Gradient.Data = 
        '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
        ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
      sStyle.HotStyle.HotPainting.Transparency = 0
      Caption = #48120#47532#48372#44592
      OnClick = bbt_PrintClick
      ShowFocus = False
      TabOrder = 0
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
      Layout = blGlyphLeft
      Spacing = 3
    end
    object bbt_Print: TsBitBtn
      Left = 231
      Top = 5
      Width = 105
      Height = 40
      sStyle.GroupIndex = 0
      sStyle.SkinSection = 'TsBitBtn'
      sStyle.Painting.Color = clBtnFace
      sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
      sStyle.HotStyle.HotBackground.Gradient.Data = 
        '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
        ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
      sStyle.HotStyle.HotPainting.Transparency = 0
      Caption = #52636#47141
      OnClick = bbt_PrintClick
      ShowFocus = False
      TabOrder = 1
      Glyph.Data = {
        76060000424D7606000000000000760000002800000020000000100000000100
        1800000000000006000000000000000000001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00008080000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000008080008080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF0000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF000000BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF0000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF
        BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBF
        BFFFFFFFBFBFBF0000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF000000BFBFBF
        FFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFF
        FF0000FFFFFFFF0000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF000000FFFFFF
        BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBF
        BFFFFFFFBFBFBF0000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF7F7F7FFFFFFF000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF008080008080
        008080000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        000080800080800080800080800080800080807F7F7FFFFFFF008080FFFFFFFF
        FFFFFFFFFFFFFFFF008080FFFFFF7F7F7FFFFFFF008080008080008080008080
        008080000000FFFFFF000000000000000000000000FFFFFF000000FFFFFF0000
        000080800080800080800080800080800080807F7F7FFFFFFF7F7F7F7F7F7F7F
        7F7F7F7F7F0080807F7F7F0080807F7F7FFFFFFF008080008080008080008080
        008080000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        000080800080800080800080800080800080807F7F7FFFFFFF008080FFFFFFFF
        FFFF008080FFFFFFFFFFFFFFFFFF7F7F7FFFFFFF008080008080008080008080
        008080000000FFFFFF000000000000FFFFFF0000000000000000000000000000
        000080800080800080800080800080800080807F7F7FFFFFFF7F7F7F7F7F7F00
        80807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F008080008080008080008080008080
        008080000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF0000000080
        800080800080800080800080800080800080807F7F7FFFFFFF008080FFFFFFFF
        FFFF7F7F7FFFFFFF0080807F7F7F008080008080008080008080008080008080
        008080000000FFFFFF000000BFBFBFFFFFFF000000FFFFFF0000000080800080
        800080800080800080800080800080800080807F7F7FFFFFFF7F7F7F7F7F7F00
        80807F7F7FFFFFFF7F7F7F008080008080008080008080008080008080008080
        008080000000FFFFFFFFFFFFFFFFFFFFFFFF0000000000000080800080800080
        800080800080800080800080800080800080807F7F7FFFFFFFFFFFFFFFFFFFFF
        FFFF7F7F7F7F7F7F008080008080008080008080008080008080008080008080
        0080800000000000000000000000000000000000000080800080800080800080
        800080800080800080800080800080800080807F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7F7F7F008080008080008080008080008080008080008080}
      Layout = blGlyphLeft
      NumGlyphs = 2
      Spacing = 3
    end
    object bbt_Exit: TsBitBtn
      Left = 341
      Top = 5
      Width = 105
      Height = 40
      sStyle.GroupIndex = 0
      sStyle.SkinSection = 'TsBitBtn'
      sStyle.Painting.Color = clBtnFace
      sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
      sStyle.HotStyle.HotBackground.Gradient.Data = 
        '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
        ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
      sStyle.HotStyle.HotPainting.Transparency = 0
      Caption = #45803#44592
      OnClick = bbt_ExitClick
      ShowFocus = False
      TabOrder = 2
      Glyph.Data = {
        36060000424D3606000000000000360000002800000020000000100000000100
        18000000000000060000C40E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFFFFFFFBFBFBFFFFFFFFFFFFFBFBFBFFFFFFF000000000000FFFFFFBFBF
        BFFFFFFFBFBFBFBFBFBFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBF
        FFFFFFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFFFFFFF000000FFFF00000000FFFF
        FFFFFFFFBFBFBFBFBFBFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBF
        FFFFFFBFBFBFFFFFFFFFFFFFBFBFBFFFFFFFBFBFBF000000FFFF007F7F000000
        00BFBFBFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000
        000000000000000000000000FFFFFFFFFFFFBFBFBF000000FFFF007F7F007F7F
        00000000000000000000FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFFFFFFF000000FFFF007F7F007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFF000000BFBFBF7F7F7F7F7F7F7F7F7F000000FFFF007F7F007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFF0000000000007F7F7F7F7F7F7F7F7F000000FFFF007F7F007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        BFBFBFBFBFBF0000007F7F000000007F7F7F7F7F7F000000FFFF007F7F7F7F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFF000000
        000000000000000000FFFF007F7F000000007F7F7F000000FFFF000000007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF007F7F00000000000000FFFF007F7F007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF007F7F007F7F7F000000FFFF007F7F007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFF000000FFFF007F7F007F7F7F7F7F7F000000FFFF007F7F007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFF0000007F7F007F7F7F7F7F7F7F7F7F000000FFFF007F7F007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFF000000FFFFFF7F7F7F7F7F7F7F7F7F7F7F7F000000FFFF007F7F
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F000000FFFF
        00000000BFBFBFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000000000
        00000000FFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
      Layout = blGlyphLeft
      NumGlyphs = 2
      Spacing = 3
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 352
    Width = 571
    Height = 45
    Hint = #44060#51064#48324' '#44553#50668' '#47749#49464#49436#50640' '#52636#47141#46112' '#45236#50857#51012' '#51077#47141#54616#49464#50836'.'
    Align = alBottom
    BevelInner = bvLowered
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object Label2: TLabel
      Left = 124
      Top = 12
      Width = 52
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47700#49464#51648
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object ed_Comment: TEdit
      Left = 177
      Top = 12
      Width = 380
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 200
      ParentFont = False
      TabOrder = 0
    end
    object cbxMsg: TComboBox
      Left = 13
      Top = 12
      Width = 98
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 1
      OnChange = cbxMsgChange
      Items.Strings = (
        #51204#52404
        #49345#50668#44552
        #53945#48324#49345#50668#44552
        #52404#47141#45800#47144#48708
        #51221#44540#49688#45817
        #49457#44284#44553
        #50672#50900#52264#49688#45817
        #47749#51208#55092#44032#48708)
    end
  end
  object rg_Jobtype1: TRadioGroup
    Left = 0
    Top = 0
    Width = 571
    Height = 49
    Align = alTop
    Caption = #52636#47141#54028#53944
    Columns = 5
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
      #45800#49884#44036#8544
      #45800#49884#44036#8545)
    ParentFont = False
    TabOrder = 2
    OnClick = rg_Jobtype1Click
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 447
    Width = 571
    Height = 19
    Panels = <>
  end
  object Panel3: TPanel
    Left = 0
    Top = 49
    Width = 571
    Height = 141
    Align = alTop
    TabOrder = 3
    object Label4: TLabel
      Left = 71
      Top = 118
      Width = 56
      Height = 13
      Caption = #51648#44553#45380#50900
    end
    object rg_Print_File: TRadioGroup
      Left = 4
      Top = 5
      Width = 173
      Height = 49
      Caption = #52636#47141#45824#49345' FILE'
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #50900#48324#45236#50669
        #49548#44553#48516)
      ParentFont = False
      TabOrder = 0
    end
    object GroupBox1: TGroupBox
      Left = 70
      Top = 54
      Width = 413
      Height = 49
      TabOrder = 1
      object Label42: TLabel
        Left = 24
        Top = 22
        Width = 56
        Height = 13
        Caption = #51648#44553#53076#46300
      end
      object Label45: TLabel
        Left = 210
        Top = 22
        Width = 56
        Height = 13
        Caption = #51648#44553#48337#50896
      end
      object dblcbx_Pycd: TDBLookupComboBox
        Left = 90
        Top = 18
        Width = 91
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = dblcbx_PycdClick
        OnKeyDown = dblcbx_PycdKeyDown
      end
      object dblcbx_Hospi_Cls: TDBLookupComboBox
        Left = 276
        Top = 18
        Width = 115
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = dblcbx_Hospi_ClsClick
        OnKeyDown = dblcbx_Hospi_ClsKeyDown
      end
    end
    object mskYM: TMaskEdit
      Left = 129
      Top = 114
      Width = 61
      Height = 21
      Cursor = crIBeam
      EditMask = '!9999-!99;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 2
      Text = '199907'
      OnEnter = mskYMEnter
      OnKeyDown = mskYMKeyDown
    end
    object spbt_YM: TSpinButton
      Left = 189
      Top = 115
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
      OnDownClick = spbt_YMDownClick
      OnUpClick = spbt_YMUpClick
    end
    object cbxList: TComboBox
      Left = 208
      Top = 114
      Width = 277
      Height = 21
      Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
      Style = csDropDownList
      DropDownCount = 15
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnChange = cbxListChange
      OnEnter = cbxListEnter
      OnKeyDown = cbxListKeyDown
    end
    object rg_Gubn: TRadioGroup
      Left = 184
      Top = 5
      Width = 115
      Height = 49
      Caption = #52636#47141#44396#48516
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 1
      Items.Strings = (
        #51204#52404
        #51088#47308)
      ParentFont = False
      TabOrder = 5
    end
    object rg_PersonPerPage: TRadioGroup
      Left = 304
      Top = 5
      Width = 103
      Height = 49
      Caption = #51901#51064#50896#49688
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 1
      Items.Strings = (
        '1'#47749
        '2'#47749)
      ParentFont = False
      TabOrder = 6
    end
    object rg_PayGB: TRadioGroup
      Left = 412
      Top = 5
      Width = 139
      Height = 49
      Caption = #44553#50668#44396#48516
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51068#48152
        #50672#50900#52264)
      ParentFont = False
      TabOrder = 7
      OnClick = rg_PayGBClick
    end
  end
  object Memo1: TMemo
    Left = 104
    Top = 248
    Width = 489
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 6
    Visible = False
  end
  object CDSet_List: TADOQuery
    Parameters = <>
    Left = 504
    Top = 120
  end
end
