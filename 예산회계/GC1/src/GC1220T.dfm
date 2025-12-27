object GC1220S: TGC1220S
  Left = 543
  Top = 307
  BorderStyle = bsSingle
  Caption = 'GC1220S  '#51648#52636#54869#51064#44288#47532
  ClientHeight = 575
  ClientWidth = 1264
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1264
    Height = 51
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 31
      Top = 18
      Width = 72
      Height = 12
      Caption = #51648#52636#50696#51221#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 198
      Top = 18
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label15: TLabel
      Left = 368
      Top = 18
      Width = 84
      Height = 12
      Caption = #49324#50629#51088#46321#47197#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 643
      Top = 18
      Width = 48
      Height = 12
      Caption = #51648#52636#50756#47308
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object BitBtnSel: TBitBtn
      Left = 865
      Top = 10
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnSelClick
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
    object DTP1: TDateTimePicker
      Left = 108
      Top = 15
      Width = 93
      Height = 20
      Date = 36081.560772685200000000
      Time = 36081.560772685200000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object DTP2: TDateTimePicker
      Left = 216
      Top = 15
      Width = 93
      Height = 20
      Date = 36081.560868055600000000
      Time = 36081.560868055600000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object Med_Vendor: TMaskEdit
      Left = 457
      Top = 15
      Width = 92
      Height = 20
      Color = clWhite
      EditMask = '999-99-99999;0;_'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 12
      ParentFont = False
      TabOrder = 3
      OnKeyPress = EnterKeyPress
    end
    object Med_check: TMaskEdit
      Left = 695
      Top = 15
      Width = 66
      Height = 20
      Color = clWhite
      EditMask = '99999999;0;'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 8
      TabOrder = 4
      Visible = False
      OnKeyPress = EnterKeyPress
    end
    object bbtnDateSelector: TBitBtn
      Left = 310
      Top = 15
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 51
    Width = 1264
    Height = 524
    Align = alClient
    BevelOuter = bvLowered
    BorderWidth = 4
    Caption = 'Panel2'
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 5
      Top = 5
      Width = 1254
      Height = 514
      ActivePage = TabSheet1
      Align = alClient
      Style = tsFlatButtons
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = ' '#51648#52636' '#54869#51064#44288#47532' '#51088#47308' '
        object DBGrid1: TDBGrid
          Left = 0
          Top = 81
          Width = 1246
          Height = 362
          Align = alClient
          DataSource = DS1
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = DBGrid1ColExit
          OnDrawColumnCell = DBGrid1DrawColumnCell
          OnDblClick = DBGrid1DblClick
          OnKeyPress = EnterKeyPress
          OnTitleClick = DBGridTitleClick
          Columns = <
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'CaMBR_YN'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              Title.Alignment = taCenter
              Title.Caption = #44396#47588#52852#46300
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'LuCOST_UNT'
              ReadOnly = True
              Title.Alignment = taCenter
              Width = 81
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'LuVENDOR_CD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44144#47000#52376#47749
              Width = 161
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 14342874
              Expanded = False
              FieldName = 'VENDOR_CD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49324#50629#51088#48264#54840
              Width = 95
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 14342874
              Expanded = False
              FieldName = 'OG_SCHDTE'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51648#52636#50696#51221#51068
              Width = 79
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'OG_DTE'
              Title.Alignment = taCenter
              Title.Caption = #51648#52636#51068
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 81
              Visible = True
            end
            item
              Alignment = taLeftJustify
              Color = 14342874
              Expanded = False
              FieldName = 'LuVENDOR_CD1'
              ReadOnly = True
              Title.Alignment = taCenter
              Width = 125
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'CHECK_NO'
              Title.Alignment = taCenter
              Title.Caption = #51648#52636#50756#47308
              Width = 85
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 14342874
              Expanded = False
              FieldName = 'LuFKC'
              Title.Alignment = taCenter
              Title.Caption = #51088#44552
              Width = 73
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51077#44256#44552#50529
              Width = 114
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'DELAY_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51648#52404#49345#44552
              Width = 71
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'COMMISSION'
              Title.Alignment = taCenter
              Width = 79
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'CaPAY_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Width = 135
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'TEXT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #54408' '#47749
              Width = 337
              Visible = True
            end>
        end
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 1246
          Height = 81
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object sbt_CheckNo: TSpeedButton
            Left = 720
            Top = 45
            Width = 152
            Height = 30
            Hint = #53364#47533#49884' '#49688#54364#48264#54840#44032' '#51068#44292#51201#51004#47196' '#49464#54021#46121#45768#45796'.'
            Caption = #51648#52636#50756#47308#51068#44292#52376#47532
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
            ParentShowHint = False
            ShowHint = True
            OnClick = sbt_CheckNoClick
          end
          object Label5: TLabel
            Left = 19
            Top = 108
            Width = 48
            Height = 12
            Caption = #51648#52636#51068#51088
          end
          object sbt_OgDte: TSpeedButton
            Left = 179
            Top = 45
            Width = 150
            Height = 30
            Hint = #53364#47533#49884' '#51648#52636#51068#51088#44032' '#51068#44292#51201#51004#47196' '#49464#54021#46121#45768#45796'.'
            Caption = #51648#52636#51068#51088' '#51068#44292' '#51648#51221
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
            ParentShowHint = False
            ShowHint = True
            OnClick = sbt_OgDteClick
          end
          object sbt_OgDteClear: TSpeedButton
            Left = 331
            Top = 45
            Width = 150
            Height = 30
            Hint = #53364#47533#49884' '#51648#52636#51068#51088#44032' '#51068#44292#51201#51004#47196' '#49325#51228#46121#45768#45796'.'
            Caption = #51648#52636#51068#51088' '#51068#44292' '#49325#51228
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500005000555
              555557777F777555F55500000000555055557777777755F75555005500055055
              555577F5777F57555555005550055555555577FF577F5FF55555500550050055
              5555577FF77577FF555555005050110555555577F757777FF555555505099910
              555555FF75777777FF555005550999910555577F5F77777775F5500505509990
              3055577F75F77777575F55005055090B030555775755777575755555555550B0
              B03055555F555757575755550555550B0B335555755555757555555555555550
              BBB35555F55555575F555550555555550BBB55575555555575F5555555555555
              50BB555555555555575F555555555555550B5555555555555575}
            NumGlyphs = 2
            ParentShowHint = False
            ShowHint = True
            OnClick = sbt_OgDteClick
          end
          object Label6: TLabel
            Left = 76
            Top = 3
            Width = 84
            Height = 12
            Caption = #51077#44256' '#44552#50529' '#54633#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 359
            Top = 3
            Width = 84
            Height = 12
            Caption = #51648#52404' '#49345#44552' '#54633#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 76
            Top = 23
            Width = 84
            Height = 12
            Caption = #51648' '#52636' '#54624'  '#44552#50529
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 359
            Top = 23
            Width = 84
            Height = 12
            Caption = #51648#52636' '#44552#50529' '#54633#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label11: TLabel
            Left = 633
            Top = 23
            Width = 84
            Height = 12
            Caption = #48120#51648#52636#44552#50529#54633#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 633
            Top = 3
            Width = 84
            Height = 12
            Caption = #51060#51648#49688#49688#47308#54633#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object DTP4: TDateTimePicker
            Left = 76
            Top = 48
            Width = 98
            Height = 20
            Date = 36303.718518865700000000
            Time = 36303.718518865700000000
            Color = clWhite
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 0
            OnKeyPress = EnterKeyPress
          end
          object StaticText1: TStaticText
            Left = 163
            Top = 1
            Width = 150
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object StaticText2: TStaticText
            Left = 446
            Top = 1
            Width = 150
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object StaticText3: TStaticText
            Left = 163
            Top = 21
            Width = 150
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 3
          end
          object StaticText4: TStaticText
            Left = 446
            Top = 21
            Width = 150
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 4
          end
          object StaticText5: TStaticText
            Left = 720
            Top = 21
            Width = 150
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 5
          end
          object StaticText6: TStaticText
            Left = 720
            Top = 1
            Width = 150
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 6
          end
        end
        object Panel3: TPanel
          Left = 0
          Top = 443
          Width = 1246
          Height = 41
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 2
          object BitBtnSav: TBitBtn
            Left = 810
            Top = 10
            Width = 85
            Height = 30
            Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
            Caption = #51200#51109'(&S)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = BitBtnSavClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
              00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
              00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
              00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
              0003737FFFFFFFFF7F7330099999999900333777777777777733}
            NumGlyphs = 2
          end
          object BitBtnEnd: TBitBtn
            Left = 896
            Top = 10
            Width = 85
            Height = 30
            Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
            Caption = #51333#47308'(&X)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = BitBtnEndClick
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
          object BitBtnUnd: TBitBtn
            Left = 724
            Top = 10
            Width = 85
            Height = 30
            Hint = #49688#51221#54620' '#45236#50857#51012' '#52712#49548#54633#45768#45796'.'
            Caption = #52712#49548'(&C)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = BitBtnUndClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000130B0000130B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333333333333333333333333333333333333FFF33FF333FFF339993370733
              999333777FF37FF377733339993000399933333777F777F77733333399970799
              93333333777F7377733333333999399933333333377737773333333333990993
              3333333333737F73333333333331013333333333333777FF3333333333910193
              333333333337773FF3333333399000993333333337377737FF33333399900099
              93333333773777377FF333399930003999333337773777F777FF339993370733
              9993337773337333777333333333333333333333333333333333333333333333
              3333333333333333333333333333333333333333333333333333}
            NumGlyphs = 2
          end
          object BitBtnCheck: TBitBtn
            Left = 362
            Top = 10
            Width = 164
            Height = 30
            Hint = #49688#54364#48156#54665#48512#47484' '#51312#54924#54633#45768#45796'.'
            Caption = #51648#52636#50756#47308#51312#54924'(&O)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
            OnClick = BitBtnCheckClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
              0003377777777777777308888888888888807F33333333333337088888888888
              88807FFFFFFFFFFFFFF7000000000000000077777777777777770F8F8F8F8F8F
              8F807F333333333333F708F8F8F8F8F8F9F07F333333333337370F8F8F8F8F8F
              8F807FFFFFFFFFFFFFF7000000000000000077777777777777773330FFFFFFFF
              03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
              03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
              33333337F3F37F3733333330F08F0F0333333337F7337F7333333330FFFF0033
              33333337FFFF7733333333300000033333333337777773333333}
            NumGlyphs = 2
          end
          object BitBtnBank: TBitBtn
            Left = 103
            Top = 10
            Width = 104
            Height = 30
            Hint = #51008#54665#50857' '#51648#52636#45236#50669#51012' '#52636#47141#54633#45768#45796'.'
            Caption = #51008#54665#50857'(&P)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 4
            OnClick = BitBtnBankClick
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
          object BitBtnPriAC: TBitBtn
            Left = -1
            Top = 10
            Width = 104
            Height = 30
            Hint = #44221#47532#44284#50857' '#51648#52636#45236#50669#51012' '#52636#47141#54633#45768#45796'.'
            Caption = #50896#47924#44284#50857'(&B)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 5
            OnClick = BitBtnPriACClick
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
          object BitBtnVendor: TBitBtn
            Left = 207
            Top = 10
            Width = 155
            Height = 30
            Hint = #44144#47000#52376#48708#52712#50857' '#51648#52636#45236#50669#51012' '#52636#47141#54633#45768#45796'.'
            Caption = #44144#47000#52376#48708#52824#50857'(132C)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 6
            OnClick = BitBtnVendorClick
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
        end
      end
      object TabSheet2: TTabSheet
        Caption = ' '#44396#47588#52852#46300' '#45824#49345' '#51088#47308' '
        ImageIndex = 1
        object DBGrid2: TDBGrid
          Left = 0
          Top = 41
          Width = 981
          Height = 402
          Hint = #45908#48660' '#53364#47533#54616#49884#47732' '#54644#45817' '#51204#54364#47484' '#51312#54924#54616#49892' '#49688' '#51080#49845#45768#45796'.'
          Align = alClient
          DataSource = DS11
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnDblClick = DBGrid2DblClick
          OnTitleClick = DBGridTitleClick
          Columns = <
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'SV_DTE'
              Title.Alignment = taCenter
              Width = 67
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'SMALLYN'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'PUTIN_NO'
              Title.Alignment = taCenter
              Visible = False
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'SHEET_NO'
              Title.Alignment = taCenter
              Width = 125
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'VENDOR_CD'
              Title.Alignment = taCenter
              Width = 91
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VENDOR_NM'
              Title.Alignment = taCenter
              Width = 173
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'PRESI'
              Title.Alignment = taCenter
              Width = 54
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'ACCNO'
              Title.Alignment = taCenter
              Width = 116
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'FIS_DTE'
              Title.Alignment = taCenter
              Width = 74
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'ORDER_DTE'
              Title.Alignment = taCenter
              Width = 77
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'MONY'
              Title.Alignment = taCenter
              Width = 95
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DELAY_MONY'
              Title.Alignment = taCenter
              Width = 95
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'COMMISSION'
              Title.Alignment = taCenter
              Width = 79
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'C_MONY'
              Title.Alignment = taCenter
              Title.Caption = #51648#52636#44552#50529
              Width = 98
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TEXT'
              Title.Alignment = taCenter
              Width = 243
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'PHONE1'
              Title.Alignment = taCenter
              Width = 104
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'CHECK_NO'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ACCNO_YN'
              Title.Alignment = taCenter
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'MBRYN'
              Title.Alignment = taCenter
              Visible = False
            end>
        end
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 981
          Height = 41
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Label10: TLabel
            Left = 10
            Top = 9
            Width = 84
            Height = 12
            Caption = #51060#51648#49688#49688#47308#54633#44228
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object bnkcard: TBitBtn
            Left = 279
            Top = 1
            Width = 150
            Height = 30
            Caption = #44396#47588#52852#46300#54028#51068#49373#49457
            Enabled = False
            PopupMenu = PopMn1
            TabOrder = 0
            OnClick = bnkcardClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              0400000000000001000000000000000000001000000010000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
              7700333333337777777733333333008088003333333377F73377333333330088
              88003333373377FFFF7733333333000000003FFFFFFF77777777000000000000
              000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
              FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
              99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
              99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
              99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
              93337FFFF7737777733300000033333333337777773333333333}
            NumGlyphs = 2
          end
          object BitBtn1: TBitBtn
            Left = 431
            Top = 1
            Width = 150
            Height = 30
            Caption = #51648#44553#51648#49884#49436#52636#47141'('#52852#46300')'
            Enabled = False
            TabOrder = 1
            OnClick = BitBtn1Click
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              0400000000000001000000000000000000001000000010000000000000000000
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
          object StaticText7: TStaticText
            Left = 107
            Top = 7
            Width = 150
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
        end
        object Panel6: TPanel
          Left = 0
          Top = 443
          Width = 981
          Height = 41
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 2
          object BitBtn3: TBitBtn
            Left = 882
            Top = 10
            Width = 85
            Height = 30
            Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
            Caption = #51333#47308'(&X)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = BitBtnEndClick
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
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 72
    Top = 232
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'select a.PUTIN_NO'#9'              PUTIN_NO,'
      ' '#9'    a.COMP_YN'#9'                COMP_YN,'
      #9#9'    a.FIS_DTE'#9'                FIS_DTE,'
      ' '#9'    a.SLP_CD'#9'                SLP_CD,'
      #9#9'    a.SEQNO'#9#9'                SEQNO,'
      '       a.ROWNO'#9#9'                ROWNO,'
      '       a.COST_UNT'#9'              COST_UNT,'
      '       a.ACCT_CD'#9'                ACCT_CD,'
      '       a.VENDOR_CD'#9'              VENDOR_CD,'
      '       a.ID'#9#9'                  ID,'
      '       a.MONY'#9#9'                MONY,'
      '       a.COMMISSION            COMMISSION,'
      '       a.OG_SCHDTE'#9'              OG_SCHDTE,'
      '       a.OG_DTE'#9'                OG_DTE,'
      '       a.OG_DTE      '#9'          OLD_OG_DTE,'
      '       a.CHECK_NO'#9'              CHECK_NO,'
      '       a.DELAY_DAYS'#9'            DELAY_DAYS,'
      '       a.DELAY_MONY'#9'            DELAY_MONY,'
      '       a.TEXT'#9#9'                TEXT,'
      '       b.VENDOR_NM'#9'              VENDOR_NM,'
      '       CASE b.ACCNO WHEN NULL THEN '#39'2'#39' ELSE '#39'1'#39' END ACCNO_YN,'
      '       a.ORDER_NO'#9'              ORDER_NO,'
      '       ISNULL(a.FUNDS_CD,'#39'1'#39')  FUNDS_CD,'
      '       a.HOSPI                   HOSPI,'
      '       '#39' '#39'                     FLAG'
      '  from GCSLNPYT a,'
      '       ( select c.VENDOR_CD,'
      '                c.VENDOR_NM,'
      '                c.BIZSNO,'
      
        '                Str_replace(d.CODNAME,'#39#51008#54665#39','#39#39') + '#39' '#39' + c.ACCNO A' +
        'CCNO,'
      '                c.PRESI,'
      '                c.PHONE1'
      
        '           from GEVNDIFT c, (SELECT CCD, CODNAME FROM CCCODEST W' +
        'HERE CODEGUBN = '#39'107'#39') d'
      '          where 1=0'
      '       ) b'
      ' where 1=0'
      
        #9'order by a.EXCG_DTE, a.SEQNO, CASE b.ACCNO WHEN NULL THEN '#39'2'#39' E' +
        'LSE '#39'1'#39' END, b.VENDOR_NM, a.ORDER_NO'
      '')
    Left = 20
    Top = 231
    object CDSet1CaPAY_MONY: TCurrencyField
      DisplayLabel = #51648#52636#44552#50529
      FieldKind = fkCalculated
      FieldName = 'CaPAY_MONY'
      Calculated = True
    end
    object CDSet1LuHOSPI: TStringField
      DisplayWidth = 60
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Size = 60
      Lookup = True
    end
    object CDSet1LuVENDOR_CD1: TStringField
      Alignment = taCenter
      DisplayLabel = #44228#51340#48264#54840
      DisplayWidth = 22
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_CD1'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'ACCNO'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1LuDEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #51201#50836
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #49324#50857#48512#49436
      DisplayWidth = 12
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuFKC: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuFKC'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet1LuVENDOR_CD: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_CD'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1PUTIN_NO: TStringField
      FieldName = 'PUTIN_NO'
      Size = 15
    end
    object CDSet1COMP_YN: TStringField
      FieldName = 'COMP_YN'
      Size = 1
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 10
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OG_SCHDTE: TStringField
      FieldName = 'OG_SCHDTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1OG_DTE: TStringField
      FieldName = 'OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1OLD_OG_DTE: TStringField
      FieldName = 'OLD_OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1DELAY_DAYS: TIntegerField
      FieldName = 'DELAY_DAYS'
      DisplayFormat = '##,##0'
    end
    object CDSet1DELAY_MONY: TBCDField
      FieldName = 'DELAY_MONY'
      DisplayFormat = '\###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 70
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
      Size = 1
    end
    object CDSet1ORDER_NO: TIntegerField
      FieldName = 'ORDER_NO'
    end
    object CDSet1FUNDS_CD: TStringField
      FieldName = 'FUNDS_CD'
      Size = 2
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      EditMask = '999-99-99999;0;'
      Size = 10
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1CaMBR_YN: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaMBR_YN'
      Size = 1
      Calculated = True
    end
    object CDSet1COMMISSION: TBCDField
      DisplayLabel = #51060#51648#49688#49688#47308
      FieldName = 'COMMISSION'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
  end
  object PopMn1: TPopupMenu
    Left = 740
    Top = 213
    object mi_Ok: TMenuItem
      Caption = #51204#49569' '#54028#51068#52404#53356
      OnClick = mi_OkClick
    end
    object mi_Cancel: TMenuItem
      Caption = #51204#49569' '#54028#51068#52404#53356' '#52712#49548
      OnClick = mi_OkClick
    end
    object save: TMenuItem
      Caption = #51204#49569' '#54028#51068#49373#49457
      OnClick = saveClick
    end
  end
  object PopMn2: TPopupMenu
    Left = 908
    Top = 209
    object all: TMenuItem
      Caption = #51204#52404#52636#47141
      Visible = False
      OnClick = allClick
    end
    object part: TMenuItem
      Caption = #48512#48516#52636#47141
      OnClick = partClick
    end
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iFIS_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iFIS_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iOG_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iOG_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO2'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'select distinct c.VENDOR        VENDOR_CD,'
      '       b.VENDOR_NM              VENDOR_NM,'
      
        '       (CASE a.OG_DTE WHEN '#39#39' THEN c.FIS_DTE ELSE a.OG_DTE END) ' +
        '  FIS_DTE,'
      '       c.C_MONY                 C_MONY,'
      '       d.MBRNO                  MBRNO'
      '  from ('
      '          select VENDOR,'
      '                 FIS_DTE,'
      
        '                 SUM( CASE ACCT_CD WHEN '#39'11113'#39' THEN C_MONY ELSE' +
        ' 0 END ) C_MONY'
      '            from GCSLIPFT'
      '           where FIS_DTE between :iFIS_DTE1 AND :iFIS_DTE2'
      '             and ACCT_CD in ('#39'11113'#39', '#39'612992'#39')'
      '             and SLP_CD in ('#39'2'#39', '#39'5'#39')'
      '             and LEN(VENDOR) >= 10'
      '             and CHECK_NO IS NOT NULL'
      '             and CHECK_NO like rtrim(:iCHECK_NO1) + '#39'%'#39
      '             and C_MONY > 0'
      
        '           group by FIS_DTE||'#39'-'#39'||SLP_CD||'#39'-'#39'||BIL_NO, VENDOR, C' +
        'HECK_NO, FIS_DTE, DET_REQ_NO, TITLE'
      '       ) c,'
      '       ( select DISTINCT VENDOR_CD,'
      '                OG_DTE,'
      '                FIS_DTE'
      '           from GCSLNPYT'
      '          where OG_DTE IS NOT NULL'
      '            and OG_DTE between :iOG_DTE1 AND :iOG_DTE2'
      '            and CHECK_NO IS NOT NULL'
      '            and CHECK_NO like rtrim(:iCHECK_NO2) + '#39'%'#39
      '            and RPLC_YN = '#39'Y'#39
      '            and COMP_YN = '#39'M'#39
      
        '          group by PUTIN_NO, TEXT, VENDOR_CD, OG_DTE, CHECK_NO, ' +
        'FIS_DTE'
      '       )  a,'
      '       ('
      '         select VENDOR_CD,'
      '                VENDOR_NM,'
      '                BIZSNO'
      '           from GEVNDIFT'
      '          where ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '       ) b,'
      '         GEMEMBRT d'
      ' where a.OG_DTE    =* c.FIS_DTE'
      '   and a.VENDOR_CD =* c.VENDOR'
      '   and c.VENDOR    *= b.BIZSNO'
      '   AND b.BIZSNO    *= d.BIZSNO'
      ' ORDER BY c.VENDOR'
      '')
    Left = 16
    Top = 300
    object CDSet3VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
    end
    object CDSet3VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet3FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 10
    end
    object CDSet3C_MONY: TBCDField
      FieldName = 'C_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet3MBRNO: TStringField
      FieldName = 'MBRNO'
      Size = 12
    end
  end
  object CDSet10: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'iFIS_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iFIS_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iOG_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iOG_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO2'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'select c.VENDOR                               VENDOR_CD,'
      '       b.VENDOR_NM                            VENDOR_NM,'
      
        '       (CASE a.OG_DTE WHEN '#39#39' THEN c.FIS_DTE ELSE a.OG_DTE END) ' +
        'FIS_DTE,'
      '       c.C_MONY                               C_MONY,'
      '       d.MBRNO                                MBRNO'
      '  from ('
      '         select DET_REQ_NO,'
      '                VENDOR,'
      '                FIS_DTE,'
      
        '                SUM( CASE ACCT_CD WHEN '#39'11113'#39' THEN C_MONY ELSE ' +
        '0 END) C_MONY'
      '           from GCSLIPFT'
      '          where FIS_DTE between :iFIS_DTE1 AND :iFIS_DTE2'
      '            and ACCT_CD in ('#39'11113'#39', '#39'612992'#39')'
      '            and SLP_CD in ('#39'2'#39', '#39'5'#39')'
      '            and LEN(VENDOR) >= 10'
      '            and CHECK_NO IS NOT NULL'
      '            and CHECK_NO like rtrim(:iCHECK_NO1) + '#39'%'#39
      '            and C_MONY > 0'
      '          --  and SV_CK IS NULL'
      
        '          group by FIS_DTE||'#39'-'#39'||SLP_CD||'#39'-'#39'||BIL_NO, VENDOR, CH' +
        'ECK_NO, FIS_DTE, DET_REQ_NO, TITLE'
      '        ) c,'
      '        ( select DISTINCT'
      '                 PUTIN_NO,'
      '                 VENDOR_CD,'
      '                 OG_DTE,'
      '                 FIS_DTE'
      '            from GCSLNPYT'
      '           where OG_DTE IS NOT NULL'
      '             and OG_DTE between :iOG_DTE1 AND :iOG_DTE2'
      '             and CHECK_NO IS NOT NULL'
      '             and CHECK_NO like rtrim(:iCHECK_NO2) + '#39'%'#39
      '             and RPLC_YN = '#39'Y'#39
      '             and COMP_YN = '#39'M'#39
      
        '           group by PUTIN_NO, TEXT, VENDOR_CD, OG_DTE, CHECK_NO,' +
        ' FIS_DTE'
      '        )  a,'
      '        ('
      '          select VENDOR_CD, VENDOR_NM, BIZSNO'
      '            from GEVNDIFT'
      '           where ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '        ) b,'
      '          GEMEMBRT d'
      ' where a.PUTIN_NO  =* c.DET_REQ_NO'
      '   and a.OG_DTE    =* c.FIS_DTE'
      '   and a.VENDOR_CD =* c.VENDOR'
      '   and c.VENDOR    *= b.BIZSNO'
      '   AND b.BIZSNO    *= d.BIZSNO'
      ' ORDER BY VENDOR_CD')
    Left = 376
    Top = 332
    object CDSet10VENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376
      DisplayWidth = 10
      FieldName = 'VENDOR_CD'
    end
    object CDSet10VENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      DisplayWidth = 24
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet10FIS_DTE: TStringField
      DisplayLabel = #47564#44592#51068#51088
      DisplayWidth = 10
      FieldName = 'FIS_DTE'
      EditMask = '####-##-##;0;'
      Size = 10
    end
    object CDSet10C_MONY: TBCDField
      DisplayLabel = #44552#50529
      DisplayWidth = 33
      FieldName = 'C_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet10MBRNO: TStringField
      DisplayLabel = #44032#47609#51216#48264#54840
      DisplayWidth = 12
      FieldName = 'MBRNO'
      Size = 12
    end
  end
  object CDSetTEmp: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 20
    Top = 384
  end
  object DS11: TDataSource
    DataSet = CDSet11
    Left = 376
    Top = 232
  end
  object CDSet11: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' SELECT SV_DTE,'
      '         SV_CK,'
      '         SMALLYN,'
      '         PUTIN_NO,'
      '         SHEET_NO,'
      '         VENDOR_CD,'
      '         VENDOR_NM,'
      '         PRESI,'
      '         ACCNO,'
      '         FIS_DTE,'
      '         ORDER_DTE,'
      '         MONY,'
      '         COMMISSION,'
      '         DELAY_MONY,'
      '         C_MONY,'
      '         TEXT,'
      '         PHONE1,'
      '         CHECK_NO,'
      
        '         CASE MBRYN WHEN '#39'Y'#39' THEN '#39'3'#39' ELSE ACCNO_YN END  ACCNO_Y' +
        'N,'
      '         MBRYN'
      '    FROM(SELECT C.SV_DTE                       SV_DTE,'
      '                C.SV_CK                        SV_CK,'
      '                D.SMALLYN                      SMALLYN,'
      '                A.PUTIN_NO                     PUTIN_NO,'
      '                C.SHEET_NO                     SHEET_NO,'
      '                C.VENDOR                       VENDOR_CD,'
      '                D.VENDOR_NM                    VENDOR_NM,'
      '                D.PRESI                        PRESI,'
      '                '#39'367-01-206176'#39'                ACCNO,'
      '                A.FIS_DTE                      FIS_DTE,'
      '                A.ORDER_DTE                    ORDER_DTE,'
      
        '                ISNULL(C.C_MONY,0) + ISNULL(C.DELAY_MONY,0)  MON' +
        'Y,'
      '                C.DELAY_MONY                   DELAY_MONY,'
      '                C.C_MONY                       C_MONY,'
      '                A.COMMISSION                   COMMISSION,'
      '                C.TITLE                        TEXT,'
      '                D.PHONE1                       PHONE1,'
      '                C.CHECK_NO                     CHECK_NO,'
      
        '                CASE ISNULL(D.ACCNO, '#39#39') WHEN '#39#39' THEN '#39'2'#39' ELSE '#39 +
        '1'#39' END ACCNO_YN,'
      '                '#39'Y'#39'                            MBRYN'
      
        '           FROM(SELECT FIS_DTE||'#39'-'#39'||SLP_CD||'#39'-'#39'||BIL_NO  SHEET_' +
        'NO,'
      '                       VENDOR,'
      '                       CHECK_NO,'
      '                       FIS_DTE,'
      '                       ISNULL(DET_REQ_NO, '#39'0'#39') DET_REQ_NO,'
      '                       TITLE,'
      '                       SV_CK,'
      '                       SV_DTE,'
      
        '                       SUM( CASE ACCT_CD WHEN '#39'11113'#39'  THEN C_MO' +
        'NY ELSE 0 END ) C_MONY,'
      
        '                       SUM( CASE ACCT_CD WHEN '#39'612992'#39' THEN C_MO' +
        'NY ELSE 0 END ) DELAY_MONY'
      '                  FROM GCSLIPFT'
      '                 WHERE 1=0'
      
        '                 GROUP BY FIS_DTE, SLP_CD, BIL_NO, VENDOR, CHECK' +
        '_NO, FIS_DTE, DET_REQ_NO, TITLE, SV_CK, SV_DTE'
      '               ) C,'
      '               (SELECT PUTIN_NO,'
      '                       TEXT,'
      '                       VENDOR_CD,'
      '                       OG_DTE,'
      '                       CHECK_NO,'
      '                       FIS_DTE,'
      '                       COMMISSION,'
      '                       MAX(ORDER_DTE)  ORDER_DTE'
      '                  FROM GCSLNPYT'
      '                 WHERE 1=0'
      
        '                 GROUP BY PUTIN_NO, TEXT, VENDOR_CD, OG_DTE, CHE' +
        'CK_NO, FIS_DTE'
      '               ) A,'
      
        '               (SELECT A.BIZSNO,    A.SMALLYN, A.STRDTE, A.ENDDT' +
        'E, C.VENDOR_CD,'
      
        '                       C.VENDOR_NM, C.BIZSNO,  C.ACCNO,  C.PRESI' +
        ',  C.PHONE1'
      '                  FROM GEMEMBRT A, GEVNDIFT C'
      '                 WHERE 1=0'
      '               ) D'
      '          WHERE 1=0'
      '         ) A'
      '  ORDER BY VENDOR_NM')
    Left = 322
    Top = 231
    object CDSet11SV_DTE: TStringField
      DisplayLabel = #51204#49569#51068#51088
      FieldName = 'SV_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object CDSet10PUTIN_NO: TStringField
      FieldName = 'PUTIN_NO'
      Size = 15
    end
    object CDSet10SHEET_NO: TStringField
      DisplayLabel = #51204#54364#48264#54840
      FieldName = 'SHEET_NO'
      Size = 32
    end
    object StringField1: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'VENDOR_CD'
      EditMask = '###-##-#####;0;'
    end
    object StringField2: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet10PRESI: TStringField
      DisplayLabel = #45824#54364#51088#47749
      FieldName = 'PRESI'
    end
    object CDSet10ACCNO: TStringField
      DisplayLabel = #44228#51340#48264#54840
      FieldName = 'ACCNO'
      Size = 13
    end
    object StringField3: TStringField
      DisplayLabel = #44160#49688#51068#51088
      FieldName = 'FIS_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object CDSet10ORDER_DTE: TStringField
      DisplayLabel = #51648#52636#51068#51088
      FieldName = 'ORDER_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object CDSet10MONY: TBCDField
      DisplayLabel = #51077#44256#44552#50529
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet10DELAY_MONY: TBCDField
      DisplayLabel = #51648#52404#49345#44552
      FieldName = 'DELAY_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField1: TBCDField
      DisplayLabel = #51648#44553#44552#50529
      FieldName = 'C_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet10TEXT: TStringField
      DisplayLabel = #45236#50669
      FieldName = 'TEXT'
      Size = 100
    end
    object CDSet10PHONE1: TStringField
      DisplayLabel = #51204#54868#48264#54840
      FieldName = 'PHONE1'
    end
    object CDSet10CHECK_NO: TStringField
      DisplayLabel = #51648#52636#50756#47308#52376#47532#51068#51088
      FieldName = 'CHECK_NO'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object CDSet10ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
      Size = 1
    end
    object CDSet10MBRYN: TStringField
      FieldName = 'MBRYN'
      Size = 1
    end
    object CDSet11SV_CK: TStringField
      FieldName = 'SV_CK'
      Size = 1
    end
    object CDSet11SMALLYN: TStringField
      FieldName = 'SMALLYN'
      Size = 1
    end
    object CDSet11COMMISSION: TBCDField
      DisplayLabel = #51060#51648#49688#49688#47308
      FieldName = 'COMMISSION'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
  end
end
