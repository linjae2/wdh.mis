object GE6103S0: TGE6103S0
  Left = 253
  Top = 213
  BorderStyle = bsSingle
  Caption = 'GE6103S0  '#49373#49328#54408#51656#44288#47532
  ClientHeight = 523
  ClientWidth = 871
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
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
  object Splitter1: TSplitter
    Left = 265
    Top = 37
    Height = 426
    Beveled = True
    Color = clBlue
    ParentColor = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 463
    Width = 871
    Height = 60
    Align = alBottom
    TabOrder = 2
    object bbtClose: TBitBtn
      Left = 759
      Top = 9
      Width = 81
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbtCloseClick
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
    object bbtSave: TBitBtn
      Left = 637
      Top = 9
      Width = 87
      Height = 41
      Caption = #51200#51109
      Enabled = False
      TabOrder = 1
      OnClick = bbtSaveClick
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
    object bbtDelete: TBitBtn
      Left = 550
      Top = 9
      Width = 87
      Height = 41
      Caption = #49325#51228
      Enabled = False
      TabOrder = 0
      Visible = False
      OnClick = bbtSaveClick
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
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 37
    Width = 265
    Height = 426
    Align = alLeft
    DataSource = ds2
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnKeyDown = dbgdDataKeyDown
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_PROD_CD'
        Title.Alignment = taCenter
        Title.Caption = #51228#51228#53076#46300
        Width = 60
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_PROD_MTR_SUBCD'
        Title.Caption = 'SUB'
        Width = 17
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_MTR_NM_KOR'
        Title.Alignment = taCenter
        Title.Caption = #51228#51228#47749
        Width = 153
        Visible = True
      end>
  end
  object Panel3: TPanel
    Left = 268
    Top = 37
    Width = 603
    Height = 426
    Align = alClient
    TabOrder = 1
    object DBNavigator1: TDBNavigator
      Left = 1
      Top = 400
      Width = 601
      Height = 25
      DataSource = dsr1
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
      Align = alBottom
      Flat = True
      Hints.Strings = (
        #47592#50526
        #50526#51004#47196
        #46244#47196
        #47592#46244
        #52628#44032
        #49325#51228
        #49688#51221
        #51200#51109
        #52712#49548
        #49325#51228#52572#49548)
      ParentShowHint = False
      ConfirmDelete = False
      ShowHint = True
      TabOrder = 1
      BeforeAction = DBNavigator1BeforeAction
    end
    object dbgdData: TDBGrid
      Left = 1
      Top = 1
      Width = 601
      Height = 399
      Align = alClient
      DataSource = dsr1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      PopupMenu = PopupMenu1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnKeyDown = dbgdDataKeyDown
      Columns = <
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'QUAL_CHEC_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49692#48264
          Width = 29
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHK_CTNT'
          Title.Alignment = taCenter
          Title.Caption = #51216#44160#45236#50857
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 500
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'stateFlag'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49345#53468
          Width = 37
          Visible = True
        end>
    end
    object ListBox1: TListBox
      Left = 224
      Top = 132
      Width = 117
      Height = 161
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 2
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 871
    Height = 37
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 40
      Top = 10
      Width = 68
      Height = 16
      Caption = #51228#54805#44396#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cboFrm: TComboBox
      Left = 116
      Top = 8
      Width = 225
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 0
      OnChange = cboFrmChange
    end
    object lstFrm: TListBox
      Left = 364
      Top = 8
      Width = 121
      Height = 25
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 1
      Visible = False
    end
  end
  object dsr1: TDataSource
    DataSet = CDSet1
    OnStateChange = dsr1StateChange
    OnDataChange = dsr1DataChange
    Left = 520
    Top = 92
  end
  object ds2: TDataSource
    DataSet = CDSet2
    OnDataChange = ds2DataChange
    Left = 120
    Top = 124
  end
  object PopupMenu1: TPopupMenu
    Left = 360
    Top = 181
    object N1: TMenuItem
      Action = EditCopy1
    end
    object Paste1: TMenuItem
      Action = EditPaste1
    end
  end
  object ActionList1: TActionList
    Left = 428
    Top = 181
    object EditCopy1: TEditCopy
      Category = 'Edit'
      Caption = #48373#49324
      Hint = 'Copy'
      ImageIndex = 1
      ShortCut = 16451
      OnExecute = EditCopy1Execute
    end
    object EditPaste1: TEditPaste
      Category = 'Edit'
      Caption = #48537#51060#44592
      Enabled = False
      Hint = 'Paste'
      ImageIndex = 2
      ShortCut = 16470
      OnExecute = EditPaste1Execute
    end
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select'
      #9'  A.ASSET_CLS         A_ASSET_CLS,     '
      #9'  A.PROD_CD'#9'       A_PROD_CD,       '
      #9'  A.PROD_MTR_SUBCD    A_PROD_MTR_SUBCD,'
      #9'  B.MTR_NM_KOR'#9'       B_MTR_NM_KOR,    '
      #9'  B.FRM_CLS'#9'       B_FRM_CLS        '
      'from'
      #9'GEMTCDIT B, GEPDTBMT A'
      'where'
      #9'B.ASSET_CLS = A.ASSET_CLS'
      '  and'#9'B.MTR_CD    = A.PROD_CD'
      '  and'#9'B.MTR_SUBCD = A.PROD_MTR_SUBCD')
    Left = 88
    Top = 216
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet11AfterOpen
    AfterInsert = CDSet11AfterEdit
    AfterEdit = CDSet11AfterEdit
    AfterCancel = CDSet11AfterCancel
    AfterDelete = CDSet11AfterDelete
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    Left = 604
    Top = 101
  end
end
