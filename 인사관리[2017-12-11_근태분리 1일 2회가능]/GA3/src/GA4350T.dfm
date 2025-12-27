object GA4350S: TGA4350S
  Left = 73
  Top = 38
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4350S '#44368#50977#49457#51201#44288#47532
  ClientHeight = 574
  ClientWidth = 895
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
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 466
    Height = 94
    Caption = '['#51312#54924#51312#44148']'
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 21
      Width = 60
      Height = 13
      Caption = #44368#50977#44396#48516
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 10
      Top = 44
      Width = 75
      Height = 13
      Caption = #44368#50977#44284#51221#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 26
      Top = 69
      Width = 60
      Height = 13
      Caption = #44368#50977#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 170
      Top = 69
      Width = 60
      Height = 13
      Caption = #44368#50977#52264#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBLCBox037: TDBLookupComboBox
      Left = 90
      Top = 17
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DS037
      TabOrder = 0
    end
    object DBLCBox_edu: TDBLookupComboBox
      Left = 90
      Top = 40
      Width = 268
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'EDU_CRSE_CD'
      ListField = 'EDU_CRSE_NM'
      ListSource = DS_edu
      TabOrder = 1
    end
    object SpinEd_Yr: TSpinEdit
      Left = 90
      Top = 64
      Width = 57
      Height = 22
      MaxLength = 4
      MaxValue = 2090
      MinValue = 1980
      TabOrder = 2
      Value = 2004
    end
    object SpinEd_Chasu: TSpinEdit
      Left = 232
      Top = 64
      Width = 47
      Height = 22
      MaxLength = 4
      MaxValue = 100
      MinValue = 1
      TabOrder = 3
      Value = 1
    end
    object bbt_find: TBitBtn
      Left = 283
      Top = 63
      Width = 85
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_findClick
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
    object bbt_close: TBitBtn
      Left = 369
      Top = 63
      Width = 85
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = bbt_closeClick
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
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 84
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 93
    Width = 896
    Height = 482
    Caption = '['#44368#50977#49457#51201']'
    TabOrder = 1
    object Label10: TLabel
      Left = 172
      Top = 51
      Width = 60
      Height = 13
      Caption = #49548#49549#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 576
      Top = 51
      Width = 38
      Height = 13
      Caption = #51649' '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 388
      Top = 51
      Width = 38
      Height = 13
      Caption = #51649' '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 39
      Top = 24
      Width = 46
      Height = 13
      Caption = #49457'  '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 25
      Top = 51
      Width = 60
      Height = 13
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object bbt_delete: TBitBtn
      Left = 264
      Top = 18
      Width = 85
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_deleteClick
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
    object bbt_save: TBitBtn
      Left = 350
      Top = 18
      Width = 85
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_saveClick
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
    object DBGridEH1: TDBGridEH
      Left = 1
      Top = 75
      Width = 892
      Height = 405
      DataSource = DS_GAEDUSAT
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 4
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
      Columns = <
        item
          Color = clBtnFace
          FieldName = 'ID'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 61
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clBtnFace
          FieldName = 'NM'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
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
          Color = clBtnFace
          FieldName = 'Lu_JOBTYPE_CD'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 139
          AlwaysShowEditButton = False
          EndEllipsis = True
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clBtnFace
          FieldName = 'Lu_POSRK_CD'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 136
          AlwaysShowEditButton = False
          EndEllipsis = True
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clBtnFace
          FieldName = 'Lu_DEPT_CD'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 157
          AlwaysShowEditButton = False
          EndEllipsis = True
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'ATT_PTS'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 47
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'ATT'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 36
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'TEST_PTS'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 61
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'COMP_YN'
          PickList.Strings = (
            'Y'
            'N')
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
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
          FieldName = 'EDU_PTS'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object bbt_input: TBitBtn
      Left = 178
      Top = 18
      Width = 85
      Height = 25
      Caption = #52628#44032'(&N)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_inputClick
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
    object bbt_register: TBitBtn
      Tag = 1
      Left = 536
      Top = 18
      Width = 117
      Height = 25
      Caption = #44368#50977#49888#52397#51088#46321#47197
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = bbt_registerClick
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 84
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #44368#50977#49457#51201
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object BitBtn2: TBitBtn
      Left = 760
      Top = 47
      Width = 119
      Height = 25
      Caption = #51060#49688#51068#44292#54869#51064
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = BitBtn2Click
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
      NumGlyphs = 2
    end
    object btn_EXCEL: TBitBtn
      Left = 436
      Top = 18
      Width = 99
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btn_EXCELClick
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
    object pl_Wait2: TPanel
      Left = 317
      Top = 108
      Width = 253
      Height = 56
      BevelInner = bvLowered
      BevelWidth = 2
      Color = 8421631
      TabOrder = 8
      Visible = False
      object Label17: TLabel
        Left = 77
        Top = 23
        Width = 160
        Height = 13
        Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Animate1: TAnimate
        Left = 17
        Top = 5
        Width = 16
        Height = 16
        Active = True
        CommonAVI = aviFindComputer
        StopFrame = 8
      end
    end
    object ed_NAME: TEdit
      Left = 89
      Top = 20
      Width = 86
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
      OnChange = ed_NAMEChange
      OnKeyDown = ed_NAMEKeyDown
    end
    object ed_ID: TEdit
      Left = 89
      Top = 47
      Width = 53
      Height = 21
      BevelInner = bvNone
      BevelOuter = bvNone
      Color = clSilver
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 10
    end
    object ed_DEPT_NM: TStaticText
      Left = 234
      Top = 47
      Width = 137
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 11
    end
    object ed_POSRK_NM: TStaticText
      Left = 616
      Top = 47
      Width = 137
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 12
    end
    object ed_JOBTYPE_NM: TStaticText
      Left = 428
      Top = 47
      Width = 137
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 13
    end
  end
  object gbx_3401B: TGroupBox
    Left = 472
    Top = 0
    Width = 424
    Height = 94
    Caption = 'gbx_3401B'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object Label6: TLabel
      Left = 322
      Top = 66
      Width = 83
      Height = 13
      Caption = #49692#51004#47196' '#51312#54924
    end
    object Label13: TLabel
      Left = 77
      Top = 64
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 155
      Top = 64
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 232
      Top = 64
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object cbx_Jobtype_Cd: TCheckBox
      Left = 94
      Top = 33
      Width = 63
      Height = 17
      Hint = 'JOBTYPE_CD'
      Caption = #51649' '#51333
      TabOrder = 1
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Nm: TCheckBox
      Left = 155
      Top = 33
      Width = 61
      Height = 17
      Hint = 'NM'
      Caption = #49457' '#47749
      TabOrder = 2
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Id: TCheckBox
      Left = 224
      Top = 33
      Width = 84
      Height = 17
      Hint = 'ID'
      Caption = #44060#51064#48264#54840
      TabOrder = 3
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq1: TPanel
      Left = 14
      Top = 62
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object pn_Seq3: TPanel
      Left = 170
      Top = 62
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object cbx_Dept_cd: TCheckBox
      Left = 17
      Top = 33
      Width = 69
      Height = 17
      Hint = 'DEPT_CD'
      Caption = #48512#49436#47749
      TabOrder = 0
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Posrk_cd: TCheckBox
      Left = 313
      Top = 33
      Width = 63
      Height = 17
      Hint = 'POSRK_CD'
      Caption = #51649' '#44553
      TabOrder = 4
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq4: TPanel
      Left = 247
      Top = 62
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object pn_Seq2: TPanel
      Left = 92
      Top = 62
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 120
      Height = 19
      BevelOuter = bvNone
      Caption = #51312#54924#49692' '#49440#53469
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
  end
  object DS_GAEDUSAT: TDataSource
    DataSet = CDSet_GAEDUSAT
    Left = 438
    Top = 266
  end
  object DS_INSA: TDataSource
    DataSet = CDSet_INSA
    Left = 702
    Top = 221
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 145
    Top = 363
  end
  object SaveDialog1: TSaveDialog
    Filter = 'EXCEL FILE|*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 788
    Top = 262
  end
  object CDSet_edu: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    EDU_CRSE_CD,'
      '    EDU_CRSE_NM,'
      '    EDU_CLS_CD,'
      '    EDU_CTNT,'
      '    EDU_PTS,'
      '    PERSN_CON,'
      '    NEC_CLS,'
      '    REGDTE,'
      '    CHA_DTE,'
      '    YN_YN,'
      '    RE_YN'
      'FROM GAEDCURT')
    Left = 301
    Top = 24
    object CDSet_eduEDU_CRSE_CD: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_CRSE_CD'
      Size = 8
    end
    object CDSet_eduEDU_CRSE_NM: TStringField
      DisplayWidth = 100
      FieldName = 'EDU_CRSE_NM'
      Size = 100
    end
  end
  object DS_edu: TDataSource
    DataSet = CDSet_edu
    Left = 356
    Top = 24
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 104
    Top = 365
    object CDSet1Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1Lu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1Lu_JOB_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
    object CDSet1EDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet1EDU_YR: TStringField
      FieldName = 'EDU_YR'
    end
    object CDSet1EDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1REQ_DTETM: TStringField
      FieldName = 'REQ_DTETM'
    end
    object CDSet1WORDER: TIntegerField
      FieldName = 'WORDER'
    end
    object CDSet1APPR_YN: TStringField
      FieldName = 'APPR_YN'
    end
    object CDSet1APPR_ID: TStringField
      FieldName = 'APPR_ID'
    end
    object CDSet1EDU_APPR_YN: TStringField
      FieldName = 'EDU_APPR_YN'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1JOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1INTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSet1Ca_Sex: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_Sex'
      Calculated = True
    end
  end
  object CDSetChk: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 104
    Top = 421
    object CDSetChkID: TStringField
      FieldName = 'ID'
    end
    object CDSetChkEDU_APPR_YN: TStringField
      FieldName = 'EDU_APPR_YN'
    end
  end
  object CDSet_GAEDUSAT: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet_GAEDUSATBeforePost
    OnCalcFields = CDSet_GAEDUSATCalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT A.*, B.NM NM '
      'FROM GAEDUSAT A, GAINSAMT B '
      'WHERE A.ID = B.ID')
    Left = 336
    Top = 261
    object CDSet_GAEDUSATCa_NO: TIntegerField
      DisplayLabel = #49692#48264
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet_GAEDUSATEDU_YR: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45380#46020
      FieldName = 'EDU_YR'
    end
    object CDSet_GAEDUSATID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet_GAEDUSATNM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet_GAEDUSATLu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet_GAEDUSATLu_JOBTYPE_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_GAEDUSATLu_POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet_GAEDUSATATT_PTS: TFloatField
      Tag = 1
      DisplayLabel = #52280#50668#46020
      FieldName = 'ATT_PTS'
    end
    object CDSet_GAEDUSATATT: TFloatField
      Tag = 1
      DisplayLabel = #53468#46020
      FieldName = 'ATT'
    end
    object CDSet_GAEDUSATTEST_PTS: TFloatField
      Tag = 1
      DisplayLabel = #49884#54744#51216#49688
      FieldName = 'TEST_PTS'
    end
    object CDSet_GAEDUSATCOMP_YN: TStringField
      Tag = 1
      DisplayLabel = #51060#49688#50668#48512
      FieldName = 'COMP_YN'
    end
    object CDSet_GAEDUSATEDU_PTS: TFloatField
      Tag = 1
      DisplayLabel = #44368#50977#54217#51216
      FieldName = 'EDU_PTS'
    end
    object CDSet_GAEDUSATEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet_GAEDUSATEDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_GAEDUSATJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_GAEDUSATPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_GAEDUSATDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet_GAEDUSATCONFER: TBCDField
      FieldName = 'CONFER'
      Precision = 12
      Size = 0
    end
    object CDSet_GAEDUSATEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet_GAEDUSATEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet_Chk: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 336
    Top = 333
    object CDSet_ChkLu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_ChkLu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet_ChkEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet_ChkEDU_YR: TStringField
      FieldName = 'EDU_YR'
    end
    object CDSet_ChkEDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_ChkID: TStringField
      FieldName = 'ID'
    end
    object CDSet_ChkATT_PTS: TFloatField
      FieldName = 'ATT_PTS'
    end
    object CDSet_ChkATT: TFloatField
      FieldName = 'ATT'
    end
    object CDSet_ChkTEST_PTS: TFloatField
      FieldName = 'TEST_PTS'
    end
    object CDSet_ChkCOMP_YN: TStringField
      FieldName = 'COMP_YN'
    end
    object CDSet_ChkEDU_PTS: TFloatField
      FieldName = 'EDU_PTS'
    end
    object CDSet_ChkJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_ChkPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_ChkDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet_ChkNM: TStringField
      FieldName = 'NM'
    end
  end
  object CDSet_INSA: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 640
    Top = 221
    object CDSet_INSALu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet_INSALu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_INSALu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet_INSAID: TStringField
      FieldName = 'ID'
    end
    object CDSet_INSANM: TStringField
      FieldName = 'NM'
    end
    object CDSet_INSAJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_INSAPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_INSADEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet_INSASSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet_INSAJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
  end
  object CDSet037: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    CCD,'#9
      '    CODEGUBN,'
      '    CODNAME,'#9
      '    ETC,'
      '    ISNULL(SORT,0) SORT,'
      '    YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'037'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT, CCD')
    Left = 166
    Top = 65533
    object CDSet037CCD: TStringField
      DisplayWidth = 10
      FieldName = 'CCD'
      Size = 10
    end
    object CDSet037CODEGUBN: TStringField
      DisplayWidth = 3
      FieldName = 'CODEGUBN'
      Size = 3
    end
    object CDSet037CODNAME: TStringField
      DisplayWidth = 50
      FieldName = 'CODNAME'
      Size = 50
    end
    object CDSet037ETC: TStringField
      FieldName = 'ETC'
      Size = 100
    end
    object CDSet037SORT: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object CDSet037YN: TStringField
      DisplayWidth = 1
      FieldName = 'YN'
      Size = 1
    end
  end
  object DS037: TDataSource
    DataSet = CDSet037
    OnDataChange = DS037DataChange
    Left = 212
    Top = 65535
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 719
    Top = 90
  end
end
