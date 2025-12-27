object GC5340S: TGC5340S
  Left = 344
  Top = 225
  BorderStyle = bsSingle
  Caption = 'GC5340S '#51032#44277#46321#44553' . '#50864#49440#44160#53664#45824#49345' '#49444#51221
  ClientHeight = 594
  ClientWidth = 877
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object pn_cond: TPanel
    Left = 0
    Top = 0
    Width = 877
    Height = 47
    Align = alTop
    TabOrder = 0
    object Label3: TLabel
      Left = 365
      Top = 13
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label2: TLabel
      Left = 23
      Top = 13
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object up_YR: TUpDown
      Left = 120
      Top = 10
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
      Left = 82
      Top = 10
      Width = 38
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 1
      Text = '1999'
    end
    object ed_Dept: TEdit
      Left = 397
      Top = 10
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_dept: TDBLookupComboBox
      Left = 446
      Top = 10
      Width = 171
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_deptClick
    end
    object bbt_select: TBitBtn
      Left = 771
      Top = 6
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
      TabOrder = 4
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
    object BitBtn1: TBitBtn
      Left = 616
      Top = 9
      Width = 24
      Height = 21
      TabOrder = 5
      OnClick = BitBtn1Click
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
    Top = 548
    Width = 877
    Height = 46
    Align = alBottom
    TabOrder = 1
    object Label1: TLabel
      Left = 24
      Top = 14
      Width = 52
      Height = 12
      Caption = #52509#49888#52397#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 270
      Top = 14
      Width = 78
      Height = 12
      Caption = #50864#49440#44160#53664#51109#48708
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 213
      Top = 14
      Width = 26
      Height = 12
      Caption = #52380#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 487
      Top = 14
      Width = 26
      Height = 12
      Caption = #52380#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object bbt_save: TBitBtn
      Left = 673
      Top = 6
      Width = 100
      Height = 35
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 0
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
    object bbt_Exit: TBitBtn
      Left = 772
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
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
    object sttxt_TotReq: TStaticText
      Left = 85
      Top = 12
      Width = 126
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 2
    end
    object sttxt_totRnk: TStaticText
      Left = 362
      Top = 12
      Width = 123
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 3
    end
  end
  object pn_master: TPanel
    Left = 0
    Top = 47
    Width = 877
    Height = 262
    Align = alTop
    Caption = 'pn_master'
    TabOrder = 2
    object Label5: TLabel
      Left = 19
      Top = 8
      Width = 48
      Height = 12
      Caption = #51109#48708#47749#52845
      WordWrap = True
    end
    object Label6: TLabel
      Left = 47
      Top = 31
      Width = 24
      Height = 12
      Caption = #49688#47049
    end
    object Label8: TLabel
      Left = 332
      Top = 31
      Width = 48
      Height = 12
      Caption = #49888#52397#44552#50529
    end
    object Label11: TLabel
      Left = 19
      Top = 53
      Width = 48
      Height = 12
      Caption = #46020#51077#44396#48516
    end
    object Label14: TLabel
      Left = 47
      Top = 164
      Width = 24
      Height = 12
      Caption = #50857#46020
    end
    object Label16: TLabel
      Left = 19
      Top = 94
      Width = 48
      Height = 12
      Caption = #49888#52397#49324#50976
      WordWrap = True
    end
    object Label9: TLabel
      Left = 423
      Top = 54
      Width = 48
      Height = 12
      Caption = #51032#44277#46321#44553
    end
    object Label15: TLabel
      Left = 47
      Top = 239
      Width = 24
      Height = 12
      Caption = #48708#44256
    end
    object Label13: TLabel
      Left = 628
      Top = 32
      Width = 48
      Height = 12
      Caption = #50808#54868#44552#50529
    end
    object dbed_equip_nm: TDBEdit
      Left = 78
      Top = 5
      Width = 787
      Height = 20
      Color = 14342874
      DataField = 'MED_EQUIP_NM'
      DataSource = DS1
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object dbed_Qty: TDBEdit
      Left = 78
      Top = 27
      Width = 32
      Height = 20
      Color = 14342874
      DataField = 'QTY'
      DataSource = DS1
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 1
    end
    object dblcombx_Cur_cd: TDBLookupComboBox
      Left = 686
      Top = 28
      Width = 42
      Height = 20
      Color = 14342874
      DataField = 'CUR_CD'
      DataSource = DS1
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS02
      TabOrder = 2
    end
    object dbed_Req_mony: TDBEdit
      Left = 397
      Top = 27
      Width = 148
      Height = 20
      Color = 14342874
      DataField = 'REQ_MONY'
      DataSource = DS1
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 14
      TabOrder = 3
    end
    object dblcombx_Req_cd: TDBLookupComboBox
      Left = 78
      Top = 49
      Width = 148
      Height = 20
      Color = 14342874
      DataField = 'REQ_CD'
      DataSource = DS1
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS21
      TabOrder = 4
    end
    object dbed_Rplc_Fxasset: TDBEdit
      Left = 78
      Top = 71
      Width = 791
      Height = 20
      CharCase = ecUpperCase
      Color = 14342874
      DataField = 'RPLC_FXASSET_NO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 8
      ReadOnly = True
      TabOrder = 5
    end
    object cbx_single: TCheckBox
      Left = 239
      Top = 53
      Width = 79
      Height = 16
      Alignment = taLeftJustify
      Caption = #45800#49688#51648#51221
      TabOrder = 6
      Visible = False
    end
    object dbme_Reason: TDBMemo
      Left = 78
      Top = 90
      Width = 791
      Height = 73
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
      TabOrder = 7
    end
    object dbme_Purpose: TDBMemo
      Left = 78
      Top = 163
      Width = 791
      Height = 73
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
      TabOrder = 8
    end
    object cbx_chk_yn: TCheckBox
      Left = 546
      Top = 53
      Width = 79
      Height = 16
      Alignment = taLeftJustify
      Caption = #44160#53664#50668#48512
      Enabled = False
      TabOrder = 9
    end
    object DBEdit1: TDBEdit
      Left = 479
      Top = 50
      Width = 38
      Height = 20
      Color = 14603459
      DataField = 'RNK'
      DataSource = DS1
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
    end
    object dbed_Comments: TDBEdit
      Left = 78
      Top = 237
      Width = 787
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
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
    end
    object StaticText1: TStaticText
      Left = 551
      Top = 31
      Width = 76
      Height = 16
      Caption = '('#45800#50948': '#52380#50896')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 12
    end
    object dbed_forin_amt: TDBEdit
      Left = 725
      Top = 28
      Width = 140
      Height = 20
      Color = 14342874
      DataField = 'FORIN_AMT'
      DataSource = DS1
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 14
      TabOrder = 13
    end
    object DBCheckBox1: TDBCheckBox
      Left = 333
      Top = 52
      Width = 72
      Height = 17
      Caption = #45800#49688#51648#51221
      DataField = 'SINGLE_YN'
      DataSource = DS1
      Enabled = False
      TabOrder = 14
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 309
    Width = 877
    Height = 239
    Align = alClient
    Color = 14342874
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'COST_UNT'
        Title.Alignment = taCenter
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuCOST_UNT'
        Title.Alignment = taCenter
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MED_EQUIP_NM'
        Width = 225
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIOR_SEQ'
        Title.Alignment = taCenter
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RNK'
        PickList.Strings = (
          'A'
          'B'
          'C'
          'D'
          'E')
        Width = 59
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CHK_YN'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuCUR_CD'
        Title.Alignment = taCenter
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688#47049
        Width = 53
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REQ_MONY'
        Title.Alignment = taCenter
        Width = 133
        Visible = True
      end>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnStateChange = DS1StateChange
    OnDataChange = DS1DataChange
    Left = 656
    Top = 144
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    AfterEdit = CDSet1AfterEdit
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        'SELECT '#9'A.FIS_YR                                            FIS_' +
        'YR,     '
      
        '           A.HOSPI                                             H' +
        'OSPI,      '
      
        '           A.COST_UNT                                          C' +
        'OST_UNT,   '
      
        '           A.SEQNO                                             S' +
        'EQNO,       '
      
        '           A.PRIOR_SEQ                                         P' +
        'RIOR_SEQ,   '
      
        '           A.RQDTE                                             R' +
        'QDTE,       '
      
        '           A.VALID                                             V' +
        'ALID,       '
      
        '           A.REGDTE                                            R' +
        'EGDTE,      '
      
        '           A.REG_USR                                           R' +
        'EG_USR,     '
      
        '           A.BUD_IN_YN                                         B' +
        'UD_IN_YN,    '
      
        '           A.CHK_YN                                            C' +
        'HK_YN,       '
      
        '           A.EQUIP_FRCT_CD                                     E' +
        'QUIP_FRCT_CD,  '
      
        '           A.MED_EQUIP_NM                                      M' +
        'ED_EQUIP_NM ,   '
      
        '           ISNULL(A.QTY,0)                                     Q' +
        'TY,             '
      
        '           ISNULL(A.ALLO_MONY, 0)                              A' +
        'LLO_MONY,       '
      
        '           A.CUR_CD                                            C' +
        'UR_CD'#9',        '
      
        '           ISNULL(A.REQ_MONY, 0) / 1000                        R' +
        'EQ_MONY,        '
      
        '           ISNULL(A.FORIN_AMT, 0)                              F' +
        'ORIN_AMT,        '
      
        '           A.REQ_CD                                            R' +
        'EQ_CD,           '
      
        '           A.FUNDS_KND_CD                                      F' +
        'UNDS_KND_CD,     '
      
        '           A.CONT_CD                                           C' +
        'ONT_CD ,         '
      
        '           A.PURPOSE                                           P' +
        'URPOSE ,          '
      
        '           A.BUD_AGRE_NO                                       B' +
        'UD_AGRE_NO ,      '
      
        '           A.CONT_NO                                           C' +
        'ONT_NO ,          '
      
        '           A.FXASSET_MGTNO                                     F' +
        'XASSET_MGTNO,     '
      
        '           CONVERT(VARCHAR(4),A.CONT_KND_CD)                   C' +
        'ONT_KND_CD  ,     '
      
        '           A.RNK                                               R' +
        'NK'#9'   ,           '
      
        '           A.COMMENTS                                          C' +
        'OMMENTS     ,     '
      
        '           A.REASON                                            R' +
        'EASON       ,     '
      
        '           A.SINGLE_YN                                         S' +
        'INGLE_YN    ,     '
      
        '           A.RPLC_FXASSET_NO                                   R' +
        'PLC_FXASSET_NO,   '
      
        '           B.DEPT_NM                                           C' +
        'OST_NM      ,     '
      
        '           C.CODNAME                                           H' +
        'OSPI_NM     ,     '
      
        '           A.BUY_REQ_NO                                        B' +
        'UY_REQ_NO,        '
      
        '           '#39'Q'#39'                                               REC' +
        'ORD_TYPE        '
      '    FROM GCBMBADT A, CCDEPART B, CCCODEST C, CCDEPART_CON D   '
      '   WHERE A.FIS_YR = '#39'2004'#39
      '     AND A.HOSPI  = '#39'3'#39
      '     AND A.COST_UNT LIKE '#39'AC'#39
      '     AND A.COST_UNT = D.DEPT_CD '
      
        '     AND '#39'AC'#39' IN (D.DEPT1, D.DEPT2, D.DEPT3, D.DEPT4, D.DEPT5, D' +
        '.DEPT6) '
      '     AND A.COST_UNT = B.DEPT_CD '
      '     AND C.CODEGUBN = '#39'101'#39'   '
      '     AND C.CCD      = A.HOSPI  '
      '  ORDER BY A.COST_UNT,  A.PRIOR_SEQ ')
    Left = 608
    Top = 139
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
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      ReadOnly = True
      Lookup = True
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
      ReadOnly = True
      Lookup = True
    end
    object CDSet1LuCONT_CD: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuCONT_CD'
      LookupDataSet = GC7DMS.CDSet12
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CONT_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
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
      ReadOnly = True
      Lookup = True
    end
    object CDSet1FIS_YR: TStringField
      FieldName = 'FIS_YR'
      ReadOnly = True
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'COST_UNT'
      ReadOnly = True
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet1PRIOR_SEQ: TIntegerField
      DisplayLabel = #49888#52397#46321#44553
      FieldName = 'PRIOR_SEQ'
      ReadOnly = True
    end
    object CDSet1RQDTE: TStringField
      DisplayLabel = #49888#52397#51068#51088
      FieldName = 'RQDTE'
      ReadOnly = True
    end
    object CDSet1VALID: TStringField
      DisplayLabel = #50976#54952#50668#48512
      FieldName = 'VALID'
      ReadOnly = True
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      ReadOnly = True
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      ReadOnly = True
    end
    object CDSet1BUD_IN_YN: TStringField
      FieldName = 'BUD_IN_YN'
      ReadOnly = True
    end
    object CDSet1CHK_YN: TStringField
      DisplayLabel = #50864#49440#44160#53664
      FieldName = 'CHK_YN'
      ReadOnly = True
      OnChange = CDSet1CHK_YNChange
    end
    object CDSet1EQUIP_FRCT_CD: TStringField
      FieldName = 'EQUIP_FRCT_CD'
      ReadOnly = True
    end
    object CDSet1MED_EQUIP_NM: TStringField
      DisplayLabel = #51109#48708#47749
      FieldName = 'MED_EQUIP_NM'
      ReadOnly = True
      Size = 100
    end
    object CDSet1ALLO_MONY: TFloatField
      DisplayLabel = #50896#54868#48176#51221#44552#50529
      FieldName = 'ALLO_MONY'
      ReadOnly = True
      DisplayFormat = '#,##0'
    end
    object CDSet1CUR_CD: TStringField
      DisplayLabel = #54868#54224
      FieldName = 'CUR_CD'
      ReadOnly = True
    end
    object CDSet1REQ_MONY: TFloatField
      DisplayLabel = #49888#52397#44552#50529
      FieldName = 'REQ_MONY'
      ReadOnly = True
      DisplayFormat = '#,##0'
    end
    object CDSet1REQ_CD: TStringField
      DisplayLabel = #46020#51077#44396#48516#53076#46300
      FieldName = 'REQ_CD'
      ReadOnly = True
    end
    object CDSet1CONT_CD: TStringField
      FieldName = 'CONT_CD'
      ReadOnly = True
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      ReadOnly = True
    end
    object CDSet1CONT_NO: TStringField
      FieldName = 'CONT_NO'
      ReadOnly = True
    end
    object CDSet1FXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      ReadOnly = True
    end
    object CDSet1CONT_KND_CD: TStringField
      FieldName = 'CONT_KND_CD'
      ReadOnly = True
    end
    object CDSet1RNK: TStringField
      DisplayLabel = #51032#44277#46321#44553
      FieldName = 'RNK'
      ReadOnly = True
    end
    object CDSet1SINGLE_YN: TStringField
      DisplayLabel = #45800#49688#50668#48512
      FieldName = 'SINGLE_YN'
      ReadOnly = True
    end
    object CDSet1COMMENTS: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'COMMENTS'
      ReadOnly = True
      Size = 200
    end
    object CDSet1QTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 18
      Size = 0
    end
    object CDSet1RPLC_FXASSET_NO: TStringField
      DisplayLabel = #45824#52404#51088#49328#44288#47532#48264#54840
      FieldName = 'RPLC_FXASSET_NO'
      ReadOnly = True
      Size = 50
    end
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      ReadOnly = True
    end
    object CDSet1COST_NM: TStringField
      FieldName = 'COST_NM'
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
    end
    object CDSet1HOSPI_NM: TStringField
      FieldName = 'HOSPI_NM'
    end
    object CDSet1BUY_REQ_NO: TStringField
      DisplayLabel = #44396#47588'('#50868#50689')'#50836#44396#48264#54840
      FieldName = 'BUY_REQ_NO'
    end
    object CDSet1RECORD_TYPE: TStringField
      FieldName = 'RECORD_TYPE'
    end
    object CDSet1REASON: TStringField
      FieldName = 'REASON'
      Size = 800
    end
    object CDSet1PURPOSE: TStringField
      FieldName = 'PURPOSE'
      Size = 600
    end
    object CDSet1FORIN_AMT: TBCDField
      FieldName = 'FORIN_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
  end
end
