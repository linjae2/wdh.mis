object GC5320S: TGC5320S
  Left = 39
  Top = 97
  BorderStyle = bsSingle
  Caption = 'GC5320S '#51109#48708#46020#51077#51652#54665#54788#54889' '#51312#54924
  ClientHeight = 573
  ClientWidth = 936
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object pn_cond: TPanel
    Left = 0
    Top = 0
    Width = 936
    Height = 37
    Align = alTop
    Caption = ' '
    TabOrder = 0
    object Label2: TLabel
      Left = 26
      Top = 12
      Width = 48
      Height = 12
      Caption = #50696#49328#44396#48516
    end
    object Label3: TLabel
      Left = 420
      Top = 13
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object UpDown1: TUpDown
      Left = 123
      Top = 9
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
      Left = 85
      Top = 9
      Width = 38
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 1
      Text = '1999'
    end
    object ed_Dept: TEdit
      Left = 451
      Top = 9
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_dept: TDBLookupComboBox
      Left = 501
      Top = 9
      Width = 169
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_deptClick
    end
    object bbt_select: TBitBtn
      Left = 840
      Top = 6
      Width = 88
      Height = 27
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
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
  end
  object pn_job: TPanel
    Left = 0
    Top = 530
    Width = 936
    Height = 43
    Align = alBottom
    Caption = ' '
    TabOrder = 1
    object bbt_print1: TBitBtn
      Left = 9
      Top = 7
      Width = 85
      Height = 30
      Caption = ' '#52636#47141'(&P)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_print1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object bbt_Exit: TBitBtn
      Left = 845
      Top = 8
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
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
    object bbt_Excel: TBitBtn
      Left = 95
      Top = 7
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      Visible = False
      OnClick = bbt_ExcelClick
      Glyph.Data = {
        B6050000424DB605000000000000360000002800000015000000160000000100
        18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
        BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
        FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
        FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
        000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
        000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
        BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
        007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
        007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
        007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
        007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
        007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 387
    Width = 936
    Height = 143
    Align = alBottom
    Caption = 'Panel1'
    TabOrder = 2
    object Label16: TLabel
      Left = 25
      Top = 7
      Width = 48
      Height = 12
      Caption = #49888#52397#49324#50976
      WordWrap = True
    end
    object Label14: TLabel
      Left = 53
      Top = 80
      Width = 24
      Height = 12
      Caption = #50857#46020
    end
    object Label15: TLabel
      Left = 53
      Top = 123
      Width = 24
      Height = 12
      Caption = #48708#44256
    end
    object dbme_Reason: TDBMemo
      Left = 84
      Top = 3
      Width = 840
      Height = 74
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
      Top = 77
      Width = 840
      Height = 44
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
      Top = 121
      Width = 840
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
  object Panel2: TPanel
    Left = 0
    Top = 37
    Width = 936
    Height = 350
    Align = alClient
    TabOrder = 3
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 934
      Height = 348
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'COST_NM'
          Title.Alignment = taCenter
          Title.Caption = #49888#52397#48512#49436
          Width = 107
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MED_EQUIP_NM'
          Title.Alignment = taCenter
          Title.Caption = #51032#47308#44592#44592#47749
          Width = 121
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QTY'
          Title.Alignment = taCenter
          Title.Caption = #49888#52397#49688#47049
          Width = 61
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'CUR_CD'
          Title.Alignment = taCenter
          Title.Caption = #54868#54224
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REQ_MONY'
          Title.Alignment = taCenter
          Title.Caption = #49888#52397#44552#50529
          Width = 74
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'STATUS'
          Title.Alignment = taCenter
          Title.Caption = #51652#54665#49345#53468
          Width = 126
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BUY_REQ_NO'
          Title.Alignment = taCenter
          Title.Caption = #49888#52397#44396#47588#48264#54840
          Width = 133
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BUD_AGRE_NO'
          Title.Alignment = taCenter
          Title.Caption = #50696#49328#54633#51032#48264#54840
          Width = 94
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'BUD_DTE'
          Title.Alignment = taCenter
          Title.Caption = #50696#49328#54633#51032#51068#51088
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'AGRE_QTY'
          Title.Alignment = taCenter
          Title.Caption = #54633#51032#49688#47049
          Width = 61
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'AGRE_MONY'
          Title.Alignment = taCenter
          Title.Caption = #54633#51032#44552#50529
          Width = 94
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #51088#49328#44288#47532#48264#54840
          Visible = True
        end>
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 539
    Top = 147
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' SELECT  DISTINCT'
      
        '           F.FIS_YR                                      FIS_YR ' +
        '     ,'
      
        '           F.COST_UNT                                    COST_UN' +
        'T    ,'
      
        '           C.DEPT_NM                                     COST_NM' +
        '     ,'
      
        '           F.HOSPI                                       HOSPI  ' +
        '     ,'
      
        '           D.CODNAME                                     HOSPI_N' +
        'M    ,'
      
        '           F.PRIOR_SEQ                                   PRIOR_S' +
        'EQ   ,'
      
        '           F.RNK                                         RNK    ' +
        '     ,'
      
        '           F.MED_EQUIP_NM                                MED_EQU' +
        'IP_NM,'
      
        '           H.CODNAME                                     CUR_CD ' +
        '     ,'
      
        '           F.QTY                                         QTY    ' +
        '     ,'
      
        '           CASE F.CUR_CD WHEN '#39'0'#39' THEN ISNULL(REQ_MONY,0) /1000 ' +
        'ELSE REQ_MONY END  REQ_MONY,'
      '           ISNULL(F.REQ_MONY,0) *'
      
        '                  CASE F.CUR_CD WHEN  '#39'0'#39' THEN 1 ELSE H.EXC_RAT ' +
        '* (1.2) END / 1000 ALLO_MONY,'
      '           CASE F.BUY_REQ_NO WHEN NULL THEN '#39#39
      
        '                             ELSE SUBSTRING(F.BUY_REQ_NO, 1, 1) ' +
        '+ '#39'-'#39' + STR_REPLACE(SUBSTRING(F.BUY_REQ_NO, 2, 5), '#39'-'#39', '#39' '#39') + '#39 +
        '-'#39' +'
      
        '                                  SUBSTRING(F.BUY_REQ_NO, 7, 4) ' +
        '+ '#39'-'#39' + SUBSTRING(F.BUY_REQ_NO, 11,5) END                  BUY_R' +
        'EQ_NO  ,'
      
        '           F.CONT_CD                                     CONT_CD' +
        '     ,'
      
        '           F.REASON                                      REASON ' +
        '     ,'
      
        '           F.PURPOSE                                     PURPOSE' +
        '     ,'
      
        '           F.COMMENTS                                    COMMENT' +
        'S    ,'
      '           CASE G.MGTNO WHEN NULL THEN'
      '                CASE B.CONT_NO WHEN  NULL THEN'
      '                     CASE A.ACPTNO WHEN NULL THEN'
      '                          CASE A.MSG_REQ_NO WHEN NULL THEN'
      
        '                               CASE F.BUD_AGRE_NO WHEN NULL THEN' +
        ' '#39#50696#49328#44284' '#44160#53664#51473#39
      
        '                                                  ELSE CASE F.AG' +
        'RE_MONY WHEN 0 THEN '#39#50696#49328#44284' '#48372#47448#51473#39
      
        '                                                                ' +
        '        ELSE '#39#51032#44277#54617#44284' '#44160#53664#51473#39
      '                                                       END'
      '                               END'
      '                          ELSE '#39#44396#47588#44284' '#51217#49688#51473#39' END'
      '                     ELSE '#39#44396#47588#44284' '#44228#50557#51473#39' END'
      '                ELSE '#39#51109#48708' '#46020#51077#51473#39' END'
      '           ELSE '#39#51109#48708#49444#52824#50756#47308#39' END               STATUS      ,'
      ''
      '           CASE F.BUD_AGRE_NO WHEN NULL THEN '#39#39
      
        '                              ELSE SUBSTRING(F.BUD_AGRE_NO,1,8) ' +
        '+ '#39'-'#39' +SUBSTRING(F.BUD_AGRE_NO, 9, 5) END BUD_AGRE_NO ,'
      '           CASE F.BUD_AGRE_NO WHEN NULL THEN  '#39#39
      
        '                              ELSE SUBSTRING(F.BUD_AGRE_NO,1,4) ' +
        '+ '#39'-'#39' +   SUBSTRING(F.BUD_AGRE_NO,5,2) + '#39'-'#39' +'
      
        '                                   SUBSTRING(F.BUD_AGRE_NO,7,2) ' +
        'END                    BUD_DTE     ,'
      
        '           ISNULL(F.AGRE_QTY,0)                             AGRE' +
        '_QTY    ,'
      
        '           ISNULL(F.AGRE_MONY /1000,0)                      AGRE' +
        '_MONY   ,'
      
        '           A.MTR_NO                                      MTR_NO ' +
        '     ,'
      
        '           A.AUTH_QTY                                    AUTH_QT' +
        'Y    ,'
      
        '           A.MSG_REQ_NO                                MSG_REQ_N' +
        'O  ,'
      
        '           A.ACPTNO                                      ACPT_NO' +
        '     ,'
      
        '           B.CNSLT_NO                                    CNSLT_N' +
        'O    ,'
      
        '           B.BID_NO                                      BID_NO ' +
        '     ,'
      
        '           B.CONT_NO                                     CONT_NO' +
        '     ,'
      
        '           B.PUTIN_NO                                    PUTIN_N' +
        'O    ,'
      '           G.MGTNO                                       MGTNO'
      '  FROM GCBMBADT F,'
      
        '       (SELECT CCD, CODNAME, ISNULL(CONVERT(NUMERIC(10), ETC),0)' +
        '   EXC_RAT'
      '          FROM CCCODEST'
      '         WHERE CODEGUBN = '#39'157'#39') H,'
      '       (SELECT MGTNO, BUD_AGRE_NO'
      '          FROM GCFXASDT'
      '         WHERE BUD_AGRE_NO IS NOT NULL) G ,'
      '       ( SELECT SUBSTRING(A.ACPTNO, 1, 1) + '#39'-'#39' +'
      
        '                STR_REPLACE(SUBSTRING(A.ACPTNO, 2, 5), '#39'-'#39', '#39' '#39')' +
        ' + '#39'-'#39' +'
      
        '                SUBSTRING(A.ACPTNO, 7, 4) + '#39'-'#39' + SUBSTRING(A.AC' +
        'PTNO, 11,5) ACPTNO ,'
      '                B.BUY_CLS + '#39'-'#39' +'
      
        '                REPLICATE('#39' '#39' ,5 - CHAR_LENGTH( LTRIM(RTRIM(B.DE' +
        'PT_CD)))) + LTRIM(RTRIM(B.DEPT_CD)) + '#39'-'#39'  +  B.YR + '#39'-'#39' +'
      
        '                CONVERT(VARCHAR(10), B.SEQ)                     ' +
        '          MSG_REQ_NO,'
      
        '                B.ASSET_CLS                                     ' +
        '          ASSET_CLS,'
      
        '                B.MTR_CD                                        ' +
        '          MTR_CD,'
      
        '                B.MTR_SUBCD                                     ' +
        '          MTR_SUBCD,'
      
        '                A.BUD_AGRE_NO                                   ' +
        '          BUD_AGRE_NO,'
      
        '                A.YR                                            ' +
        '          YR,'
      
        '                (B.ASSET_CLS+'#39'-'#39'+B.MTR_CD+'#39'-'#39'+B.MTR_SUBCD)      ' +
        '      MTR_NO  ,'
      
        '                B.AUTH_QTY                                      ' +
        '          AUTH_QTY'
      '           FROM GEBRCMST A,'
      '                GEBRDEST B'
      '          WHERE B.BUY_CLS       = A.BUY_CLS'
      '            AND B.DEPT_CD       = A.DEPT_CD'
      '            AND B.YR            = A.YR'
      '            AND B.SEQ           = A.SEQ'
      '            AND A.BUD_AGRE_NO   IS NOT NULL'
      '            AND B.ACCT_CD       = '#39'12350'#39'  ) A,'
      '       ( SELECT'
      '                C.ASSET_CLS     ASSET_CLS,'
      '                C.MTR_CD        MTR_CD,'
      '                C.MTR_SUBCD     MTR_SUBCD,'
      
        '                D.CNSLT_NO                                      ' +
        '          CNSLT_NO,'
      
        '                D.BID_NO                                        ' +
        '          BID_NO  ,'
      
        '                (D.CONT_SEND_CD+'#39'-'#39'+D.DEPT_CD+'#39'-'#39'+D.YR+'#39'-'#39'+CONVE' +
        'RT(VARCHAR(5), D.SEQ))   CONT_NO ,'
      
        '                D.PUTIN_NO                                      ' +
        '          PUTIN_NO,'
      '                SUBSTRING(C.ACPTNO, 1, 1) + '#39'-'#39' +'
      
        '                STR_REPLACE(SUBSTRING(C.ACPTNO, 2, 5), '#39'-'#39', '#39' '#39')' +
        ' + '#39'-'#39' +'
      '                SUBSTRING(C.ACPTNO, 7, 4) + '#39'-'#39' +'
      
        '                SUBSTRING(C.ACPTNO, 11,5)                       ' +
        '             ACPTNO'
      '           FROM GECDDETT C,'
      '                GECDCMNT D'
      '          WHERE D.CONT_SEND_CD  = '#39'N'#39
      '            AND C.CONT_SEND_CD  = D.CONT_SEND_CD'
      '            AND C.DEPT_CD       = D.DEPT_CD'
      '            AND C.YR            = D.YR'
      '            AND C.SEQ           = D.SEQ    ) B,'
      '       CCDEPART C, CCCODEST D'
      ' WHERE F.FIS_YR        = '#39'2004'#39
      '   AND F.HOSPI         = '#39'3'#39
      '   AND F.COST_UNT      LIKE '#39'AC%'#39
      '   AND F.CHK_YN      = '#39'Y'#39
      '   AND H.CCD         = F.CUR_CD'
      '   AND C.DEPT_CD     = F.COST_UNT'
      '   AND D.CODEGUBN    = '#39'101'#39
      '   AND D.CCD         = F.HOSPI'
      '   AND G.BUD_AGRE_NO =* F.BUD_AGRE_NO'
      '   AND A.BUD_AGRE_NO =* F.BUD_AGRE_NO'
      '   AND A.YR          =* F.FIS_YR'
      '   AND B.ASSET_CLS   =* A.ASSET_CLS'
      '   AND B.MTR_CD      =* A.MTR_CD'
      '   AND B.MTR_SUBCD   =* A.MTR_SUBCD'
      '   AND B.ACPTNO      =* A.ACPTNO'
      ' ORDER BY  D.CODNAME, C.DEPT_NM')
    Left = 485
    Top = 142
    object CDSet1FIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1COST_NM: TStringField
      FieldName = 'COST_NM'
      Size = 50
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1HOSPI_NM: TStringField
      FieldName = 'HOSPI_NM'
      Size = 100
    end
    object CDSet1PRIOR_SEQ: TIntegerField
      FieldName = 'PRIOR_SEQ'
    end
    object CDSet1RNK: TStringField
      FieldName = 'RNK'
      Size = 1
    end
    object CDSet1MED_EQUIP_NM: TStringField
      FieldName = 'MED_EQUIP_NM'
      Size = 100
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 100
    end
    object CDSet1QTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 0
    end
    object CDSet1REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      DisplayFormat = '#,##0'
      Precision = 27
      Size = 13
    end
    object CDSet1ALLO_MONY: TBCDField
      FieldName = 'ALLO_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 14
    end
    object CDSet1BUY_REQ_NO: TStringField
      FieldName = 'BUY_REQ_NO'
      Size = 18
    end
    object CDSet1CONT_CD: TStringField
      FieldName = 'CONT_CD'
      Size = 2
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
    object CDSet1STATUS: TStringField
      FieldName = 'STATUS'
      Size = 15
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 14
    end
    object CDSet1BUD_DTE: TStringField
      FieldName = 'BUD_DTE'
      Size = 10
    end
    object CDSet1AGRE_QTY: TIntegerField
      FieldName = 'AGRE_QTY'
      DisplayFormat = '#,##0'
    end
    object CDSet1AGRE_MONY: TBCDField
      FieldName = 'AGRE_MONY'
      DisplayFormat = '#,##0'
      Precision = 27
      Size = 13
    end
    object CDSet1MTR_NO: TStringField
      FieldName = 'MTR_NO'
      Size = 12
    end
    object CDSet1AUTH_QTY: TBCDField
      FieldName = 'AUTH_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet1MSG_REQ_NO: TStringField
      FieldName = 'MSG_REQ_NO'
      Size = 278
    end
    object CDSet1ACPT_NO: TStringField
      FieldName = 'ACPT_NO'
      Size = 18
    end
    object CDSet1CNSLT_NO: TStringField
      FieldName = 'CNSLT_NO'
      Size = 15
    end
    object CDSet1BID_NO: TStringField
      FieldName = 'BID_NO'
      Size = 15
    end
    object CDSet1CONT_NO: TStringField
      FieldName = 'CONT_NO'
      Size = 18
    end
    object CDSet1PUTIN_NO: TStringField
      FieldName = 'PUTIN_NO'
      Size = 15
    end
    object CDSet1MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
  end
end
