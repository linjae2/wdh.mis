object GB5250S: TGB5250S
  Left = 289
  Top = 148
  BorderStyle = bsSingle
  Caption = 'GB5250S-'#51116#51077#49324#51088' '#44540#47196#49548#46301#51221#49328#44552#50529' '#51333#51204#44540#47924#51648' '#51060#44288
  ClientHeight = 482
  ClientWidth = 862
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 862
    Height = 55
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label3: TLabel
      Left = 364
      Top = 11
      Width = 106
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51221#49328#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object bbt_Query: TBitBtn
      Left = 477
      Top = 13
      Width = 141
      Height = 34
      Caption = #51116#51077#49324#51088' '#51312#54924'(&F)'
      TabOrder = 0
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
    object dtp_Adjmt_Dt: TDateTimePicker
      Left = 364
      Top = 29
      Width = 108
      Height = 21
      Date = 36199.626389583330000000
      Time = 36199.626389583330000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object rg_Jobtype: TRadioGroup
      Left = 5
      Top = 5
      Width = 357
      Height = 45
      Hint = #51649#51333#51060' '#45796#47480#45936' '#44553#50668#51068#51088#44032' '#44057#45796#47732' '#54644#45817#46104#45716' '#51649#51333#51012' '#49440#53469#54616#49464#50836'.'
      Caption = #51312#54924#51649#51333
      Columns = 5
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #51204'  '#52404
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
      ParentFont = False
      TabOrder = 2
    end
    object bbt_Exit: TBitBtn
      Left = 749
      Top = 13
      Width = 82
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 3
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
    object bbt_Act: TBitBtn
      Left = 619
      Top = 13
      Width = 128
      Height = 34
      Caption = #51060#44288#51089#50629' '#49892#49884
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_ActClick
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
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 55
    Width = 862
    Height = 408
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGridEH1TitleClick
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
    Columns = <
      item
        Alignment = taCenter
        Color = clYellow
        FieldName = 'CUR_ID'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        Color = clYellow
        FieldName = 'CUR_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        Color = clYellow
        FieldName = 'CUR_SSN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        Color = clYellow
        FieldName = 'CUR_IN_HOSPI_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        FieldName = 'BEF_ID'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clBlue
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWhite
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        FieldName = 'BEF_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clBlue
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWhite
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        FieldName = 'BEF_SSN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clBlue
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWhite
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        FieldName = 'BEF_IN_HOSPI_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clBlue
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWhite
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        Color = clYellow
        FieldName = 'BEF_ADJMT_DT'
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        Color = clYellow
        FieldName = 'MOVE_YN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Title.Alignment = taCenter
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 463
    Width = 862
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 144
    Top = 153
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 104
    Top = 152
    object CDSet1CUR_ID: TStringField
      DisplayLabel = #54788' '#44060#51064#48264#54840
      DisplayWidth = 12
      FieldName = 'CUR_ID'
    end
    object CDSet1CUR_NM: TStringField
      DisplayLabel = #54788' '#49457#47749
      DisplayWidth = 10
      FieldName = 'CUR_NM'
    end
    object CDSet1CUR_SSN: TStringField
      DisplayLabel = #54788' '#51452#48124#48264#54840
      DisplayWidth = 14
      FieldName = 'CUR_SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1CUR_IN_HOSPI_DT: TStringField
      DisplayLabel = #54788' '#51077#49324#51068
      DisplayWidth = 10
      FieldName = 'CUR_IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1BEF_ID: TStringField
      DisplayLabel = #51204' '#44060#51064#48264#54840
      DisplayWidth = 12
      FieldName = 'BEF_ID'
    end
    object CDSet1BEF_NM: TStringField
      DisplayLabel = #51204' '#49457#47749
      DisplayWidth = 10
      FieldName = 'BEF_NM'
    end
    object CDSet1BEF_SSN: TStringField
      DisplayLabel = #51204' '#51452#48124#48264#54840
      DisplayWidth = 14
      FieldName = 'BEF_SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1BEF_IN_HOSPI_DT: TStringField
      DisplayLabel = #51204' '#51077#49324#51068
      DisplayWidth = 10
      FieldName = 'BEF_IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1BEF_ADJMT_DT: TStringField
      DisplayLabel = #51060#51204' '#51221#49328#51068#51088
      DisplayWidth = 14
      FieldName = 'BEF_ADJMT_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1MOVE_YN: TStringField
      DisplayLabel = #51060#44288#50668#48512
      DisplayWidth = 8
      FieldName = 'MOVE_YN'
    end
  end
end
