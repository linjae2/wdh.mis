object GC5350S: TGC5350S
  Left = 43
  Top = 80
  BorderStyle = bsSingle
  Caption = 'GC5350S '#51032#47308#44592#44592' '#50696#49328#54633#51032
  ClientHeight = 593
  ClientWidth = 919
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnMouseWheelDown = FormMouseWheelDown
  OnMouseWheelUp = FormMouseWheelUp
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object dbctrl_Data1: TDBCtrlGrid
    Left = 0
    Top = 81
    Width = 919
    Height = 287
    Align = alClient
    AllowDelete = False
    AllowInsert = False
    DataSource = DS1
    PanelHeight = 41
    PanelWidth = 903
    TabOrder = 4
    RowCount = 7
    SelectedColor = 15525853
    OnKeyDown = dbctrl_Data1KeyDown
    object DBEdit4: TDBEdit
      Left = 361
      Top = 19
      Width = 229
      Height = 19
      TabStop = False
      AutoSize = False
      DataField = 'LuREQ_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 6
    end
    object DBEdit7: TDBEdit
      Left = 2
      Top = 1
      Width = 111
      Height = 18
      TabStop = False
      AutoSize = False
      DataField = 'COST_UNT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit8: TDBEdit
      Left = 2
      Top = 19
      Width = 111
      Height = 19
      TabStop = False
      AutoSize = False
      DataField = 'LuCOST_UNT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 1
    end
    object DBMemo1: TDBMemo
      Left = 113
      Top = 1
      Width = 248
      Height = 37
      TabStop = False
      DataField = 'MED_EQUIP_NM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 2
    end
    object DBEdit1: TDBEdit
      Left = 361
      Top = 1
      Width = 40
      Height = 18
      TabStop = False
      AutoSize = False
      DataField = 'QTY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 3
    end
    object DBEdit3: TDBEdit
      Left = 401
      Top = 1
      Width = 34
      Height = 18
      TabStop = False
      AutoSize = False
      DataField = 'LuCUR_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 4
    end
    object DBEdit2: TDBEdit
      Left = 435
      Top = 1
      Width = 155
      Height = 18
      TabStop = False
      AutoSize = False
      DataField = 'REQ_MONY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 5
    end
    object DBEdit5: TDBEdit
      Left = 442
      Top = 28
      Width = 27
      Height = 19
      TabStop = False
      AutoSize = False
      DataField = 'RPLC_FXASSET_NO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 7
      Visible = False
    end
    object DBEdit13: TDBEdit
      Left = 590
      Top = 1
      Width = 31
      Height = 37
      TabStop = False
      AutoSize = False
      DataField = 'SINGLE_YN'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 8
    end
    object DBEdit6: TDBEdit
      Left = 767
      Top = 19
      Width = 134
      Height = 19
      TabStop = False
      AutoSize = False
      DataField = 'ACPTNO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 9
    end
    object dbed_BudDte: TDBEdit
      Left = 621
      Top = 1
      Width = 85
      Height = 18
      AutoSize = False
      DataField = 'BUD_DTE'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      PopupMenu = PopupMenu1
      TabOrder = 10
      OnEnter = dbed_BudDteEnter
    end
    object dbed_AgreQty: TDBEdit
      Left = 706
      Top = 1
      Width = 37
      Height = 18
      AutoSize = False
      DataField = 'AGRE_QTY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 11
      OnEnter = dbed_BudDteEnter
    end
    object dbed_AgreMony: TDBEdit
      Left = 744
      Top = 1
      Width = 158
      Height = 18
      AutoSize = False
      DataField = 'AGRE_MONY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ReadOnly = True
      TabOrder = 12
      OnEnter = dbed_BudDteEnter
    end
    object dbed_BuyCls: TDBEdit
      Left = 621
      Top = 19
      Width = 17
      Height = 19
      AutoSize = False
      CharCase = ecUpperCase
      DataField = 'BUY_CLS'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 13
      OnEnter = dbed_BudDteEnter
    end
    object dbed_DeptCd: TDBEdit
      Left = 638
      Top = 19
      Width = 41
      Height = 19
      AutoSize = False
      CharCase = ecUpperCase
      DataField = 'DEPT_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 14
      OnEnter = dbed_BudDteEnter
    end
    object dbed_YR: TDBEdit
      Left = 679
      Top = 19
      Width = 37
      Height = 19
      AutoSize = False
      DataField = 'YR'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 15
      OnEnter = dbed_BudDteEnter
    end
    object dbed_Seq: TDBEdit
      Left = 716
      Top = 19
      Width = 51
      Height = 19
      AutoSize = False
      DataField = 'SEQ'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 16
      OnEnter = dbed_BudDteEnter
    end
  end
  object pn_cond: TPanel
    Left = 0
    Top = 0
    Width = 919
    Height = 45
    Align = alTop
    Caption = '  '
    TabOrder = 0
    object Label2: TLabel
      Left = 52
      Top = 12
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label3: TLabel
      Left = 278
      Top = 12
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label4: TLabel
      Left = 559
      Top = 12
      Width = 24
      Height = 12
      Caption = #45824#49345
    end
    object UpDown1: TUpDown
      Left = 151
      Top = 8
      Width = 15
      Height = 20
      Associate = ed_YR
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 0
      Thousands = False
    end
    object ed_YR: TEdit
      Left = 113
      Top = 8
      Width = 38
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 1
      Text = '1999'
      OnKeyDown = ed_YRKeyDown
    end
    object ed_Dept: TEdit
      Left = 310
      Top = 8
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
      OnKeyDown = ed_YRKeyDown
    end
    object dblcombx_dept: TDBLookupComboBox
      Left = 360
      Top = 8
      Width = 149
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      ParentFont = False
      TabOrder = 3
      OnClick = dblcombx_deptClick
      OnKeyDown = ed_YRKeyDown
    end
    object combx_kbn: TComboBox
      Left = 590
      Top = 8
      Width = 145
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 4
      OnKeyDown = ed_YRKeyDown
      Items.Strings = (
        #51204#52404
        #54801#51032#45236#50669
        #48120#54801#51032#45236#50669)
    end
    object bbt_select: TBitBtn
      Left = 814
      Top = 5
      Width = 100
      Height = 35
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbt_selectClick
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
    object BitBtn4: TBitBtn
      Left = 511
      Top = 8
      Width = 24
      Height = 21
      TabOrder = 6
      OnClick = BitBtn4Click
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
    end
  end
  object pn_job: TPanel
    Left = 0
    Top = 511
    Width = 919
    Height = 82
    Align = alBottom
    Caption = ' '
    TabOrder = 1
    object bbt_Exit: TBitBtn
      Left = 815
      Top = 23
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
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
    object bbt_save: TBitBtn
      Left = 713
      Top = 23
      Width = 100
      Height = 35
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_saveClick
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
    end
    object GroupBox1: TGroupBox
      Left = 11
      Top = 7
      Width = 698
      Height = 66
      Caption = ' '#54801#51032#54788#54889' '
      TabOrder = 2
      object Label27: TLabel
        Left = 91
        Top = 30
        Width = 56
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #51312#54924#48512#49436
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label29: TLabel
        Left = 91
        Top = 45
        Width = 56
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #51204#52404#48512#49436
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label35: TLabel
        Left = 91
        Top = 13
        Width = 56
        Height = 15
        Alignment = taCenter
        AutoSize = False
        Caption = #44396'    '#48516
        Color = 13755644
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label28: TLabel
        Left = 15
        Top = 28
        Width = 66
        Height = 12
        Caption = '('#45800#50948':'#52380#50896')'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object sttxt_CondRslt: TStaticText
        Left = 511
        Top = 30
        Width = 180
        Height = 14
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clTeal
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 0
      end
      object sttxt_totCondReq: TStaticText
        Left = 149
        Top = 30
        Width = 180
        Height = 14
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 1
      end
      object sttxt_totCondEsti: TStaticText
        Left = 330
        Top = 30
        Width = 180
        Height = 14
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 2
      end
      object StaticText6: TStaticText
        Left = 149
        Top = 12
        Width = 180
        Height = 17
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #49888#52397#50529
        Color = 13755644
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 3
      end
      object StaticText7: TStaticText
        Left = 330
        Top = 12
        Width = 180
        Height = 17
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #54801#51032#50529
        Color = 13755644
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 4
      end
      object StaticText8: TStaticText
        Left = 511
        Top = 12
        Width = 180
        Height = 17
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = #51092#50529
        Color = 13755644
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clTeal
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 5
      end
      object sttxt_TotReq: TStaticText
        Left = 149
        Top = 45
        Width = 180
        Height = 14
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 6
      end
      object sttxt_totEsti: TStaticText
        Left = 330
        Top = 45
        Width = 180
        Height = 14
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 7
      end
      object sttxt_Rslt: TStaticText
        Left = 511
        Top = 45
        Width = 180
        Height = 14
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clTeal
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 8
      end
    end
  end
  object pn_Data2: TPanel
    Left = 0
    Top = 368
    Width = 919
    Height = 143
    Align = alBottom
    Caption = 'pn_Data2'
    TabOrder = 2
    object Label16: TLabel
      Left = 23
      Top = 6
      Width = 48
      Height = 12
      Caption = #49888#52397#49324#50976
      WordWrap = True
    end
    object Label14: TLabel
      Left = 51
      Top = 70
      Width = 24
      Height = 12
      Caption = #50857#46020
    end
    object Label15: TLabel
      Left = 51
      Top = 120
      Width = 24
      Height = 12
      Caption = #48708#44256
    end
    object dbme_Reason: TDBMemo
      Left = 84
      Top = 2
      Width = 832
      Height = 66
      Color = 14342874
      DataField = 'REASON'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 800
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object dbme_Purpose: TDBMemo
      Left = 84
      Top = 68
      Width = 832
      Height = 51
      Color = 14342874
      DataField = 'PURPOSE'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 600
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 1
    end
    object dbed_Comments: TDBEdit
      Left = 84
      Top = 119
      Width = 832
      Height = 20
      Color = 14342874
      DataField = 'COMMENTS'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 100
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
  end
  object pn_caption: TPanel
    Left = 0
    Top = 45
    Width = 919
    Height = 36
    Align = alTop
    Caption = ' '
    TabOrder = 3
    object Panel9: TPanel
      Left = 621
      Top = 19
      Width = 146
      Height = 17
      Alignment = taRightJustify
      BevelOuter = bvSpace
      Color = 14342874
      Ctl3D = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 7
      object Label19: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label20: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sp_search: TSpeedButton
        Left = 0
        Top = 0
        Width = 146
        Height = 17
        Cursor = crHandPoint
        Caption = #44396#47588#50836#44396#48264#54840'('#44288#47532')'
        Flat = True
        Glyph.Data = {
          36050000424D3605000000000000360400002800000010000000100000000100
          0800000000000001000000000000000000000001000000010000000000000101
          0100020202000303030004040400050505000606060007070700080808000909
          09000A0A0A000B0B0B000C0C0C000D0D0D000E0E0E000F0F0F00101010001111
          1100121212001313130014141400151515001616160017171700181818001919
          19001A1A1A001B1B1B001C1C1C001D1D1D001E1E1E001F1F1F00202020002121
          2100222222002323230024242400252525002626260027272700282828002929
          29002A2A2A002B2B2B002C2C2C002D2D2D002E2E2E002F2F2F00303030003131
          3100323232003333330034343400353535003636360037373700383838003939
          39003A3A3A003B3B3B003C3C3C003D3D3D003E3E3E003F3F3F00404040004141
          4100424242004343430044444400454545004646460047474700484848004949
          49004A4A4A004B4B4B004C4C4C004D4D4D004E4E4E004F4F4F00505050004D51
          55004B5259004A545C004A555F004A5662004B5865004A586600495867004958
          6800485869004858690048596A0048596A0047596C00455A6F00475A6D00495A
          6B004A5B6C004B5C6C004C5D6D004E5E6E00515F6F0053616F00576370005B66
          71005E67700061687000656A6F00696C6E006E6E6E006F6F6F00707070007471
          7000777271007B7371007E74720083757200887571008D75700091746F009474
          6E0096746D0099736C009A736C009B736C009C726C009D736C009F746C009F74
          6C00A0756D00A1756D00A2776E00A3786F00A47A7100A67C7200A67D7200A87E
          7300AA807400AB807600AD817600AF827700B0827700B2837800B2847800B284
          7800B4867900B5887A00B58A7A00B68D7B00B78E7B00B9907B00BB917A00BE92
          7800C1927600C4937400C9947200D0987000D59C7000DBA17100DFA57200E3A8
          7200E6AC7400E7AE7700E8B07800E7B17A00E7B27B00E6B37D00E6B47E00E7B6
          8100E6B98600E5BC8A00E6BF8D00E6C19000E8C39200EAC59200ECC89300F0CB
          9300F2CE9500F4D09500F5D19600F5D29900F4D49B00F4D69F00F4D9A300F5DB
          A600F4DDA800F6E1AF00F6E5B700F8EDC300FAF4CB00FCF8D000FDFBD400FEFC
          DD00FEFDDF00FCFCE000F9FBDE00F5F9DF00F1F6E000EBF1E000E7EEE000E7EC
          E000E7E9E200E9E6E400ECE2E700EFDCE800F3C1EC00F894F100FE60F600FE2F
          FB00FE0CFE00FE01FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
          FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
          FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
          FE00FE00FE00FE00FE00F508FE00E912FE00DC1DFD00CE28FC00B938FB00A747
          FA009554F8008560F600776BF4006677F3005A80F3005187F200498CF2004490
          EF003E91EE003692EF003191F1002E90F0002A8DEE002C8FEF00DF558BDFDFDF
          DFDFDFDFDFDFDFDFDFDFF7FE5F8FDFDFDFDFDFDFDFDFDFDFDFDFFCFBFE5F8FDF
          DFDFDFDFDFDFDFDFDFDFDFFBFBFE5F8FDFDFDFDFDFDFDFDFDFDFDFDFFBFBFE5F
          87DFDFDFDFDFDFDFDFDFDFDFDFFBFCFE52DF7E93938ADFDFDFDFDFDFDFDFFBCE
          928ABBC1C1BFAB80DFDFDFDFDFDFDFDF98BBC0C0C0C2C2CA7BDFDFDFDFDFDFDF
          91B4BEC0C1C2C2C297DFDFDFDFDFDF91B5A4BDC0C1C2C2C2BC87DFDFDFDFDF94
          B59FB5C0C0C1C1C0BD89DFDFDFDFDF8AB9A4A6B9C0C0C0C0AF83DFDFDFDFDFDF
          ABC1B8A6B1BBBDBF85DFDFDFDFDFDFDF80CAC2B1A4B1B99A84DFDFDFDFDFDFDF
          DF7B98B8B7AD8484DFDFDFDFDFDFDFDFDFDFDF898A85DFDFDFDF}
        OnClick = sp_searchClick
      end
    end
    object Panel3: TPanel
      Left = 705
      Top = 1
      Width = 40
      Height = 18
      BevelOuter = bvSpace
      Caption = #49688#47049
      Color = 14342874
      TabOrder = 3
      object Label6: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel4: TPanel
      Left = 113
      Top = 2
      Width = 248
      Height = 34
      BevelOuter = bvSpace
      Caption = #51032#47308#51109#48708' '#54408#47749
      Color = 14342874
      TabOrder = 0
    end
    object Panel11: TPanel
      Left = 361
      Top = 1
      Width = 41
      Height = 18
      BevelOuter = bvSpace
      Caption = #49688#47049
      Color = 14342874
      TabOrder = 1
      object Label1: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel12: TPanel
      Left = 402
      Top = 1
      Width = 189
      Height = 18
      BevelOuter = bvSpace
      Caption = #49888#52397#44552#50529
      Color = 14342874
      TabOrder = 2
      object Label17: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel5: TPanel
      Left = 745
      Top = 1
      Width = 158
      Height = 18
      BevelOuter = bvSpace
      Caption = #54801#51032#44552#50529
      Color = 14342874
      TabOrder = 4
      object Label8: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label9: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel6: TPanel
      Left = 361
      Top = 19
      Width = 230
      Height = 17
      BevelOuter = bvSpace
      Caption = #46020#51077#44396#48516
      Color = 14342874
      TabOrder = 5
      object Label10: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel8: TPanel
      Left = 621
      Top = 1
      Width = 84
      Height = 18
      BevelOuter = bvSpace
      Caption = #54801#51032#51068#51088
      Color = 14342874
      TabOrder = 6
      object Label12: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel7: TPanel
      Left = 591
      Top = 1
      Width = 30
      Height = 35
      BevelOuter = bvSpace
      Caption = ' '
      Color = 14342874
      TabOrder = 8
      object Label22: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label23: TLabel
        Left = 3
        Top = 0
        Width = 24
        Height = 34
        AutoSize = False
        Caption = #45800#49688' '#51648#51221' '#50668#48512
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
    end
    object Panel1: TPanel
      Left = 767
      Top = 19
      Width = 136
      Height = 17
      BevelOuter = bvSpace
      Caption = #44396#47588#51217#49688#48264#54840
      Color = 14342874
      Ctl3D = True
      ParentCtl3D = False
      TabOrder = 9
      object Label25: TLabel
        Left = 28
        Top = 23
        Width = 39
        Height = 12
        Caption = #52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label26: TLabel
        Left = 172
        Top = 24
        Width = 39
        Height = 12
        Caption = #51665#54665#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel2: TPanel
      Left = 2
      Top = 2
      Width = 111
      Height = 34
      BevelOuter = bvSpace
      Caption = #49888#52397#48512#49436
      Color = 14342874
      TabOrder = 10
    end
  end
  object pn_Gebrdeot: TPanel
    Left = 67
    Top = 101
    Width = 797
    Height = 359
    BevelInner = bvLowered
    BorderWidth = 8
    Caption = ' '
    Color = 16312022
    DragKind = dkDock
    DragMode = dmAutomatic
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    Visible = False
    object Splitter1: TSplitter
      Left = 10
      Top = 249
      Width = 777
      Height = 8
      Cursor = crVSplit
      Align = alBottom
      Beveled = True
    end
    object DBGridEH1: TDBGridEH
      Left = 10
      Top = 55
      Width = 777
      Height = 194
      Hint = #50696#49328#54633#51032#46108' '#44163#51008' '#49888#44508#46321#47197#54624' '#49688' '#50630#49845#45768#45796'.'
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGridEH1DblClick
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
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Caption = #44396#47588#50836#44396#51068#51088
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 91
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'BUD_REQ_NO'
          Title.Alignment = taCenter
          Title.Caption = #44396#47588#50836#44396#48264#54840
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
          FieldName = 'ACCT_NM'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#44284#47785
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
          FieldName = 'TOT_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52509#44552#50529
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
          FieldName = 'BUY_REQ_RSN'
          Title.Alignment = taCenter
          Title.Caption = #44396#47588#49324#50976
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 230
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'BUD_AGRE_NO'
          Title.Alignment = taCenter
          Title.Caption = #50696#49328#54633#51032#48264#54840
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 112
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object DBGrid1: TDBGrid
      Left = 10
      Top = 257
      Width = 777
      Height = 92
      Align = alBottom
      BorderStyle = bsNone
      Color = 14342874
      DataSource = DS3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'CaRecNo'
          Title.Alignment = taCenter
          Width = 29
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Width = 58
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_NM_KOR'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 74
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'UNT'
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REQ_QTY'
          Title.Alignment = taCenter
          Title.Caption = #49688#47049
          Width = 37
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MAYB_PRC'
          Title.Alignment = taCenter
          Title.Caption = #52628#51221#45800#44032
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 104
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CMT'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 120
          Visible = True
        end>
    end
    object Panel10: TPanel
      Left = 10
      Top = 10
      Width = 777
      Height = 45
      Align = alTop
      Alignment = taLeftJustify
      BorderWidth = 8
      Caption = #44288#47532#48512#49436' '#44396#47588#50836#44396#49436#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object sp_copy: TSpeedButton
        Left = 570
        Top = 4
        Width = 100
        Height = 35
        Caption = 'Copy'
        Flat = True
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
        Margin = 2
        NumGlyphs = 2
        Visible = False
        OnClick = sp_copyClick
      end
      object sp_cancel: TSpeedButton
        Left = 672
        Top = 4
        Width = 100
        Height = 35
        Caption = 'Cancel'
        Flat = True
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
          03333377777777777F333301BBBBBBBB033333773F3333337F3333011BBBBBBB
          0333337F73F333337F33330111BBBBBB0333337F373F33337F333301110BBBBB
          0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
          0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
          0333337F337F33337F333301110BBBBB0333337F337FF3337F33330111B0BBBB
          0333337F337733337F333301110BBBBB0333337F337F33337F333301110BBBBB
          0333337F3F7F33337F333301E10BBBBB0333337F7F7F33337F333301EE0BBBBB
          0333337F777FFFFF7F3333000000000003333377777777777333}
        Margin = 2
        NumGlyphs = 2
        OnClick = sp_cancelClick
      end
      object sbtn_filter: TSpeedButton
        Left = 468
        Top = 4
        Width = 100
        Height = 35
        Caption = #51312#54924
        Flat = True
        OnClick = sbtn_filterClick
      end
      object Label21: TLabel
        Left = 282
        Top = 16
        Width = 52
        Height = 12
        Caption = #44396#47588#48264#54840
      end
      object rg_FilterKind: TRadioGroup
        Left = 108
        Top = 17
        Width = 163
        Height = 36
        Columns = 2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 1
        Items.Strings = (
          #44592#44592#47749
          #44396#47588#48264#54840)
        ParentFont = False
        TabOrder = 1
        Visible = False
        OnClick = rg_FilterKindClick
      end
      object ed_keyword: TEdit
        Left = 339
        Top = 12
        Width = 121
        Height = 20
        CharCase = ecUpperCase
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ParentFont = False
        TabOrder = 0
        OnKeyDown = ed_keywordKeyDown
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 18
    Top = 174
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 520
    Top = 221
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 656
    Top = 192
  end
  object ActionList1: TActionList
    Left = 876
    Top = 120
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterCancel = CDSet1AfterCancel
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT A.COST_UNT                   COST_UNT,'
      '        A.SEQNO                      SEQNO   ,'
      '        CONVERT(VARCHAR(10), A.PRIOR_SEQ) PRIOR_SEQ,'
      '        A.MED_EQUIP_NM               MED_EQUIP_NM,'
      '        ISNULL(A.QTY ,0)             QTY ,'
      '        A.CUR_CD                     CUR_CD,'
      '        ISNULL(A.REQ_MONY,0)         REQ_MONY,'
      '        ISNULL(A.ALLO_MONY,0)        ALLO_MONY,'
      '        A.REQ_CD                     REQ_CD  ,'
      '        A.RPLC_FXASSET_NO            RPLC_FXASSET_NO,'
      
        '        CASE A.SINGLE_YN WHEN '#39'Y'#39' THEN '#39#45800#49688#39' ELSE '#39#48373#49688#39' END SINGLE' +
        '_YN,'
      '        SUBSTRING(A.BUD_AGRE_NO,1,8) BUD_DTE  ,'
      '        ISNULL(A.AGRE_QTY, 0)        AGRE_QTY ,'
      '        ISNULL(A.AGRE_MONY,0)        AGRE_MONY,'
      '        A.BUD_AGRE_NO             BUD_AGRE_NO,'
      '        A.REASON                  REASON   ,'
      '        A.PURPOSE                 PURPOSE  ,'
      '        A.COMMENTS                COMMENTS ,'
      
        '        SUBSTRING(A.BUY_REQ_NO,  1,1)                    BUY_CLS' +
        '  ,'
      
        '        STR_REPLACE(SUBSTRING(A.BUY_REQ_NO, 2,5), '#39'-'#39','#39#39')    DEP' +
        'T_CD  ,'
      
        '        SUBSTRING(A.BUY_REQ_NO,  7,4)                    YR     ' +
        '  ,'
      
        '        SUBSTRING(A.BUY_REQ_NO, 11,5)                    SEQ    ' +
        '  ,'
      
        '        SUBSTRING(A.BUD_AGRE_NO,1,8)                  OLD_BUD_DT' +
        'E  ,'
      
        '        SUBSTRING(A.BUY_REQ_NO,  1,1)                 OLD_BUY_CL' +
        'S  ,'
      
        '        STR_REPLACE(SUBSTRING(A.BUY_REQ_NO, 2,5), '#39'-'#39','#39#39') OLD_DE' +
        'PT_CD  ,'
      
        '        SUBSTRING(A.BUY_REQ_NO,  7,4)                 OLD_YR    ' +
        '   ,'
      
        '        SUBSTRING(A.BUY_REQ_NO, 11,5)                 OLD_SEQ   ' +
        '   ,'
      
        '        ISNULL(A.AGRE_MONY, 0)                        OLD_AGRE_M' +
        'ONY ,'
      '        C.ACPTNO                                      ACPTNO,'
      '        '#39' '#39'         FLAG'
      '   FROM GCBMBADT  A,'
      '        GEBRCMST  C'
      '  WHERE A.FIS_YR = '#39'2004'#39
      '    AND A.COST_UNT LIKE '#39'PL'#39
      '    AND A.CHK_YN  = '#39'Y'#39
      '    AND C.BUD_AGRE_NO =* A.BUD_AGRE_NO')
    Left = 16
    Top = 124
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRIOR_SEQ: TStringField
      FieldName = 'PRIOR_SEQ'
      Size = 10
    end
    object CDSet1MED_EQUIP_NM: TStringField
      FieldName = 'MED_EQUIP_NM'
      Size = 100
    end
    object CDSet1QTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 0
    end
    object CDSet1LuCUR_CD: TStringField
      DisplayLabel = #54868#54224
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuCUR_CD'
      LookupDataSet = GC7DMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSet1LuREQ_CD: TStringField
      DisplayLabel = #46020#51077#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuREQ_CD'
      LookupDataSet = GC7DMS.CDSet21
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'REQ_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ALLO_MONY: TBCDField
      FieldName = 'ALLO_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1REQ_CD: TStringField
      FieldName = 'REQ_CD'
      Size = 2
    end
    object CDSet1RPLC_FXASSET_NO: TStringField
      FieldName = 'RPLC_FXASSET_NO'
      Size = 50
    end
    object CDSet1SINGLE_YN: TStringField
      FieldName = 'SINGLE_YN'
      Size = 4
    end
    object CDSet1BUD_DTE: TStringField
      FieldName = 'BUD_DTE'
      EditMask = '####-##-##;0; '
      Size = 8
    end
    object CDSet1AGRE_QTY: TIntegerField
      FieldName = 'AGRE_QTY'
      DisplayFormat = '#,##0'
    end
    object CDSet1AGRE_MONY: TBCDField
      FieldName = 'AGRE_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSet1REASON: TStringField
      FieldName = 'REASON'
      Size = 800
    end
    object CDSet1PURPOSE: TStringField
      FieldName = 'PURPOSE'
      Size = 600
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1BUY_CLS: TStringField
      FieldName = 'BUY_CLS'
      Size = 1
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1YR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1SEQ: TStringField
      FieldName = 'SEQ'
      Size = 5
    end
    object CDSet1OLD_BUD_DTE: TStringField
      FieldName = 'OLD_BUD_DTE'
      Size = 8
    end
    object CDSet1OLD_BUY_CLS: TStringField
      FieldName = 'OLD_BUY_CLS'
      Size = 1
    end
    object CDSet1OLD_DEPT_CD: TStringField
      FieldName = 'OLD_DEPT_CD'
      Size = 5
    end
    object CDSet1OLD_YR: TStringField
      FieldName = 'OLD_YR'
      Size = 4
    end
    object CDSet1OLD_SEQ: TStringField
      FieldName = 'OLD_SEQ'
      Size = 5
    end
    object CDSet1OLD_AGRE_MONY: TBCDField
      FieldName = 'OLD_AGRE_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1LuCUR_EXCRAT: TStringField
      DisplayLabel = #54872#50984
      FieldKind = fkLookup
      FieldName = 'LuCUR_EXCRAT'
      LookupDataSet = GC7DMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'ETC'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1CaALLO_MONY: TFloatField
      DisplayLabel = #50896#54868#44552#50529
      FieldKind = fkCalculated
      FieldName = 'CaALLO_MONY'
      Calculated = True
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1ACPTNO: TStringField
      FieldName = 'ACPTNO'
      Size = 15
    end
  end
  object CDSet3: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT  A.BUY_CLS            BUY_CLS    ,'
      ' '#9'      A.DEPT_CD            DEPT_CD    ,'
      ' '#9'      A.YR                 YR    ,'
      '         A.SEQ                SEQ        ,'
      '         A.DTE                FIS_DTE    ,'
      '         ISNULL(A.TOT_MONY,0) TOT_MONY   ,'
      '         A.MTR_CNT            MTR_CNT    ,'
      '         A.BUY_REQ_RSN        BUY_REQ_RSN,'
      '         CASE ISNULL(A.BUD_AGRE_NO, '#39' '#39') WHEN '#39' '#39' THEN '#39' '#39
      
        ' '#9'                         ELSE SUBSTRING(A.BUD_AGRE_NO, 1,8) ||' +
        ' '#39'-'#39' ||'
      
        ' '#9'                              SUBSTRING(A.BUD_AGRE_NO, 9, 5 ) ' +
        'END   BUD_AGRE_NO,'
      '         C.ACCT_CD                ACCT_CD    ,'
      '         ISNULL(B.MAYB_PRC,0)     MAYB_PRC   ,'
      '         ISNULL(B.BUY_REQ_MONY,0) MONY       ,'
      '         B.REQ_DTE                REQ_DTE    ,'
      '         B.CASE_UNT               CASE_UNT   ,'
      '   '#9' ISNULL(B.REQ_QTY,0)      REQ_QTY    ,'
      '         ISNULL(B.CONV_QTY,0)     CONV_QTY   ,'
      '         C.ASSET_CLS              ASSET_CLS  ,'
      '         C.MTR_CD                 MTR_CD     ,'
      '         C.MTR_SUBCD              MTR_SUBCD  ,'
      '         C.MTR_NM_KOR             MTR_NM_KOR ,'
      '         C.SZ                     SZ         ,'
      '         C.UNT                    UNT        ,'
      '         C.CMT                    CMT'
      '    FROM GEBRCMOT A, GEBRDEOT B, GEMTCDIT C'
      '   WHERE A.BUY_CLS    = B.BUY_CLS'
      '    AND  A.DEPT_CD    = B.DEPT_CD'
      '    AND  A.YR         = B.YR'
      '    AND  A.SEQ        = B.SEQ'
      '    AND  C.ASSET_CLS  =* B.ASSET_CLS'
      '    AND  C.MTR_CD     =* B.MTR_CD'
      '    AND  C.MTR_SUBCD  =* B.MTR_SUBCD'
      '    AND  C.BUY_REQ_YN = '#39'Y'#39
      '    AND  A.BUY_CLS    = '#39'K'#39
      '    AND  A.DEPT_CD    = '#39'DG'#39
      '    AND  A.YR         = '#39'2004'#39
      '    AND  A.SEQ        = 57')
    Left = 624
    Top = 192
    object CDSet3BUY_CLS: TStringField
      FieldName = 'BUY_CLS'
      Size = 1
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet3YR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet3SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet3FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 10
    end
    object CDSet3TOT_MONY: TBCDField
      FieldName = 'TOT_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet3MTR_CNT: TIntegerField
      FieldName = 'MTR_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet3BUY_REQ_RSN: TStringField
      FieldName = 'BUY_REQ_RSN'
      Size = 50
    end
    object CDSet3BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 14
    end
    object CDSet3ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet3MAYB_PRC: TBCDField
      FieldName = 'MAYB_PRC'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet3MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet3REQ_DTE: TStringField
      FieldName = 'REQ_DTE'
      Size = 10
    end
    object CDSet3CASE_UNT: TStringField
      FieldName = 'CASE_UNT'
      Size = 4
    end
    object CDSet3REQ_QTY: TBCDField
      FieldName = 'REQ_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet3CONV_QTY: TBCDField
      FieldName = 'CONV_QTY'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet3ASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet3MTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet3MTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet3MTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet3SZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet3UNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet3CMT: TStringField
      FieldName = 'CMT'
      Size = 1000
    end
    object CDSet3CaRecNo: TIntegerField
      DisplayLabel = 'NO'
      FieldKind = fkCalculated
      FieldName = 'CaRecNo'
      Calculated = True
    end
    object CDSet3LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Lookup = True
    end
  end
  object CDSet2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterScroll = CDSet2AfterScroll
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT A.BUY_CLS                                               ' +
        '             BUY_CLS    ,'
      
        '        A.DEPT_CD                                               ' +
        '             DEPT_CD    ,'
      
        '        A.YR                                                    ' +
        '             YR         ,'
      
        '        CONVERT(VARCHAR(10), A.SEQ)                             ' +
        '             SEQ        ,'
      
        '        SUBSTRING(A.BUD_AGRE_NO, 1,8)                           ' +
        '             BUD_DTE    ,'
      
        '        A.DTE                                                   ' +
        '             FIS_DTE    ,'
      
        '        A.BUY_CLS+'#39'-'#39'+A.DEPT_CD+'#39'-'#39'+A.YR+'#39'-'#39'+CONVERT(VARCHAR(5),' +
        'A.SEQ) BUD_REQ_NO ,'
      
        '        A.BUY_REQ_RSN                                           ' +
        '             BUY_REQ_RSN,'
      
        '        CASE A.MTR_CNT WHEN 1 THEN B.ACCT_NM ELSE B.ACCT_NM+'#39#50808#39'+' +
        'CONVERT(VARCHAR(10), A.MTR_CNT-1)+'#39#44148#39' END ACCT_NM,'
      
        '        ISNULL(A.TOT_MONY,0)                                    ' +
        '             TOT_MONY ,'
      
        '        CASE A.BUD_AGRE_NO WHEN NULL THEN '#39#39' ELSE SUBSTRING(A.BU' +
        'D_AGRE_NO, 1,8) + '#39'-'#39' + SUBSTRING(A.BUD_AGRE_NO,9,5) END BUD_AGR' +
        'E_NO,'
      '        B.MTR_NM_KOR'
      '   FROM GEBRCMST A,'
      '       ( SELECT C.BUY_CLS,'
      '                C.DEPT_CD,'
      '                C.YR,'
      '                C.SEQ,'
      '                MAX(D.MTR_NM_KOR) MTR_NM_KOR,'
      '                MAX(B.ACCT_NM )     ACCT_NM'
      '           FROM GEBRDEST A, GCCACCTT B, GEBRCMST C , GEMTCDIT D'
      '          WHERE 1=0 ) B'
      '   WHERE 1=0')
    Left = 472
    Top = 220
    object CDSet2LuCOST_UNT: TStringField
      DisplayLabel = #49888#52397#48512#49436
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet2BUY_CLS: TStringField
      FieldName = 'BUY_CLS'
      Size = 1
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet2YR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet2SEQ: TStringField
      FieldName = 'SEQ'
      Size = 10
    end
    object CDSet2BUD_DTE: TStringField
      FieldName = 'BUD_DTE'
      Size = 8
    end
    object CDSet2FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 10
    end
    object CDSet2BUD_REQ_NO: TStringField
      FieldName = 'BUD_REQ_NO'
      Size = 18
    end
    object CDSet2BUY_REQ_RSN: TStringField
      FieldName = 'BUY_REQ_RSN'
      Size = 200
    end
    object CDSet2ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 44
    end
    object CDSet2TOT_MONY: TBCDField
      FieldName = 'TOT_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 14
    end
    object CDSet2MTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 413
    Top = 222
    object N1: TMenuItem
      Caption = #54801#51032#52712#49548
      OnClick = N1Click
    end
  end
end
