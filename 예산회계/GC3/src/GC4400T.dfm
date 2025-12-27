object GC4400S: TGC4400S
  Left = 8
  Top = 62
  BorderStyle = bsSingle
  Caption = 'GC4400S  '#44144#47000#52376#48324#54788#54889' '#51312#54924
  ClientHeight = 600
  ClientWidth = 1000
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
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1000
    Height = 41
    Align = alTop
    FullRepaint = False
    TabOrder = 0
    object Label1: TLabel
      Left = 43
      Top = 13
      Width = 42
      Height = 13
      Caption = #49324#50629#51109
    end
    object Label2: TLabel
      Left = 447
      Top = 13
      Width = 28
      Height = 13
      Caption = #48516#44592
    end
    object Label5: TLabel
      Left = 304
      Top = 13
      Width = 56
      Height = 13
      Caption = #54924#44228#45380#46020
    end
    object Label3: TLabel
      Left = 550
      Top = 13
      Width = 56
      Height = 13
      Caption = #44144' '#47000' '#52376
    end
    object UpDown1: TUpDown
      Left = 429
      Top = 10
      Width = 12
      Height = 21
      Associate = Med_Quarter
      Min = 1
      Max = 4
      Position = 1
      TabOrder = 0
    end
    object DBCHospi: TDBLookupComboBox
      Left = 89
      Top = 10
      Width = 150
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 1
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Med_FisYr: TMaskEdit
      Left = 363
      Top = 10
      Width = 41
      Height = 21
      EditMask = '9999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object Med_Quarter: TEdit
      Left = 404
      Top = 10
      Width = 25
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 3
      Text = '1'
      OnKeyPress = EnterKeyPress
    end
    object Med_Vendor: TMaskEdit
      Left = 610
      Top = 10
      Width = 92
      Height = 21
      EditMask = '999-99-99999;0;'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 12
      TabOrder = 4
      OnChange = Med_VendorChange
      OnKeyPress = EnterKeyPress
    end
    object DBCVendor: TDBLookupComboBox
      Left = 702
      Top = 10
      Width = 140
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'BIZSNO'
      ListField = 'VENDOR_NM'
      ListSource = GCCmnDMS.DSVC
      TabOrder = 5
      OnClick = DBCVendorClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 905
      Top = 6
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 1000
    Height = 478
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 998
      Height = 476
      TabStop = False
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'BOOK_NO'
          Title.Alignment = taCenter
          Title.Caption = #44428#48264#54840
          Width = 44
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #48264#54840
          Width = 32
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuMTR_CLS_CD'
          Title.Alignment = taCenter
          Width = 58
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ISSUE_DTE'
          Title.Alignment = taCenter
          Title.Caption = #44160#49688#51068#51088
          Width = 78
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_CD'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51088#46321#47197#48264#54840
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_NM'
          Title.Alignment = taCenter
          Title.Caption = #49345' '#54840
          Width = 162
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TEXT'
          Title.Alignment = taCenter
          Title.Caption = #54408' '#47749
          Width = 175
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SUP_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44277#44553#44032#50529
          Width = 111
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TAX'
          Title.Alignment = taCenter
          Title.Caption = #49464#50529
          Width = 86
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 110
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 559
    Width = 1000
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 905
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
    object bbt_Excel: TBitBtn
      Left = 10
      Top = 6
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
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
  object Panel4: TPanel
    Left = 0
    Top = 519
    Width = 1000
    Height = 40
    Align = alBottom
    Caption = 'Panel4'
    TabOrder = 3
    object Label4: TLabel
      Left = 27
      Top = 13
      Width = 45
      Height = 13
      Caption = #52509#44148#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 342
      Top = 13
      Width = 60
      Height = 13
      Caption = #44277#44553#44032#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 577
      Top = 13
      Width = 30
      Height = 13
      Caption = #49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 788
      Top = 13
      Width = 30
      Height = 13
      Caption = #54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 163
      Top = 13
      Width = 45
      Height = 13
      Caption = #50629#52404#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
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
      TabOrder = 3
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
      TabOrder = 4
    end
  end
  object DS1: TDataSource
    AutoEdit = False
    DataSet = CDSet1
    Left = 64
    Top = 121
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select /*+ rule */'
      '        a.BOOK_NO       BOOK_NO,    '
      '        a.SEQNO         SEQNO,'
      '        a.MTR_CLS_CD        MTR_CLS_CD,'
      '        a.ISSUE_DTE     ISSUE_DTE,  '
      '        a.TEXT          TEXT,'
      '        a.SUP_MONY      SUP_MONY,   '
      '        a.TAX           TAX,'
      '        a.MONY          MONY,'
      '        a.COST_UNT      COST_UNT,'
      '        a.VENDOR_CD     VENDOR_CD,'
      '        b.VENDOR_NM     VENDOR_NM'
      '   from GCTAXBLT a, '
      '        ('
      '          select a.VENDOR_CD, '
      '                 a.VENDOR_NM, '
      '                 a.BIZSNO, '
      
        '                 Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   AC' +
        'CNO, '
      '                 a.PRESI, '
      '                 a.PHONE1'
      
        '            from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST ' +
        'WHERE CODEGUBN = '#39'107'#39') b'
      '           where ISNULL(a.VALID, '#39'Y'#39') != '#39'N'#39
      '             and a.BNK_CD *= b.CCD'
      '        ) b'
      '  where a.HOSPI      = '#39'1'#39
      '    and a.FIS_YR     = '#39'2004'#39
      '    and a.QUARTER    = '#39'2'#39
      '    and a.VENDOR_CD like rtrim('#39#39') + '#39'%'#39
      '    and a.VENDOR_CD *= b.BIZSNO'
      '    and a.BOOK_NO    > 0'
      '    and a.SEQNO      > 0'
      '  order by a.BOOK_NO, a.SEQNO, a.BUY_YN, a.ISSUE_DTE')
    Left = 48
    Top = 121
    object CDSet1LuMTR_CLS_CD: TStringField
      Alignment = taCenter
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
    object CDSet1BOOK_NO: TIntegerField
      FieldName = 'BOOK_NO'
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet1MTR_CLS_CD: TStringField
      FieldName = 'MTR_CLS_CD'
      Size = 2
    end
    object CDSet1ISSUE_DTE: TStringField
      FieldName = 'ISSUE_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 70
    end
    object CDSet1SUP_MONY: TBCDField
      FieldName = 'SUP_MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX: TBCDField
      FieldName = 'TAX'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      EditMask = '999-99-99999;0;_'
      Size = 10
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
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
    Left = 48
    Top = 153
  end
end
