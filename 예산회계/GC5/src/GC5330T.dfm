object GC5330S: TGC5330S
  Left = 28
  Top = 86
  BorderStyle = bsSingle
  Caption = 'GC5330S '#51032#47308#51109#48708' '#48372#50976#54788#54889#51312#54924
  ClientHeight = 595
  ClientWidth = 977
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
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
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 977
    Height = 52
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 526
      Top = 30
      Width = 48
      Height = 12
      Caption = #52712#46301#51068#51088
    end
    object Label2: TLabel
      Left = 21
      Top = 7
      Width = 48
      Height = 12
      Caption = #48372#50976#48512#49436
    end
    object Label3: TLabel
      Left = 526
      Top = 7
      Width = 48
      Height = 12
      Caption = #51109#48708#48516#47448
    end
    object Label4: TLabel
      Left = 681
      Top = 31
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label5: TLabel
      Left = 275
      Top = 29
      Width = 48
      Height = 12
      Caption = #44288#47532#48264#54840
    end
    object Label7: TLabel
      Left = 275
      Top = 7
      Width = 48
      Height = 12
      Caption = #51088#44552#44396#48516
    end
    object combx_Asset: TComboBox
      Left = 588
      Top = 4
      Width = 245
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentFont = False
      TabOrder = 4
      TabStop = False
      OnExit = combx_AssetExit
      OnKeyPress = combx_AssetKeyPress
    end
    object dblcombx_asset: TDBLookupComboBox
      Left = 589
      Top = 4
      Width = 245
      Height = 20
      DropDownRows = 15
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS19
      ParentFont = False
      TabOrder = 3
      OnEnter = dblcombx_assetEnter
      OnKeyDown = dblcombx_DeptKeyDown
    end
    object ed_Dept: TEdit
      Left = 80
      Top = 3
      Width = 46
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = ed_DeptChange
    end
    object dblcombx_Dept: TDBLookupComboBox
      Left = 127
      Top = 3
      Width = 129
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 1
      OnClick = dblcombx_DeptClick
      OnKeyDown = dblcombx_DeptKeyDown
    end
    object dblcombx_Cont: TDBLookupComboBox
      Left = 335
      Top = 3
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS12
      TabOrder = 2
      OnKeyDown = dblcombx_DeptKeyDown
    end
    object ed_Mgtno: TEdit
      Left = 334
      Top = 25
      Width = 70
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object dtp_From: TDateTimePicker
      Left = 588
      Top = 26
      Width = 97
      Height = 20
      Date = 36161.955220370370000000
      Time = 36161.955220370370000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object dtp_To: TDateTimePicker
      Left = 697
      Top = 26
      Width = 97
      Height = 20
      Date = 36161.955220370370000000
      Time = 36161.955220370370000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object bbt_select: TBitBtn
      Left = 878
      Top = 5
      Width = 84
      Height = 32
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      OnClick = bbt_SelectClick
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 52
    Width = 977
    Height = 503
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 474
      Top = 408
      Width = 4
      Height = 89
      Beveled = True
    end
    object Panel9: TPanel
      Left = 6
      Top = 6
      Width = 965
      Height = 33
      Align = alTop
      TabOrder = 3
      object Label6: TLabel
        Left = 674
        Top = 9
        Width = 30
        Height = 13
        Caption = #52509#44228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Panel6: TPanel
        Left = 8
        Top = 8
        Width = 121
        Height = 19
        BevelOuter = bvNone
        Caption = 'Panel2'
        Color = 8761814
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object Panel4: TPanel
        Left = 3
        Top = 5
        Width = 122
        Height = 18
        BevelOuter = bvNone
        Caption = #51109#48708#54788#54889
        Color = 12309223
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object sttxt_totACQ: TStaticText
        Left = 780
        Top = 6
        Width = 172
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = 14344154
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 2
      end
      object sttxt_totCnt: TStaticText
        Left = 708
        Top = 6
        Width = 71
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = 14344154
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 3
      end
    end
    object Panel8: TPanel
      Left = 478
      Top = 408
      Width = 493
      Height = 89
      Align = alClient
      Caption = '   '
      TabOrder = 2
      object DBMemo2: TDBMemo
        Left = 1
        Top = 1
        Width = 491
        Height = 87
        Align = alClient
        BorderStyle = bsNone
        Color = 14342874
        DataField = 'PURPOSE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
    end
    object DBGrid1: TDBGrid
      Left = 6
      Top = 39
      Width = 965
      Height = 336
      Align = alTop
      BorderStyle = bsNone
      Color = 14342874
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'ASSET_OPER_NM'
          Title.Alignment = taCenter
          Width = 102
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ASSET_USE_NM'
          Title.Alignment = taCenter
          Width = 109
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MGTNO'
          Title.Alignment = taCenter
          Width = 58
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MODEL_NM'
          Title.Alignment = taCenter
          Width = 234
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SZ'
          Title.Alignment = taCenter
          Width = 68
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'UNT'
          Title.Alignment = taCenter
          Width = 34
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ASSET_FRCT_NM'
          Title.Alignment = taCenter
          Width = 83
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ASSET_ACQ_CD'
          Title.Alignment = taCenter
          Width = 44
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_DTE'
          Title.Alignment = taCenter
          Width = 68
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_PRC'
          Title.Alignment = taCenter
          Width = 127
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MAKER_NM'
          Title.Alignment = taCenter
          Visible = True
        end>
    end
    object DBGrid2: TDBGrid
      Left = 6
      Top = 408
      Width = 468
      Height = 89
      Align = alLeft
      BorderStyle = bsNone
      Color = 14342874
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'FIS_YR'
          Title.Alignment = taCenter
          Width = 101
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuCOST_UNT'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BUD_DTE'
          Title.Alignment = taCenter
          Width = 76
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuCONT_CD'
          Title.Alignment = taCenter
          Width = 128
          Visible = True
        end>
    end
    object Panel10: TPanel
      Left = 6
      Top = 375
      Width = 965
      Height = 33
      Align = alTop
      TabOrder = 4
      object Panel7: TPanel
        Left = 8
        Top = 11
        Width = 121
        Height = 17
        BevelOuter = bvNone
        Caption = 'Panel2'
        Color = 8761814
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object Panel5: TPanel
        Left = 3
        Top = 6
        Width = 122
        Height = 18
        BevelOuter = bvNone
        Caption = #50696#49328#49888#52397#45236#50669
        Color = 12309223
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 555
    Width = 977
    Height = 40
    Align = alBottom
    TabOrder = 2
    object bbt_Exit: TBitBtn
      Left = 878
      Top = 6
      Width = 84
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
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
      Left = 10
      Top = 6
      Width = 167
      Height = 30
      Caption = #51109#48708#48372#50976#54788#54889#52636#47141'(&P)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_PrintClick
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
    object bbt_Print2: TBitBtn
      Left = 178
      Top = 6
      Width = 167
      Height = 30
      Caption = #44284#48324#51109#48708#48372#50976#54788#54889
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_Print2Click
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
    object bbt_Excel: TBitBtn
      Left = 346
      Top = 6
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_ExcelClick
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 208
    Top = 105
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    AfterOpen = CDSet1AfterOpen
    AfterClose = CDSet1AfterClose
    Parameters = <>
    Left = 168
    Top = 100
    object CDSet1HOSPI: TStringField
      DisplayLabel = #49324#50629#51109
      FieldName = 'HOSPI'
      Visible = False
    end
    object CDSet1LuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1ASSET_OPER_NM: TStringField
      DisplayLabel = #50868#50857#48512#49436
      FieldName = 'ASSET_OPER_NM'
      Size = 50
    end
    object CDSet1ASSET_USE_NM: TStringField
      DisplayLabel = #49324#50857#48512#49436
      FieldName = 'ASSET_USE_NM'
      Size = 50
    end
    object CDSet1ASSET_USE_DEPT: TStringField
      DisplayLabel = #49324#50857#48512#49436
      DisplayWidth = 8
      FieldName = 'ASSET_USE_DEPT'
      Visible = False
    end
    object CDSet1ASSET_OPER_DEPT: TStringField
      DisplayLabel = #48372#50976#48512#49436
      FieldName = 'ASSET_OPER_DEPT'
      Visible = False
    end
    object CDSet1MGTNO: TStringField
      DisplayLabel = #44288#47532#48264#54840
      DisplayWidth = 8
      FieldName = 'MGTNO'
    end
    object CDSet1MODEL_NM: TStringField
      DisplayLabel = #51032#47308#44592#44592#47749
      FieldName = 'MODEL_NM'
      Size = 100
    end
    object CDSet1SZ: TStringField
      DisplayLabel = #44508#44201
      DisplayWidth = 4
      FieldName = 'SZ'
    end
    object CDSet1UNT: TStringField
      DisplayLabel = #45800#50948
      DisplayWidth = 4
      FieldName = 'UNT'
    end
    object CDSet1ASSET_ACQ_CD: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 8
      FieldName = 'ASSET_ACQ_CD'
      Visible = False
    end
    object CDSet1ASSET_ACQ_NM: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'ASSET_ACQ_NM'
      Size = 50
    end
    object CDSet1ASSET_FRCT_CD: TStringField
      DisplayLabel = #51109#48708#48516#47448
      FieldName = 'ASSET_FRCT_CD'
      Visible = False
    end
    object CDSet1ASSET_FRCT_NM: TStringField
      DisplayLabel = #51109#48708#48516#47448
      FieldName = 'ASSET_FRCT_NM'
      Size = 50
    end
    object CDSet1ACQ_DTE: TStringField
      DisplayLabel = #52712#46301#51068
      DisplayWidth = 10
      FieldName = 'ACQ_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1ACQ_PRC: TFloatField
      DisplayLabel = #52712#46301#44032#44201
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSet1BUD_DTE: TStringField
      DisplayLabel = #50696#49328#54633#51032#51068
      FieldName = 'BUD_DTE'
      EditMask = '####-##-##;0;'
    end
    object CDSet1BUD_AGRE_NO: TStringField
      DisplayLabel = #50696#49328#54633#51032#48264#54840
      FieldName = 'BUD_AGRE_NO'
    end
    object CDSet1FIS_YR: TStringField
      DisplayLabel = #50696#49328#49888#52397#45380#46020
      FieldName = 'FIS_YR'
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #50696#49328#49888#52397#48512#49436
      FieldName = 'COST_UNT'
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #50696#49328#49888#52397#48512#49436
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1CONT_CD: TStringField
      DisplayLabel = #51088#44552#44396#48516#53076#46300
      FieldName = 'CONT_CD'
      Visible = False
    end
    object CDSet1LuCONT_CD: TStringField
      DisplayLabel = #51088#44552#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuCONT_CD'
      LookupDataSet = GC7DMS.CDSet12
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CONT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1COMMENTS: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1MAKER_NM: TStringField
      DisplayLabel = #51228#51312#54924#49324#47749
      FieldName = 'MAKER_NM'
      Size = 40
    end
    object CDSet1REASON: TStringField
      FieldName = 'REASON'
      Size = 500
    end
    object CDSet1PURPOSE: TStringField
      FieldName = 'PURPOSE'
      Size = 500
    end
  end
end
