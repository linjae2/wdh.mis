object GB9600S: TGB9600S
  Left = 247
  Top = 126
  Width = 968
  Height = 626
  Caption = 'GB9600S-'#44368#50896#44277#51228#44288#47532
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
    Top = 516
    Width = 960
    Height = 57
    Align = alBottom
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object bbt_Save: TBitBtn
      Left = 763
      Top = 13
      Width = 82
      Height = 34
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 0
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
      Left = 677
      Top = 13
      Width = 82
      Height = 34
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 1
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
      Left = 591
      Top = 13
      Width = 82
      Height = 34
      Caption = #49888#44508'(&I)'
      TabOrder = 2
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
    end
    object bbt_Exit: TBitBtn
      Left = 859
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
    object bbt_Export_mosalt: TBitBtn
      Left = 386
      Top = 6
      Width = 158
      Height = 47
      Caption = #44553#50668#44277#51228#50529' '#45132#50612#50724#44592#9314
      TabOrder = 4
      OnClick = bbt_Export_mosaltClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
        300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
        330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
        333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
        339977FF777777773377000BFB03333333337773FF733333333F333000333333
        3300333777333333337733333333333333003333333333333377333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_Boramae: TBitBtn
      Left = 195
      Top = 6
      Width = 184
      Height = 47
      Caption = #48372#46972#47588' '#44277#51228#51088#47308' Upload'#9313
      TabOrder = 5
      OnClick = bbt_BoramaeClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
        B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
        B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
        0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
        55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
        55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
        55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
        5555575FFF755555555557000075555555555577775555555555}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bbt_9601: TBitBtn
      Left = 9
      Top = 6
      Width = 178
      Height = 45
      Caption = #44553#50668#44592#48376' '#48120#51221#47532#51088' '#51221#47532#9312
      TabOrder = 6
      OnClick = bbt_9601Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 121
    Width = 960
    Height = 395
    Align = alClient
    DataSource = DataSource1
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnKeyPress = DBGridEH1KeyPress
    OnTitleClick = DBGridEH1TitleClick
    FooterRowCount = 0
    FrozenCols = 4
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
    Columns = <
      item
        FieldName = 'ID'
        Title.Alignment = taCenter
        Title.Color = clYellow
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clRed
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 60
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'SSN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51452#48124#46321#47197#48264#54840
        Title.Color = clSilver
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clRed
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 120
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'NM'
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
        Width = 90
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'LU_JOB_NAME'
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
        Width = 80
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'LU_JOBTYPE_NAME'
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
        Width = 95
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'RET_DT'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 86
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'TEACH_NO'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 99
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Alignment = taCenter
        Color = clSilver
        FieldName = 'MEMBER_NO'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 80
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'LU_TEACHNM'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 86
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clSilver
        FieldName = 'REQ_MONY'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'BMONEY'
        Title.Alignment = taCenter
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
        FieldName = 'BGAP'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 122
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'DED_MONY'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 98
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clAqua
        FieldName = 'DIF_MONY'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 118
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'MOD_CTNT'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 83
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'REM'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 91
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 960
    Height = 121
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object lb_Id: TLabel
      Left = 11
      Top = 36
      Width = 68
      Height = 19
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
    object lb_Nm: TLabel
      Left = 11
      Top = 60
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #49457'   '#47749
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
    object lb_PyYm: TLabel
      Left = 11
      Top = 11
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#44553#45380#50900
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
    object Label2: TLabel
      Left = 10
      Top = 95
      Width = 83
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51032#47280#44552#50529#44228
      Color = clTeal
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
      Left = 257
      Top = 94
      Width = 83
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #44277#51228#44552#50529#44228
      Color = clTeal
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_Req: TLabel
      Left = 95
      Top = 95
      Width = 145
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = clTeal
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_Ded: TLabel
      Left = 342
      Top = 94
      Width = 145
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = clTeal
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label5: TLabel
      Left = 566
      Top = 36
      Width = 158
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51089#50629#44208#44284' '#51200#51109' '#54028#51068#47749
      Color = clTeal
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object sped_Year: TSpinEdit
      Left = 83
      Top = 10
      Width = 59
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 3000
      MinValue = 1900
      ParentFont = False
      TabOrder = 2
      Value = 1998
    end
    object sped_Mon: TSpinEdit
      Left = 145
      Top = 10
      Width = 42
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 3
      Value = 1
    end
    object bbt_Query: TBitBtn
      Left = 468
      Top = 19
      Width = 82
      Height = 59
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
    object ed_Id: TEdit
      Left = 82
      Top = 35
      Width = 53
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 0
      OnKeyDown = ed_IdKeyDown
    end
    object ed_Nm: TEdit
      Left = 82
      Top = 59
      Width = 100
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
      OnKeyDown = ed_NmKeyDown
    end
    object GroupBox1: TGroupBox
      Left = 192
      Top = 4
      Width = 259
      Height = 86
      Caption = #51312#54924#51312#44148
      TabOrder = 5
      object rg_Find_Cond1: TRadioGroup
        Left = 10
        Top = 12
        Width = 75
        Height = 67
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ItemIndex = 0
        Items.Strings = (
          #51204#52404
          #51109#44592
          #45824#50668)
        ParentFont = False
        TabOrder = 0
      end
      object rg_Find_Cond2: TRadioGroup
        Left = 96
        Top = 12
        Width = 154
        Height = 67
        Columns = 2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ItemIndex = 0
        Items.Strings = (
          #51204'  '#52404
          #51068#48152#51649
          #44368#49688#51649
          #48372#46972#47588)
        ParentFont = False
        TabOrder = 1
      end
    end
    object bbt_Upload: TBitBtn
      Left = 564
      Top = 8
      Width = 160
      Height = 26
      Caption = #44368#50896#44277#51228#54028#51068'Upload'
      TabOrder = 6
      OnClick = bbt_UploadClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF3344444444444443337777777777777F334CCCCCCCCCC
        C43337777777777777F33444881B188444333777F3737337773333308881FF70
        33333337F3373337F3333330888BF770333333373F33F337333333330881F703
        3333333373F73F7333333333308B703333333333373F77333333333333080333
        3333333333777FF333333333301F103333333333377777FF3333333301B1F103
        333333337737777FF3333330881BFB7033333337F3737F77F333333088881F70
        333333F7F3337777FFF334448888888444333777FFFFFFF777F334CCCCCCCCCC
        C43337777777777777F334444444444444333777777777777733}
      NumGlyphs = 2
    end
    object ed_OpenFile: TEdit
      Left = 726
      Top = 10
      Width = 223
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object ed_SaveFile: TEdit
      Left = 726
      Top = 35
      Width = 223
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object lbx_Error: TListBox
      Left = 567
      Top = 56
      Width = 383
      Height = 60
      Color = clLime
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 10
    end
    object lb_List: TListBox
      Left = 603
      Top = 55
      Width = 348
      Height = 58
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 8
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 573
    Width = 960
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 120
    Top = 360
    Width = 753
    Height = 129
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    ScrollBars = ssVertical
    TabOrder = 4
    Visible = False
  end
  object Opdlg_File: TOpenDialog
    InitialDir = 'C:\'
    Left = 888
    Top = 34
  end
  object DBSL_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'REQ_MONY'
      end
      item
        GroupOperation = goSum
        FieldName = 'DED_MONY'
      end>
    DataSet = CDSet1
    SumListChanged = DBSL_ResultSumListChanged
    Left = 143
    Top = 83
  end
  object Svdlg_File: TSaveDialog
    InitialDir = 'C:\'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 792
    Top = 36
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      '  SELECT    A.*    ,'
      '             A.REQ_MONY - B.BMONEY   BGAP ,'
      '            /*'#51452#48124#48264#54840'        */    B.SSN             SSN        ,'
      '            /*'#49457#47749'            */    B.NM              NM         ,'
      '            /*'#51649#51333'            */    B.JOBTYPE_CD      JOBTYPE_CD ,'
      '            /*'#52293#51076#54924#44228#45800#50948'    */    B.COST_UNT_CD     COST_UNT_CD,'
      '            /*'#53748#51649#51068'          */    B.RET_DT          RET_DT     ,'
      '            /*'#44368#50896#44277#51228#48264#54840'    */    B.TEACH_NO        TEACH_NO   ,'
      '            /* '#44592#48376#51221#48372' '#44552#50529'  */    B.BMONEY          BMONEY'
      '    FROM   GBTEADDT A,'
      '          ( SELECT ID,'
      '                   SSN,'
      '                   NM,'
      '                   JOBTYPE1_CD,'
      '                   JOBTYPE_CD,'
      '                   COST_UNT_CD,'
      '                   RET_DT,'
      '                   TEACH_NO,'
      '                   '#39'01'#39'       BBD_CLS,'
      '                   ISNULL(TEACH_MN,0)   BMONEY'
      '              FROM GBSALBCT'
      '            UNION ALL'
      '            SELECT ID,'
      '                   SSN,'
      '                   NM,'
      '                   JOBTYPE1_CD,'
      '                   JOBTYPE_CD,'
      '                   COST_UNT_CD,'
      '                   RET_DT,'
      '                   TEACH_NO,'
      '                   '#39'03'#39'       BBD_CLS,'
      '                   ISNULL(TEACH_LND,0)  BMONEY'
      '              FROM GBSALBCT'
      '          )  B'
      '   WHERE A.PY_YM    = '#39'200406'#39
      '     AND A.ID      = B.ID'
      '     AND A.BD_CLS = B.BBD_CLS'
      ''
      'AND B.COST_UNT_CD <> '#39'BOH'#39
      ''
      '')
    Left = 72
    Top = 88
    object CDSet1PY_YM: TStringField
      FieldName = 'PY_YM'
      Size = 6
    end
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
      OnChange = CDSet1IDChange
      Size = 5
    end
    object CDSet1SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
      Size = 13
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1RET_DT: TStringField
      DisplayLabel = #53748#51649#51068
      FieldName = 'RET_DT'
      EditMask = '!0000-!90-90;0;_'
      Size = 8
    end
    object CDSet1TEACH_NO: TStringField
      DisplayLabel = #44553#50668#44592#48376#48264#54840
      FieldName = 'TEACH_NO'
      OnChange = CDSet1TEACH_NOChange
      Size = 10
    end
    object CDSet1MEMBER_NO: TStringField
      DisplayLabel = #54924#50896#48264#54840
      FieldName = 'MEMBER_NO'
    end
    object CDSet1REQ_MONY: TBCDField
      DisplayLabel = #51032#47280#44552#50529#9312
      FieldName = 'REQ_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1BMONEY: TBCDField
      DisplayLabel = #44592#48376#51221#48372#44552#50529#9313
      FieldName = 'BMONEY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1BGAP: TBCDField
      DisplayLabel = #52264#50529'1('#9312'-'#9313')'
      FieldName = 'BGAP'
      DisplayFormat = '#,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1DED_MONY: TBCDField
      DisplayLabel = #44277#51228#44552#50529#9314
      FieldName = 'DED_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1DIF_MONY: TBCDField
      DisplayLabel = #52264#50529'( '#9312'-'#9314' )'
      FieldName = 'DIF_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MOD_CTNT: TStringField
      DisplayLabel = #48320#46041#45236#50669
      FieldName = 'MOD_CTNT'
    end
    object CDSet1REM: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'REM'
      Size = 200
    end
    object CDSet1LU_JOBTYPE_NAME: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LU_JOBTYPE_NAME'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1LU_JOB_NAME: TStringField
      DisplayLabel = #51649#51333#47749
      FieldKind = fkLookup
      FieldName = 'LU_JOB_NAME'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1Lu_TeachNm: TStringField
      DisplayLabel = #48512#45812#44552#47749#52845
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LU_TEACHNM'
      LookupDataSet = GBDMS.CDSet_Teach
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'BD_CLS'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1BD_CLS: TStringField
      FieldName = 'BD_CLS'
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1SSN_1: TStringField
      FieldName = 'SSN_1'
      Size = 13
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 168
    Top = 176
  end
  object Temp_Table_Query: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from GB_TEMP_ITEM_LIST')
    Left = 528
    Top = 80
  end
end
