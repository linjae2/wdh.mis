object GB1180S: TGB1180S
  Left = 214
  Top = 135
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GB1180S-'#44553#50668#44228#51340' '#44288#47532
  ClientHeight = 541
  ClientWidth = 1006
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 69
    Width = 1006
    Height = 453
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
        FieldName = 'ID'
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
        FieldName = 'NM'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_BnkNm_1'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'PY_BOOK_1'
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
        FieldName = 'SSN'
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
        FieldName = 'Lu_Jobtype_Nm'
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
        FieldName = 'Lu_PosrkNm'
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
        FieldName = 'Lu_DeptNm'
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
        FieldName = 'IN_HOSPI_DT'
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
        FieldName = 'RET_DT'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_BnkNm_2'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'PY_BOOK_2'
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1006
    Height = 69
    Align = alTop
    BevelInner = bvSpace
    BevelOuter = bvNone
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object spbt_SaveFile: TSpeedButton
      Left = 773
      Top = 25
      Width = 23
      Height = 22
      Hint = #51312#54924#45236#50857#51012' PC'#47196' '#51200#51109#54633#45768#45796'.'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = spbt_SaveFileClick
    end
    object sbt_Search: TSpeedButton
      Left = 734
      Top = 25
      Width = 23
      Height = 22
      Hint = #44060#51064#48324' '#51312#54924#47484' '#49892#49884#54633#45768#45796'.'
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
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = sbt_SearchClick
    end
    object gbx_In_Dt: TGroupBox
      Left = 319
      Top = 11
      Width = 309
      Height = 43
      TabOrder = 5
      Visible = False
      object lb_In_Dt: TLabel
        Left = 9
        Top = 15
        Width = 68
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #51077#49324#51068#51088
        Color = 10485760
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_1: TLabel
        Left = 185
        Top = 17
        Width = 14
        Height = 13
        Caption = #8764
      end
      object dtp_In_Dt_f: TDateTimePicker
        Left = 82
        Top = 13
        Width = 98
        Height = 21
        Date = 2.617399305556319000
        Time = 2.617399305556319000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object dtp_In_Dt_t: TDateTimePicker
        Left = 202
        Top = 13
        Width = 98
        Height = 21
        Date = 366.617399305556300000
        Time = 366.617399305556300000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
    end
    object bbt_Query: TBitBtn
      Left = 638
      Top = 19
      Width = 82
      Height = 34
      Caption = #51312#54924'(&F)'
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
    object bbt_Save: TBitBtn
      Left = 812
      Top = 19
      Width = 82
      Height = 34
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 1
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
    object bbt_Exit: TBitBtn
      Left = 911
      Top = 19
      Width = 82
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 2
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
    object gbx_Id: TGroupBox
      Left = 319
      Top = 11
      Width = 135
      Height = 43
      TabOrder = 3
      Visible = False
      object lb_Id: TLabel
        Left = 7
        Top = 15
        Width = 68
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #44060#51064#48264#54840
        Color = 10485760
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object ed_Id: TEdit
        Left = 73
        Top = 14
        Width = 53
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 0
        OnChange = ed_IdChange
        OnKeyDown = ed_IdKeyDown
      end
    end
    object rg_Find_Condition: TRadioGroup
      Left = 19
      Top = 11
      Width = 290
      Height = 43
      Caption = #51312#54924#51312#44148' '#49440#53469
      Columns = 3
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #51204#52404#51312#54924
        #51077#49324#51068#51088
        #44060#51064#48264#54840)
      ParentFont = False
      TabOrder = 4
      OnClick = rg_Find_ConditionClick
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 522
    Width = 1006
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 197
    Top = 140
  end
  object Svdlg_File: TSaveDialog
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 720
    Top = 112
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet1BeforeInsert
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      'select * from GBSALBCT')
    Left = 160
    Top = 144
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
      OnChange = CDSet1IDChange
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
      ReadOnly = True
    end
    object CDSet1Lu_BnkNm_1: TStringField
      DisplayLabel = #51648#44553#51008#54665'1'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_BnkNm_1'
      LookupDataSet = GBDMS.CDSet_Bank1
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'PY_BNK_CD1'
      Lookup = True
    end
    object CDSet1PY_BOOK_1: TStringField
      DisplayLabel = #51648#44553#44228#51340'1'
      FieldName = 'PY_BOOK_1'
      Size = 18
    end
    object CDSet1Lu_BnkNm_2: TStringField
      DisplayLabel = #51648#44553#51008#54665'2'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_BnkNm_2'
      LookupDataSet = GBDMS.CDSet_Bank1
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'PY_BNK_CD2'
      Lookup = True
    end
    object CDSet1PY_BOOK_2: TStringField
      DisplayLabel = #51648#44553#44228#51340'2'
      FieldName = 'PY_BOOK_2'
      Size = 18
    end
    object CDSet1SSN: TStringField
      DisplayLabel = #51452#48124#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      ReadOnly = True
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      ReadOnly = True
      Visible = False
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      ReadOnly = True
      Visible = False
    end
    object CDSet1IN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068#51088
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      ReadOnly = True
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      ReadOnly = True
      Visible = False
    end
    object CDSet1PY_BNK_CD1: TStringField
      FieldName = 'PY_BNK_CD1'
      Visible = False
    end
    object CDSet1PY_BNK_CD2: TStringField
      FieldName = 'PY_BNK_CD2'
      Visible = False
    end
    object CDSet1RET_DT: TStringField
      DisplayLabel = #53748#51649#51068#51088
      DisplayWidth = 10
      FieldName = 'RET_DT'
      ReadOnly = True
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Visible = False
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Visible = False
    end
    object CDSet1Lu_Jobtype_Nm: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_Jobtype_Nm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1Lu_PosrkNm: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 6
      FieldKind = fkLookup
      FieldName = 'Lu_PosrkNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1Lu_DeptNm: TStringField
      DisplayLabel = #52293#51076#54924#44228#45800#50948
      FieldKind = fkLookup
      FieldName = 'Lu_DeptNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet1OLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
      Size = 2
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1PYSTEP_DT: TStringField
      FieldName = 'PYSTEP_DT'
      Size = 8
    end
    object CDSet1ENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
      Size = 2
    end
    object CDSet1OLD_ID: TStringField
      FieldName = 'OLD_ID'
      Size = 5
    end
    object CDSet1RINSU_CP: TStringField
      FieldName = 'RINSU_CP'
      Size = 2
    end
    object CDSet1RINSU_NO: TStringField
      FieldName = 'RINSU_NO'
      Size = 5
    end
    object CDSet1RET_PEN_CP: TStringField
      FieldName = 'RET_PEN_CP'
      Size = 2
    end
    object CDSet1RET_PEN_NO: TStringField
      FieldName = 'RET_PEN_NO'
      Size = 5
    end
    object CDSet1PYBON_CLS: TStringField
      FieldName = 'PYBON_CLS'
      Size = 1
    end
    object CDSet1OTH_CLS: TStringField
      FieldName = 'OTH_CLS'
      Size = 1
    end
    object CDSet1SPSE: TStringField
      FieldName = 'SPSE'
      Size = 3
    end
    object CDSet1DTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet1SPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet1ROLD_SPRT: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object CDSet1CRIPPLE: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object CDSet1F_HUSEH: TStringField
      FieldName = 'F_HUSEH'
      Size = 1
    end
    object CDSet1NO_HOUSE: TStringField
      FieldName = 'NO_HOUSE'
    end
    object CDSet1DINCME_D: TStringField
      FieldName = 'DINCME_D'
      Size = 1
    end
    object CDSet1SPARE_1: TBCDField
      FieldName = 'SPARE_1'
      Precision = 16
      Size = 2
    end
    object CDSet1SPARE_2: TBCDField
      FieldName = 'SPARE_2'
      Precision = 16
      Size = 2
    end
    object CDSet1DUTY_ALWCD: TStringField
      FieldName = 'DUTY_ALWCD'
      Size = 4
    end
    object CDSet1TECH_ALWCD: TStringField
      FieldName = 'TECH_ALWCD'
      Size = 4
    end
    object CDSet1MNTR_ALWCD: TStringField
      FieldName = 'MNTR_ALWCD'
      Size = 4
    end
    object CDSet1SPEC_ALWCD: TStringField
      FieldName = 'SPEC_ALWCD'
      Size = 4
    end
    object CDSet1SP_C_ALWCD: TStringField
      FieldName = 'SP_C_ALWCD'
      Size = 4
    end
    object CDSet1SP_P_ALWCD: TStringField
      FieldName = 'SP_P_ALWCD'
      Size = 4
    end
    object CDSet1SP_E_ALWCD: TStringField
      FieldName = 'SP_E_ALWCD'
      Size = 4
    end
    object CDSet1AUDT_ALWCD: TStringField
      FieldName = 'AUDT_ALWCD'
      Size = 4
    end
    object CDSet1SEC_ALWCD: TStringField
      FieldName = 'SEC_ALWCD'
      Size = 4
    end
    object CDSet1LDR_ALWCD: TStringField
      FieldName = 'LDR_ALWCD'
      Size = 4
    end
    object CDSet1FXMN_ALWCD: TStringField
      FieldName = 'FXMN_ALWCD'
      Size = 4
    end
    object CDSet1DNGR_ALWCD: TStringField
      FieldName = 'DNGR_ALWCD'
      Size = 4
    end
    object CDSet1DWOO_ALWCD: TStringField
      FieldName = 'DWOO_ALWCD'
      Size = 4
    end
    object CDSet1PRMT_ALWCD: TStringField
      FieldName = 'PRMT_ALWCD'
      Size = 4
    end
    object CDSet1OTH1_ALWCD: TStringField
      FieldName = 'OTH1_ALWCD'
      Size = 4
    end
    object CDSet1OTH2_ALWCD: TStringField
      FieldName = 'OTH2_ALWCD'
      Size = 4
    end
    object CDSet1OTH3_ALWCD: TStringField
      FieldName = 'OTH3_ALWCD'
      Size = 4
    end
    object CDSet1OTH4_ALWCD: TStringField
      FieldName = 'OTH4_ALWCD'
      Size = 4
    end
    object CDSet1OTH5_ALWCD: TStringField
      FieldName = 'OTH5_ALWCD'
      Size = 4
    end
    object CDSet1UNFEE_DEDCD: TStringField
      FieldName = 'UNFEE_DEDCD'
      Size = 4
    end
    object CDSet1DON_DEDCD: TStringField
      FieldName = 'DON_DEDCD'
      Size = 4
    end
    object CDSet1LFUND_DEDCD: TStringField
      FieldName = 'LFUND_DEDCD'
      Size = 4
    end
    object CDSet1ASCN_DEDCD: TStringField
      FieldName = 'ASCN_DEDCD'
      Size = 4
    end
    object CDSet1HAMSU_DEDCD: TStringField
      FieldName = 'HAMSU_DEDCD'
      Size = 4
    end
    object CDSet1PARKI_DEDCD: TStringField
      FieldName = 'PARKI_DEDCD'
      Size = 4
    end
    object CDSet1BNKLN_DEDCD: TStringField
      FieldName = 'BNKLN_DEDCD'
      Size = 4
    end
    object CDSet1TENI_DEDCD: TStringField
      FieldName = 'TENI_DEDCD'
      Size = 4
    end
    object CDSet1DOCT_DEDCD: TStringField
      FieldName = 'DOCT_DEDCD'
      Size = 4
    end
    object CDSet1IMMI_DEDCD: TStringField
      FieldName = 'IMMI_DEDCD'
      Size = 4
    end
    object CDSet1OTH1_DEDCD: TStringField
      FieldName = 'OTH1_DEDCD'
      Size = 4
    end
    object CDSet1OTH2_DEDCD: TStringField
      FieldName = 'OTH2_DEDCD'
      Size = 4
    end
    object CDSet1OTH3_DEDCD: TStringField
      FieldName = 'OTH3_DEDCD'
      Size = 4
    end
    object CDSet1OTH4_DEDCD: TStringField
      FieldName = 'OTH4_DEDCD'
      Size = 4
    end
    object CDSet1OTH5_DEDCD: TStringField
      FieldName = 'OTH5_DEDCD'
      Size = 4
    end
    object CDSet1MIDDLE_CLS: TStringField
      FieldName = 'MIDDLE_CLS'
      Size = 4
    end
    object CDSet1HIGH_CLS: TStringField
      FieldName = 'HIGH_CLS'
      Size = 4
    end
    object CDSet1UNIV_FEE: TBCDField
      FieldName = 'UNIV_FEE'
      Precision = 16
      Size = 2
    end
    object CDSet1WK_ABS_CLS: TStringField
      FieldName = 'WK_ABS_CLS'
      Size = 4
    end
    object CDSet1WK_CUT_CLS: TStringField
      FieldName = 'WK_CUT_CLS'
      Size = 2
    end
    object CDSet1WK_CUT_FDT: TStringField
      FieldName = 'WK_CUT_FDT'
      Size = 8
    end
    object CDSet1WK_CUT_TDT: TStringField
      FieldName = 'WK_CUT_TDT'
      Size = 8
    end
    object CDSet1WK_SIC_CLS: TStringField
      FieldName = 'WK_SIC_CLS'
      Size = 2
    end
    object CDSet1WK_SIC_FDT: TStringField
      FieldName = 'WK_SIC_FDT'
      Size = 8
    end
    object CDSet1WK_SIC_TDT: TStringField
      FieldName = 'WK_SIC_TDT'
      Size = 8
    end
    object CDSet1WK_SUS_CLS: TStringField
      FieldName = 'WK_SUS_CLS'
      Size = 2
    end
    object CDSet1WK_SUS_FDT: TStringField
      FieldName = 'WK_SUS_FDT'
      Size = 10
    end
    object CDSet1WK_SUS_TDT: TStringField
      FieldName = 'WK_SUS_TDT'
      Size = 10
    end
    object CDSet1WK_EDU_CLS: TStringField
      FieldName = 'WK_EDU_CLS'
      Size = 2
    end
    object CDSet1WK_EDU_FDT: TStringField
      FieldName = 'WK_EDU_FDT'
      Size = 10
    end
    object CDSet1WK_EDU_TDT: TStringField
      FieldName = 'WK_EDU_TDT'
      Size = 10
    end
    object CDSet1WK_PA_CLS: TStringField
      FieldName = 'WK_PA_CLS'
      Size = 2
    end
    object CDSet1WK_PA_FDT: TStringField
      FieldName = 'WK_PA_FDT'
      Size = 10
    end
    object CDSet1WK_PA_TDT: TStringField
      FieldName = 'WK_PA_TDT'
      Size = 10
    end
    object CDSet1PA_PL_CLS: TStringField
      FieldName = 'PA_PL_CLS'
      Size = 4
    end
    object CDSet1WK_SSP_CLS: TStringField
      FieldName = 'WK_SSP_CLS'
      Size = 2
    end
    object CDSet1WK_SSP_FDT: TStringField
      FieldName = 'WK_SSP_FDT'
      Size = 10
    end
    object CDSet1WK_SSP_TDT: TStringField
      FieldName = 'WK_SSP_TDT'
      Size = 10
    end
    object CDSet1WK_OTH1: TStringField
      FieldName = 'WK_OTH1'
      Size = 4
    end
    object CDSet1WK_OTH1_FDT: TStringField
      FieldName = 'WK_OTH1_FDT'
      Size = 8
    end
    object CDSet1WK_OTH1_TDT: TStringField
      FieldName = 'WK_OTH1_TDT'
      Size = 8
    end
    object CDSet1WK_OTH2: TStringField
      FieldName = 'WK_OTH2'
      Size = 4
    end
    object CDSet1WK_OTH3: TStringField
      FieldName = 'WK_OTH3'
      Size = 4
    end
    object CDSet1OT_HOL_WK: TIntegerField
      FieldName = 'OT_HOL_WK'
    end
    object CDSet1OT_OVR_TM: TIntegerField
      FieldName = 'OT_OVR_TM'
    end
    object CDSet1OT_NGT_TM: TIntegerField
      FieldName = 'OT_NGT_TM'
    end
    object CDSet1OT_NORMAL: TIntegerField
      FieldName = 'OT_NORMAL'
    end
    object CDSet1OT_PTM_WTM: TIntegerField
      FieldName = 'OT_PTM_WTM'
    end
    object CDSet1OT_PTM_OTM: TIntegerField
      FieldName = 'OT_PTM_OTM'
    end
    object CDSet1OT_TM1: TIntegerField
      FieldName = 'OT_TM1'
    end
    object CDSet1OT_TM2: TIntegerField
      FieldName = 'OT_TM2'
    end
    object CDSet1OT_TM3: TIntegerField
      FieldName = 'OT_TM3'
    end
    object CDSet1OT_TM4: TIntegerField
      FieldName = 'OT_TM4'
    end
    object CDSet1ABS_DAYS: TIntegerField
      FieldName = 'ABS_DAYS'
    end
    object CDSet1OTH_PY1: TBCDField
      FieldName = 'OTH_PY1'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_PY2: TBCDField
      FieldName = 'OTH_PY2'
      Precision = 16
      Size = 2
    end
    object CDSet1TEEN_FEE: TBCDField
      FieldName = 'TEEN_FEE'
      Precision = 16
      Size = 2
    end
    object CDSet1TEACH_NO: TStringField
      FieldName = 'TEACH_NO'
      Size = 10
    end
    object CDSet1TEACH_NUM: TIntegerField
      FieldName = 'TEACH_NUM'
    end
    object CDSet1TEACH_MN: TBCDField
      FieldName = 'TEACH_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1TEACH_LND: TBCDField
      FieldName = 'TEACH_LND'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_MONY: TBCDField
      FieldName = 'NPEN_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_GRCD: TStringField
      FieldName = 'NPEN_GRCD'
      Size = 4
    end
    object CDSet1NPEN_DCSN: TBCDField
      FieldName = 'NPEN_DCSN'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_D_MN1: TBCDField
      FieldName = 'OTH_D_MN1'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_D_MN2: TBCDField
      FieldName = 'OTH_D_MN2'
      Precision = 16
      Size = 2
    end
    object CDSet1DEPOSIT: TBCDField
      FieldName = 'DEPOSIT'
      Precision = 16
      Size = 2
    end
    object CDSet1CAREINS_NO: TStringField
      FieldName = 'CAREINS_NO'
      Size = 15
    end
    object CDSet1B_RATE: TBCDField
      FieldName = 'B_RATE'
      Precision = 5
      Size = 2
    end
    object CDSet1RET_M_NY: TStringField
      FieldName = 'RET_M_NY'
      Size = 8
    end
    object CDSet1POWER_CLS: TStringField
      FieldName = 'POWER_CLS'
    end
    object CDSet1PWD: TStringField
      FieldName = 'PWD'
    end
    object CDSet1JOB_CD: TStringField
      FieldName = 'JOB_CD'
      Size = 2
    end
    object CDSet1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet1GO_GAIN_DT: TStringField
      FieldName = 'GO_GAIN_DT'
      Size = 10
    end
    object CDSet1GO_LOSE_DT: TStringField
      FieldName = 'GO_LOSE_DT'
      Size = 10
    end
    object CDSet1DLV_DTE: TStringField
      FieldName = 'DLV_DTE'
    end
    object CDSet1YRPAY_YN: TStringField
      FieldName = 'YRPAY_YN'
      Size = 1
    end
    object CDSet1MAIL_YN: TStringField
      FieldName = 'MAIL_YN'
      Size = 1
    end
    object CDSet1HAMCHUN_MN: TBCDField
      FieldName = 'HAMCHUN_MN'
      Precision = 12
      Size = 0
    end
  end
end
