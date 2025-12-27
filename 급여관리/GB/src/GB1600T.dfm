object GB1600S: TGB1600S
  Left = 290
  Top = 161
  BorderStyle = bsSingle
  Caption = 'GB1600S-'#45800#49884#44036#44540#47924#51088' '#44540#47924#49884#44036' '#44288#47532
  ClientHeight = 530
  ClientWidth = 966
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 966
    Height = 70
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 43
      Width = 72
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840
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
    object Label3: TLabel
      Left = 138
      Top = 43
      Width = 44
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #49457#47749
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
    object Label4: TLabel
      Left = 8
      Top = 13
      Width = 72
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #48512'   '#49436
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
      Left = 270
      Top = 21
      Width = 86
      Height = 36
      Hint = #45817#51649#48708' '#53580#51060#48660' '#51312#54924
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
    object ed_Id: TEdit
      Left = 83
      Top = 44
      Width = 44
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 1
      OnKeyPress = ed_IdKeyPress
    end
    object ed_Nm: TEdit
      Left = 187
      Top = 44
      Width = 70
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnKeyPress = ed_IdKeyPress
    end
    object cbx_CostNm: TComboBox
      Left = 83
      Top = 13
      Width = 175
      Height = 21
      DropDownCount = 20
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 0
      OnKeyPress = cbx_CostNmKeyPress
    end
    object bbt_Preview: TBitBtn
      Left = 366
      Top = 21
      Width = 149
      Height = 36
      Caption = #51665#44228#54364' '#48120#47532#48372#44592
      TabOrder = 4
      OnClick = bbt_PreviewClick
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
      Spacing = 5
    end
    object bbt_Exit: TBitBtn
      Left = 639
      Top = 22
      Width = 82
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 5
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
      Left = 517
      Top = 22
      Width = 103
      Height = 35
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 70
    Width = 966
    Height = 387
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnColExit = DBGridEH1ColExit
    OnKeyPress = DBGridEH1KeyPress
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
        Color = clTeal
        FieldName = 'ID'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'Lu_CostUntNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'Lu_PosrkNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 73
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'IN_HOSPI_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'RET_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'OT_PTM_WTM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 39
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'OT_PTM_OTM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 38
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'OT_TM2'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'Ca_SpecAlw'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'Ca_Py_Sum'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'Ca_Goyong'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = 457
    Width = 966
    Height = 54
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 2
    object Label7: TLabel
      Left = 153
      Top = 21
      Width = 14
      Height = 13
      Caption = #44148
    end
    object Label11: TLabel
      Left = 25
      Top = 18
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #54633'    '#44228
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label8: TLabel
      Left = 180
      Top = 5
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #53685#49345#49884#44036
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label5: TLabel
      Left = 180
      Top = 28
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #50556#44036#49884#44036
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 363
      Top = 5
      Width = 89
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#55092#51068#49884#44036
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 582
      Top = 5
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #48324#51221#49688#45817
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label10: TLabel
      Left = 582
      Top = 28
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #44553#50668#52509#50529
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label12: TLabel
      Left = 792
      Top = 27
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #44256#50857#48372#54744
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label1: TLabel
      Left = 363
      Top = 28
      Width = 89
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #52509' '#44540#47924#49884#44036
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object st_WTM: TStaticText
      Left = 250
      Top = 6
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
    end
    object st_OTM: TStaticText
      Left = 250
      Top = 29
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object st_Cnt: TStaticText
      Left = 102
      Top = 19
      Width = 46
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 2
    end
    object st_TM2: TStaticText
      Left = 454
      Top = 6
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
    object st_SpecAlw: TStaticText
      Left = 651
      Top = 6
      Width = 130
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 4
    end
    object st_Py_Sum: TStaticText
      Left = 651
      Top = 29
      Width = 130
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 5
    end
    object st_Goyong: TStaticText
      Left = 861
      Top = 28
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 6
    end
    object st_Time_Sum: TStaticText
      Left = 455
      Top = 29
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'st_Time_Sum'
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 7
      Visible = False
    end
  end
  object pn_Save: TPanel
    Left = 384
    Top = 228
    Width = 191
    Height = 57
    BevelInner = bvLowered
    Caption = #51200#51109' '#54616#50688#49845#45768#45796
    Color = clTeal
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  object Memo1: TMemo
    Left = 136
    Top = 320
    Width = 761
    Height = 73
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 4
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 511
    Width = 966
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 80
    Top = 106
  end
  object DBSumList1: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'OT_PTM_WTM'
      end
      item
        GroupOperation = goSum
        FieldName = 'OT_PTM_OTM'
      end
      item
        GroupOperation = goSum
        FieldName = 'OT_TM2'
      end
      item
        GroupOperation = goSum
        FieldName = 'Ca_Time_Sum'
      end
      item
        GroupOperation = goSum
        FieldName = 'Ca_SpecAlw'
      end
      item
        GroupOperation = goSum
        FieldName = 'Ca_Py_Sum'
      end
      item
        GroupOperation = goSum
        FieldName = 'Ca_Goyong'
      end>
    DataSet = CDSet1
    SumListChanged = DBSumList1SumListChanged
    Left = 144
    Top = 112
  end
  object Timer_Save: TTimer
    Enabled = False
    Interval = 1
    OnTimer = Timer_SaveTimer
    Left = 530
    Top = 228
  end
  object Svdlg_File: TSaveDialog
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 648
    Top = 32
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet1BeforeInsert
    OnCalcFields = CDSet1CalcFields
    Parameters = <
      item
        Name = 'NM_IN'
        Size = -1
        Value = Null
      end
      item
        Name = 'ID_IN'
        Size = -1
        Value = Null
      end
      item
        Name = 'COST_UNT_CD_IN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '        /* Y */ /*'#44060#51064#48264#54840'*/   A.ID                ID,'
      '        /*'#49457#47749'*/               A.NM                NM,'
      '        /*'#51649#51333'*/               A.JOBTYPE_CD        JOBTYPE_CD,'
      '        /*'#51649#44553'*/               A.POSRK_CD          POSRK_CD,'
      '        /*'#54840#48393'*/               A.NEW_PYSTEP        NEW_PYSTEP,'
      '        /*'#52293#51076#54924#44228#45800#50948'*/       A.COST_UNT_CD       COST_UNT_CD,'
      '        /*'#51077#49324#51068'*/             A.IN_HOSPI_DT       IN_HOSPI_DT,'
      '        /*'#53748#51649#51068'*/             A.RET_DT            RET_DT,'
      '        /*'#48324#51221'('#53076#46300')*/         A.SPEC_ALWCD        SPEC_ALWCD,'
      '        /*'#48324#51221'('#45800#44032')*/  CASE   A.SPEC_ALWCD WHEN '#39'7'#39' THEN '#39#49884#44036#45817' 400'#50896#39
      
        '                                            WHEN '#39'6'#39' THEN '#39#49884#44036#45817' 1' +
        '660'#50896#39' ELSE '#39#39' END   SPEC_CD,'
      '        /*'#53685#49345#49884#44036'*/           ISNULL(B.OT_PTM_WTM,0) OT_PTM_WTM,'
      '        /*'#50556#44036#49884#44036'*/           ISNULL(B.OT_PTM_OTM,0) OT_PTM_OTM,'
      '        /*'#51452#55092#51068#49884#44036'*/         ISNULL(B.OT_TM2,0)     OT_TM2,'
      '        /*'#54840#48393#44553#48376#48393#45800#44032'*/     ISNULL(B.BASE_MN,0)    BASE_MN'
      '  FROM  GBSALBCT A,'
      
        '        ( SELECT  ID                                          ID' +
        ','
      
        '                  ISNULL(D.ITM_MN,0)                            ' +
        ' BASE_MN,'
      
        '                  ISNULL(C.OT_PTM_WTM,0)                        ' +
        ' OT_PTM_WTM,'
      
        '                  ISNULL(C.OT_PTM_OTM,0)                        ' +
        ' OT_PTM_OTM,'
      
        '                  ISNULL(C.OT_TM2,0)                            ' +
        ' OT_TM2,'
      
        '                  ISNULL(C.OT_PTM_WTM,0) + ISNULL(C.OT_PTM_OTM,0' +
        ')   BASE_TIME'
      '            FROM  GBSALBCT C, GBPYNMMT D'
      '           WHERE  C.NM LIKE ISNULL(:NM_IN, C.NM )||'#39'%'#39
      '             AND  C.ID = ISNULL(:ID_IN, C.ID )'
      '             and  C.COST_UNT_CD != '#39'BOH'#39
      
        '             and  C.COST_UNT_CD = ISNULL(:COST_UNT_CD_IN, C.COST' +
        '_UNT_CD )'
      '             and  C.JOBTYPE1_CD = '#39'4'#39
      '             and  nvl(C.RET_DT,to_char(sysdate,'#39'YYYYMMDD'#39')) >='
      
        '                               to_char(add_months(sysdate,-1),'#39'Y' +
        'YYYMM'#39')||'#39'01'#39
      '             and  D.ITM_LAR_CD = '#39'EA'#39
      '             and  D.ITM_SMA_CD = C.POSRK_CD'
      '        ) B'
      ' WHERE A.ID = B.ID')
    Left = 48
    Top = 104
    object CDSet1ID: TStringField
      Alignment = taCenter
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
      OnChange = CDSet1IDChange
    end
    object CDSet1NM: TStringField
      Alignment = taCenter
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet1Lu_CostUntNm: TStringField
      DisplayLabel = #52293#51076#54924#44228#45800#50948
      DisplayWidth = 12
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_JobNm: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 14
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_PosrkNm: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 14
      FieldKind = fkLookup
      FieldName = 'Lu_PosrkNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet1JOBTYPE_CD: TStringField
      Tag = 1
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1IN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1RET_DT: TStringField
      DisplayLabel = #53748#51649#51068
      DisplayWidth = 10
      FieldName = 'RET_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1NEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet1POSRK_CD: TStringField
      Tag = 1
      FieldName = 'POSRK_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      Tag = 1
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1SPEC_ALWCD: TStringField
      DisplayLabel = #48324#51221#53076#46300
      DisplayWidth = 8
      FieldName = 'SPEC_ALWCD'
    end
    object CDSet1SPEC_CD: TStringField
      DisplayLabel = #48324#51221'('#45800#44032')'
      DisplayWidth = 14
      FieldName = 'SPEC_CD'
    end
    object CDSet1OT_PTM_WTM: TIntegerField
      DisplayLabel = #53685#49345
      DisplayWidth = 4
      FieldName = 'OT_PTM_WTM'
      OnChange = CDSet1OT_PTM_WTMChange
      DisplayFormat = '#,##0'
    end
    object CDSet1OT_PTM_OTM: TIntegerField
      DisplayLabel = #50556#44036
      DisplayWidth = 4
      FieldName = 'OT_PTM_OTM'
      OnChange = CDSet1OT_PTM_WTMChange
      DisplayFormat = '#,##0'
    end
    object CDSet1BASE_MN: TBCDField
      DisplayLabel = #48324#51221#45800#44032
      FieldName = 'BASE_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1OT_TM2: TIntegerField
      DisplayLabel = #51452#55092
      DisplayWidth = 4
      FieldName = 'OT_TM2'
      OnChange = CDSet1OT_PTM_WTMChange
      DisplayFormat = '#,##0'
    end
    object CDSet1Ca_Time_Sum: TIntegerField
      DisplayLabel = #52509' '#49884#44036
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Ca_Time_Sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_SpecAlw: TIntegerField
      DisplayLabel = #48324#51221#49688#45817
      FieldKind = fkCalculated
      FieldName = 'Ca_SpecAlw'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Py_Sum: TIntegerField
      DisplayLabel = #44553#50668#52509#50529
      FieldKind = fkCalculated
      FieldName = 'Ca_Py_Sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Goyong: TIntegerField
      DisplayLabel = #44256#50857#48372#54744
      FieldKind = fkCalculated
      FieldName = 'Ca_Goyong'
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 56
    Top = 168
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 327
    Top = 106
  end
end
