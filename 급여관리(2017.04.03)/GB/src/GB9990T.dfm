object GB9990S: TGB9990S
  Left = 336
  Top = 217
  BorderStyle = bsSingle
  Caption = 'GB9990S-'#44553#50668#51221#48372' '#51221#47532
  ClientHeight = 610
  ClientWidth = 854
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pn_Button: TPanel
    Left = 0
    Top = 566
    Width = 854
    Height = 44
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    object bbt_BatchInput: TBitBtn
      Left = 285
      Top = 5
      Width = 120
      Height = 34
      Hint = #51068#44292#51077#47141'FILE'#50640#49436' '#49440#53469#54620' FILE'#51032' '#45236#50857#51012' '#51068#44292#52376#47532#45824#49345#54637#47785#50640' '#48152#50689#54616#45716' '#48260#53948#51077#45768#45796'.'
      Caption = #54637#47785#51068#44292#51077#47141
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_BatchInputClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333333FFFFFFFFF333333000000000033333377777777773333330FFFFF
        FFF03333337F333333373333330FFFFFFFF03333337F3FF3FFF73333330F00F0
        00F03333F37F773777373330330FFFFFFFF03337FF7F3F3FF3F73339030F0800
        F0F033377F7F737737373339900FFFFFFFF03FF7777F3FF3FFF70999990F00F0
        00007777777F7737777709999990FFF0FF0377777777FF37F3730999999908F0
        F033777777777337F73309999990FFF0033377777777FFF77333099999000000
        3333777777777777333333399033333333333337773333333333333903333333
        3333333773333333333333303333333333333337333333333333}
      NumGlyphs = 2
    end
    object bbt_Exit: TBitBtn
      Left = 574
      Top = 5
      Width = 120
      Height = 34
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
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
    object bbt_BatchDelete: TBitBtn
      Left = 406
      Top = 5
      Width = 168
      Height = 34
      Hint = #51068#44292#52376#47532#45824#49345#54637#47785#50640#49436' '#49440#53469#54620' '#54637#47785#51032' '#47784#46304' '#51221#48372#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #51649#51333#54637#47785#51068#44292#52488#44592#54868
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_BatchDeleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        3333333777777777F3333330F77777703333333733F3F3F73F33330FF0808077
        0333337F37F7F7F37F33330FF0807077033333733737F73F73F330FF77808707
        703337F37F37F37F37F330FF08807807703037F37F37F37F37F700FF08808707
        700377F37337F37F377330FF778078077033373F73F7F3733733330FF0808077
        0333337F37F7F7F37F33330FF08070770333337FF7F7F7FF7F33330000000000
        03333377777777777F33330F888777770333337FFFFFFFFF7F33330000000000
        033333777777777773333333307770333333333337FFF7F33333333330000033
        3333333337777733333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object btn_Clear: TBitBtn
      Left = 165
      Top = 5
      Width = 120
      Height = 34
      Caption = 'Clear'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btn_ClearClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        55555FFFFFFF5F55FFF5777777757559995777777775755777F7555555555550
        305555555555FF57F7F555555550055BB0555555555775F777F55555550FB000
        005555555575577777F5555550FB0BF0F05555555755755757F555550FBFBF0F
        B05555557F55557557F555550BFBF0FB005555557F55575577F555500FBFBFB0
        B05555577F555557F7F5550E0BFBFB00B055557575F55577F7F550EEE0BFB0B0
        B05557FF575F5757F7F5000EEE0BFBF0B055777FF575FFF7F7F50000EEE00000
        B0557777FF577777F7F500000E055550805577777F7555575755500000555555
        05555777775555557F5555000555555505555577755555557555}
      NumGlyphs = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 854
    Height = 48
    Align = alTop
    TabOrder = 1
    object rg_Inp: TRadioGroup
      Left = 5
      Top = 4
      Width = 325
      Height = 40
      Caption = '< '#51077#47141#48169#48277' >'
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #44060#51064#48264#54840
        #51452#48124#46321#47197#48264#54840)
      ParentFont = False
      TabOrder = 0
      OnClick = rg_InpClick
    end
    object rg_Proc_Jobtype: TRadioGroup
      Left = 330
      Top = 4
      Width = 514
      Height = 40
      Caption = '< '#51068#44292#49325#51228#49884' '#52376#47532#45824#49345' '#51649#51333' >'
      Columns = 5
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51204#51649#51333
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 48
    Width = 854
    Height = 261
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 381
      Top = 9
      Width = 197
      Height = 13
      Caption = #49440#53469#54620' '#51068#44288#52376#47532#45824#49345' '#54637#47785' :'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 149
      Top = 4
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #44553#50668#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object stgd_Atrrb: TStringGrid
      Left = 1
      Top = 26
      Width = 852
      Height = 234
      Align = alBottom
      ColCount = 8
      DefaultColWidth = 107
      DefaultRowHeight = 18
      FixedCols = 0
      RowCount = 13
      FixedRows = 0
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goColSizing, goTabs]
      ParentFont = False
      TabOrder = 0
      OnSelectCell = stgd_AtrrbSelectCell
    end
    object Panel3: TPanel
      Left = 9
      Top = 3
      Width = 137
      Height = 23
      BevelInner = bvLowered
      Caption = #51068#44292#52376#47532#45824#49345#54637#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object ed_Item: TEdit
      Left = 584
      Top = 3
      Width = 265
      Height = 21
      Color = clPurple
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object stgd_Fldnm: TStringGrid
      Left = 600
      Top = 31
      Width = 189
      Height = 138
      ColCount = 10
      DefaultColWidth = 94
      DefaultRowHeight = 18
      FixedCols = 0
      RowCount = 13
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
    object dtp_Pydt: TDateTimePicker
      Left = 220
      Top = 3
      Width = 118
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
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 309
    Width = 854
    Height = 257
    Align = alClient
    TabOrder = 3
    object Panel5: TPanel
      Left = 1
      Top = 1
      Width = 852
      Height = 28
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      object Label2: TLabel
        Left = 315
        Top = 8
        Width = 60
        Height = 13
        Caption = #51312#54924#44148#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sbt_OpenFile: TSpeedButton
        Left = 118
        Top = 4
        Width = 23
        Height = 22
        Cursor = crHandPoint
        Flat = True
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          5555555555555555555555555555555555555555555555555555555555555555
          555555555555555555555555555555555555555FFFFFFFFFF555550000000000
          55555577777777775F55500B8B8B8B8B05555775F555555575F550F0B8B8B8B8
          B05557F75F555555575F50BF0B8B8B8B8B0557F575FFFFFFFF7F50FBF0000000
          000557F557777777777550BFBFBFBFB0555557F555555557F55550FBFBFBFBF0
          555557F555555FF7555550BFBFBF00055555575F555577755555550BFBF05555
          55555575FFF75555555555700007555555555557777555555555555555555555
          5555555555555555555555555555555555555555555555555555}
        NumGlyphs = 2
        OnClick = sbt_OpenFileClick
      end
      object Label3: TLabel
        Left = 556
        Top = 8
        Width = 45
        Height = 13
        Caption = #52509#51064#50896
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 705
        Top = 8
        Width = 60
        Height = 13
        Caption = #52376#47532#44148#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ed_OpenFile: TEdit
        Left = 144
        Top = 3
        Width = 164
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
      object Panel7: TPanel
        Left = 8
        Top = 3
        Width = 106
        Height = 23
        BevelInner = bvLowered
        Caption = #51068#44292#51077#47141'FILE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object ed_SrhCnt: TEdit
        Left = 378
        Top = 3
        Width = 70
        Height = 21
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 2
      end
      object ed_PfmCnt: TEdit
        Left = 609
        Top = 4
        Width = 70
        Height = 21
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 3
      end
      object ed_ErrCnt: TEdit
        Left = 775
        Top = 4
        Width = 70
        Height = 21
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 4
      end
    end
    object Panel8: TPanel
      Left = 1
      Top = 29
      Width = 400
      Height = 227
      Align = alLeft
      BevelInner = bvLowered
      Caption = 'Panel8'
      TabOrder = 1
      object lb_List: TListBox
        Left = 2
        Top = 19
        Width = 396
        Height = 206
        Align = alClient
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 0
      end
      object HeaderControl1: THeaderControl
        Left = 2
        Top = 2
        Width = 396
        Height = 17
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Sections = <
          item
            ImageIndex = -1
            Text = #51068#44292#51077#47141' '#47785#47197
            Width = 450
          end>
        ParentFont = False
      end
    end
    object Panel9: TPanel
      Left = 401
      Top = 29
      Width = 452
      Height = 227
      Align = alClient
      Caption = 'Panel9'
      TabOrder = 2
      object Panel6: TPanel
        Left = 227
        Top = 100
        Width = 47
        Height = 25
        BevelInner = bvLowered
        Caption = 'Error'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object HeaderControl2: THeaderControl
        Left = 1
        Top = 1
        Width = 450
        Height = 17
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Sections = <
          item
            ImageIndex = -1
            Text = #44060#51064#48264#54840' ERROR'
            Width = 510
          end>
        ParentFont = False
      end
      object lbx_Error: TListBox
        Left = 1
        Top = 18
        Width = 450
        Height = 208
        TabStop = False
        Align = alClient
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 107
    Top = 94
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 500
    Left = 172
    Top = 90
  end
  object OpenDialog1: TOpenDialog
    InitialDir = 'C:\'
    Left = 176
    Top = 250
  end
  object DS2: TDataSource
    Left = 563
    Top = 384
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 48
    Top = 96
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet1RINSU_CP: TStringField
      FieldName = 'RINSU_CP'
    end
    object CDSet1RINSU_NO: TStringField
      FieldName = 'RINSU_NO'
    end
    object CDSet1RET_PEN_CP: TStringField
      FieldName = 'RET_PEN_CP'
    end
    object CDSet1RET_PEN_NO: TStringField
      FieldName = 'RET_PEN_NO'
    end
    object CDSet1PYBON_CLS: TStringField
      FieldName = 'PYBON_CLS'
    end
    object CDSet1OTH_CLS: TStringField
      FieldName = 'OTH_CLS'
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 529
    Top = 386
  end
end
