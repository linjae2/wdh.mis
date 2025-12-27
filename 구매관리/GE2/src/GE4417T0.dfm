object GE4417S0: TGE4417S0
  Left = 300
  Top = 284
  BorderStyle = bsSingle
  Caption = 'GE4417S0  '#49373#49328#48264#54840#51312#54924
  ClientHeight = 527
  ClientWidth = 913
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 913
    Height = 85
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object gbx_QueryCondition: TGroupBox
      Left = 51
      Top = 6
      Width = 409
      Height = 67
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
      object Label1: TLabel
        Left = 35
        Top = 16
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = #49373#49328#51068
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label3: TLabel
        Left = 192
        Top = 14
        Width = 9
        Height = 16
        Alignment = taRightJustify
        Caption = '~'
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label2: TLabel
        Left = 34
        Top = 41
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = #48512'  '#49436
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object DTP_F: TDateTimePicker
        Left = 88
        Top = 12
        Width = 100
        Height = 21
        Date = 36443.429973148150000000
        Time = 36443.429973148150000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxDate = 219512.000000000000000000
        MinDate = 2.000000000000000000
        ParentFont = False
        TabOrder = 0
      end
      object DTP_T: TDateTimePicker
        Left = 205
        Top = 12
        Width = 100
        Height = 21
        Date = 36443.429973148150000000
        Time = 36443.429973148150000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxDate = 219512.000000000000000000
        MinDate = 2.000000000000000000
        ParentFont = False
        TabOrder = 1
      end
      object stxDept: TStaticText
        Left = 140
        Top = 37
        Width = 233
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 2
      end
      object edtDept: TEdit
        Left = 88
        Top = 37
        Width = 51
        Height = 21
        AutoSize = False
        Color = clInfoBk
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 3
        Text = 'PHMAM'
      end
    end
    object bbt_Exit: TBitBtn
      Left = 771
      Top = 20
      Width = 94
      Height = 46
      Caption = #51333#47308'(&X)'
      TabOrder = 1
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
    object bbt_Query: TBitBtn
      Left = 660
      Top = 20
      Width = 101
      Height = 46
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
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
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 85
    Width = 913
    Height = 442
    Align = alClient
    DataSource = DS_Out
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGrid1TitleClick
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'PRODNUM'
        Title.Alignment = taCenter
        Title.Caption = #49373#49328#48264#54840
        Width = 134
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTRCD'
        Title.Alignment = taCenter
        Title.Caption = #51228#51228#53076#46300
        Width = 59
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'SUBCD'
        Title.Caption = 'SUB'
        Width = 19
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'NMKOR'
        Title.Alignment = taCenter
        Title.Caption = #51228#51228#47749
        Width = 241
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'MAKDTE'
        Title.Alignment = taCenter
        Title.Caption = #51648#49884#51068
        Width = 77
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'PRODDTE'
        Title.Alignment = taCenter
        Title.Caption = #49373#49328#51068
        Width = 76
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'PLANSTCK'
        Title.Alignment = taCenter
        Title.Caption = #51648#49884#47049
        Width = 94
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'REALPROD'
        Title.Alignment = taCenter
        Title.Caption = #49373#49328#47049
        Width = 96
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Caption = #51648#49884#51088
        Width = 76
        Visible = True
      end>
  end
  object DS_Out: TDataSource
    DataSet = CDSet_Out
    Left = 436
    Top = 192
  end
  object CDSet_Out: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 400
    Top = 280
  end
end
