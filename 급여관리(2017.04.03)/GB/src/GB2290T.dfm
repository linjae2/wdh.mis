object GB2290S: TGB2290S
  Left = 421
  Top = 187
  BorderStyle = bsSingle
  Caption = 'GB229OS-'#49440#53469#51652#47308' '#51652#47308#44552#50529' '#44288#47532
  ClientHeight = 593
  ClientWidth = 884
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
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 884
    Height = 60
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label10: TLabel
      Left = 11
      Top = 11
      Width = 101
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#51221#51652#47308#45380#50900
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
    object Label1: TLabel
      Left = 225
      Top = 11
      Width = 73
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840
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
    object Label2: TLabel
      Left = 355
      Top = 11
      Width = 45
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #49457#47749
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
    object Label3: TLabel
      Left = 12
      Top = 35
      Width = 101
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #52293#51076#54924#44228#45800#50948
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
    object bbt_Query: TBitBtn
      Left = 532
      Top = 7
      Width = 91
      Height = 47
      Caption = #51312#54924'(&F)'
      TabOrder = 4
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
    object sped_Year: TSpinEdit
      Left = 113
      Top = 10
      Width = 57
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 3000
      MinValue = 1900
      ParentFont = False
      TabOrder = 0
      Value = 1999
    end
    object sped_Mon: TSpinEdit
      Left = 172
      Top = 10
      Width = 40
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 1
      Value = 12
    end
    object ed_Id: TEdit
      Left = 300
      Top = 11
      Width = 46
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 2
      OnChange = ed_IdChange
      OnExit = ed_IdExit
      OnKeyDown = ed_IdKeyDown
      OnKeyPress = ed_IdKeyPress
    end
    object ed_Nm: TEdit
      Left = 401
      Top = 11
      Width = 103
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = ed_NmChange
      OnExit = ed_IdExit
      OnKeyDown = ed_IdKeyDown
      OnKeyPress = ed_NmKeyPress
    end
    object cbx_CostNm: TComboBox
      Left = 114
      Top = 34
      Width = 172
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 5
      OnKeyPress = cbx_CostNmKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 534
    Width = 884
    Height = 40
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object bbt_Exit: TBitBtn
      Left = 792
      Top = 5
      Width = 82
      Height = 30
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
    object bbt_Save: TBitBtn
      Left = 693
      Top = 5
      Width = 95
      Height = 30
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 3
      OnClick = bbt_SaveClick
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
    object bbt_Delete: TBitBtn
      Left = 598
      Top = 5
      Width = 95
      Height = 30
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 2
      OnClick = bbt_DeleteClick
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
    object bbt_Insert: TBitBtn
      Left = 503
      Top = 5
      Width = 95
      Height = 30
      Caption = #49888#44508'(&I)'
      TabOrder = 1
      OnClick = bbt_InsertClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
      NumGlyphs = 2
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 60
    Width = 884
    Height = 437
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clBlack
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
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
        FieldName = 'ID'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #49324#48264
        Title.Color = clYellow
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clRed
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 70
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'LU_ID_NAME'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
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
        Width = 74
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'LU_ID_SSN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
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
        Width = 107
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'Lu_JobNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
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
        Width = 96
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'Lu_CostUntNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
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
        Width = 108
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'POSRK_CD'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #54840#48393
        Title.Color = clTeal
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clAqua
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 42
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'ADTRT_TM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #51652#47308' '#49884#44036
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 75
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'OTRT_MN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #50808#47000#49440#53469#51652#47308#48708
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 106
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'ADTRT_MN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #51077#50896#49440#53469#51652#47308#48708
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 126
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'Ca_Mn_Sum'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 105
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = 497
    Width = 884
    Height = 37
    Align = alBottom
    TabOrder = 3
    object lb_1: TLabel
      Left = 9
      Top = 7
      Width = 108
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51652#47308#49884#44036' '#54633#44228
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
    object lb_2: TLabel
      Left = 193
      Top = 8
      Width = 98
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #50808#47000#51652#47308' '#54633#44228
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
    object lb_Tot_Time: TLabel
      Left = 120
      Top = 7
      Width = 70
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = clYellow
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_Tot_Out: TLabel
      Left = 294
      Top = 8
      Width = 132
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = clYellow
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_3: TLabel
      Left = 428
      Top = 8
      Width = 98
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51077#50896#51652#47308' '#54633#44228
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
    object lb_Tot_Ipw: TLabel
      Left = 529
      Top = 8
      Width = 125
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = clYellow
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label4: TLabel
      Left = 655
      Top = 8
      Width = 98
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #52509' '#51652#47308' '#54633#44228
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
    object lb_Tot_Sum: TLabel
      Left = 754
      Top = 8
      Width = 125
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = clYellow
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
  end
  object Memo1: TMemo
    Left = 72
    Top = 400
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
    Top = 574
    Width = 884
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 144
    Top = 96
  end
  object DBSL_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'ADTRT_TM'
      end
      item
        GroupOperation = goSum
        FieldName = 'OTRT_MN'
      end
      item
        GroupOperation = goSum
        FieldName = 'ADTRT_MN'
      end
      item
        GroupOperation = goSum
        FieldName = 'Ca_Mn_Sum'
      end>
    DataSet = CDSet1
    SumListChanged = DBSL_ResultSumListChanged
    Left = 87
    Top = 259
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = CDSet1AfterInsert
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      '  SELECT  A.*,'
      '           /*'#49457#47749'*/                    B.NM                NM,'
      '           /*'#51452#48124#48264#54840'*/                B.SSN               SSN,'
      
        '           /*'#51649#51333'*/                    B.JOBTYPE_CD        JOBTYPE' +
        '_CD,'
      
        '           /*'#51649#44553'*/                    B.POSRK_CD          POSRK_C' +
        'D,'
      
        '           /*'#54840#48393'*/                    B.NEW_PYSTEP        NEW_PYS' +
        'TEP,'
      
        '           /*'#48512#49436'*/                    B.COST_UNT_CD       COST_UN' +
        'T_CD'
      '    FROM  GBSPACUT A, GBSALBCT B'
      '   WHERE  A.ACT_YR_MON ='#39'200407'#39
      '             AND  A.ID           = B.ID')
    Left = 104
    Top = 96
    object CDSet1Lu_CostUntNm: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1Lu_JobNm: TStringField
      DisplayLabel = #49464#48516#51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1Ca_Mn_Sum: TFloatField
      DisplayLabel = #51652#47308#48708' '#54633#44228
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'Ca_Mn_Sum'
      DisplayFormat = '#,###'
      Calculated = True
    end
    object CDSet1LU_ID_NAME: TStringField
      DisplayLabel = #49457'  '#47749
      FieldKind = fkLookup
      FieldName = 'LU_ID_NAME'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'NM'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1LU_ID_SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldKind = fkLookup
      FieldName = 'LU_ID_SSN'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'SSN'
      KeyFields = 'ID'
      EditMask = '000000-0000000;0;_'
      Lookup = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
      OnChange = CDSet1IDChange
      Size = 5
    end
    object CDSet1ACT_YR_MON: TStringField
      FieldName = 'ACT_YR_MON'
      Size = 6
    end
    object CDSet1ADTRT_MN: TBCDField
      FieldName = 'ADTRT_MN'
      DisplayFormat = '#,###'
      Precision = 16
      Size = 2
    end
    object CDSet1OTRT_MN: TBCDField
      FieldName = 'OTRT_MN'
      DisplayFormat = '#,###'
      Precision = 16
      Size = 2
    end
    object CDSet1ADTRT_TM: TIntegerField
      FieldName = 'ADTRT_TM'
      DisplayFormat = '#,###'
    end
    object CDSet1OTRT_TM: TIntegerField
      FieldName = 'OTRT_TM'
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1TMPAMT: TBCDField
      FieldName = 'TMPAMT'
      Precision = 16
      Size = 2
    end
    object CDSet1DOC_MN: TBCDField
      FieldName = 'DOC_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1NEW_DOC_MN: TBCDField
      FieldName = 'NEW_DOC_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1HOLY_DOC_MN: TBCDField
      FieldName = 'HOLY_DOC_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1DOC_PM_MN: TBCDField
      FieldName = 'DOC_PM_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 32
    Top = 248
  end
end
