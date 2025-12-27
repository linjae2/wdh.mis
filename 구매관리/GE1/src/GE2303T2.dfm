object GE2303S2: TGE2303S2
  Left = 580
  Top = 279
  BorderStyle = bsSingle
  Caption = 'GE2303S2 '#45225#54408#51648#49884' '#45824#48708' '#51077#44256#54788#54889
  ClientHeight = 609
  ClientWidth = 1035
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDesktopCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1035
    Height = 62
    Align = alTop
    Caption = '  '
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 20
      Top = 13
      Width = 60
      Height = 13
      Caption = #51088#49328#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 184
      Top = 36
      Width = 7
      Height = 13
      Caption = '~'
    end
    object Label3: TLabel
      Left = 41
      Top = 36
      Width = 38
      Height = 13
      Caption = #44592' '#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 304
      Top = 11
      Width = 61
      Height = 13
      Caption = #44144' '#47000' '#52376
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bbt_Search: TBitBtn
      Left = 843
      Top = 24
      Width = 96
      Height = 33
      Caption = #51312#54924'(&F)'
      TabOrder = 0
      OnClick = Bbt_SearchClick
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
    object dtp_DteF: TDateTimePicker
      Left = 86
      Top = 32
      Width = 96
      Height = 21
      Date = 36356.462791088000000000
      Time = 36356.462791088000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object ed_Dept: TEdit
      Left = 86
      Top = 9
      Width = 55
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 2
      OnExit = ed_DeptExit
      OnKeyDown = ed_DeptKeyDown
    end
    object dtp_DteT: TDateTimePicker
      Left = 195
      Top = 32
      Width = 97
      Height = 21
      Date = 36356.462791088000000000
      Time = 36356.462791088000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object stx_DeptNm: TStaticText
      Left = 142
      Top = 9
      Width = 148
      Height = 22
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = ' '
      Color = 15663103
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 4
    end
    object combx_Vendor: TComboBox
      Left = 370
      Top = 7
      Width = 95
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentShowHint = False
      ShowHint = True
      Sorted = True
      TabOrder = 5
      OnClick = combx_VendorExit
      OnExit = combx_VendorExit
      OnKeyPress = combx_VendorKeyPress
    end
    object combx_vendornm: TComboBox
      Left = 467
      Top = 7
      Width = 179
      Height = 20
      DropDownCount = 15
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentFont = False
      Sorted = True
      TabOrder = 6
      OnClick = combx_vendornmExit
      OnExit = combx_vendornmExit
      OnKeyPress = combx_vendornmKeyPress
    end
    object Panel5: TPanel
      Left = 302
      Top = 35
      Width = 252
      Height = 20
      BevelOuter = bvLowered
      Caption = '  '
      Color = 11382189
      TabOrder = 7
      object rb_1: TRadioButton
        Left = 5
        Top = 4
        Width = 49
        Height = 15
        Caption = #51204#52404
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = rb_1Click
      end
      object rb_2: TRadioButton
        Left = 74
        Top = 4
        Width = 66
        Height = 15
        Caption = #51060#54665
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = rb_1Click
      end
      object rb_3: TRadioButton
        Left = 174
        Top = 3
        Width = 67
        Height = 16
        Caption = #48120#51060#54665
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = rb_1Click
      end
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 62
    Width = 1035
    Height = 503
    Align = alClient
    Caption = '   '
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 1
      Top = 205
      Width = 1033
      Height = 4
      Cursor = crHandPoint
      Align = alTop
      Color = clNavy
      ParentColor = False
      ResizeStyle = rsNone
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1033
      Height = 204
      Align = alTop
      DataSource = DataSource1
      FixedColor = 12176070
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'CONT_NO'
          Title.Alignment = taCenter
          Width = 121
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_CD'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_NM'
          Title.Alignment = taCenter
          Width = 170
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CONT_DTE'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CONT_EDTE'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_CNT'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REAL_SUM'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PUTIN_DTE'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PUTIN_MONY'
          Visible = False
        end>
    end
    object Panel3: TPanel
      Left = 1
      Top = 209
      Width = 1033
      Height = 61
      Align = alTop
      Caption = '  '
      TabOrder = 1
      object Label4: TLabel
        Left = 5
        Top = 9
        Width = 154
        Height = 13
        Caption = #45225#54408#51648#49884' '#47932#54408' '#49345#49464#45236#50669
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 544
        Top = 6
        Width = 134
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Caption = #45225#54408#51648#49884' '#47932#54408#44148#49688
        Color = 15138790
        FocusControl = Bbt_Excel
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_Tot_Sum: TLabel
        Left = 683
        Top = 6
        Width = 128
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = 13303807
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label7: TLabel
        Left = 817
        Top = 6
        Width = 61
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51077#44256#44148#49688
        Color = 15138790
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lbl_UnempIns: TLabel
        Left = 883
        Top = 6
        Width = 128
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = 13303807
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label8: TLabel
        Left = 543
        Top = 30
        Width = 134
        Height = 19
        AutoSize = False
        Caption = ' '#45225#54408#51648#49884' '#44552#50529
        Color = 15138790
        FocusControl = Bbt_Excel
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label9: TLabel
        Left = 684
        Top = 30
        Width = 128
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = 13303807
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label10: TLabel
        Left = 817
        Top = 30
        Width = 61
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51077#44256#44552#50529
        Color = 15138790
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label11: TLabel
        Left = 883
        Top = 30
        Width = 128
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = 13303807
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 270
      Width = 1033
      Height = 232
      Align = alClient
      DataSource = DataSource2
      FixedColor = 12176070
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
      ParentFont = False
      TabOrder = 2
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'CONT_NO'
          Title.Alignment = taCenter
          Width = 112
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ASSET_CLS'
          Title.Alignment = taCenter
          Width = 76
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_CD'
          Title.Alignment = taCenter
          Width = 85
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_SUBCD'
          Title.Alignment = taCenter
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_NM_KOR'
          Title.Alignment = taCenter
          Width = 313
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CONT_QTY'
          Title.Alignment = taCenter
          Width = 51
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PUTIN_QTY'
          Title.Alignment = taCenter
          Width = 56
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PUTIN_DTE'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PUTIN_MONY'
          Title.Alignment = taCenter
          Width = 95
          Visible = True
        end>
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 565
    Width = 1035
    Height = 44
    Align = alBottom
    Caption = '   '
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 843
      Top = 7
      Width = 94
      Height = 33
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      TabStop = False
      OnClick = BitBtn1Click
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
    object Bbt_Excel: TBitBtn
      Left = 10
      Top = 5
      Width = 96
      Height = 33
      Caption = #50641#49472
      TabOrder = 1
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
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 275
    Top = 143
  end
  object DataSource2: TDataSource
    DataSet = CDSet2
    Left = 216
    Top = 361
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT AA.*, ISNULL(BB.PUTIN_MONY, 0) PUTIN_MONY FROM'
      
        '(SELECT A.CONT_SEND_CD||'#39'-'#39'||A.DEPT_CD||replicate('#39' '#39',5-LEN(A.DE' +
        'PT_CD))||'#39'-'#39'||A.YR||'#39'-'#39'||convert(varchar,A.SEQ )  CONT_NO'
      
        '      ,A.CONT_SEND_CD                                           ' +
        '                      CONT_SEND_CD'
      
        '      ,A.DEPT_CD                                                ' +
        '                      DEPT_CD'
      
        '      ,A.YR                                                     ' +
        '                      YR'
      
        '      ,A.SEQ                                                    ' +
        '                      SEQ'
      
        '      ,A.VENDOR_CD                                              ' +
        '                      VENDOR_CD'
      
        '      ,C.VENDOR_NM                                              ' +
        '                      VENDOR_NM'
      
        '      ,A.CONT_DTE                                               ' +
        '                      CONT_DTE'
      
        '      ,A.CONT_EDTE                                              ' +
        '                      CONT_EDTE'
      
        '      ,count(1)                                                 ' +
        '                      MTR_CNT'
      
        '      ,case when (D.IN_SUM) is null then 0 else   D.IN_SUM end  ' +
        '                      REAL_SUM'
      
        '      ,(case when  sum(B.CONT_POINT_QTY)-sum(isnull(B.PUTIN_SUM_' +
        'QTY,0)) > 0 then '#39#48120#51077#44256#39
      '            else  (select max(AA.PUTIN_DTE)'
      '                     from GEMDPICT AA, GEMDPIDT BB'
      '                    where AA.PUTIN_CLS  = '#39'A'#39
      '                      and AA.DEPT_CD    = '#39'14AA'#39
      '                      and AA.PUTIN_DTE >= '#39'2005-01-01'#39
      '                      and BB.PUTIN_CLS  = AA.PUTIN_CLS'
      '                      and BB.DEPT_CD    = AA.DEPT_CD'
      '                      and BB.YR         = AA.YR'
      '                      and BB.SEQ        = AA.SEQ'
      
        '                      and AA.SUB_DOC_NO = A.CONT_SEND_CD||A.DEPT' +
        '_CD||replicate('#39'-'#39',5-LEN(A.DEPT_CD))||A.YR||convert(varchar,A.SE' +
        'Q )'
      '                  group by  AA.SUB_DOC_NO)'
      '         end)     PUTIN_DTE'
      ''
      '      ,sum(B.MONY) MONY'
      ''
      '   FROM  GECDCMNT A, GECDDETT B, GEVNDIFT C, ('
      
        '      SELECT CONT_SEND_CD, DEPT_CD, YR, SEQ, COUNT(1) IN_SUM FRO' +
        'M GECDDETT'
      '      WHERE 1=1'
      '      AND CONT_SEND_CD = '#39'R'#39
      '      AND DEPT_CD = '#39'14AA'#39
      '      AND PUTIN_SUM_QTY IS NOT NULL'
      '      GROUP BY CONT_SEND_CD, DEPT_CD, YR, SEQ) D'
      ''
      '  WHERE A.CONT_SEND_CD = '#39'R'#39
      '    AND A.DEPT_CD      = '#39'14AA'#39
      '    AND A.VENDOR_CD  like isnull(rtrim('#39#39' ),'#39'%'#39')'
      '    AND A.CONT_DTE     BETWEEN  '#39'2005-01-01'#39'  AND '#39'2005-02-28'#39
      '    AND B.CONT_SEND_CD = A.CONT_SEND_CD'
      '    AND B.DEPT_CD      = A.DEPT_CD'
      '    AND B.YR           = A.YR'
      '    AND B.SEQ          = A.SEQ'
      '    AND C.VENDOR_CD    = A.VENDOR_CD'
      '    AND A.CONT_SEND_CD *= D.CONT_SEND_CD'
      '    AND A.DEPT_CD      *= D.DEPT_CD'
      '    AND A.YR           *= D.YR'
      '    AND A.SEQ          *= D.SEQ'
      'group by   A.CONT_SEND_CD'
      '          ,A.DEPT_CD'
      '          ,A.YR'
      '          ,A.SEQ'
      '          ,A.VENDOR_CD'
      '          ,C.VENDOR_NM'
      '          ,A.CONT_DTE'
      '          ,A.CONT_EDTE'
      '          ,D.IN_SUM   ) AA,'
      '('
      
        '        SELECT   substring(A.SUB_DOC_NO, 1,1)                   ' +
        '          CONT_SEND_CD'
      
        '                   ,str_replace(substring(A.SUB_DOC_NO, 2,5), '#39'-' +
        #39',null)   DEPT_CD'
      
        '                   ,substring(A.SUB_DOC_NO, 7,4)                ' +
        '            YR'
      
        '                   ,convert(int,substring(A.SUB_DOC_NO, 11,5))  ' +
        '            SEQ'
      
        '                   ,SUM(B.PUTIN_MONY)                           ' +
        '            PUTIN_MONY'
      '             FROM  GEMDPICT  A,  GEMDPIDT B'
      '            WHERE  A.PUTIN_CLS  = '#39'A'#39
      '              AND  A.DEPT_CD    = '#39'14AA'#39
      '              AND  A.PUTIN_DTE  >= '#39'2008-06-01'#39
      '              AND  A.SUB_DOC_NO like '#39'R%'#39
      '              AND  A.BACK_RSN   IS NULL'
      '              AND  B.PUTIN_CLS  = A.PUTIN_CLS'
      '              AND  B.DEPT_CD    = A.DEPT_CD'
      '              AND  B.YR         = A.YR'
      '              AND  B.SEQ        = A.SEQ'
      '              GROUP BY'
      '                    substring(A.SUB_DOC_NO, 1,1)'
      
        '                   ,str_replace(substring(A.SUB_DOC_NO, 2,5), '#39'-' +
        #39',null)'
      '                   ,substring(A.SUB_DOC_NO, 7,4)'
      '                   ,convert(int,substring(A.SUB_DOC_NO, 11,5))'
      ') BB'
      'WHERE AA.CONT_SEND_CD *= BB.CONT_SEND_CD'
      'AND AA.DEPT_CD *= BB.DEPT_CD'
      'AND AA.YR *= BB.YR'
      'AND AA.SEQ *= BB.SEQ          '
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 371
    Top = 145
    object CDSet1CONT_NO: TStringField
      DisplayLabel = #45225#54408#51648#49884#48264#54840
      FieldName = 'CONT_NO'
      Size = 298
    end
    object CDSet1CONT_SEND_CD: TStringField
      FieldName = 'CONT_SEND_CD'
      Visible = False
      Size = 1
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Visible = False
      Size = 5
    end
    object CDSet1YR: TStringField
      FieldName = 'YR'
      Visible = False
      Size = 4
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
      Visible = False
    end
    object CDSet1VENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSet1VENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1CONT_DTE: TStringField
      DisplayLabel = #48156#54665#51068#51088
      FieldName = 'CONT_DTE'
      Size = 10
    end
    object CDSet1CONT_EDTE: TStringField
      DisplayLabel = #45225#54408#51648#49884#51068
      FieldName = 'CONT_EDTE'
      Size = 10
    end
    object CDSet1MTR_CNT: TIntegerField
      DisplayLabel = #47932#54408#44148#49688
      FieldName = 'MTR_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1REAL_SUM: TIntegerField
      DisplayLabel = #51077#44256#44148#49688
      FieldName = 'REAL_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1PUTIN_DTE: TStringField
      DisplayLabel = #51077#44256#51068#51088
      FieldName = 'PUTIN_DTE'
      Size = 10
    end
    object CDSet1MONY: TBCDField
      DisplayLabel = #45225#54408#51648#49884#44552#50529
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1PUTIN_MONY: TBCDField
      FieldName = 'PUTIN_MONY'
      Precision = 32
      Size = 2
    end
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT BB.CONT_SEND_CD||'#39'-'#39'||BB.DEPT_CD||replicate('#39' '#39',5-LEN(BB' +
        '.DEPT_CD))||'#39'-'#39'||BB.YR||'#39'-'#39'||convert(varchar,BB.SEQ )          C' +
        'ONT_NO'
      
        '       ,BB.CONT_SEND_CD                                         ' +
        '                        CONT_SEND_CD'
      
        '       ,BB.DEPT_CD                                              ' +
        '                        DEPT_CD'
      
        '       ,BB.YR                                                   ' +
        '                        YR'
      
        '       ,BB.SEQ                                                  ' +
        '                        SEQ'
      
        '       ,BB.ASSET_CLS                                            ' +
        '                        ASSET_CLS'
      
        '       ,BB.MTR_CD                                               ' +
        '                        MTR_CD'
      
        '       ,BB.MTR_SUBCD                                            ' +
        '                        MTR_SUBCD'
      
        '       ,BB.MTR_NM_KOR                                           ' +
        '                        MTR_NM_KOR'
      
        '       ,BB.VENDOR_CD                                            ' +
        '                        VENDOR_CD'
      
        '       ,BB.VENDOR_NM                                            ' +
        '                        VENDOR_NM'
      
        '       ,BB.CONT_DTE                                             ' +
        '                        CONT_DTE'
      
        '       ,BB.CONT_EDTE                                            ' +
        '                        CONT_EDTE'
      
        '       ,AA.PUTIN_DTE                                            ' +
        '                        PUTIN_DTE'
      
        '       ,AA.PUTIN_NO                                             ' +
        '                        PUTIN_NO'
      
        '       ,datediff(day,  convert(datetime,BB.CONT_EDTE),convert(da' +
        'tetime,isnull(AA.PUTIN_DTE,'#39'9999-12-31'#39')))  DELAY_DATE'
      
        '       ,BB.CONT_QTY                                             ' +
        '                         CONT_QTY'
      
        '       ,isnull(AA.PUTIN_QTY, 0)                                 ' +
        '                         PUTIN_QTY'
      
        '       ,isnull(AA.PUTIN_MONY,0)                                 ' +
        '                         PUTIN_MONY'
      '    FROM'
      
        '        ( SELECT   substring(A.SUB_DOC_NO, 1,1)                 ' +
        '            CONT_SEND_CD'
      
        '                   ,str_replace(substring(A.SUB_DOC_NO, 2,5), '#39'-' +
        #39',null)   DEPT_CD'
      
        '                   ,substring(A.SUB_DOC_NO, 7,4)                ' +
        '            YR'
      
        '                   ,convert(int,substring(A.SUB_DOC_NO, 11,5))  ' +
        '            SEQ'
      
        '                   ,A.PUTIN_DTE                                 ' +
        '            PUTIN_DTE'
      
        '                   ,A.PUTIN_CLS||'#39'-'#39'||A.DEPT_CD||replicate('#39' '#39',5' +
        '-LEN(A.DEPT_CD))||'#39'-'#39'||A.YR||'#39'-'#39'||convert(varchar,A.SEQ)   PUTIN' +
        '_NO'
      
        '                   ,B.LINE_NO                                   ' +
        '       LINE_NO'
      
        '                   ,B.ASSET_CLS                                 ' +
        '       ASSET_CLS'
      
        '                   ,B.MTR_CD                                    ' +
        '       MTR_CD'
      
        '                   ,B.MTR_SUBCD                                 ' +
        '       MTR_SUBCD'
      
        '                   ,B.QTY                                       ' +
        '       PUTIN_QTY'
      
        '                   ,B.PUTIN_MONY                                ' +
        '       PUTIN_MONY'
      '             FROM  GEMDPICT  A,  GEMDPIDT B'
      '            WHERE  A.PUTIN_CLS  = '#39'A'#39
      '              AND  A.DEPT_CD    = '#39'14AA'#39
      '              AND  A.VENDOR_CD  like isnull(rtrim('#39#39') ,'#39'%'#39')'
      '              AND  A.PUTIN_DTE  >= '#39'2005-01-01'#39
      '              AND  A.SUB_DOC_NO like '#39'R%'#39
      '              AND  A.BACK_RSN   IS NULL'
      '              AND  B.PUTIN_CLS  = A.PUTIN_CLS'
      '              AND  B.DEPT_CD    = A.DEPT_CD'
      '              AND  B.YR         = A.YR'
      '              AND  B.SEQ        = A.SEQ  ) AA ,'
      '          ('
      
        '            SELECT A.CONT_SEND_CD                               ' +
        'CONT_SEND_CD'
      
        '                  ,A.DEPT_CD                                    ' +
        'DEPT_CD'
      
        '                  ,A.YR                                         ' +
        'YR'
      
        '                  ,A.SEQ                                        ' +
        'SEQ'
      
        '                  ,A.CONT_DTE                                   ' +
        'CONT_DTE'
      
        '                  ,A.CONT_EDTE                                  ' +
        'CONT_EDTE'
      
        '                  ,A.VENDOR_CD                                  ' +
        'VENDOR_CD'
      
        '                  ,C.VENDOR_NM                                  ' +
        'VENDOR_NM'
      
        '                  ,B.ASSET_CLS                                  ' +
        'ASSET_CLS'
      
        '                  ,B.MTR_CD                                     ' +
        'MTR_CD'
      
        '                  ,B.MTR_SUBCD                                  ' +
        'MTR_SUBCD'
      
        '                  ,D.MTR_NM_KOR ||'#39'('#39'||D.SZ||'#39')'#39'                ' +
        'MTR_NM_KOR'
      
        '                  ,B.CONT_POINT_QTY                             ' +
        'CONT_QTY'
      
        '                  ,B.MONY                                       ' +
        'CONT_MONY'
      
        '             FROM  GECDCMNT A, GECDDETT B, GEVNDIFT C, GEMTCDIT ' +
        'D'
      '            WHERE A.CONT_SEND_CD = '#39'R'#39
      '              AND A.DEPT_CD      = '#39'14AA'#39
      '              AND A.VENDOR_CD  like isnull(rtrim('#39#39' ),'#39'%'#39')'
      
        '              AND A.CONT_DTE     BETWEEN  '#39'2005-01-01'#39'  AND '#39'200' +
        '5-02-28'#39
      '              AND B.CONT_SEND_CD = A.CONT_SEND_CD'
      '              AND B.DEPT_CD      = A.DEPT_CD'
      '              AND B.YR           = A.YR'
      '              AND B.SEQ          = A.SEQ'
      '              AND C.VENDOR_CD    = A.VENDOR_CD'
      '              AND D.ASSET_CLS    = B.ASSET_CLS'
      '              and D.MTR_CD       = B.MTR_CD'
      '              and D.MTR_SUBCD    = B.MTR_SUBCD ) BB'
      ' WHERE AA.CONT_SEND_CD = BB.CONT_SEND_CD'
      '   AND AA.DEPT_CD      = BB.DEPT_CD'
      '   AND AA.YR           = BB.YR'
      '   AND AA.SEQ          = BB.SEQ'
      '   AND AA.ASSET_CLS    = BB.ASSET_CLS'
      '   AND AA.MTR_CD       = BB.MTR_CD'
      '   AND AA.MTR_SUBCD    = BB.MTR_SUBCD'
      ' union all'
      
        ' SELECT A.CONT_SEND_CD||'#39'-'#39'||A.DEPT_CD||replicate('#39' '#39',5-LEN(A.DE' +
        'PT_CD))||'#39'-'#39'||A.YR||'#39'-'#39'||convert(varchar,A.SEQ )          CONT_N' +
        'O'
      
        '       ,A.CONT_SEND_CD                                          ' +
        '                       CONT_SEND_CD'
      
        '       ,A.DEPT_CD                                               ' +
        '                       DEPT_CD'
      
        '       ,A.YR                                                    ' +
        '                       YR'
      
        '       ,A.SEQ                                                   ' +
        '                       SEQ'
      
        '       ,B.ASSET_CLS                                             ' +
        '                       ASSET_CLS'
      
        '       ,B.MTR_CD                                                ' +
        '                       MTR_CD'
      
        '       ,B.MTR_SUBCD                                             ' +
        '                       MTR_SUBCD'
      
        '       ,D.MTR_NM_KOR                                            ' +
        '                       MTR_NM_KOR'
      
        '       ,A.VENDOR_CD                                             ' +
        '                       VENDOR_CD'
      
        '       ,C.VENDOR_NM                                             ' +
        '                       VENDOR_NM'
      
        '       ,A.CONT_DTE                                              ' +
        '                       CONT_DTE'
      
        '       ,A.CONT_EDTE                                             ' +
        '                       CONT_EDTE'
      
        '       ,'#39#48120#51077#44256#39'                                                   ' +
        '                  PUTIN_DTE'
      
        '       ,'#39#48120#51077#44256#39'                                                   ' +
        '                  PUTIN_NO'
      
        '       ,0                                                       ' +
        '                    DELAY_DATE'
      
        '       ,B.CONT_POINT_QTY                                        ' +
        '                     CONT_QTY'
      
        '       ,B.CONT_POINT_QTY-isnull(B.PUTIN_SUM_QTY,0)              ' +
        '                             PUTIN_QTY'
      
        '       ,0                                                       ' +
        '                       PUTIN_MONY'
      '    FROM  GECDCMNT A, GECDDETT B, GEVNDIFT C, GEMTCDIT D'
      '   WHERE A.CONT_SEND_CD = '#39'R'#39
      '     AND A.DEPT_CD      = '#39'14AA'#39
      '     AND A.VENDOR_CD  like isnull(rtrim('#39#39' ),'#39'%'#39')'
      '     AND A.CONT_DTE     BETWEEN  '#39'2005-01-01'#39'  AND '#39'2005-02-28'#39
      '     AND B.CONT_SEND_CD = A.CONT_SEND_CD'
      '     AND B.DEPT_CD      = A.DEPT_CD'
      '     AND B.YR           = A.YR'
      '     AND B.SEQ          = A.SEQ'
      '     AND C.VENDOR_CD    = A.VENDOR_CD'
      '     AND D.ASSET_CLS    = B.ASSET_CLS'
      '     and D.MTR_CD       = B.MTR_CD'
      '     and D.MTR_SUBCD    = B.MTR_SUBCD'
      '     and B.CONT_POINT_QTY - isnull(B.PUTIN_SUM_QTY,0) <> 0'
      ' ORDER BY  CONT_SEND_CD'
      '          ,DEPT_CD'
      '          ,YR'
      '          ,SEQ'
      '          ,VENDOR_CD'
      '          ,VENDOR_NM'
      '          ,CONT_DTE'
      '          ,CONT_EDTE'
      '          ,PUTIN_DTE'
      '')
    Left = 346
    Top = 345
    object CDSet2CONT_NO: TStringField
      DisplayLabel = #45225#54408#51648#49884#48264#54840
      FieldName = 'CONT_NO'
      Size = 298
    end
    object CDSet2CONT_SEND_CD: TStringField
      FieldName = 'CONT_SEND_CD'
      Visible = False
      Size = 1
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Visible = False
      Size = 5
    end
    object CDSet2YR: TStringField
      FieldName = 'YR'
      Visible = False
      Size = 4
    end
    object CDSet2SEQ: TIntegerField
      FieldName = 'SEQ'
      Visible = False
    end
    object CDSet2ASSET_CLS: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet2MTR_CD: TStringField
      DisplayLabel = #47932#54408#53076#46300
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet2MTR_SUBCD: TStringField
      DisplayLabel = #48512#53076#46300
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet2MTR_NM_KOR: TStringField
      DisplayLabel = #47932#54408#47749'('#54620#44544')'
      FieldName = 'MTR_NM_KOR'
      Size = 92
    end
    object CDSet2VENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSet2VENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet2CONT_DTE: TStringField
      DisplayLabel = #48156#54665#51068#51088
      FieldName = 'CONT_DTE'
      Size = 10
    end
    object CDSet2CONT_EDTE: TStringField
      DisplayLabel = #45225#54408#51648#49884#51068
      FieldName = 'CONT_EDTE'
      Size = 10
    end
    object CDSet2PUTIN_DTE: TStringField
      DisplayLabel = #51077#44256#51068#51088
      FieldName = 'PUTIN_DTE'
      Size = 10
    end
    object CDSet2PUTIN_NO: TStringField
      DisplayLabel = #51077#44256#48264#54840
      FieldName = 'PUTIN_NO'
      Size = 298
    end
    object CDSet2caDELAY_DATE: TStringField
      Alignment = taCenter
      DisplayLabel = #51648#52404#51068#49688
      FieldKind = fkCalculated
      FieldName = 'caDELAY_DATE'
      Size = 30
      Calculated = True
    end
    object CDSet2DELAY_DATE: TIntegerField
      DisplayLabel = #51648#52404#51068#49688
      FieldName = 'DELAY_DATE'
      Visible = False
    end
    object CDSet2CONT_QTY: TBCDField
      DisplayLabel = #51648#49884#47049
      FieldName = 'CONT_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet2PUTIN_QTY: TBCDField
      DisplayLabel = #51077#44256#47049
      FieldName = 'PUTIN_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet2PUTIN_MONY: TBCDField
      DisplayLabel = #51077#44256#44552#50529
      FieldName = 'PUTIN_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
  end
  object DBSL_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'MTR_CNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'REAL_SUM'
      end
      item
        GroupOperation = goSum
        FieldName = 'MONY'
      end
      item
        GroupOperation = goSum
        FieldName = 'PUTIN_MONY'
      end>
    DataSet = CDSet1
    SumListChanged = DBSL_ResultSumListChanged
    Left = 551
    Top = 171
  end
end
