object GA4400S: TGA4400S
  Left = 324
  Top = 193
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4400S '#44060#51064#48324#44368#50977#54788#54889
  ClientHeight = 523
  ClientWidth = 882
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 882
    Height = 86
    Align = alTop
    TabOrder = 0
    object Label4: TLabel
      Left = 30
      Top = 25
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
    object Label3: TLabel
      Left = 175
      Top = 25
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
    object Label5: TLabel
      Left = 311
      Top = 49
      Width = 46
      Height = 13
      Caption = #51649'  '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 297
      Top = 25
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
    object Label17: TLabel
      Left = 513
      Top = 49
      Width = 46
      Height = 13
      Caption = #51649'  '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 513
      Top = 25
      Width = 46
      Height = 13
      Caption = #49457'  '#48324
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 596
      Top = 25
      Width = 60
      Height = 13
      Caption = #49373#45380#50900#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ed_ID: TEdit
      Left = 239
      Top = 21
      Width = 50
      Height = 21
      BevelInner = bvNone
      BevelOuter = bvNone
      Color = clSilver
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 0
    end
    object ST1: TStaticText
      Left = 658
      Top = 21
      Width = 141
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 1
    end
    object ST2: TStaticText
      Left = 561
      Top = 21
      Width = 26
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 2
    end
    object bbt_find: TBitBtn
      Left = 15
      Top = 56
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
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
      Left = 192
      Top = 56
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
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
    object BitBtn1: TBitBtn
      Left = 96
      Top = 56
      Width = 95
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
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
    object ed_NAME: TEdit
      Left = 82
      Top = 21
      Width = 86
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
      OnKeyDown = ed_NAMEKeyDown
    end
    object ed_DEPT_NM: TStaticText
      Left = 359
      Top = 21
      Width = 141
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 8
    end
    object ed_JOBTYPE_NM: TStaticText
      Left = 359
      Top = 45
      Width = 141
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 9
    end
    object ed_PORSK_NM: TStaticText
      Left = 562
      Top = 45
      Width = 141
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 10
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 86
    Width = 882
    Height = 418
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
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
    Columns = <
      item
        FieldName = 'EDU_YR'
        Title.Alignment = taCenter
        Title.Caption = #45380#46020
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 45
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_EDU_CRSE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 132
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_ORD_NUM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 58
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_PLACE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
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
        FieldName = 'EDU_SDTE'
        Title.Alignment = taCenter
        Title.Caption = #44368#50977#49884#51089#51068
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 72
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_EDTE'
        Title.Alignment = taCenter
        Title.Caption = #44368#50977#51333#47308#51068
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 72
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
        Width = 60
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_DID'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 85
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_POSRK_CD'
        Title.Alignment = taCenter
        Title.Caption = #45817#49884#51649#44553
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 92
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_DEPT_CD'
        Title.Alignment = taCenter
        Title.Caption = #45817#49884#48512#49436
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 108
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object pl_Wait2: TPanel
    Left = 301
    Top = 204
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Caption = 'pl_Wait2'
    Color = 8421631
    TabOrder = 2
    Visible = False
    object Label6: TLabel
      Left = 57
      Top = 21
      Width = 160
      Height = 13
      Caption = #51088#47308#48320#54872' '#51473' '#51077#45768#45796'...'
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
  object StatusBar1: TStatusBar
    Left = 0
    Top = 504
    Width = 882
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 408
    Top = 158
  end
  object SaveDialog1: TSaveDialog
    Filter = 'EXCEL FILE|*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 826
    Top = 174
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 365
    Top = 158
    object CDSet1EDU_CRSE_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#53076#46300
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet1Lu_EDU_CRSE_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#47749
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE_CD'
      LookupDataSet = GADMCOS.CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Size = 100
      Lookup = True
    end
    object CDSet1EDU_YR: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45380#46020
      FieldName = 'EDU_YR'
    end
    object CDSet1EDU_ORD_NUM: TIntegerField
      Tag = 1
      DisplayLabel = #44368#50977#52264#49688
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet1EDU_PTS: TFloatField
      Tag = 1
      DisplayLabel = #44368#50977#54217#51216
      FieldName = 'EDU_PTS'
    end
    object CDSet1EDU_PLACE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#51109#49548
      FieldName = 'EDU_PLACE'
    end
    object CDSet1EDU_SDTE: TStringField
      Tag = 2
      DisplayLabel = #44368#50977#49884#51089#51068#51088
      FieldName = 'EDU_SDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1EDU_EDTE: TStringField
      Tag = 2
      DisplayLabel = #44368#50977#51333#47308#51068#51088
      FieldName = 'EDU_EDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1EDU_DID: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45812#45817#51088#47749
      FieldName = 'EDU_DID'
    end
    object CDSet1Lu_POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #45817#49884#51649#44553#47749
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object ADOQuery1Lu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #45817#49884#49548#49549#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet1DEPT_CD: TStringField
      DisplayWidth = 20
      FieldName = 'DEPT_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 223
    Top = 114
  end
end
