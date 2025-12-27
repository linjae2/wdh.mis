object GE3103S0: TGE3103S0
  Left = 398
  Top = 216
  BorderStyle = bsSingle
  Caption = #54408#51032#45824#49345' '#49440#53469'/ '#54408#51032' (GE3103S0)'
  ClientHeight = 570
  ClientWidth = 1026
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Label17: TLabel
    Left = 63
    Top = 14
    Width = 90
    Height = 13
    Caption = #44396#47588#50836#44396#48264#54840
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label18: TLabel
    Left = 296
    Top = 12
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Label19: TLabel
    Left = 206
    Top = 12
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Label20: TLabel
    Left = 365
    Top = 13
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Label12: TLabel
    Left = 245
    Top = 38
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Label13: TLabel
    Left = 307
    Top = 38
    Width = 6
    Height = 12
    Caption = '-'
  end
  object Label14: TLabel
    Left = 179
    Top = 38
    Width = 6
    Height = 12
    Caption = '-'
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1026
    Height = 570
    ActivePage = TabSheet3
    Align = alClient
    TabOrder = 0
    OnChange = PageControl1Change
    object TabSheet2: TTabSheet
      Caption = #54408#51032#45824#49345#49440#53469
      object Panel3: TPanel
        Left = 0
        Top = 498
        Width = 1018
        Height = 45
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 0
        object spb_Detail: TSpeedButton
          Left = 9
          Top = 8
          Width = 192
          Height = 30
          Hint = #54788#51116' '#49440#53469' '#46108' '#44396#47588#50836#44396#50640' '#45824#54644' '#49464#48512' '#49324#54637' '#51312#54924' '#49884' '#53364#47533' '#54616#49464#50836'!!'
          Caption = #51217#49688#48264#54840' '#49464#48512#49324#54637
          Flat = True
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
          ParentShowHint = False
          ShowHint = True
          Visible = False
          OnClick = spb_DetailClick
        end
        object spb_change: TSpeedButton
          Left = 346
          Top = 8
          Width = 102
          Height = 30
          Caption = #47932#54408#53076#46300#48320#44221
          Flat = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          Visible = False
          OnClick = spb_changeClick
        end
        object bbtChoice: TBitBtn
          Left = 795
          Top = 8
          Width = 90
          Height = 30
          Hint = #54868#47732#50640#49436' '#54408#51032#46321#47197' '#54616#49884#44256#51088' '#54616#45716' '#51088#47308#47484' '#49440#53469#54616#44256' '#49440#53469#51012' '#53364#47533' '#54616#49464#50836'!!'
          Caption = #49440#53469
          ModalResult = 1
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          Visible = False
          OnClick = bbtChoiceClick
          Glyph.Data = {
            DE010000424DDE01000000000000760000002800000024000000120000000100
            0400000000006801000000000000000000001000000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333333333333333330000333333333333333333333333F33333333333
            00003333344333333333333333388F3333333333000033334224333333333333
            338338F3333333330000333422224333333333333833338F3333333300003342
            222224333333333383333338F3333333000034222A22224333333338F338F333
            8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
            33333338F83338F338F33333000033A33333A222433333338333338F338F3333
            0000333333333A222433333333333338F338F33300003333333333A222433333
            333333338F338F33000033333333333A222433333333333338F338F300003333
            33333333A222433333333333338F338F00003333333333333A22433333333333
            3338F38F000033333333333333A223333333333333338F830000333333333333
            333A333333333333333338330000333333333333333333333333333333333333
            0000}
          NumGlyphs = 2
        end
        object bbtExit: TBitBtn
          Left = 886
          Top = 8
          Width = 90
          Height = 30
          Hint = #51089#50629#51012' '#51333#47308#54616#49892' '#46412' '#49440#53469#54616#49464#50836'!!'
          Caption = #51333#47308'(&X)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = bbtExitClick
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
        object edPasswd: TEdit
          Left = 508
          Top = 8
          Width = 42
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          PasswordChar = '*'
          TabOrder = 2
          Visible = False
        end
        object BB_Excel: TBitBtn
          Left = 562
          Top = 8
          Width = 116
          Height = 30
          Caption = 'EXCEL '#52636#47141
          TabOrder = 3
          Visible = False
          OnClick = BB_ExcelClick
          Glyph.Data = {
            B6050000424DB605000000000000360000002800000015000000160000000100
            18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
            7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
            BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
            7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
            FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
            7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
            FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
            000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
            000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
            BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
            007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
            007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
            007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
            007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
            007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
        end
        object bbtChoiceAppend: TBitBtn
          Left = 705
          Top = 8
          Width = 90
          Height = 30
          Hint = #54868#47732#50640#49436' '#54408#51032#46321#47197' '#54616#49884#44256#51088' '#54616#45716' '#51088#47308#47484' '#49440#53469#54616#44256' '#49440#53469#51012' '#53364#47533' '#54616#49464#50836'!!'
          Caption = #52628#44032#49440#53469
          ModalResult = 1
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          Visible = False
          OnClick = bbtChoiceClick
          Glyph.Data = {
            DE010000424DDE01000000000000760000002800000024000000120000000100
            0400000000006801000000000000000000001000000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333333333333333330000333333333333333333333333F33333333333
            00003333344333333333333333388F3333333333000033334224333333333333
            338338F3333333330000333422224333333333333833338F3333333300003342
            222224333333333383333338F3333333000034222A22224333333338F338F333
            8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
            33333338F83338F338F33333000033A33333A222433333338333338F338F3333
            0000333333333A222433333333333338F338F33300003333333333A222433333
            333333338F338F33000033333333333A222433333333333338F338F300003333
            33333333A222433333333333338F338F00003333333333333A22433333333333
            3338F38F000033333333333333A223333333333333338F830000333333333333
            333A333333333333333338330000333333333333333333333333333333333333
            0000}
          NumGlyphs = 2
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1018
        Height = 498
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvNone
        BorderWidth = 4
        TabOrder = 1
        object Splitter1: TSplitter
          Left = 5
          Top = 377
          Width = 1008
          Height = 6
          Cursor = crVSplit
          Align = alBottom
          Beveled = True
          Visible = False
        end
        object dbgd1: TDBGrid
          Left = 5
          Top = 117
          Width = 1008
          Height = 260
          Align = alClient
          BorderStyle = bsNone
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnCellClick = dbgd1CellClick
          OnEditButtonClick = dbgd1EditButtonClick
          OnKeyDown = dbgd1KeyDown
          OnTitleClick = dbgd1TitleClick
          Columns = <
            item
              ButtonStyle = cbsEllipsis
              Expanded = False
              FieldName = 'StateFlag'
              PickList.Strings = (
                'Y'
                'N')
              Title.Alignment = taCenter
              Title.Caption = #49440#53469
              Width = 49
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'ACPTNO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51217#49688#48264#54840
              Width = 114
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'ACPT_DTE'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51217#49688#51068#51088
              Width = 98
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'BUY_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50836#44396#48264#54840
              Width = 143
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEPT_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50836#44396#48512#49436
              Width = 119
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DTE'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50836#44396#51068#51088
              Width = 89
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_CNT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#44148#49688
              Width = 81
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'TOT_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #54633#44228#44552#50529
              Width = 136
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'BUY_REQ_EXP'
              Title.Alignment = taCenter
              Title.Caption = #44396#48516
              Width = 42
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'CNSLT_END_CLS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49345#53468
              Width = 55
              Visible = True
            end>
        end
        object dbgd_Detail: TDBGrid
          Left = 5
          Top = 383
          Width = 1008
          Height = 110
          Align = alBottom
          BorderStyle = bsNone
          DataSource = DS2
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 2
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          OnKeyDown = dbgd_DetailKeyDown
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'LINE_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #48264#54840
              Width = 32
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'ASSET_CLS'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51088
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_CD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 76
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_SUBCD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = 'SUB'
              Width = 31
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NM_KOR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Width = 214
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'SZ'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44508#44201
              Width = 98
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'UNT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45800#50948
              Width = 38
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'CNSLT_GRP'
              Title.Alignment = taCenter
              Title.Caption = #44288#47532#44400
              Width = 50
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MAYB_PRC'
              Title.Alignment = taCenter
              Title.Caption = #52628#51221#45800#44032
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'AUTH_QTY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50836#44396#49688#47049
              Width = 69
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'CNSLT_SUM_QTY'
              Title.Alignment = taCenter
              Title.Caption = #54408#51032#45572#44228#49688#47049
              Width = 91
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'CNSLT_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #54408#51032#48264#54840
              Width = 158
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'CNSLT_END_CLS'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #54408#51032
              Visible = True
            end>
        end
        object Panel4: TPanel
          Left = 5
          Top = 5
          Width = 1008
          Height = 112
          Align = alTop
          TabOrder = 1
          object Label27: TLabel
            Left = 138
            Top = 72
            Width = 78
            Height = 12
            Caption = #44396#47588#50836#44396#48512#49436
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object spb3: TSpeedButton
            Left = 304
            Top = 69
            Width = 21
            Height = 20
            Hint = #48512#49436#51312#54924
            Flat = True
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
            ParentShowHint = False
            ShowHint = True
            OnClick = spb3Click
          end
          object spbDept1: TSpeedButton
            Left = 256
            Top = 88
            Width = 23
            Height = 22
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
            Visible = False
            OnClick = spbDept1Click
          end
          object gbx2: TGroupBox
            Left = 126
            Top = 18
            Width = 358
            Height = 43
            Caption = #51217#49688#48264#54840' '#48324
            TabOrder = 1
            object Label9: TLabel
              Left = 19
              Top = 19
              Width = 56
              Height = 13
              Caption = #51217#49688#48264#54840
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 96
              Top = 18
              Width = 6
              Height = 12
              Caption = '-'
            end
            object Label2: TLabel
              Left = 155
              Top = 18
              Width = 6
              Height = 12
              Caption = '-'
            end
            object Label4: TLabel
              Left = 219
              Top = 18
              Width = 6
              Height = 12
              Caption = '-'
            end
            object Label11: TLabel
              Left = 281
              Top = 18
              Width = 7
              Height = 13
              Caption = '~'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ParentFont = False
            end
            object ST1: TStaticText
              Left = 82
              Top = 16
              Width = 11
              Height = 19
              AutoSize = False
              BorderStyle = sbsSunken
              Caption = 'L'
              Color = clInfoBk
              ParentColor = False
              TabOrder = 0
            end
            object SE1: TSpinEdit
              Left = 166
              Top = 15
              Width = 52
              Height = 21
              MaxLength = 4
              MaxValue = 1
              MinValue = 1
              TabOrder = 1
              Value = 1999
            end
            object edSeq1: TEdit
              Left = 231
              Top = 15
              Width = 46
              Height = 20
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 2
              OnChange = edSeq1Change
            end
            object edSeq2: TEdit
              Left = 294
              Top = 15
              Width = 46
              Height = 20
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 3
            end
            object S_DEPT_CD: TEdit
              Left = 106
              Top = 16
              Width = 48
              Height = 20
              CharCase = ecUpperCase
              Color = clInfoBk
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              TabOrder = 4
              Text = 'PU'
            end
          end
          object gbx1: TGroupBox
            Left = 126
            Top = 18
            Width = 358
            Height = 43
            Caption = #51217#49688#44592#44036' '#48324
            TabOrder = 2
            object Label23: TLabel
              Left = 19
              Top = 19
              Width = 48
              Height = 12
              Caption = #51217#49688#44592#44036
            end
            object Label29: TLabel
              Left = 210
              Top = 18
              Width = 6
              Height = 12
              Caption = '~'
            end
            object DTP2: TDateTimePicker
              Left = 230
              Top = 14
              Width = 100
              Height = 20
              Date = 36251.425363541670000000
              Time = 36251.425363541670000000
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 0
            end
            object DTP1: TDateTimePicker
              Left = 95
              Top = 14
              Width = 100
              Height = 20
              Date = 36251.425363541670000000
              Time = 36251.425363541670000000
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 1
            end
          end
          object rg1: TRadioGroup
            Left = 499
            Top = 17
            Width = 105
            Height = 84
            Caption = #51088#49328#44396#48516
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #51116#44256#51088#49328
              #44256#51221#51088#49328
              #48512#50808#51088#49328
              #51649#51217#48708#50857)
            ParentFont = False
            TabOrder = 4
            OnClick = rg1Click
          end
          object rg2: TRadioGroup
            Left = 608
            Top = 17
            Width = 101
            Height = 84
            Caption = #44228#50557#44396#48516
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clTeal
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #51068#48152#44228#50557
              #45800#44032#44228#50557)
            ParentFont = False
            TabOrder = 5
            OnClick = rg2Click
          end
          object rg0: TRadioGroup
            Left = 9
            Top = 18
            Width = 109
            Height = 80
            Caption = #51312#54924' '#49440#53469
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #51217#49688#44592#44036#48324
              #51217#49688#48264#54840#48324)
            ParentFont = False
            TabOrder = 0
            OnClick = rg0Click
          end
          object bbtFind: TBitBtn
            Left = 874
            Top = 71
            Width = 90
            Height = 30
            Hint = #49440#53469' '#49324#54637#51012' '#49440#53469' '#54616#49888' '#54980' '#53364#47533' '#54616#49464#50836'!!'
            Caption = #51312#54924'(&F)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 6
            OnClick = bbtFindClick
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
          object DTP4: TDateTimePicker
            Left = 12
            Top = 3
            Width = 41
            Height = 20
            Date = 36269.712593981480000000
            Time = 36269.712593981480000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 8
            Visible = False
          end
          object combx_Dept: TComboBox
            Left = 232
            Top = 69
            Width = 69
            Height = 20
            CharCase = ecUpperCase
            ImeMode = imSAlpha
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 0
            MaxLength = 5
            TabOrder = 7
            OnChange = combx_DeptChange
            OnExit = combx_DeptExit
            OnKeyDown = combx_DeptKeyDown
          end
          object stx_DeptNm: TStaticText
            Left = 328
            Top = 68
            Width = 144
            Height = 21
            AutoSize = False
            BorderStyle = sbsSingle
            Color = clInfoBk
            ParentColor = False
            TabOrder = 3
          end
          object chk_F: TCheckBox
            Left = 392
            Top = 92
            Width = 82
            Height = 17
            Hint = #51473#50521#44277#44553#44284#51032' '#49440#45225#51012' '#51312#54924'  '#49884' '#51216#44160#54620#45796'.'
            Caption = #49440#45225'(Yes)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 9
            Visible = False
            OnClick = chk_FClick
          end
          object rg5: TRadioGroup
            Left = 712
            Top = 17
            Width = 103
            Height = 84
            Hint = #51312#54924' '#49440#53469#51012' '#49440#53469#54616#49888' '#54980' '#51312#54924' '#48260#53948#51012' '#53364#47533' '#54616#49464#50836'!!'
            Caption = #54408#51032#49345#53468
            ItemIndex = 0
            Items.Strings = (
              #54408#51032#45824#49345
              #54408#51032#50756#47308
              #51204#52404)
            ParentShowHint = False
            ShowHint = True
            TabOrder = 10
          end
        end
        object dbgd_change: TDBGrid
          Left = 543
          Top = 193
          Width = 175
          Height = 77
          DataSource = DS_Conv
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 3
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          OnKeyDown = dbgd_DetailKeyDown
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'ASSET_CLS'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51088
              Width = 22
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_CD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 70
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_SUBCD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = 'SUB'
              Width = 35
              Visible = True
            end>
        end
        object BitBtn2: TBitBtn
          Left = 17
          Top = 117
          Width = 50
          Height = 20
          Hint = #51204#52404#49440#53469' / '#52712#49548
          ModalResult = 8
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          OnClick = BitBtn2Click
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
    end
    object TabSheet3: TTabSheet
      Caption = #54408#51032#46321#47197
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1018
        Height = 491
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvNone
        BorderWidth = 4
        TabOrder = 0
        object dbgd2: TDBGrid
          Left = 5
          Top = 125
          Width = 1008
          Height = 361
          Align = alClient
          BorderStyle = bsNone
          DataSource = DS3
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          PopupMenu = PopupMenu1
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = dbgd2ColExit
          OnEditButtonClick = dbgd2EditButtonClick
          OnKeyDown = dbgd2KeyDown
          Columns = <
            item
              ButtonStyle = cbsEllipsis
              Expanded = False
              FieldName = 'StateFlag'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              PickList.Strings = (
                'Y'
                'N')
              Title.Alignment = taCenter
              Title.Caption = #49440#53469
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 50
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_ACPTNO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51217#49688#48264#54840
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 114
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'B_CNSLT_GRP'
              Title.Alignment = taCenter
              Title.Caption = #44536#47353
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'C_ACCT_CD'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #44228#51221
              Width = 43
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_ASSET_CLS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Caption = #51088#49328#44396#48516
              Width = 16
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_MTR_CD'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 62
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_MTR_SUBCD'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = 'SUB'
              Width = 28
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'C_MTR_NM_KOR'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 137
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'C_SZ'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44508' '#44201
              Width = 80
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'C_UNT'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45800#50948
              Width = 33
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_BUY_REQ_QTY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50836#44396#49688#47049
              Width = 72
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'B_CONSULT_QTY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #49688' '#47049
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 79
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'B_CNSLT_PRC'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #45800' '#44032
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 89
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_CNSLT_MONY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44552' '#50529
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 117
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag1'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Caption = #49345#53468
              Width = 33
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_CASE_UNT'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Caption = #54252#51109#45800#50948
              Width = 30
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_CONV_QTY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Caption = #54872#49328#49688#47049
              Width = 30
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_LINE_NO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Caption = #48264#54840
              Width = 0
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_BID_NO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Caption = #51077#52272#48264#54840
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clRed
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 30
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_RE_CNSLT_YN'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Caption = #51116#54408#51032#50668#48512
              Width = 30
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_LOW_APP_MONY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Caption = #52572#51200#53804#52272#44552
              Width = 31
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_BUY_REQ_NO'
              Title.Alignment = taCenter
              Title.Caption = #44396#47588#50836#44396#48264#54840
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -12
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 126
              Visible = True
            end>
        end
        object Panel6: TPanel
          Left = 5
          Top = 5
          Width = 1008
          Height = 120
          Align = alTop
          TabOrder = 1
          object spb0: TSpeedButton
            Left = 604
            Top = 5
            Width = 83
            Height = 23
            Hint = #47784#46304'  '#49440#53469#46108' '#51088#47308#47484' '#52712#49548' '#49884' '#53364#47533' '#54616#49464#50836'!!'
            Caption = #49440#53469#52712#49548
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clTeal
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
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
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
            Visible = False
            OnClick = spb0Click
          end
          object spb1: TSpeedButton
            Left = 604
            Top = 5
            Width = 83
            Height = 23
            Hint = #47784#46304' '#51088#47308#47484' '#49440#53469' '#54624' '#46412' '#53364#47533' '#54616#49464#50836'!!'
            Caption = #51204#52404#49440#53469
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clTeal
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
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
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
            OnClick = spb1Click
          end
          object Label22: TLabel
            Left = 12
            Top = 20
            Width = 59
            Height = 12
            Caption = #54408#51032' '#48264#54840
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label47: TLabel
            Left = 22
            Top = 44
            Width = 48
            Height = 12
            Caption = #54408#51032#51068#51088
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 163
            Top = 18
            Width = 7
            Height = 13
            Caption = '-'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label16: TLabel
            Left = 99
            Top = 18
            Width = 7
            Height = 13
            Caption = '-'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 226
            Top = 18
            Width = 7
            Height = 13
            Caption = '-'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 35
            Top = 71
            Width = 36
            Height = 12
            Caption = #44148'  '#47749
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 35
            Top = 95
            Width = 36
            Height = 12
            Caption = #50857'  '#46020
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label5: TLabel
            Left = 586
            Top = 34
            Width = 12
            Height = 12
            Caption = #48708
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 694
            Top = 97
            Width = 24
            Height = 12
            Caption = #44148#49688
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label10: TLabel
            Left = 798
            Top = 97
            Width = 48
            Height = 12
            Caption = #54633#44228#44552#50529
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 694
            Top = 9
            Width = 72
            Height = 12
            Caption = #44396#47588#50836#44396#48512#49436
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label24: TLabel
            Left = 586
            Top = 49
            Width = 12
            Height = 12
            Caption = #44256
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label25: TLabel
            Left = 489
            Top = 76
            Width = 36
            Height = 12
            Caption = #44536#47353'NO'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object spb2: TSpeedButton
            Left = 532
            Top = 93
            Width = 74
            Height = 22
            Hint = #49440#53469' '#46104#50612' '#45336#50612#50728' '#47784#46304' '#51088#47308#47484' '#49440#53469' '#54624' '#46412' '#53364#47533' '#54616#49464#50836'!!'
            Caption = #51312' '#54924
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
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
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            OnClick = spb2Click
          end
          object Label26: TLabel
            Left = 615
            Top = 75
            Width = 96
            Height = 12
            Caption = #51077#52272' '#48143' '#44228#50557#48169#48277
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Edit1: TEdit
            Left = 487
            Top = 93
            Width = 43
            Height = 20
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 16
          end
          object BdMonyNm: TEdit
            Left = 724
            Top = 70
            Width = 249
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 100
            ParentFont = False
            TabOrder = 15
          end
          object DTP3: TDateTimePicker
            Left = 86
            Top = 40
            Width = 98
            Height = 20
            Date = 36251.425363541670000000
            Time = 36251.425363541670000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 2
            OnChange = DTP3Change
          end
          object ST3: TStaticText
            Left = 86
            Top = 15
            Width = 11
            Height = 21
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'M'
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 4
          end
          object SE2: TSpinEdit
            Left = 174
            Top = 15
            Width = 52
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 1
            MinValue = 1
            ParentFont = False
            TabOrder = 3
            Value = 1999
          end
          object ed_seq: TEdit
            Left = 237
            Top = 15
            Width = 41
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 0
            OnChange = ed_seqChange
          end
          object ED4: TEdit
            Left = 86
            Top = 68
            Width = 324
            Height = 20
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 50
            TabOrder = 5
          end
          object ED5: TEdit
            Left = 86
            Top = 93
            Width = 324
            Height = 20
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 100
            TabOrder = 6
          end
          object Memo1: TMemo
            Left = 603
            Top = 30
            Width = 369
            Height = 38
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 1000
            TabOrder = 7
          end
          object rg3: TRadioGroup
            Left = 415
            Top = 12
            Width = 80
            Height = 50
            Caption = #52712#46301#44396#48516
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #45236' '#51088
              #50808' '#51088)
            ParentFont = False
            TabOrder = 8
            OnClick = rg3Click
          end
          object rg4: TRadioGroup
            Left = 497
            Top = 12
            Width = 80
            Height = 50
            Caption = #44228#50557#48169#48277
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #49688' '#51032
              #51077' '#52272)
            ParentFont = False
            TabOrder = 9
            OnClick = rg4Click
          end
          object stMtr_cnt: TStaticText
            Left = 724
            Top = 95
            Width = 63
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clPurple
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 10
          end
          object stTot_mony: TStaticText
            Left = 856
            Top = 95
            Width = 116
            Height = 18
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = '0'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clPurple
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 11
          end
          object ST5: TStaticText
            Left = 780
            Top = 7
            Width = 60
            Height = 17
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 12
          end
          object ST6: TStaticText
            Left = 842
            Top = 7
            Width = 126
            Height = 17
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 13
          end
          object bbtFind1: TBitBtn
            Left = 284
            Top = 11
            Width = 90
            Height = 30
            Hint = #51089#49457' '#46108' '#54408#51032#48264#54840#47196' '#51312#54924' '#54624' '#46412' '#49440#53469#54616#49464#50836'!!'
            BiDiMode = bdRightToLeft
            Caption = #51312#54924'(&F)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentBiDiMode = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = bbtFind1Click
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
          object rg6: TRadioGroup
            Left = 415
            Top = 63
            Width = 69
            Height = 51
            Caption = #51312#54924
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #51204#52404
              #44396#47353)
            ParentFont = False
            TabOrder = 14
            OnClick = rg6Click
          end
          object ST4: TEdit
            Left = 110
            Top = 15
            Width = 48
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ParentFont = False
            TabOrder = 17
            Text = '22BA'
          end
        end
        object BitBtn1: TBitBtn
          Left = 17
          Top = 125
          Width = 51
          Height = 20
          Hint = #51204#52404#49440#53469' / '#52712#49548
          ModalResult = 8
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = BitBtn1Click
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
      object Panel5: TPanel
        Left = 0
        Top = 491
        Width = 1018
        Height = 52
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 1
        object bbtDelete: TBitBtn
          Left = 565
          Top = 7
          Width = 132
          Height = 30
          Hint = #54408#51032#48264#54840#47484' '#49325#51228' '#49884' '#53364#47533' '#54616#49464#50836'!!'
          Caption = #54408#51032#48264#54840#49325#51228'(&D)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          Visible = False
          OnClick = bbtDeleteClick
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
        object bbtBid_Choice: TBitBtn
          Left = 200
          Top = 7
          Width = 122
          Height = 30
          Hint = #44228#50557#51060' '#51077#52272#51064' '#44221#50864' '#51077#52272#44288#47532#47196' '#51060#46041#54633#45768#45796'!!'
          Caption = #45236'/'#50808#51088'('#51068#48152')'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          Visible = False
          OnClick = bbtBid_ChoiceClick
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
        object bbtBid_Med: TBitBtn
          Left = 98
          Top = 7
          Width = 103
          Height = 30
          Caption = #45236#51088'('#50557#54408')'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          Visible = False
          OnClick = bbtBid_MedClick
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
        object bbtExit1: TBitBtn
          Left = 891
          Top = 7
          Width = 86
          Height = 30
          Hint = #51089#50629#51012' '#51333#47308' '#49884' '#49440#53469#54616#49464#50836'!!'
          Caption = #51333#47308'(&X)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = bbtExitClick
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
        object bbtSave: TBitBtn
          Left = 805
          Top = 7
          Width = 86
          Height = 30
          Hint = #54408#51032#52628#44032', '#49688#51221' '#49884' '#53364#47533' '#54616#49464#50836'!!'
          Caption = #51200#51109'(&S)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          Visible = False
          OnClick = bbtSaveClick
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
        object bbtCont: TBitBtn
          Left = 322
          Top = 7
          Width = 111
          Height = 30
          Hint = #49688#51032#44228#50557' '#49884' '#48148#47196' '#44228#50557#44288#47532#47196' '#51060#46041' '#49884' '#49324#50857#54633#45768#45796'!!'
          Caption = #49688#51032#44228#50557
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clPurple
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          OnClick = bbtContClick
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
        object bbtNew: TBitBtn
          Left = 433
          Top = 7
          Width = 133
          Height = 30
          Hint = #49440#53469' '#54980' '#54408#51032#48264#54840#52628#44032' '#53364#47533' '#54980' '#51200#51109#47484' Click'#49884' '#49352#47196#50868' '#54408#51032#48264#54840#44032' '#49373#49457#46121#45768#45796'.'
          Caption = #54408#51032#48264#54840#52628#44032'(&N)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 6
          Visible = False
          OnClick = bbtNewClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
            333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
            0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
            07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
            07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
            0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
            33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
            B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
            3BB33773333773333773B333333B3333333B7333333733333337}
          NumGlyphs = 2
        end
        object Bbt_Excel: TBitBtn
          Left = 6
          Top = 7
          Width = 92
          Height = 30
          Caption = #50641#49472
          TabOrder = 7
          OnClick = Bbt_ExcelClick
          Glyph.Data = {
            B6050000424DB605000000000000360000002800000015000000160000000100
            18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
            7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
            BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
            7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
            FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
            7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
            FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
            000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
            000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
            BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
            007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
            007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
            007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
            007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
            007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
            BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
        end
        object BitBtn3: TBitBtn
          Left = 699
          Top = 7
          Width = 104
          Height = 30
          Hint = #54408#51032#51088#47308#51473' '#44060#48324#47932#54408' '#49325#51228#49884' '#53364#47533' '#54616#49464#50836'!!'
          Caption = #47932#54408#49325#51228
          ParentShowHint = False
          ShowHint = True
          TabOrder = 8
          OnClick = BitBtn3Click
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 100
    Top = 182
  end
  object DS3: TDataSource
    DataSet = CDSet3
    OnUpdateData = DS3UpdateData
    Left = 391
    Top = 262
  end
  object DS2: TDataSource
    DataSet = CDSet_Detail
    Left = 222
    Top = 285
  end
  object DBSumList1: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'B_CNSLT_MONY'
      end>
    DataSet = CDSet3
    SumListChanged = DBSumList1SumListChanged
    Left = 589
    Top = 272
  end
  object PopupMenu1: TPopupMenu
    Left = 294
    Top = 294
    object N2: TMenuItem
      Caption = #54872#50984' '#51312#54924
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #54408#51032#48264#54840' '#51312#54924
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = #51077#52272#48264#54840' '#51312#54924
      Enabled = False
      OnClick = N4Click
    end
    object N1: TMenuItem
      Caption = #47932#54408#44396#51077' '#54408#51032#49436' '#52636#47141
      OnClick = N1Click
    end
    object N5: TMenuItem
      Caption = #51333#51204' '#44032#44201#51088#47308' '#51312#54924
      OnClick = N5Click
    end
    object N6: TMenuItem
      Caption = #51648#51221#50629#52404' '#44228#50557#49324#54637' '#51312#54924
      OnClick = N6Click
    end
  end
  object DS_Conv: TDataSource
    DataSet = CDS_Conv
    Left = 615
    Top = 336
  end
  object DS_Dept: TDataSource
    DataSet = CDS_Dept
    Left = 322
    Top = 416
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterScroll = CDSet_DetailOpen
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_BUY_REQ_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DTE_F'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DTE_T'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'Select Distinct'
      
        '  A.BUY_CLS||'#39'-'#39'||A.DEPT_CD||'#39'-'#39'||A.YR||'#39'-'#39'||convert(varchar,A.S' +
        'EQ) BUY_NO,'
      
        '  A.BUY_CLS                                        BUY_CLS,     ' +
        '        '
      '  A.DEPT_CD                                        DEPT_CD, '
      '  A.YR                                             YR,      '
      '  A.SEQ                                            SEQ,     '
      '  A.DTE                                            DTE,     '
      '  isnull(A.TOT_MONY,0)                             TOT_MONY,'
      '  A.MTR_CNT                                        MTR_CNT,'
      '  A.BUY_REQ_RSN                                    BUY_REQ_RSN,'
      '  A.REG_CD                                         REG_CD,'
      '  A.BUY_REQ_CLS                                    BUY_REQ_CLS,'
      '  (case A.BUY_REQ_CLS when '#39'1'#39' then '#39#51068#48152#39
      '                      when '#39'2'#39' then '#39#45800#44032#39
      '                      when '#39'3'#39' then '#39#49440#45225#39' end)    BUY_REQ_EXP,'
      '  A.ACPTNO                                         ACPTNO,  '
      
        '  substring(A.ACPTNO,1,1)||'#39'-'#39'||substring(A.ACPTNO,2,5)||'#39'-'#39'||su' +
        'bstring(A.ACPTNO,7,4)||'#39'-'#39'||substring(A.ACPTNO,11,5) ACPT_NO,'
      '  convert(int,rtrim(substring(A.ACPTNO, 7, 4)))    ACPT_NO1,'
      '  convert(int,rtrim(substring(A.ACPTNO, 11, 5)))   ACPT_NO2,'
      '  A.ACPT_DTE                                       ACPT_DTE,'
      
        '  A.CNSLT_END_CLS                                  CNSLT_END_CLS' +
        ','
      '  A.PROC_END_CD                                    PROC_END_CD,'
      '  A.PROC_END_YN                                    PROC_END_YN, '
      '  A.BUD_AGRE_YN                                    BUD_AGRE_YN,'
      '  A.BUD_AGRE_NO                                    BUD_AGRE_NO,'
      '  B.ASSET_CLS                                      ASSET_CLS,'
      '  C.DEPT_NM                                        DEPT_NM,'
      '  convert(varchar,'#39#39')                              StateFlag,'
      
        '  convert(varchar,'#39#39')                              StateFlag1   ' +
        '                '
      'from GEBRCMST A, GEBRDEST B, CCDEPART C'
      'where A.BUY_CLS   = B.BUY_CLS '
      '  and A.DEPT_CD   = B.DEPT_CD'
      '  and A.YR        = B.YR     '
      '  and A.SEQ       = B.SEQ    '
      '  and A.DEPT_CD   = C.DEPT_CD'
      '  and A.ACPTNO    IS NOT  NULL'
      '  and A.ACPT_DTE  IS NOT  NULL'
      '  and B.ASSET_CLS = :I_ASSET_CLS'
      
        '  and (case when A.BUY_REQ_CLS ='#39'3'#39' then '#39'1'#39' else A.BUY_REQ_CLS ' +
        'end) = :I_BUY_REQ_CLS'
      '  and A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)'
      '  and A.ACPT_DTE between :I_DTE_F  and :I_DTE_T ')
    Left = 44
    Top = 168
    object CDSet1BUY_NO: TStringField
      Alignment = taCenter
      FieldName = 'BUY_NO'
      Size = 43
    end
    object CDSet1BUY_CLS: TStringField
      FieldName = 'BUY_CLS'
      Size = 1
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1YR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet1DTE: TStringField
      Alignment = taCenter
      FieldName = 'DTE'
      Size = 10
    end
    object CDSet1TOT_MONY: TBCDField
      FieldName = 'TOT_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MTR_CNT: TIntegerField
      Alignment = taCenter
      FieldName = 'MTR_CNT'
    end
    object CDSet1BUY_REQ_RSN: TStringField
      FieldName = 'BUY_REQ_RSN'
      Size = 50
    end
    object CDSet1REG_CD: TStringField
      FieldName = 'REG_CD'
      Size = 1
    end
    object CDSet1BUY_REQ_CLS: TStringField
      FieldName = 'BUY_REQ_CLS'
      Size = 1
    end
    object CDSet1BUY_REQ_EXP: TStringField
      Alignment = taCenter
      FieldName = 'BUY_REQ_EXP'
      Size = 4
    end
    object CDSet1ACPTNO: TStringField
      Alignment = taCenter
      FieldName = 'ACPTNO'
      Size = 15
    end
    object CDSet1ACPT_NO: TStringField
      FieldName = 'ACPT_NO'
      Size = 18
    end
    object CDSet1ACPT_NO1: TIntegerField
      FieldName = 'ACPT_NO1'
    end
    object CDSet1ACPT_NO2: TIntegerField
      FieldName = 'ACPT_NO2'
    end
    object CDSet1ACPT_DTE: TStringField
      Alignment = taCenter
      FieldName = 'ACPT_DTE'
      Size = 10
    end
    object CDSet1CNSLT_END_CLS: TStringField
      Alignment = taCenter
      FieldName = 'CNSLT_END_CLS'
      Size = 1
    end
    object CDSet1PROC_END_CD: TStringField
      FieldName = 'PROC_END_CD'
      Size = 1
    end
    object CDSet1PROC_END_YN: TStringField
      FieldName = 'PROC_END_YN'
      Size = 1
    end
    object CDSet1BUD_AGRE_YN: TStringField
      FieldName = 'BUD_AGRE_YN'
      Size = 1
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 15
    end
    object CDSet1ASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet1DEPT_NM: TStringField
      Alignment = taCenter
      FieldName = 'DEPT_NM'
    end
    object CDSet1StateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 30
    end
    object CDSet1StateFlag1: TStringField
      FieldName = 'StateFlag1'
      Size = 30
    end
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterScroll = CDSet_DetailOpen
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_BUY_REQ_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACPT_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACPT_DEPT'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACPT_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACPT_FROM_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end
      item
        Name = 'ACPT_TO_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      'Select Distinct'
      
        '  A.BUY_CLS||'#39'-'#39'||A.DEPT_CD||'#39'-'#39'||A.YR||'#39'-'#39'||convert(varchar,A.S' +
        'EQ) BUY_NO,'
      '  A.BUY_CLS                               BUY_CLS,'
      '  A.DEPT_CD                               DEPT_CD,'
      '  A.YR                                    YR,'
      '  A.SEQ                                   SEQ,'
      '  A.DTE                                   DTE,'
      '  isnull(A.TOT_MONY,0)                    TOT_MONY,'
      '  A.MTR_CNT                               MTR_CNT,'
      '  A.BUY_REQ_RSN                           BUY_REQ_RSN,'
      '  A.REG_CD                                REG_CD,'
      '  A.BUY_REQ_CLS                           BUY_REQ_CLS,'
      '  (case A.BUY_REQ_CLS when '#39'1'#39' then '#39#51068#48152#39
      '                      when '#39'2'#39' then '#39#45800#44032#39
      '                      when '#39'3'#39' then '#39#49440#45225#39' end)    BUY_REQ_EXP,'
      '  A.ACPTNO                                ACPTNO,'
      
        '  substring(A.ACPTNO,1,1)||'#39'-'#39'||substring(A.ACPTNO,2,5)||'#39'-'#39'||su' +
        'bstring(A.ACPTNO,7,4)||'#39'-'#39'||substring(A.ACPTNO,11,5) ACPT_NO,'
      '  convert(int,rtrim(substring(A.ACPTNO, 7, 4)))    ACPT_NO1,'
      '  convert(int,rtrim(substring(A.ACPTNO, 11, 5)))   ACPT_NO2,'
      '  A.ACPT_DTE                              ACPT_DTE,'
      '  A.CNSLT_END_CLS                         CNSLT_END_CLS,'
      '  A.PROC_END_CD                           PROC_END_CD,'
      '  A.PROC_END_YN                           PROC_END_YN,'
      '  A.BUD_AGRE_YN                           BUD_AGRE_YN,'
      '  A.BUD_AGRE_NO                           BUD_AGRE_NO,'
      '  B.ASSET_CLS                             ASSET_CLS,'
      '  C.DEPT_NM                               DEPT_NM,'
      '  convert(varchar,'#39#39')                              StateFlag,'
      '  convert(varchar,'#39#39')                              StateFlag1'
      'from GEBRCMST A, GEBRDEST B, CCDEPART C'
      'where A.BUY_CLS         = B.BUY_CLS'
      '  and A.DEPT_CD         = B.DEPT_CD'
      '  and A.YR              = B.YR'
      '  and A.SEQ             = B.SEQ'
      '  and A.DEPT_CD         = C.DEPT_CD'
      '  and A.ACPTNO   IS NOT NULL'
      '  and A.ACPT_DTE IS NOT NULL'
      '  and B.ASSET_CLS       = :I_ASSET_CLS'
      
        '  and (case when A.BUY_REQ_CLS ='#39'3'#39' then '#39'1'#39' else A.BUY_REQ_CLS ' +
        'end) = :I_BUY_REQ_CLS'
      '  and A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)'
      '  and substring(A.ACPTNO, 1,1) = :ACPT_CLS'
      '  and substring(A.ACPTNO, 2,5) = :ACPT_DEPT'
      '  and substring(A.ACPTNO, 7,4) = :ACPT_YR'
      
        '  and convert(int, substring(A.ACPTNO, 11,5)) between :ACPT_FROM' +
        '_SEQ and :ACPT_TO_SEQ'
      'Order by A.ACPTNO, A.DEPT_CD')
    Left = 44
    Top = 216
    object CDSet2BUY_NO: TStringField
      FieldName = 'BUY_NO'
      Size = 43
    end
    object CDSet2BUY_CLS: TStringField
      FieldName = 'BUY_CLS'
      Size = 1
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet2YR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet2SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet2DTE: TStringField
      FieldName = 'DTE'
      Size = 10
    end
    object CDSet2TOT_MONY: TBCDField
      FieldName = 'TOT_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2MTR_CNT: TIntegerField
      FieldName = 'MTR_CNT'
    end
    object CDSet2BUY_REQ_RSN: TStringField
      FieldName = 'BUY_REQ_RSN'
      Size = 50
    end
    object CDSet2REG_CD: TStringField
      FieldName = 'REG_CD'
      Size = 1
    end
    object CDSet2BUY_REQ_CLS: TStringField
      FieldName = 'BUY_REQ_CLS'
      Size = 1
    end
    object CDSet2BUY_REQ_EXP: TStringField
      FieldName = 'BUY_REQ_EXP'
      Size = 4
    end
    object CDSet2ACPTNO: TStringField
      FieldName = 'ACPTNO'
      Size = 15
    end
    object CDSet2ACPT_NO: TStringField
      FieldName = 'ACPT_NO'
      Size = 18
    end
    object CDSet2ACPT_NO1: TIntegerField
      FieldName = 'ACPT_NO1'
    end
    object CDSet2ACPT_NO2: TIntegerField
      FieldName = 'ACPT_NO2'
    end
    object CDSet2ACPT_DTE: TStringField
      FieldName = 'ACPT_DTE'
      Size = 10
    end
    object CDSet2CNSLT_END_CLS: TStringField
      FieldName = 'CNSLT_END_CLS'
      Size = 1
    end
    object CDSet2PROC_END_CD: TStringField
      FieldName = 'PROC_END_CD'
      Size = 1
    end
    object CDSet2PROC_END_YN: TStringField
      FieldName = 'PROC_END_YN'
      Size = 1
    end
    object CDSet2BUD_AGRE_YN: TStringField
      FieldName = 'BUD_AGRE_YN'
      Size = 1
    end
    object CDSet2BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 15
    end
    object CDSet2ASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet2DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet2StateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 30
    end
    object CDSet2StateFlag1: TStringField
      FieldName = 'StateFlag1'
      Size = 30
    end
  end
  object CDSET_Dchk: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CNSLT_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_SEQ'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'select  BID_CLS,'
      '        DEPT_CD, '
      '        YR, '
      '        SEQ'
      '  from GEBIDDDT'
      ' where '
      '       substring(CNSLT_NO,1,1)             = :I_CNSLT_CLS'
      
        '   and rtrim(Str_replace(substring(CNSLT_NO,2,5), '#39'-'#39','#39#39')) = :I_' +
        'DEPT_CD'
      '   and substring(CNSLT_NO,7,4)             = :I_YR'
      '   and substring(CNSLT_NO,11,5)            = :I_SEQ')
    Left = 484
    Top = 176
    object CDSET_DchkBID_CLS: TStringField
      FieldName = 'BID_CLS'
      Size = 1
    end
    object CDSET_DchkDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSET_DchkYR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSET_DchkSEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterEdit = CDSet3AfterEdit
    BeforeDelete = CDSet3BeforeDelete
    Parameters = <
      item
        Name = 'I_CNSLT_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      
        ' select A.CNSLT_CLS||'#39'-'#39'||A.DEPT_CD||'#39'-'#39'||A.YR||'#39'-'#39'||convert(var' +
        'char,A.SEQ) CNSLT_NO,'
      
        '        A.CNSLT_CLS                                             ' +
        '            A_CNSLT_CLS,    '
      
        '        A.DEPT_CD                                               ' +
        '            A_DEPT_CD,      '
      
        '        A.YR                                                    ' +
        '            A_YR,           '
      
        '        A.SEQ                                                   ' +
        '            A_SEQ,          '
      
        '        A.OCC_WRK_DTE                                           ' +
        '            A_OCC_WRK_DTE,  '
      
        '        A.EXP_NM                                                ' +
        '            A_EXP_NM,       '
      
        '        A.PURPOSE                                               ' +
        '            A_PURPOSE,      '
      
        '        A.REM                                                   ' +
        '            A_REM,          '
      
        '        A.BUY_REQ_CLS                                           ' +
        '            A_BUY_REQ_CLS,  '
      
        '        A.CONT_WAY_CD                                           ' +
        '            A_CONT_WAY_CD,  '
      
        '        A.NAT_CLS                                               ' +
        '            A_NAT_CLS,      '
      
        '        A.TOT_MONY                                              ' +
        '            A_TOT_MONY,     '
      
        '        A.MTR_CNT                                               ' +
        '            A_MTR_CNT,      '
      
        '        A.CONT_END_CLS                                          ' +
        '            A_CONT_END_CLS, '
      
        '        A.CNSLT_REG_CLS                                         ' +
        '            A_CNSLT_REG_CLS,'
      
        '        A.CONT_MTR_CNT                                          ' +
        '            A_CONT_MTR_CNT, '
      
        '        A.BUY_REQ_DEPT                                          ' +
        '            A_BUY_REQ_DEPT, '
      
        '        A.BUD_MONY_CD                                           ' +
        '            A_BUD_MONY_CD,  '
      
        '        A.ID                                                    ' +
        '            A_ID,           '
      
        '        A.USER_DATE                                             ' +
        '            A_USER_DATE,    '
      
        '        A.RE_BID_NO                                             ' +
        '            A_RE_BID_NO,    '
      
        '        B.LINE_NO                                               ' +
        '            B_LINE_NO,      '
      
        '        B.CNSLT_CLS_CD                                          ' +
        '            B_CNSLT_CLS_CD, '
      
        '        B.CNSLT_GRP                                             ' +
        '            B_CNSLT_GRP,    '
      
        '        substring(B.CNSLT_GRP,1,1)                              ' +
        '            MGT_CLS,'
      
        '        B.ASSET_CLS                                             ' +
        '            B_ASSET_CLS,      '
      
        '        B.MTR_CD                                                ' +
        '            B_MTR_CD,        '
      
        '        B.MTR_SUBCD                                             ' +
        '            B_MTR_SUBCD,     '
      
        '        B.CASE_UNT                                              ' +
        '            B_CASE_UNT,      '
      
        '        isnull(B.CONV_QTY,0)                                    ' +
        '            B_CONV_QTY,'
      
        '        B.CONSULT_QTY                                           ' +
        '            B_CONSULT_QTY,   '
      
        '        B.CNSLT_PRC                                             ' +
        '            B_CNSLT_PRC,    '
      
        '        B.CNSLT_MONY                                            ' +
        '            B_CNSLT_MONY,   '
      
        '        B.BUY_REQ_NO                                            ' +
        '            B_BUY_REQ_NO,   '
      
        '        B.CONT_NO                                               ' +
        '            B_CONT_NO,      '
      
        '        B.ACPTNO                                                ' +
        '            B_ACPTNO,       '
      
        '        B.BUY_REQ_QTY                                           ' +
        '            B_BUY_REQ_QTY,  '
      
        '        B.BID_NO                                                ' +
        '            B_BID_NO,       '
      
        '        B.RE_CNSLT_YN                                           ' +
        '            B_RE_CNSLT_YN,  '
      
        '        B.LOW_APP_MONY                                          ' +
        '            B_LOW_APP_MONY, '
      
        '        C.MTR_NM_KOR                                            ' +
        '            C_MTR_NM_KOR,   '
      
        '        C.SZ                                                    ' +
        '            C_SZ,           '
      
        '        C.UNT                                                   ' +
        '            C_UNT,          '
      
        '        C.ACCT_CD                                               ' +
        '            C_ACCT_CD,      '
      
        '        D.DEPT_NM                                               ' +
        '            D_DEPT_NM,      '
      
        '        convert(varchar,'#39#39')                                     ' +
        '            StateFlag,'
      
        '        convert(varchar,'#39#39')                                     ' +
        '            StateFlag1,'
      
        '        convert(varchar,'#39'0'#39')                                    ' +
        '             StateFlag2,'
      
        '        convert(float, 0.0)                                     ' +
        '            CNSLT_SUM_QTY'
      '   from'
      '        GECNSTCT A, GECNSTDT B, GEMTCDIT C, CCDEPART D'
      '  where '
      '        A.CNSLT_CLS    = B.CNSLT_CLS'
      '    and A.DEPT_CD      = B.DEPT_CD'
      '    and A.YR           = B.YR'
      '    and A.SEQ          = B.SEQ'
      '    and B.ASSET_CLS    = C.ASSET_CLS'
      '    and B.MTR_CD       = C.MTR_CD'
      '    and B.MTR_SUBCD    = C.MTR_SUBCD'
      '    and C.BUY_REQ_YN   = '#39'Y'#39'    '
      '    and A.BUY_REQ_DEPT = D.DEPT_CD'
      '    and A.CNSLT_CLS    = :I_CNSLT_CLS '
      '    and A.DEPT_CD      = :I_DEPT_CD'
      '    and A.YR           = :I_YR'
      '    and A.SEQ          = :I_SEQ')
    Left = 434
    Top = 264
    object CDSet3CNSLT_NO: TStringField
      FieldName = 'CNSLT_NO'
      Size = 43
    end
    object CDSet3A_CNSLT_CLS: TStringField
      FieldName = 'A_CNSLT_CLS'
      Size = 1
    end
    object CDSet3A_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
      Size = 5
    end
    object CDSet3A_YR: TStringField
      FieldName = 'A_YR'
      Size = 4
    end
    object CDSet3A_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDSet3A_OCC_WRK_DTE: TStringField
      FieldName = 'A_OCC_WRK_DTE'
      Size = 10
    end
    object CDSet3A_EXP_NM: TStringField
      FieldName = 'A_EXP_NM'
      Size = 50
    end
    object CDSet3A_PURPOSE: TStringField
      FieldName = 'A_PURPOSE'
      Size = 100
    end
    object CDSet3A_REM: TStringField
      FieldName = 'A_REM'
      Size = 40
    end
    object CDSet3A_BUY_REQ_CLS: TStringField
      FieldName = 'A_BUY_REQ_CLS'
      Size = 1
    end
    object CDSet3A_CONT_WAY_CD: TStringField
      FieldName = 'A_CONT_WAY_CD'
      Size = 1
    end
    object CDSet3A_NAT_CLS: TStringField
      FieldName = 'A_NAT_CLS'
      Size = 1
    end
    object CDSet3A_TOT_MONY: TBCDField
      FieldName = 'A_TOT_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet3A_MTR_CNT: TIntegerField
      FieldName = 'A_MTR_CNT'
    end
    object CDSet3A_CONT_END_CLS: TStringField
      FieldName = 'A_CONT_END_CLS'
      Size = 1
    end
    object CDSet3A_CNSLT_REG_CLS: TStringField
      FieldName = 'A_CNSLT_REG_CLS'
      Size = 1
    end
    object CDSet3A_CONT_MTR_CNT: TIntegerField
      FieldName = 'A_CONT_MTR_CNT'
    end
    object CDSet3A_BUY_REQ_DEPT: TStringField
      FieldName = 'A_BUY_REQ_DEPT'
      Size = 5
    end
    object CDSet3A_BUD_MONY_CD: TStringField
      FieldName = 'A_BUD_MONY_CD'
      Size = 100
    end
    object CDSet3A_ID: TStringField
      FieldName = 'A_ID'
      Size = 5
    end
    object CDSet3A_USER_DATE: TStringField
      FieldName = 'A_USER_DATE'
      Size = 10
    end
    object CDSet3A_RE_BID_NO: TStringField
      FieldName = 'A_RE_BID_NO'
      Size = 15
    end
    object CDSet3B_LINE_NO: TIntegerField
      FieldName = 'B_LINE_NO'
    end
    object CDSet3B_CNSLT_CLS_CD: TStringField
      FieldName = 'B_CNSLT_CLS_CD'
      Size = 1
    end
    object CDSet3B_CNSLT_GRP: TStringField
      FieldName = 'B_CNSLT_GRP'
      Size = 4
    end
    object CDSet3MGT_CLS: TStringField
      FieldName = 'MGT_CLS'
      Size = 1
    end
    object CDSet3B_ASSET_CLS: TStringField
      FieldName = 'B_ASSET_CLS'
      Size = 1
    end
    object CDSet3B_MTR_CD: TStringField
      FieldName = 'B_MTR_CD'
      Size = 7
    end
    object CDSet3B_MTR_SUBCD: TStringField
      FieldName = 'B_MTR_SUBCD'
      Size = 2
    end
    object CDSet3B_CASE_UNT: TStringField
      FieldName = 'B_CASE_UNT'
      Size = 4
    end
    object CDSet3B_CONV_QTY: TBCDField
      FieldName = 'B_CONV_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 10
      Size = 0
    end
    object CDSet3B_CONSULT_QTY: TBCDField
      FieldName = 'B_CONSULT_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet3B_CNSLT_PRC: TBCDField
      FieldName = 'B_CNSLT_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 17
      Size = 3
    end
    object CDSet3B_CNSLT_MONY: TBCDField
      FieldName = 'B_CNSLT_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet3B_BUY_REQ_NO: TStringField
      FieldName = 'B_BUY_REQ_NO'
      Size = 15
    end
    object CDSet3B_CONT_NO: TStringField
      FieldName = 'B_CONT_NO'
      Size = 15
    end
    object CDSet3B_ACPTNO: TStringField
      FieldName = 'B_ACPTNO'
      Size = 15
    end
    object CDSet3B_BUY_REQ_QTY: TBCDField
      FieldName = 'B_BUY_REQ_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet3B_BID_NO: TStringField
      FieldName = 'B_BID_NO'
      Size = 15
    end
    object CDSet3B_RE_CNSLT_YN: TStringField
      FieldName = 'B_RE_CNSLT_YN'
      Size = 1
    end
    object CDSet3B_LOW_APP_MONY: TBCDField
      FieldName = 'B_LOW_APP_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet3C_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
      Size = 50
    end
    object CDSet3C_SZ: TStringField
      FieldName = 'C_SZ'
      Size = 40
    end
    object CDSet3C_UNT: TStringField
      FieldName = 'C_UNT'
      Size = 4
    end
    object CDSet3C_ACCT_CD: TStringField
      FieldName = 'C_ACCT_CD'
      Size = 5
    end
    object CDSet3D_DEPT_NM: TStringField
      FieldName = 'D_DEPT_NM'
    end
    object CDSet3StateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 30
    end
    object CDSet3StateFlag1: TStringField
      FieldName = 'StateFlag1'
      Size = 30
    end
    object CDSet3CNSLT_SUM_QTY: TFloatField
      FieldName = 'CNSLT_SUM_QTY'
      DisplayFormat = '#,##0.##'
    end
    object CDSet3StateFlag2: TStringField
      FieldName = 'StateFlag2'
      Size = 30
    end
  end
  object CDSet_Cloned: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 437
    Top = 331
  end
  object CDSet_Detail1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_MTR_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_MTR_SUBCD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_BUY_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      ' select AUTH_QTY,                    '
      '        CNSLT_SUM_QTY,               '
      '        CNSLT_END_CLS                '
      '   from GEBRDEST                     '
      '  where ASSET_CLS = :I_ASSET_CLS     '
      '    and MTR_CD    = :I_MTR_CD        '
      '    and MTR_SUBCD = :I_MTR_SUBCD     '
      '    and BUY_CLS   = :I_BUY_CLS       '
      '    and DEPT_CD   = :I_DEPT_CD       '
      '    and YR        = :I_YR            '
      '    and SEQ       = :I_SEQ           ')
    Left = 161
    Top = 304
  end
  object CDS_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'DEPTCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select DEPT_CD, DEPT_NM'
      '   from CCDEPART'
      ' where DEPT_CD = :DEPTCD')
    Left = 378
    Top = 418
  end
  object CDS_Conv: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 541
    Top = 341
  end
  object CDSet_Detail: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_BUY_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      ''
      'select'
      '       A.BUY_CLS               BUY_CLS,'
      '       A.DEPT_CD               DEPT_CD,'
      '       A.YR                    YR,'
      '       A.SEQ                   SEQ,'
      '       A.LINE_NO               LINE_NO,'
      '       A.ASSET_CLS             ASSET_CLS,'
      '       A.MTR_CD                MTR_CD,'
      '       A.MTR_SUBCD             MTR_SUBCD,'
      '       A.CASE_UNT              CASE_UNT,'
      '       isnull(A.CONV_QTY, 0)   CONV_QTY,'
      '       A.REQ_DTE               REQ_DTE,'
      '       A.CURR_STCK_QTY         CURR_STCK_QTY,'
      '       isnull(A.REQ_QTY, 0)    REQ_QTY,'
      '       isnull(A.AUTH_QTY, 0)   AUTH_QTY,'
      '       A.MAYB_PRC              MAYB_PRC,'
      '       A.MONY                  MONY,'
      '       isnull(A.CNSLT_SUM_QTY, 0) CNSLT_SUM_QTY,'
      '       A.CNSLT_END_CLS         CNSLT_END_CLS,'
      
        '       substring(A.CNSLT_NO,1,1)||'#39'-'#39'||substring(A.CNSLT_NO,2,5)' +
        '||'#39'-'#39'||substring(A.CNSLT_NO,7,4)||'#39'-'#39'||substring(A.CNSLT_NO,11,5' +
        ') CNSLT_NO,'
      '       A.BID_NO                BID_NO,'
      '       A.SEQ_NO                SEQ_NO,'
      '       A.BID_CLS               BID_CLS,'
      '       A.FXASSET_MGTNO         FXASSET_MGTNO,'
      '       A.MGT_CLS               CNSLT_GRP,'
      '       B.ACCT_CD               ACCT_CD,'
      '       B.MTR_NM_KOR            MTR_NM_KOR,'
      '       B.SZ                    SZ,'
      '       B.UNT                   UNT'
      'from GEBRDEST A, GEMTCDIT B'
      'where A.ASSET_CLS  = B.ASSET_CLS'
      '  and A.MTR_CD     = B.MTR_CD'
      '  and A.MTR_SUBCD  = B.MTR_SUBCD'
      '  and B.BUY_REQ_YN = '#39'Y'#39
      '  and A.BUY_CLS    = :I_BUY_CLS'
      '  and A.DEPT_CD    = :I_DEPT_CD'
      '  and A.YR         = :I_YR'
      '  and A.SEQ        = :I_SEQ'
      'Order By B.ACCT_CD, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD'
      '')
    Left = 80
    Top = 312
    object CDSet_DetailBUY_CLS: TStringField
      FieldName = 'BUY_CLS'
      Size = 1
    end
    object CDSet_DetailDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet_DetailYR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet_DetailSEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet_DetailLINE_NO: TIntegerField
      FieldName = 'LINE_NO'
    end
    object CDSet_DetailASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_DetailMTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_DetailMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_DetailCASE_UNT: TStringField
      FieldName = 'CASE_UNT'
      Size = 4
    end
    object CDSet_DetailCONV_QTY: TBCDField
      FieldName = 'CONV_QTY'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet_DetailREQ_DTE: TStringField
      FieldName = 'REQ_DTE'
      Size = 10
    end
    object CDSet_DetailCURR_STCK_QTY: TBCDField
      FieldName = 'CURR_STCK_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_DetailREQ_QTY: TBCDField
      FieldName = 'REQ_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_DetailAUTH_QTY: TBCDField
      FieldName = 'AUTH_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_DetailMAYB_PRC: TBCDField
      FieldName = 'MAYB_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_DetailMONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_DetailCNSLT_SUM_QTY: TBCDField
      FieldName = 'CNSLT_SUM_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_DetailCNSLT_END_CLS: TStringField
      FieldName = 'CNSLT_END_CLS'
      Size = 1
    end
    object CDSet_DetailCNSLT_NO: TStringField
      FieldName = 'CNSLT_NO'
      Size = 18
    end
    object CDSet_DetailBID_NO: TStringField
      FieldName = 'BID_NO'
      Size = 15
    end
    object CDSet_DetailSEQ_NO: TIntegerField
      FieldName = 'SEQ_NO'
    end
    object CDSet_DetailBID_CLS: TStringField
      FieldName = 'BID_CLS'
      Size = 1
    end
    object CDSet_DetailFXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 10
    end
    object CDSet_DetailCNSLT_GRP: TStringField
      FieldName = 'CNSLT_GRP'
      Size = 4
    end
    object CDSet_DetailACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 5
    end
    object CDSet_DetailMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_DetailSZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_DetailUNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
  end
end
