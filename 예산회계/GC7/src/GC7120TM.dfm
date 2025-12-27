object GC7120SM: TGC7120SM
  Left = 235
  Top = 252
  Width = 1033
  Height = 627
  Caption = #51088#49328#51060#46041#46321#47197'('#44288#47532#48512#49436#50857') (GC7120SM)'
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
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1017
    Height = 85
    Align = alTop
    TabOrder = 0
    object Label13: TLabel
      Left = 12
      Top = 24
      Width = 52
      Height = 12
      Caption = #44288#47532#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtn6: TBitBtn
      Left = 798
      Top = 7
      Width = 199
      Height = 35
      Caption = #51088#49328#51060#46041#48372#44256#49436
      TabOrder = 4
      OnClick = BitBtn6Click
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
    object Edit3: TEdit
      Left = 68
      Top = 21
      Width = 76
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnExit = Edit3Exit
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 144
      Top = 21
      Width = 140
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DS_DEPT
      TabOrder = 1
      OnClick = DBLCBoxCUClick
      OnKeyDown = DBLCBoxCUKeyDown
      OnKeyPress = EnterKeyPress
    end
    object BitBtn1: TBitBtn
      Left = 798
      Top = 42
      Width = 100
      Height = 35
      Caption = #51312#54924
      TabOrder = 2
      OnClick = BitBtn1Click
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
    object DTP2: TDateTimePicker
      Left = 186
      Top = 46
      Width = 97
      Height = 20
      Date = 36291.448984027770000000
      Time = 36291.448984027770000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      Visible = False
    end
    object BitBtnEnd: TBitBtn
      Left = 897
      Top = 42
      Width = 100
      Height = 35
      Caption = #51333#47308
      TabOrder = 5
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
  object Panel2: TPanel
    Left = 0
    Top = 85
    Width = 1017
    Height = 504
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 4
      Top = 4
      Width = 1009
      Height = 496
      ActivePage = TabSheet3
      Align = alClient
      TabOrder = 0
      OnChange = PageControl1Change
      object TabSheet1: TTabSheet
        Caption = #51088#49328#51060#46041#46321#47197
        object Panel9: TPanel
          Left = 0
          Top = 0
          Width = 1001
          Height = 469
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 2
          TabOrder = 0
          object DBGrid1: TDBGrid
            Left = 3
            Top = 92
            Width = 995
            Height = 323
            Align = alClient
            BorderStyle = bsNone
            DataSource = DS11
            FixedColor = 11184727
            ImeName = #54620#44397#50612'('#54620#44544')'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 0
            TitleFont.Charset = HANGEUL_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnColExit = DBGrid1ColExit
            OnEditButtonClick = DBGrid1EditButtonClick
            OnKeyPress = EnterKeyPress
            Columns = <
              item
                Color = 14277081
                Expanded = False
                FieldName = 'MGTNO'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #44288#47532#48264#54840
                Visible = True
              end
              item
                Color = clInfoBk
                Expanded = False
                FieldName = 'MV_DTE1'
                Title.Alignment = taCenter
                Title.Caption = #51060#46041#51068#51088
                Width = 80
                Visible = True
              end
              item
                Color = 14277081
                Expanded = False
                FieldName = 'MODEL_NM'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #47932#54408#47749
                Width = 198
                Visible = True
              end
              item
                Color = 14277081
                Expanded = False
                FieldName = 'SZ'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #44508#44201
                Width = 60
                Visible = True
              end
              item
                Color = 14277081
                Expanded = False
                FieldName = 'ASSET_OPER_DEPT'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #54788#49324#50857#48512#49436
                Width = 75
                Visible = True
              end
              item
                Color = 14277081
                Expanded = False
                FieldName = 'ASSET_OPER_NM'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #54788#49324#50857#48512#49436#47749
                Width = 110
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Color = clInfoBk
                Expanded = False
                FieldName = 'NEW_COST_UNT'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857
                Width = 67
                Visible = True
              end
              item
                Color = clInfoBk
                Expanded = False
                FieldName = 'lu_newcostunt'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                Width = 101
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'lu_newbldg'
                Title.Alignment = taCenter
                Title.Caption = #44148#47932
                Width = 60
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NEW_FLOOR'
                Title.Alignment = taCenter
                Title.Caption = #52789
                Width = 25
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PART'
                Title.Alignment = taCenter
                Width = 50
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'ROOM'
                Title.Alignment = taCenter
                Width = 50
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'ROOM_NM'
                Title.Alignment = taCenter
                Title.Caption = #49892#48169#47749
                Width = 110
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NEW_POS'
                Title.Alignment = taCenter
                Title.Caption = #51116#47932#50948#52824
                Width = 60
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'ETC_IP'
                Title.Alignment = taCenter
                Title.Caption = #48708#44256
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HOSPI'
                ReadOnly = True
                Title.Alignment = taCenter
                Visible = True
              end>
          end
          object Panel11: TPanel
            Left = 3
            Top = 3
            Width = 995
            Height = 41
            Align = alTop
            Caption = '    '
            Ctl3D = False
            ParentCtl3D = False
            TabOrder = 1
            object Label4: TLabel
              Left = 24
              Top = 14
              Width = 48
              Height = 12
              Caption = #44228#51221#44284#47785
            end
            object Label5: TLabel
              Left = 256
              Top = 14
              Width = 48
              Height = 12
              Caption = #44288#47532#48264#54840
            end
            object Label6: TLabel
              Left = 414
              Top = 14
              Width = 6
              Height = 12
              Caption = '~'
            end
            object Label7: TLabel
              Left = 556
              Top = 14
              Width = 48
              Height = 12
              Caption = #49324#50857#48512#49436
            end
            object cbo_acct: TComboBox
              Left = 84
              Top = 10
              Width = 157
              Height = 20
              ImeName = #54620#44397#50612'('#54620#44544')'
              ItemHeight = 12
              TabOrder = 0
              Text = 'cbo_acct'
            end
            object ed_mgtno_f: TEdit
              Left = 319
              Top = 10
              Width = 89
              Height = 18
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 1
            end
            object ed_mgtno_t: TEdit
              Left = 429
              Top = 10
              Width = 92
              Height = 18
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 2
            end
            object Edit2: TEdit
              Left = 619
              Top = 10
              Width = 73
              Height = 18
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 3
              OnChange = Edit2Change
              OnKeyPress = Edit2KeyPress
            end
            object DBLCBoxCU2: TDBLookupComboBox
              Left = 693
              Top = 10
              Width = 159
              Height = 18
              ImeName = #54620#44397#50612'('#54620#44544')'
              KeyField = 'DEPT_CD'
              ListField = 'DEPT_NM'
              ListSource = GC7DMS.DSCU
              TabOrder = 4
              OnClick = DBLCBoxCU2Click
              OnKeyDown = DBLCBoxCU2KeyDown
              OnKeyPress = DBLCBoxCU2KeyPress
            end
            object BitBtn8: TBitBtn
              Left = 855
              Top = 9
              Width = 25
              Height = 22
              TabOrder = 5
              OnClick = BitBtn8Click
              Glyph.Data = {
                36050000424D3605000000000000360400002800000010000000100000000100
                0800000000000001000000000000000000000001000000010000000000000101
                0100020202000303030004040400050505000606060007070700080808000909
                09000A0A0A000B0B0B000C0C0C000D0D0D000E0E0E000F0F0F00101010001111
                1100121212001313130014141400151515001616160017171700181818001919
                19001A1A1A001B1B1B001C1C1C001D1D1D001E1E1E001F1F1F00202020002121
                2100222222002323230024242400252525002626260027272700282828002929
                29002A2A2A002B2B2B002C2C2C002D2D2D002E2E2E002F2F2F00303030003131
                3100323232003333330034343400353535003636360037373700383838003939
                39003A3A3A003B3B3B003C3C3C003D3D3D003E3E3E003F3F3F00404040004141
                4100424242004343430044444400454545004646460047474700484848004949
                49004A4A4A004B4B4B004C4C4C004D4D4D004E4E4E004F4F4F00505050004D51
                55004B5259004A545C004A555F004A5662004B5865004A586600495867004958
                6800485869004858690048596A0048596A0047596C00455A6F00475A6D00495A
                6B004A5B6C004B5C6C004C5D6D004E5E6E00515F6F0053616F00576370005B66
                71005E67700061687000656A6F00696C6E006E6E6E006F6F6F00707070007471
                7000777271007B7371007E74720083757200887571008D75700091746F009474
                6E0096746D0099736C009A736C009B736C009C726C009D736C009F746C009F74
                6C00A0756D00A1756D00A2776E00A3786F00A47A7100A67C7200A67D7200A87E
                7300AA807400AB807600AD817600AF827700B0827700B2837800B2847800B284
                7800B4867900B5887A00B58A7A00B68D7B00B78E7B00B9907B00BB917A00BE92
                7800C1927600C4937400C9947200D0987000D59C7000DBA17100DFA57200E3A8
                7200E6AC7400E7AE7700E8B07800E7B17A00E7B27B00E6B37D00E6B47E00E7B6
                8100E6B98600E5BC8A00E6BF8D00E6C19000E8C39200EAC59200ECC89300F0CB
                9300F2CE9500F4D09500F5D19600F5D29900F4D49B00F4D69F00F4D9A300F5DB
                A600F4DDA800F6E1AF00F6E5B700F8EDC300FAF4CB00FCF8D000FDFBD400FEFC
                DD00FEFDDF00FCFCE000F9FBDE00F5F9DF00F1F6E000EBF1E000E7EEE000E7EC
                E000E7E9E200E9E6E400ECE2E700EFDCE800F3C1EC00F894F100FE60F600FE2F
                FB00FE0CFE00FE01FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE00FE00FE00FE00F508FE00E912FE00DC1DFD00CE28FC00B938FB00A747
                FA009554F8008560F600776BF4006677F3005A80F3005187F200498CF2004490
                EF003E91EE003692EF003191F1002E90F0002A8DEE002C8FEF00DF558BDFDFDF
                DFDFDFDFDFDFDFDFDFDFF7FE5F8FDFDFDFDFDFDFDFDFDFDFDFDFFCFBFE5F8FDF
                DFDFDFDFDFDFDFDFDFDFDFFBFBFE5F8FDFDFDFDFDFDFDFDFDFDFDFDFFBFBFE5F
                87DFDFDFDFDFDFDFDFDFDFDFDFFBFCFE52DF7E93938ADFDFDFDFDFDFDFDFFBCE
                928ABBC1C1BFAB80DFDFDFDFDFDFDFDF98BBC0C0C0C2C2CA7BDFDFDFDFDFDFDF
                91B4BEC0C1C2C2C297DFDFDFDFDFDF91B5A4BDC0C1C2C2C2BC87DFDFDFDFDF94
                B59FB5C0C0C1C1C0BD89DFDFDFDFDF8AB9A4A6B9C0C0C0C0AF83DFDFDFDFDFDF
                ABC1B8A6B1BBBDBF85DFDFDFDFDFDFDF80CAC2B1A4B1B99A84DFDFDFDFDFDFDF
                DF7B98B8B7AD8484DFDFDFDFDFDFDFDFDFDFDF898A85DFDFDFDF}
            end
          end
          object Panel12: TPanel
            Left = 3
            Top = 44
            Width = 995
            Height = 48
            Align = alTop
            BevelInner = bvLowered
            BorderWidth = 2
            TabOrder = 2
            object me_mvReason: TMemo
              Left = 91
              Top = 4
              Width = 886
              Height = 40
              Align = alClient
              BorderStyle = bsNone
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ScrollBars = ssVertical
              TabOrder = 0
            end
            object Panel15: TPanel
              Left = 4
              Top = 4
              Width = 87
              Height = 40
              Align = alLeft
              Caption = #51060#46041#49324#50976
              TabOrder = 1
            end
          end
          object Panel10: TPanel
            Left = 3
            Top = 415
            Width = 995
            Height = 51
            Align = alBottom
            TabOrder = 3
            object BitBtn3: TBitBtn
              Left = 772
              Top = 10
              Width = 100
              Height = 35
              Caption = #51200#51109
              TabOrder = 0
              OnClick = BitBtn3Click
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
            object BitBtn5: TBitBtn
              Left = 875
              Top = 10
              Width = 100
              Height = 35
              Caption = #46321#47197#52712#49548
              TabOrder = 1
              OnClick = BitBtn5Click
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
              NumGlyphs = 2
            end
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = #44288#47532#48264#54840#48324#51312#54924
        ImageIndex = 1
        object Panel8: TPanel
          Left = 0
          Top = 0
          Width = 987
          Height = 471
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 2
          Caption = 'Panel8'
          TabOrder = 0
          object DBGrid2: TDBGrid
            Left = 3
            Top = 51
            Width = 981
            Height = 417
            Align = alClient
            BorderStyle = bsNone
            DataSource = DS21
            FixedColor = 11184727
            ImeName = #54620#44397#50612'('#54620#44544')'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 0
            TitleFont.Charset = HANGEUL_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            Columns = <
              item
                Alignment = taCenter
                Expanded = False
                FieldName = 'MGTNO'
                Title.Alignment = taCenter
                Title.Caption = #44288#47532#48264#54840
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Width = 95
                Visible = True
              end
              item
                Alignment = taCenter
                Expanded = False
                FieldName = 'MV_DTE'
                Title.Alignment = taCenter
                Title.Caption = #51060#46041#51068#51088
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Width = 116
                Visible = True
              end
              item
                Alignment = taCenter
                Expanded = False
                FieldName = 'REGDTE'
                Title.Alignment = taCenter
                Title.Caption = #46321#47197#51068#51088
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Width = 116
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'OLD_COST_UNT'
                Title.Alignment = taCenter
                Title.Caption = #51064#44228#49324#50857#48512#49436
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Width = 65
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'lu_oldcostunt'
                Title.Alignment = taCenter
                Title.Caption = #51064#44228#49324#50857#48512#49436#47749
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Width = 195
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'OLD_DEPT_CD'
                Title.Alignment = taCenter
                Title.Caption = #51064#44228#49324#50857#48512#49436
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'lu_olddeptcd'
                Title.Alignment = taCenter
                Title.Caption = #51064#44228#49324#50857#48512#49436#47749
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'NEW_COST_UNT'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Width = 67
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'lu_newcostunt'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Width = 195
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NEW_DEPT_CD'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'lu_newdepcd'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                Title.Font.Charset = HANGEUL_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = False
              end>
          end
          object Panel13: TPanel
            Left = 345
            Top = 51
            Width = 261
            Height = 16
            BevelInner = bvRaised
            BevelOuter = bvNone
            Caption = #51064#44228' '#49324#50857#48512#49436
            Color = 11184727
            TabOrder = 1
          end
          object Panel14: TPanel
            Left = 607
            Top = 51
            Width = 263
            Height = 16
            BevelInner = bvRaised
            BevelOuter = bvNone
            Caption = #51064#49688' '#49324#50857#48512#49436
            Color = 11184727
            TabOrder = 2
          end
          object Panel16: TPanel
            Left = 3
            Top = 3
            Width = 981
            Height = 48
            Align = alTop
            BevelInner = bvLowered
            BorderWidth = 2
            TabOrder = 3
            object DBText1: TDBText
              Left = 332
              Top = 4
              Width = 645
              Height = 40
              Align = alClient
              DataField = 'REASON'
              DataSource = DS21
              WordWrap = True
            end
            object Panel17: TPanel
              Left = 245
              Top = 4
              Width = 87
              Height = 40
              Align = alLeft
              Caption = #51060#46041#49324#50976
              TabOrder = 0
            end
            object Panel7: TPanel
              Left = 4
              Top = 4
              Width = 241
              Height = 40
              Align = alLeft
              TabOrder = 1
              object Label3: TLabel
                Left = 10
                Top = 13
                Width = 48
                Height = 12
                Caption = #44288#47532#48264#54840
              end
              object SpeedButton1: TSpeedButton
                Left = 195
                Top = 10
                Width = 23
                Height = 22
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
                OnClick = SpeedButton1Click
              end
              object ed_mgtno: TEdit
                Left = 71
                Top = 10
                Width = 121
                Height = 20
                ImeName = #54620#44397#50612'('#54620#44544')'
                TabOrder = 0
                OnKeyDown = ed_mgtnoKeyDown
              end
            end
          end
        end
      end
      object TabSheet3: TTabSheet
        Caption = #49324#50857#48512#49436#51060#46041#49849#51064
        ImageIndex = 2
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 1001
          Height = 469
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 2
          TabOrder = 0
          object Splitter1: TSplitter
            Left = 211
            Top = 3
            Height = 412
          end
          object Panel5: TPanel
            Left = 3
            Top = 3
            Width = 208
            Height = 412
            Align = alLeft
            BevelInner = bvLowered
            BorderWidth = 2
            TabOrder = 0
            object DBGrid4: TDBGrid
              Left = 4
              Top = 4
              Width = 200
              Height = 404
              Align = alClient
              BorderStyle = bsNone
              DataSource = DS31
              FixedColor = 11184727
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              Columns = <
                item
                  Expanded = False
                  FieldName = 'OLD_COST_UNT'
                  Title.Caption = #53076#46300
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 35
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'DEPT_NM'
                  Title.Caption = #49324#50857#48512#49436#47749
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 130
                  Visible = True
                end>
            end
          end
          object Panel6: TPanel
            Left = 214
            Top = 3
            Width = 784
            Height = 412
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 2
            TabOrder = 1
            object DBGrid3: TDBGrid
              Left = 4
              Top = 46
              Width = 776
              Height = 362
              Align = alClient
              BorderStyle = bsNone
              DataSource = DS32
              FixedColor = 11184727
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnColExit = DBGrid3ColExit
              OnEditButtonClick = DBGrid3EditButtonClick
              OnKeyDown = DBGrid3KeyDown
              Columns = <
                item
                  Color = 14277081
                  Expanded = False
                  FieldName = 'MGTNO'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44288#47532#48264#54840
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 80
                  Visible = True
                end
                item
                  Color = 14277081
                  Expanded = False
                  FieldName = 'MODEL_NM'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 145
                  Visible = True
                end
                item
                  Color = 14277081
                  Expanded = False
                  FieldName = 'SZ'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44508#44201
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 60
                  Visible = True
                end
                item
                  Color = 14277081
                  Expanded = False
                  FieldName = 'ACQ_DTE'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #52712#46301#51068#51088
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 80
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'MV_DTE1'
                  Title.Alignment = taCenter
                  Title.Caption = #51060#46041#51068#51088
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 80
                  Visible = True
                end
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'NEW_COST_UNT'
                  Title.Alignment = taCenter
                  Title.Caption = #51064#49688#49324#50857
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 74
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'lu_newcostunt'
                  Title.Alignment = taCenter
                  Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 120
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'NEW_DEPT_CD'
                  Title.Caption = #51064#49688#49324#50857#48512#49436
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'lu_newdeptnm'
                  Title.Alignment = taCenter
                  Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'NEW_POS'
                  Title.Alignment = taCenter
                  Title.Caption = #51064#49688#51116#47932#50948#52824
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 118
                  Visible = True
                end>
            end
            object Panel18: TPanel
              Left = 4
              Top = 4
              Width = 776
              Height = 42
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              object Panel19: TPanel
                Left = 0
                Top = 0
                Width = 87
                Height = 42
                Align = alLeft
                Caption = #51060#46041#49324#50976
                TabOrder = 0
              end
              object DBMemo1: TDBMemo
                Left = 87
                Top = 0
                Width = 689
                Height = 42
                Align = alClient
                BorderStyle = bsNone
                DataField = 'REASON'
                DataSource = DS32
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                ScrollBars = ssVertical
                TabOrder = 1
              end
            end
          end
          object Panel4: TPanel
            Left = 3
            Top = 415
            Width = 995
            Height = 51
            Align = alBottom
            TabOrder = 2
            object BitBtn4: TBitBtn
              Left = 873
              Top = 9
              Width = 100
              Height = 35
              Caption = #50836#52397#49325#51228
              TabOrder = 0
              OnClick = BitBtn4Click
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
              NumGlyphs = 2
            end
            object BtnSve3: TBitBtn
              Left = 773
              Top = 9
              Width = 100
              Height = 35
              Caption = #51200#51109
              TabOrder = 1
              OnClick = BtnSve3Click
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
        end
      end
    end
  end
  object Memo1: TMemo
    Left = 600
    Top = 280
    Width = 361
    Height = 233
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 2
    Visible = False
  end
  object GroupBox1: TGroupBox
    Left = 353
    Top = 5
    Width = 377
    Height = 71
    Caption = #51068#44292#51648#51221
    TabOrder = 3
    object Label2: TLabel
      Left = 9
      Top = 19
      Width = 72
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51064#49688#49324#50857#48512#49436
      Enabled = False
    end
    object Label1: TLabel
      Left = 9
      Top = 44
      Width = 72
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51060#46041#51068#51088
    end
    object DTP1: TDateTimePicker
      Left = 89
      Top = 41
      Width = 91
      Height = 20
      Date = 36446.803543981480000000
      Time = 36446.803543981480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = DTP1Change
    end
    object ed_DeptCD: TEdit
      Left = 89
      Top = 15
      Width = 91
      Height = 20
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = ed_DeptCDChange
      OnKeyPress = ed_DeptCDKeyPress
    end
    object DBLCBoxCU1: TDBLookupComboBox
      Left = 182
      Top = 15
      Width = 158
      Height = 20
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 1
      OnClick = DBLCBoxCU1Click
      OnKeyDown = DBLCBoxCU1KeyDown
      OnKeyPress = DBLCBoxCU1KeyPress
    end
    object med_mdte: TMaskEdit
      Left = 89
      Top = 41
      Width = 73
      Height = 20
      EditMask = '!####/##/##;1;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 2
      Text = '    -  -  '
    end
    object bbtnAllDefaultSet: TBitBtn
      Left = 182
      Top = 39
      Width = 158
      Height = 24
      Hint = #51060#46041#51068#51088#48143' '#51064#49688' '#49324#50857#48512#49436#47484' '#51068#44292' '#48320#44221#54633#45768#45796'.'
      Caption = '  '#51068#44292' '#51201#50857
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbtnAllDefaultSetClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
        000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
        00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
        F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
        0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
        FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
        FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
        0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
        00333377737FFFFF773333303300000003333337337777777333}
      NumGlyphs = 2
    end
  end
  object DS31: TDataSource
    DataSet = CDSET31
    OnDataChange = DS31DataChange
    Left = 94
    Top = 247
  end
  object DS32: TDataSource
    DataSet = CDSET32
    Left = 94
    Top = 281
  end
  object DS11: TDataSource
    DataSet = CDSET11
    Left = 94
    Top = 181
  end
  object DS21: TDataSource
    DataSet = CDSET21
    Left = 94
    Top = 214
  end
  object CDSET9: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 94
    Top = 313
    object CDSET9MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET9MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSET9SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSET9ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET9DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSET9ASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
    end
    object CDSET9OLD_ASSET_USE_DEPT: TStringField
      FieldName = 'OLD_ASSET_USE_DEPT'
    end
    object CDSET9BLDG: TStringField
      FieldName = 'BLDG'
    end
    object CDSET9FLOOR: TStringField
      FieldName = 'FLOOR'
    end
    object CDSET9PART: TStringField
      FieldName = 'PART'
    end
    object CDSET9ROOM: TStringField
      FieldName = 'ROOM'
    end
    object CDSET9POS: TStringField
      FieldName = 'POS'
    end
    object CDSET9ETC_IP: TStringField
      FieldName = 'ETC_IP'
    end
    object CDSET9HOSPI: TStringField
      FieldName = 'HOSPI'
    end
  end
  object CDSET11: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSET11BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '       A.MGTNO                        MGTNO,'
      '       convert(varchar,'#39#39')            MV_DTE1,'
      '       B.MODEL_NM                     MODEL_NM,'
      '       B.SZ                           SZ,'
      '       ISNULL(A.ASSET_OPER_DEPT, '#39#39')  ASSET_OPER_DEPT,'
      '       C.DEPT_NM                      ASSET_OPER_NM,'
      '       convert(varchar,'#39#39')            NEW_COST_UNT,'
      '       convert(varchar,'#39#39')            NEW_COST_NM,'
      '       ISNULL(A.BLDG, '#39#39')             BLDG,'
      '       ISNULL(A.FLOOR, '#39#39')            FLOOR,'
      '       ISNULL(A.PART, '#39#39')             PART,'
      '       ISNULL(A.ROOM, '#39#39')             ROOM,'
      '       convert(varchar,'#39#39')            ROOM_NM,'
      '       ISNULL(A.POS, '#39#39')              POS,'
      '       ISNULL(A.ETC_IP, '#39#39')           ETC_IP,'
      '       ISNULL(A.HOSPI, '#39#39')            HOSPI,'
      '       convert(varchar,'#39#39')            NEW_BLDG,'
      '       convert(varchar,'#39#39')            NEW_FLOOR,'
      '       convert(varchar,'#39#39')            NEW_POS'
      '  FROM GCFXASTT A, GCFXASDT B, CCDEPART C'
      ' WHERE'
      '       A.MGTNO = B.MGTNO'
      '   AND B.SEQNO = 1'
      '   AND A.ASSET_OPER_DEPT = C.DEPT_CD'
      '   AND A.MGTNO IS NOT NULL'
      '   AND B.DEAL_DTE IS NULL'
      '   ORDER BY A.MGTNO, B.SEQNO')
    Left = 52
    Top = 181
    object CDSET11MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSET11MV_DTE1: TStringField
      DisplayWidth = 20
      FieldName = 'MV_DTE1'
      EditMask = '!0000-!90-90;1;_'
    end
    object CDSET11MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSET11SZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSET11ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSET11ASSET_OPER_NM: TStringField
      FieldName = 'ASSET_OPER_NM'
      Size = 50
    end
    object CDSET11NEW_COST_UNT: TStringField
      FieldName = 'NEW_COST_UNT'
      Size = 7
    end
    object CDSET11lu_newcostunt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newcostunt'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_COST_UNT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET11BLDG: TStringField
      FieldName = 'BLDG'
      Size = 4
    end
    object CDSET11lu_newbldg: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newbldg'
      LookupDataSet = GC7DMS.CDSetRoom
      LookupKeyFields = 'mst_cd'
      LookupResultField = 'mst_nm'
      KeyFields = 'NEW_BLDG'
      LookupCache = True
      Lookup = True
    end
    object CDSET11FLOOR: TStringField
      FieldName = 'FLOOR'
      Size = 4
    end
    object CDSET11PART: TStringField
      FieldName = 'PART'
      Size = 1
    end
    object CDSET11ROOM: TStringField
      FieldName = 'ROOM'
      Size = 5
    end
    object CDSET11ROOM_NM: TStringField
      FieldName = 'ROOM_NM'
      Size = 1
    end
    object CDSET11POS: TStringField
      FieldName = 'POS'
      Size = 10
    end
    object CDSET11ETC_IP: TStringField
      FieldName = 'ETC_IP'
    end
    object CDSET11HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSET11NEW_BLDG: TStringField
      FieldName = 'NEW_BLDG'
      Size = 30
    end
    object CDSET11lu_oldbldg: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_oldbldg'
      LookupDataSet = GC7DMS.CDSetRoom
      LookupKeyFields = 'MST_CD'
      LookupResultField = 'MST_NM'
      KeyFields = 'BLDG'
      Lookup = True
    end
    object CDSET11NEW_FLOOR: TStringField
      FieldName = 'NEW_FLOOR'
      Size = 30
    end
    object CDSET11NEW_POS: TStringField
      FieldName = 'NEW_POS'
      Size = 30
    end
  end
  object CDSET21: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT                '
      '     A.MGTNO,          '
      '            A.MV_DTE,       '
      '         A.REGDTE,         '
      '        A.OLD_COST_UNT, '
      '          A.OLD_DEPT_CD,    '
      '           A.NEW_COST_UNT,  '
      '       A.NEW_DEPT_CD,    '
      '      R.REASON      '
      '    FROM GCFXMVDT A, GCFXMVRT R   '
      'WHERE 1=0')
    Left = 52
    Top = 214
    object CDSET21lu_newcostunt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newcostunt'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_COST_UNT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET21lu_newdepcd: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newdepcd'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET21lu_oldcostunt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_oldcostunt'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'OLD_COST_UNT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET21lu_olddeptcd: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_olddeptcd'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'OLD_DEPT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET21MGTNO: TStringField
      FieldName = 'MGTNO'
      ReadOnly = True
    end
    object CDSET21MV_DTE: TStringField
      FieldName = 'MV_DTE'
      ReadOnly = True
      EditMask = '####/##/##;0;_'
    end
    object CDSET21REGDTE: TStringField
      FieldName = 'REGDTE'
      ReadOnly = True
      EditMask = '####/##/##;0;_'
    end
    object CDSET21OLD_COST_UNT: TStringField
      FieldName = 'OLD_COST_UNT'
      ReadOnly = True
    end
    object CDSET21OLD_DEPT_CD: TStringField
      FieldName = 'OLD_DEPT_CD'
      ReadOnly = True
    end
    object CDSET21NEW_COST_UNT: TStringField
      FieldName = 'NEW_COST_UNT'
      ReadOnly = True
    end
    object CDSET21NEW_DEPT_CD: TStringField
      FieldName = 'NEW_DEPT_CD'
      ReadOnly = True
    end
    object CDSET21REASON: TStringField
      FieldName = 'REASON'
      Size = 1000
    end
  end
  object CDSET_CHK: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 52
    Top = 382
  end
  object CDSET31: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT A.OLD_COST_UNT OLD_COST_UNT,'
      '                C.DEPT_NM      DEPT_NM'
      '  FROM GCFXMVDT A, GCFXASTT B, CCDEPART C'
      ' WHERE A.MGTNO   = B.MGTNO'
      '   AND A.OLD_COST_UNT *= C.DEPT_CD'
      '   AND A.CHK_YN = '#39'N'#39
      
        '   AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT' +
        ' = '#39'21CA'#39')')
    Left = 52
    Top = 247
  end
  object CDSET32: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT                                       '
      '     C.MGTNO          MGTNO,                 '
      '     C.MODEL_NM       MODEL_NM,              '
      '      C.SZ             SZ,                   '
      '      A.ACCT_CD        ACCT_CD,              '
      '      C.ACQ_DTE        ACQ_DTE,              '
      '      B.NEW_COST_UNT   NEW_COST_UNT,         '
      '      B.NEW_DEPT_CD    NEW_DEPT_CD,          '
      '      B.NEW_POS        NEW_POS,              '
      '      B.MV_DTE         MV_DTE,               '
      '      '#39'          '#39'   MV_DTE1,              '
      '      B.REGDTE         REGDTE,               '
      '      B.OCHK_YN        OCHK_YN,              '
      '      D.HSP_CLS        HOSPI,                '
      '      R.REASON         REASON                 '
      '   FROM'
      '   GCFXASTT A, GCFXMVDT B, GCFXMVRT R, '
      'GCFXASDT C, CCDEPART D'
      '   WHERE 1=0')
    Left = 52
    Top = 281
    object CDSET32MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET32MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
    end
    object CDSET32SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSET32ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSET32ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
    end
    object CDSET32NEW_COST_UNT: TStringField
      FieldName = 'NEW_COST_UNT'
    end
    object CDSET32NEW_DEPT_CD: TStringField
      FieldName = 'NEW_DEPT_CD'
    end
    object CDSET32NEW_POS: TStringField
      FieldName = 'NEW_POS'
    end
    object CDSET32MV_DTE: TStringField
      FieldName = 'MV_DTE'
      EditMask = '!0000-!90-90;1;_'
    end
    object CDSET32REGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object CDSET32lu_newcostunt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newcostunt'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_COST_UNT'
      Size = 30
      Lookup = True
    end
    object CDSET32lu_newdeptnm: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newdeptnm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      Size = 30
      Lookup = True
    end
    object CDSET32MV_DTE1: TStringField
      FieldName = 'MV_DTE1'
      EditMask = '!0000-!90-90;1;_'
    end
    object CDSET32OCHK_YN: TStringField
      FieldName = 'OCHK_YN'
    end
    object CDSET32HOSPI: TStringField
      FieldName = 'HOSPI'
    end
    object CDSET32REASON: TStringField
      FieldName = 'REASON'
      Size = 1000
    end
  end
  object CDSet32_F: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT                                       '
      '     C.MGTNO          MGTNO,                 '
      '     C.MODEL_NM       MODEL_NM,              '
      '      C.SZ             SZ,                   '
      '      A.ACCT_CD        ACCT_CD,              '
      '      C.ACQ_DTE        ACQ_DTE,              '
      '      B.NEW_COST_UNT   NEW_COST_UNT,         '
      '      B.NEW_DEPT_CD    NEW_DEPT_CD,          '
      '      B.NEW_POS        NEW_POS,              '
      '      B.MV_DTE         MV_DTE,               '
      '      '#39'          '#39'   MV_DTE1,              '
      '      B.REGDTE         REGDTE,               '
      '      B.OCHK_YN        OCHK_YN,              '
      '      D.HSP_CLS        HOSPI,                '
      '      R.REASON         REASON                 '
      '   FROM'
      '   GCFXASTT A, GCFXMVDT B, GCFXMVRT R, '
      'GCFXASDT C, CCDEPART D'
      '   WHERE 1=0'
      '')
    Left = 94
    Top = 351
    object CDSet32_FMGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSet32_FMODEL_NM: TStringField
      FieldName = 'MODEL_NM'
    end
    object CDSet32_FSZ: TStringField
      FieldName = 'SZ'
    end
    object CDSet32_FACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSet32_FACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSet32_FNEW_COST_UNT: TStringField
      FieldName = 'NEW_COST_UNT'
    end
    object CDSet32_FNEW_DEPT_CD: TStringField
      FieldName = 'NEW_DEPT_CD'
    end
    object CDSet32_FNEW_POS: TStringField
      FieldName = 'NEW_POS'
    end
    object CDSet32_FMV_DTE: TStringField
      FieldName = 'MV_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSet32_FREGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object CDSet32_Flu_newcostunt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newcostunt'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_COST_UNT'
      Size = 30
      Lookup = True
    end
    object CDSet32_Flu_newdeptnm: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newdeptnm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      Size = 30
      Lookup = True
    end
    object CDSet32_FMV_DTE1: TStringField
      FieldName = 'MV_DTE1'
      EditMask = '####/##/##;0;_'
    end
    object CDSet32_FOCHK_YN: TStringField
      FieldName = 'OCHK_YN'
    end
    object CDSet32_FHOSPI: TStringField
      FieldName = 'HOSPI'
    end
    object CDSet32_FREASON: TStringField
      FieldName = 'REASON'
      Size = 1000
    end
  end
  object CDset6: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 52
    Top = 313
  end
  object CDSET12: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSET11BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '       A.MGTNO                        MGTNO,'
      '       convert(varchar,'#39#39')            MV_DTE1,'
      '       B.MODEL_NM                     MODEL_NM,'
      '       B.SZ                           SZ,'
      '       ISNULL(A.ASSET_OPER_DEPT, '#39#39')  ASSET_OPER_DEPT,'
      '       C.DEPT_NM                      ASSET_OPER_NM,'
      '       convert(varchar,'#39#39')            NEW_COST_UNT,'
      '       convert(varchar,'#39#39')            NEW_COST_NM,'
      '       ISNULL(A.BLDG, '#39#39')             BLDG,'
      '       ISNULL(A.FLOOR, '#39#39')            FLOOR,'
      '       ISNULL(A.PART, '#39#39')             PART,'
      '       ISNULL(A.ROOM, '#39#39')             ROOM,'
      '       convert(varchar,'#39#39')            ROOM_NM,'
      '       ISNULL(A.POS, '#39#39')              POS,'
      '       ISNULL(A.ETC_IP, '#39#39')           ETC_IP,'
      '       ISNULL(A.HOSPI, '#39#39')            HOSPI,'
      '       convert(varchar,'#39#39')            NEW_BLDG,'
      '       convert(varchar,'#39#39')            NEW_FLOOR,'
      '       convert(varchar,'#39#39')            NEW_POS'
      '  FROM GCFXASTT A, GCFXASDT B, CCDEPART C'
      ' WHERE'
      '       A.MGTNO = B.MGTNO'
      '   AND B.SEQNO = 1'
      '   AND A.ASSET_OPER_DEPT = C.DEPT_CD'
      '   AND A.MGTNO IS NOT NULL'
      '   AND B.DEAL_DTE IS NULL'
      '   ORDER BY A.MGTNO, B.SEQNO')
    Left = 52
    Top = 351
    object StringField1: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object StringField2: TStringField
      DisplayWidth = 20
      FieldName = 'MV_DTE1'
      EditMask = '!0000-!90-90;1;_'
    end
    object StringField3: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object StringField4: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object StringField5: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object StringField6: TStringField
      FieldName = 'ASSET_OPER_NM'
      Size = 50
    end
    object StringField7: TStringField
      FieldName = 'NEW_COST_UNT'
      Size = 7
    end
    object StringField8: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newcostunt'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_COST_UNT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object StringField9: TStringField
      FieldName = 'BLDG'
      Size = 4
    end
    object StringField10: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newbldg'
      LookupDataSet = GC7DMS.CDSetRoom
      LookupKeyFields = 'mst_cd'
      LookupResultField = 'mst_nm'
      KeyFields = 'NEW_BLDG'
      LookupCache = True
      Lookup = True
    end
    object StringField11: TStringField
      FieldName = 'FLOOR'
      Size = 4
    end
    object StringField12: TStringField
      FieldName = 'PART'
      Size = 1
    end
    object StringField13: TStringField
      FieldName = 'ROOM'
      Size = 5
    end
    object StringField14: TStringField
      FieldName = 'ROOM_NM'
      Size = 1
    end
    object StringField15: TStringField
      FieldName = 'POS'
      Size = 10
    end
    object StringField16: TStringField
      FieldName = 'ETC_IP'
    end
    object StringField17: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object StringField18: TStringField
      FieldName = 'NEW_BLDG'
      Size = 30
    end
    object StringField19: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_oldbldg'
      LookupDataSet = GC7DMS.CDSetRoom
      LookupKeyFields = 'MST_CD'
      LookupResultField = 'MST_NM'
      KeyFields = 'BLDG'
      Lookup = True
    end
    object StringField20: TStringField
      FieldName = 'NEW_FLOOR'
      Size = 30
    end
    object StringField21: TStringField
      FieldName = 'NEW_POS'
      Size = 30
    end
  end
end
