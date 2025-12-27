object GC4300S: TGC4300S
  Left = 119
  Top = 151
  BorderStyle = bsSingle
  Caption = 'GC4300S  '#44428#48324#49464#44552#44228#49328#49436#45236#50669#51312#54924
  ClientHeight = 607
  ClientWidth = 1094
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1094
    Height = 64
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 43
      Top = 11
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object Label3: TLabel
      Left = 553
      Top = 11
      Width = 24
      Height = 12
      Caption = #48516#44592
    end
    object Label5: TLabel
      Left = 652
      Top = 38
      Width = 60
      Height = 12
      Caption = #51068#47144'  '#48264#54840
    end
    object Label8: TLabel
      Left = 410
      Top = 38
      Width = 48
      Height = 12
      Caption = #44428' '#48264' '#54840
    end
    object Label9: TLabel
      Left = 763
      Top = 39
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label11: TLabel
      Left = 410
      Top = 11
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label12: TLabel
      Left = 652
      Top = 11
      Width = 60
      Height = 12
      Caption = #44228#49328#49436#44396#48516
    end
    object Label13: TLabel
      Left = 503
      Top = 39
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label15: TLabel
      Left = 43
      Top = 38
      Width = 36
      Height = 12
      Caption = #44144#47000#52376
    end
    object UpDown1: TUpDown
      Left = 535
      Top = 8
      Width = 12
      Height = 20
      Associate = Med_Quarter
      Min = 1
      Max = 4
      Position = 1
      TabOrder = 0
    end
    object DBCHospi: TDBLookupComboBox
      Left = 87
      Top = 8
      Width = 150
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 1
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Med_FisYr: TMaskEdit
      Left = 469
      Top = 8
      Width = 41
      Height = 20
      EditMask = '9999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object Med_Quarter: TEdit
      Left = 510
      Top = 8
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 3
      Text = '1'
      OnKeyPress = EnterKeyPress
    end
    object Cbo_BuyYn: TComboBox
      Left = 725
      Top = 8
      Width = 101
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 4
      OnKeyDown = Cbo_BuyYnKeyDown
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #47588#52636
        #47588#51077)
    end
    object edt_BookNo1: TEdit
      Left = 469
      Top = 35
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 7
      OnKeyPress = EnterKeyPress
    end
    object edt_BookNo2: TEdit
      Left = 519
      Top = 35
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 8
      OnKeyPress = EnterKeyPress
    end
    object edt_SeqNo1: TEdit
      Left = 725
      Top = 35
      Width = 44
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 9
      OnKeyPress = EnterKeyPress
    end
    object edt_SeqNo2: TEdit
      Left = 780
      Top = 35
      Width = 44
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 10
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 902
      Top = 7
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 11
      OnClick = BitBtnSelClick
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
    object Med_Vendor: TMaskEdit
      Left = 88
      Top = 35
      Width = 90
      Height = 20
      EditMask = '9999999999999;0;'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 13
      TabOrder = 5
      OnChange = Med_VendorChange
      OnKeyPress = EnterKeyPress
    end
    object DBCVendor: TDBLookupComboBox
      Left = 180
      Top = 35
      Width = 140
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'BIZSNO'
      ListField = 'VENDOR_NM'
      ListSource = GCCmnDMS.DSVC
      TabOrder = 6
      OnClick = DBCVendorClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 64
    Width = 1094
    Height = 462
    Align = alClient
    TabOrder = 0
    object Label14: TLabel
      Left = 296
      Top = 152
      Width = 42
      Height = 12
      Caption = 'Label14'
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1092
      Height = 460
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGrid1DblClick
      OnKeyPress = DBGrid1KeyPress
      Columns = <
        item
          Expanded = False
          FieldName = 'ELECTTAX_DIV'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clPurple
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 121
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clCream
          Expanded = False
          FieldName = 'BUY_YN'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 66
          Visible = True
        end
        item
          Color = clCream
          Expanded = False
          FieldName = 'BOOK_NO'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 45
          Visible = True
        end
        item
          Color = clCream
          Expanded = False
          FieldName = 'SEQNO'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48264#54840
          Width = 30
          Visible = True
        end
        item
          Alignment = taCenter
          ButtonStyle = cbsNone
          Color = clCream
          Expanded = False
          FieldName = 'LuMTR_CLS_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 67
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ISSUE_DTE'
          Title.Alignment = taCenter
          Width = 75
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'VENDOR_CD'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51088#46321#47197#48264#54840'('#44060#51064#51452#48124#48264#54840')'
          Width = 174
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuVENDOR_nm'
          Title.Alignment = taCenter
          Width = 171
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_NM'
          ReadOnly = True
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'TEXT'
          Title.Alignment = taCenter
          Title.Caption = #54408'   '#47749' ('#44060#51064#49457#47749')'
          Width = 201
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SUP_MONY'
          Title.Alignment = taCenter
          Width = 108
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TAX'
          Title.Alignment = taCenter
          Width = 93
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Width = 104
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'COST_UNT'
          Title.Alignment = taCenter
          Width = 62
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEPT_NM'
          Title.Alignment = taCenter
          Width = 108
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PSLPFT_NO'
          Title.Alignment = taCenter
          Width = 116
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SLIPFT_NO'
          Title.Alignment = taCenter
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuACCT_CD'
          Title.Alignment = taCenter
          Width = 106
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 566
    Width = 1094
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 902
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnEndClick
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
    object BitBtnPri: TBitBtn
      Left = 12
      Top = 6
      Width = 85
      Height = 30
      Hint = #44144#47000#52376#51221#48372#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnPriClick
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
    object bbt_Excel: TBitBtn
      Left = 97
      Top = 6
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object BitBtnSav: TBitBtn
      Left = 817
      Top = 6
      Width = 85
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnSavClick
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
  end
  object Panel4: TPanel
    Left = 0
    Top = 526
    Width = 1094
    Height = 40
    Align = alBottom
    TabOrder = 2
    object Label4: TLabel
      Left = 27
      Top = 13
      Width = 39
      Height = 12
      Caption = #52509#44148#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 342
      Top = 13
      Width = 52
      Height = 12
      Caption = #44277#44553#44032#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 577
      Top = 13
      Width = 26
      Height = 12
      Caption = #49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 163
      Top = 13
      Width = 39
      Height = 12
      Caption = #50629#52404#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 788
      Top = 13
      Width = 26
      Height = 12
      Caption = #54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object st_TotCnt: TStaticText
      Left = 76
      Top = 10
      Width = 68
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 0
    end
    object st_SupMony: TStaticText
      Left = 402
      Top = 10
      Width = 156
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 1
    end
    object st_Tax: TStaticText
      Left = 611
      Top = 10
      Width = 156
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 2
    end
    object st_VendorCnt: TStaticText
      Left = 208
      Top = 10
      Width = 68
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 3
    end
    object st_Mony: TStaticText
      Left = 822
      Top = 10
      Width = 156
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 4
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 64
    Top = 197
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      ' select a.HOSPI                                    HOSPI,'
      '        a.FIS_YR                                   FIS_YR,'
      '        a.QUARTER                                  QUARTER,'
      '        a.SEQ                                      SEQ,'
      '        a.BOOK_NO                                  BOOK_NO,'
      '        a.SEQNO                                    SEQNO,'
      
        '        (case a.BUY_YN WHEN '#39'1'#39' THEN '#39#47588#52636#39' WHEN '#39'2'#39' THEN '#39#47588#51077#39' els' +
        'e '#39#39' END) BUY_YN,'
      '        a.MTR_CLS_CD                               MTR_CLS_CD,'
      '        a.ISSUE_DTE                                ISSUE_DTE,'
      '        (10 - LEN(CONVERT(VARCHAR, a.SUP_MONY)))   SPACE_CNT,'
      '        a.VENDOR_CD                                VENDOR_CD,'
      '        b.VENDOR_NM                                VENDOR_NM,'
      '        a.TEXT                                     TEXT,'
      '        ISNULL(a.SUP_MONY,0)                       SUP_MONY,'
      '        ISNULL(a.TAX,0)                            TAX,'
      '        ISNULL(a.MONY,0)                           MONY,'
      '        a.COST_UNT                                 COST_UNT,'
      '        c.DEPT_NM                                   DEPT_NM,'
      '        a.TAXBIL_CD                                TAXBIL_CD,'
      '        a.PSLPFT_NO      PSLPFT_NO, '
      '        a.SLIPFT_NO      SLIPFT_NO,'
      
        '        a.ACCT_CD                                  ACCT_CD,     ' +
        '                               '
      '        d.ACCT_NM                                  ACCT_NM,'
      '        '#39#39'                                         FLAG'
      '   from GCTAXBLT a,'
      '       ('
      '         select a.VENDOR_CD,'
      '                a.VENDOR_NM,'
      '                a.BIZSNO,'
      
        '                Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO ACCNO' +
        ','
      '                a.PRESI,'
      '                a.PHONE1'
      
        '           from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST W' +
        'HERE CODEGUBN = '#39'107'#39') b'
      '          where ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '            and a.BNK_CD *= b.CCD'
      '        ) b, CCDEPART c,'
      '        ('
      '             select ACCT_CD, ACCT_NM'
      '              from GCCACCTT'
      '             where IN_ACCT_YN = '#39'Y'#39
      '        ) d'
      '  where a.HOSPI      = '#39'1'#39
      '    and a.FIS_YR     = '#39'2004'#39
      '    and a.QUARTER    = '#39'2'#39
      '    and a.BUY_YN  like  '#39'%'#39
      '    and a.BOOK_NO between 0 AND 9'
      '    and a.SEQNO   between 0 AND 9'
      '    and a.VENDOR_CD *= b.BIZSNO'
      '    AND a.COST_UNT *= c.DEPT_CD'
      '    and a.BOOK_NO    > 0'
      '    and a.SEQNO      > 0'
      
        '    and a.ACCT_CD *= d.ACCT_CD                                  ' +
        '                         '
      '  order by a.BOOK_NO, a.SEQNO, a.BUY_YN')
    Left = 16
    Top = 205
    object CDSet1ELECTTAX_DIV: TStringField
      Alignment = taCenter
      DisplayLabel = #51204#51088#49464#44552#44228#49328#49436#44396#48516
      DisplayWidth = 14
      FieldName = 'ELECTTAX_DIV'
      Size = 14
    end
    object CDSet1BUY_YN: TStringField
      DisplayLabel = #44228#49328#49436#44396#48516
      FieldName = 'BUY_YN'
      Size = 4
    end
    object CDSet1BOOK_NO: TIntegerField
      DisplayLabel = #44428#48264#54840
      FieldName = 'BOOK_NO'
    end
    object CDSet1SEQ: TIntegerField
      DisplayLabel = #48264#54840
      FieldName = 'SEQ'
    end
    object CDSet1LuMTR_CLS_CD: TStringField
      DisplayLabel = #51088#47308#44396#48516#47749
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuMTR_CLS_CD'
      LookupDataSet = GCCmnDMS.CDSet15
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MTR_CLS_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSet1ISSUE_DTE: TStringField
      DisplayLabel = #44160#49688#51068#51088
      FieldName = 'ISSUE_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1VENDOR_CD: TStringField
      DisplayLabel = #49324#50629#51088#48264#54840'('#44060#51064#51452#48124#48264#54840')'
      FieldName = 'VENDOR_CD'
      EditMask = '9999999999999;0;_'
      Size = 13
    end
    object CDSet1LuVENDOR_nm: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_nm'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1TEXT: TStringField
      DisplayLabel = #54408#47749'('#44060#51064#49457#47749')'
      FieldName = 'TEXT'
      Size = 70
    end
    object CDSet1SUP_MONY: TBCDField
      DisplayLabel = #44277#44553#44032#50529
      FieldName = 'SUP_MONY'
      DisplayFormat = '\#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      DisplayFormat = '\#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1MONY: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'MONY'
      DisplayFormat = '\#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #51077#44256#48512#49436
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1DEPT_NM: TStringField
      DisplayLabel = #51077#44256#48512#49436#47749
      FieldName = 'DEPT_NM'
      Size = 50
    end
    object CDSet1PSLPFT_NO: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436#48264#54840
      FieldName = 'PSLPFT_NO'
      Size = 14
    end
    object CDSet1SLIPFT_NO: TStringField
      DisplayLabel = #44208#51032#49436#48264#54840
      FieldName = 'SLIPFT_NO'
      Size = 14
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Visible = False
      Size = 1
    end
    object CDSet1FIS_YR: TStringField
      FieldName = 'FIS_YR'
      Visible = False
      Size = 4
    end
    object CDSet1QUARTER: TStringField
      FieldName = 'QUARTER'
      Visible = False
      Size = 1
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
      Visible = False
    end
    object CDSet1MTR_CLS_CD: TStringField
      FieldName = 'MTR_CLS_CD'
      Visible = False
      Size = 2
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Visible = False
      Size = 40
    end
    object CDSet1SPACE_CNT: TIntegerField
      FieldName = 'SPACE_CNT'
      Visible = False
      DisplayFormat = '#,##0'
    end
    object CDSet1TAXBIL_CD: TStringField
      FieldName = 'TAXBIL_CD'
      Visible = False
      Size = 2
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Visible = False
      Size = 1
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      Size = 100
      Lookup = True
    end
    object CDSet1ACCT_NM2: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
  end
  object CDSetDelta: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select a.HOSPI                                    HOSPI,'
      '        a.FIS_YR                                   FIS_YR,'
      '        a.QUARTER                                  QUARTER,'
      '        a.SEQ                                      SEQ,'
      '        a.BOOK_NO                                  BOOK_NO,'
      '        a.SEQNO                                    SEQNO,'
      
        '        (case a.BUY_YN WHEN '#39'1'#39' THEN '#39#47588#52636#39' WHEN '#39'2'#39' THEN '#39#47588#51077#39' els' +
        'e '#39#39' END) BUY_YN,'
      '        a.MTR_CLS_CD                               MTR_CLS_CD,'
      '        a.ISSUE_DTE                                ISSUE_DTE,'
      '        (10 - LEN(CONVERT(VARCHAR, a.SUP_MONY)))   SPACE_CNT,'
      '        a.VENDOR_CD                                VENDOR_CD,'
      '        b.VENDOR_NM                                VENDOR_NM,'
      '        a.TEXT                                     TEXT,'
      '        ISNULL(a.SUP_MONY,0)                       SUP_MONY,'
      '        ISNULL(a.TAX,0)                            TAX,'
      '        ISNULL(a.MONY,0)                           MONY,'
      '        a.COST_UNT                                 COST_UNT,'
      '        a.TAXBIL_CD                                TAXBIL_CD,'
      '        '#39#39'                                         FLAG'
      '   from GCTAXBLT a,'
      '       ('
      '         select a.VENDOR_CD,'
      '                a.VENDOR_NM,'
      '                a.BIZSNO,'
      
        '                Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO ACCNO' +
        ','
      '                a.PRESI,'
      '                a.PHONE1'
      
        '           from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST W' +
        'HERE CODEGUBN = '#39'107'#39') b'
      '          where ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '            and a.BNK_CD *= b.CCD'
      '        ) b'
      '  where a.HOSPI      = '#39'1'#39
      '    and a.FIS_YR     = '#39'2004'#39
      '    and a.QUARTER    = '#39'2'#39
      '    and a.BUY_YN  like  '#39'%'#39
      '    and a.BOOK_NO between 0 AND 9'
      '    and a.SEQNO   between 0 AND 9'
      '    and a.VENDOR_CD *= b.BIZSNO'
      '    and a.BOOK_NO    > 0'
      '    and a.SEQNO      > 0'
      '  order by a.BOOK_NO, a.SEQNO, a.BUY_YN')
    Left = 90
    Top = 265
    object StringField1: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_nm'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Lookup = True
    end
    object StringField2: TStringField
      DisplayLabel = #51088#47308#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuMTR_CLS_CD'
      LookupDataSet = GCCmnDMS.CDSet15
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MTR_CLS_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object StringField3: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object StringField4: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
    object StringField5: TStringField
      FieldName = 'QUARTER'
      Size = 1
    end
    object IntegerField1: TIntegerField
      FieldName = 'SEQ'
    end
    object IntegerField2: TIntegerField
      FieldName = 'BOOK_NO'
    end
    object IntegerField3: TIntegerField
      FieldName = 'SEQNO'
    end
    object StringField6: TStringField
      FieldName = 'BUY_YN'
      Size = 4
    end
    object StringField7: TStringField
      FieldName = 'MTR_CLS_CD'
      Size = 2
    end
    object StringField8: TStringField
      FieldName = 'ISSUE_DTE'
      Size = 10
    end
    object IntegerField4: TIntegerField
      FieldName = 'SPACE_CNT'
    end
    object StringField9: TStringField
      FieldName = 'VENDOR_CD'
      Size = 13
    end
    object StringField10: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object StringField11: TStringField
      FieldName = 'TEXT'
      Size = 70
    end
    object BCDField1: TBCDField
      FieldName = 'SUP_MONY'
      Precision = 16
      Size = 2
    end
    object BCDField2: TBCDField
      FieldName = 'TAX'
      Precision = 16
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'MONY'
      Precision = 16
      Size = 2
    end
    object StringField12: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object StringField13: TStringField
      FieldName = 'TAXBIL_CD'
      Size = 2
    end
    object StringField14: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
  object CDSetVendor: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select COUNT(*),'
      '        COUNT(DISTINCT a.VENDOR_CD),'
      '        ISNULL(SUM(a.SUP_MONY),0),'
      '        ISNULL(SUM(a.TAX),0),'
      '        ISNULL(SUM(a.MONY), 0)'
      '   from GCTAXBLT a,'
      '       ('
      '         select a.VENDOR_CD,'
      '                a.VENDOR_NM,'
      '                a.BIZSNO,'
      
        '                Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO ACCNO' +
        ','
      '                a.PRESI,'
      '                a.PHONE1'
      
        '           from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST W' +
        'HERE CODEGUBN = '#39'107'#39') b'
      '          where ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '            and a.BNK_CD *= b.CCD'
      '        ) b'
      '  where a.HOSPI      = '#39'1'#39
      '    and a.FIS_YR     = '#39'2004'#39
      '    and a.QUARTER    = '#39'2'#39
      '    and a.BUY_YN  like  '#39'%'#39
      '    and a.BOOK_NO between 00 AND 9'
      '    and a.SEQNO   between 0 AND 9'
      '    and a.VENDOR_CD *= b.BIZSNO'
      '    and a.BOOK_NO    > 0'
      '    and a.SEQNO      > 0')
    Left = 242
    Top = 255
  end
  object CDSetCount: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' select BUY_YN,'
      '        BOOK_NO,'
      '        COUNT(*)  CNT'
      '   from GCTAXBLT'
      '  where HOSPI   = '#39'1'#39
      '    and FIS_YR  = '#39'2004'#39
      '    and QUARTER = '#39'2'#39
      '    and BUY_YN  like '#39'%'#39
      '    and BOOK_NO between 001 and 999'
      '    and SEQNO   between 001 and 999'
      '    and BOOK_NO > 0'
      '    and SEQNO   > 0'
      ' group by BUY_YN, BOOK_NO')
    Left = 158
    Top = 256
    object CDSetCountBUY_YN: TStringField
      FieldName = 'BUY_YN'
      Size = 1
    end
    object CDSetCountBOOK_NO: TIntegerField
      FieldName = 'BOOK_NO'
    end
    object CDSetCountCNT: TIntegerField
      FieldName = 'CNT'
    end
  end
end
