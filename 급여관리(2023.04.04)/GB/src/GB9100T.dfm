object GB9100S: TGB9100S
  Left = 189
  Top = 102
  Width = 979
  Height = 616
  Caption = 'GB9100S-'#44553#50668#48320#46041#51088' '#54869#51064
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 971
    Height = 52
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label4: TLabel
      Left = 12
      Top = 19
      Width = 84
      Height = 13
      Caption = #44553#50668#51648#44553#45380#50900
    end
    object bbt_Query: TBitBtn
      Left = 877
      Top = 9
      Width = 91
      Height = 34
      Caption = #51312#54924'(&F)'
      TabOrder = 1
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
    object mskYM: TMaskEdit
      Left = 100
      Top = 15
      Width = 61
      Height = 21
      Cursor = crIBeam
      EditMask = '!9999-!99;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 0
      Text = '199907'
      OnEnter = mskYMEnter
      OnKeyDown = mskYMKeyDown
    end
    object spbt_YM: TSpinButton
      Left = 160
      Top = 16
      Width = 15
      Height = 19
      DownGlyph.Data = {
        BA000000424DBA00000000000000420000002800000009000000060000000100
        1000030000007800000000000000000000000000000000000000007C0000E003
        00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0300E03DE03DE03D
        E03D0000E03DE03DE03DE03D0004E03DE03DE03D000000000000E03DE03DE03D
        B602E03DE03D00000000000000000000E03DE03DD400E03D0000000000000000
        000000000000E03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC681}
      TabOrder = 2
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
      Left = 184
      Top = 15
      Width = 283
      Height = 21
      Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
      Style = csDropDownList
      DropDownCount = 15
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnChange = cbxListChange
      OnEnter = cbxListEnter
      OnKeyDown = cbxListKeyDown
    end
    object GroupBox1: TGroupBox
      Left = 492
      Top = 2
      Width = 379
      Height = 43
      TabOrder = 4
      object Label42: TLabel
        Left = 18
        Top = 17
        Width = 56
        Height = 13
        Caption = #51648#44553#53076#46300
      end
      object Label45: TLabel
        Left = 186
        Top = 17
        Width = 56
        Height = 13
        Caption = #51648#44553#48337#50896
      end
      object dblcbx_Pycd: TDBLookupComboBox
        Left = 84
        Top = 13
        Width = 91
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ListSource = GBDMS.DS_Py_Kind
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = dblcbx_PycdClick
        OnKeyDown = dblcbx_PycdKeyDown
      end
      object dblcbx_Hospi_Cls: TDBLookupComboBox
        Left = 252
        Top = 13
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
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 293
    Width = 971
    Height = 227
    Align = alBottom
    DataSource = DataSource1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 520
    Width = 971
    Height = 50
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 5
    object bbt_Exit: TBitBtn
      Left = 827
      Top = 8
      Width = 120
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
    object BitBtn1: TBitBtn
      Left = 571
      Top = 8
      Width = 120
      Height = 34
      Caption = #49888#44508#51088' '#51312#54924
      TabOrder = 1
      Visible = False
    end
    object BitBtn2: TBitBtn
      Left = 691
      Top = 8
      Width = 120
      Height = 34
      Caption = #53748#51649#51088' '#51312#54924
      TabOrder = 2
      Visible = False
    end
  end
  object stgd_Atrrb: TStringGrid
    Left = 0
    Top = 81
    Width = 971
    Height = 183
    Align = alBottom
    ColCount = 10
    DefaultColWidth = 94
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 10
    FixedRows = 0
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing]
    ParentFont = False
    TabOrder = 2
    OnSelectCell = stgd_AtrrbSelectCell
  end
  object stgd_Fldnm: TStringGrid
    Left = 738
    Top = 84
    Width = 115
    Height = 79
    ColCount = 10
    DefaultColWidth = 94
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 9
    FixedRows = 0
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = #44404#47548#52404
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  object Pnl_Progress: TPanel
    Left = 400
    Top = 179
    Width = 188
    Height = 39
    BevelInner = bvLowered
    BevelWidth = 2
    TabOrder = 4
    Visible = False
    object Label1: TLabel
      Left = 39
      Top = 13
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
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 570
    Width = 971
    Height = 19
    Panels = <>
  end
  object Panel4: TPanel
    Left = 0
    Top = 264
    Width = 971
    Height = 29
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 7
    object ed_Condition: TEdit
      Left = 145
      Top = 4
      Width = 818
      Height = 21
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object Panel5: TPanel
      Left = 9
      Top = 2
      Width = 129
      Height = 23
      BevelInner = bvLowered
      Caption = #51312#54924#51312#44148
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 56
    Width = 971
    Height = 25
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 8
    object Panel6: TPanel
      Left = 2
      Top = 2
      Width = 129
      Height = 23
      BevelInner = bvLowered
      Caption = #51312#54924#54637#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object ed_Item: TEdit
      Left = 667
      Top = 2
      Width = 293
      Height = 21
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 100
    Top = 314
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 214
    Top = 46
  end
  object CDSet_List: TADOQuery
    Parameters = <>
    Left = 240
    Top = 384
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 56
    Top = 312
  end
end
