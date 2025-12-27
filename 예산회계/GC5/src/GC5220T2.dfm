object GC5220S2: TGC5220S2
  Left = 146
  Top = 217
  BorderStyle = bsSingle
  Caption = 'GC5220S2 '#49688#51077'/'#51648#52636' '#44208#51032#49436' '#54801#51032' ('#48708#50857#50696#49328')'
  ClientHeight = 541
  ClientWidth = 963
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
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 0
    Top = 244
    Width = 963
    Height = 3
    Cursor = crVSplit
    Align = alBottom
  end
  object Panel9: TPanel
    Left = 0
    Top = 99
    Width = 963
    Height = 145
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 3
    object DBGridEH1: TDBGridEH
      Left = 6
      Top = 6
      Width = 951
      Height = 133
      Align = alClient
      BorderStyle = bsNone
      Color = 14342874
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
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
          FieldName = 'LuCOST_UNT'
          Title.Alignment = taCenter
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 127
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'BUD_DTE'
          Title.Alignment = taCenter
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 93
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'AGRE_FLAG'
          PickList.Strings = (
            '3 '#50696#49328#54801#51032
            '2 '#50696#49328#48152#47140)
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
          ButtonStyle = cbsNone
          FieldName = 'LuAGRE_STEP'
          Title.Alignment = taCenter
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 93
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 97
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'BUD_REQ_NO'
          Title.Alignment = taCenter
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
          FieldName = 'ACCT_NM'
          Title.Alignment = taCenter
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 161
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'TOT_MONY'
          Title.Alignment = taCenter
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 153
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 963
    Height = 99
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label7: TLabel
      Left = 168
      Top = 18
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label2: TLabel
      Left = 299
      Top = 10
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label3: TLabel
      Left = 590
      Top = 21
      Width = 48
      Height = 12
      Caption = #44208#51032#49436'No'
    end
    object Label1: TLabel
      Left = 299
      Top = 32
      Width = 24
      Height = 12
      Caption = #44228#51221
    end
    object Label5: TLabel
      Left = 9
      Top = 58
      Width = 52
      Height = 12
      Caption = #54801#51032#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtp_From: TDateTimePicker
      Left = 83
      Top = 14
      Width = 85
      Height = 20
      Date = 36136.666351041670000000
      Time = 36136.666351041670000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_FromChange
    end
    object dtp_To: TDateTimePicker
      Left = 184
      Top = 14
      Width = 84
      Height = 20
      Date = 36137.444003240740000000
      Time = 36137.444003240740000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = dtp_ToChange
    end
    object ed_Dept: TEdit
      Left = 326
      Top = 6
      Width = 48
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_Dept: TDBLookupComboBox
      Left = 375
      Top = 6
      Width = 181
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_DeptClick
    end
    object med_slpno: TMaskEdit
      Left = 644
      Top = 17
      Width = 95
      Height = 20
      EditMask = '########-#-###;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 14
      TabOrder = 4
    end
    object bbt_Select1: TBitBtn
      Left = 750
      Top = 11
      Width = 100
      Height = 35
      Hint = #51312#44148#50640' '#47582#45716' '#48120#52376#47532#45236#50669#51012' '#51312#54924#54633#45768#45796'.'
      Caption = #48120#54801#51032
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbt_Select1Click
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
    object bbt_Select2: TBitBtn
      Left = 849
      Top = 11
      Width = 100
      Height = 35
      Hint = #51312#44148#50640' '#47582#45716' '#54633#51032#45236#50669#51012'  '#51312#54924#54633#45768#45796'.'
      Caption = #54801#51032
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      OnClick = bbt_Select1Click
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
      Left = 557
      Top = 5
      Width = 24
      Height = 21
      TabOrder = 7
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
    object cbx_FIS_DTE: TCheckBox
      Left = 7
      Top = 6
      Width = 67
      Height = 13
      Caption = #44208#51032#51068#51088
      Checked = True
      State = cbChecked
      TabOrder = 8
    end
    object cbx_BUD_DTE: TCheckBox
      Left = 7
      Top = 19
      Width = 67
      Height = 13
      Caption = #54633#51032#51068#51088
      TabOrder = 9
    end
    object cbx_REG_DTE: TCheckBox
      Left = 7
      Top = 32
      Width = 67
      Height = 13
      Caption = #46321#47197#51068#51088
      TabOrder = 10
    end
    object bbtnDateSelector: TBitBtn
      Left = 270
      Top = 14
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnClick = bbtnDateSelectorClick
    end
    object dbed_acct: TEdit
      Left = 326
      Top = 28
      Width = 48
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
      OnChange = dbed_acctChange
    end
    object dblcombx_Acct: TDBLookupComboBox
      Left = 375
      Top = 28
      Width = 181
      Height = 20
      BiDiMode = bdLeftToRight
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DSACBUD
      ParentBiDiMode = False
      TabOrder = 13
      OnClick = dblcombx_AcctClick
      OnKeyDown = dblcombx_AcctKeyDown
    end
    object BitBtn5: TBitBtn
      Left = 557
      Top = 26
      Width = 24
      Height = 22
      TabOrder = 14
      OnClick = BitBtn5Click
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
    object dtp_BudDte: TDateTimePicker
      Left = 8
      Top = 71
      Width = 98
      Height = 20
      Date = 36303.718518865740000000
      Time = 36303.718518865740000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 15
    end
    object Panel2: TPanel
      Left = 535
      Top = 54
      Width = 425
      Height = 40
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 16
      object Label11: TLabel
        Left = 168
        Top = 4
        Width = 125
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #52628#49328#50529
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label12: TLabel
        Left = 41
        Top = 4
        Width = 125
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #50696#49328#49444#51221
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label13: TLabel
        Left = 295
        Top = 5
        Width = 125
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #52628#49328#51092#50529
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label6: TLabel
        Left = 7
        Top = 7
        Width = 33
        Height = 28
        AutoSize = False
        Caption = #48516#44592' '#54788#54889
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 39168
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        WordWrap = True
      end
      object sttxt_QRslt: TStaticText
        Left = 295
        Top = 18
        Width = 125
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnMouseMove = getKorNumberHint
      end
      object sttxt_QEst1: TStaticText
        Left = 168
        Top = 18
        Width = 125
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnMouseMove = getKorNumberHint
      end
      object sttxt_QBud: TStaticText
        Left = 41
        Top = 18
        Width = 125
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnMouseMove = getKorNumberHint
      end
    end
    object Panel4: TPanel
      Left = 110
      Top = 54
      Width = 425
      Height = 40
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 17
      object Label17: TLabel
        Left = 7
        Top = 7
        Width = 33
        Height = 28
        AutoSize = False
        Caption = #50672#44036' '#54788#54889
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 16729670
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        WordWrap = True
      end
      object Label16: TLabel
        Left = 168
        Top = 4
        Width = 125
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #52628#49328#50529
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label9: TLabel
        Left = 41
        Top = 4
        Width = 125
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #50696#49328#49444#51221
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label4: TLabel
        Left = 295
        Top = 5
        Width = 125
        Height = 12
        Alignment = taCenter
        AutoSize = False
        Caption = #52628#49328#51092#50529
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object sttxt_YrBud: TStaticText
        Left = 41
        Top = 18
        Width = 125
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnMouseMove = getKorNumberHint
      end
      object sttxt_YrEst1: TStaticText
        Left = 168
        Top = 18
        Width = 125
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnMouseMove = getKorNumberHint
      end
      object sttxt_YrRslt: TStaticText
        Left = 295
        Top = 18
        Width = 125
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnMouseMove = getKorNumberHint
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 498
    Width = 963
    Height = 43
    Align = alBottom
    TabOrder = 1
    object bbt_Print1: TBitBtn
      Left = 11
      Top = 4
      Width = 126
      Height = 35
      Caption = #44288#47532#48512#52636#47141'(&P)'
      TabOrder = 0
      OnClick = bbt_Print1Click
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
      Left = 872
      Top = 4
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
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
      Left = 139
      Top = 4
      Width = 126
      Height = 35
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109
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
  end
  object pn_data: TPanel
    Left = 0
    Top = 247
    Width = 963
    Height = 251
    Align = alBottom
    TabOrder = 2
    OnResize = pn_dataResize
    object DBCtrlGrid1: TDBCtrlGrid
      Left = 1
      Top = 37
      Width = 961
      Height = 213
      Hint = '1'
      Align = alClient
      AllowDelete = False
      AllowInsert = False
      DataSource = DS2
      PanelHeight = 42
      PanelWidth = 944
      TabOrder = 1
      RowCount = 5
      SelectedColor = 15395543
      OnKeyDown = DBCtrlGrid1KeyDown
      object Panel10: TPanel
        Left = 0
        Top = 0
        Width = 944
        Height = 20
        Align = alClient
        BevelOuter = bvNone
        ParentColor = True
        TabOrder = 0
        object Panel12: TPanel
          Left = 0
          Top = 0
          Width = 50
          Height = 20
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 0
          object DBText13: TDBText
            Left = 4
            Top = 4
            Width = 42
            Height = 12
            Align = alClient
            Alignment = taRightJustify
            DataField = 'CaRecNo'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnClick = DBText13Click
          end
          object DBCheckBox1: TDBCheckBox
            Left = 5
            Top = 4
            Width = 14
            Height = 17
            DataField = 'caAgreNo'
            DataSource = DS2
            ReadOnly = True
            TabOrder = 0
            ValueChecked = 'Y'
            ValueUnchecked = 'N'
          end
        end
        object Panel22: TPanel
          Left = 50
          Top = 0
          Width = 62
          Height = 20
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 1
          object DBText1: TDBText
            Left = 4
            Top = 4
            Width = 54
            Height = 12
            Align = alClient
            DataField = 'ACCT_CD'
            DataSource = DS2
            Transparent = True
            WordWrap = True
          end
        end
        object Panel23: TPanel
          Left = 112
          Top = 0
          Width = 126
          Height = 20
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 2
          object DBText2: TDBText
            Left = 4
            Top = 4
            Width = 118
            Height = 12
            Align = alClient
            DataField = 'ACCT_NM'
            DataSource = DS2
            ParentShowHint = False
            Transparent = True
            ShowHint = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel24: TPanel
          Left = 238
          Top = 0
          Width = 70
          Height = 20
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 3
          object DBText3: TDBText
            Left = 4
            Top = 4
            Width = 62
            Height = 12
            Align = alClient
            DataField = 'VENDOR'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel25: TPanel
          Left = 308
          Top = 0
          Width = 260
          Height = 20
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 4
          object DBText4: TDBText
            Left = 4
            Top = 4
            Width = 252
            Height = 12
            Align = alClient
            DataField = 'LuVENDOR'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel26: TPanel
          Left = 568
          Top = 0
          Width = 376
          Height = 20
          Align = alClient
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 5
          object DBText5: TDBText
            Left = 4
            Top = 4
            Width = 368
            Height = 12
            Align = alClient
            DataField = 'TITLE'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
      end
      object Panel11: TPanel
        Left = 0
        Top = 20
        Width = 944
        Height = 22
        Align = alBottom
        BevelOuter = bvNone
        ParentColor = True
        TabOrder = 1
        object Panel27: TPanel
          Left = 0
          Top = 0
          Width = 50
          Height = 22
          Align = alLeft
          BevelInner = bvRaised
          BevelOuter = bvNone
          BorderWidth = 4
          ParentColor = True
          TabOrder = 0
          object modify: TDBImage
            Left = 5
            Top = 5
            Width = 40
            Height = 12
            Cursor = crHandPoint
            Hint = #44288#47144' '#44208#51032#49436#47484' '#51312#54924#54633#45768#45796'.'
            Align = alClient
            Color = 11579647
            Ctl3D = True
            DataSource = DS2
            Font.Charset = HANGEUL_CHARSET
            Font.Color = 11579647
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentCtl3D = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = modifyClick
          end
        end
        object Panel28: TPanel
          Left = 50
          Top = 0
          Width = 131
          Height = 22
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 1
          object DBText6: TDBText
            Left = 4
            Top = 4
            Width = 123
            Height = 14
            Align = alClient
            Alignment = taRightJustify
            DataField = 'ESTI_MONY'
            DataSource = DS2
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel29: TPanel
          Left = 181
          Top = 0
          Width = 127
          Height = 22
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 2
          object DBText7: TDBText
            Left = 4
            Top = 4
            Width = 119
            Height = 14
            Align = alClient
            Alignment = taRightJustify
            DataField = 'CaYR_BUD'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel30: TPanel
          Left = 308
          Top = 0
          Width = 130
          Height = 22
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 3
          object DBText8: TDBText
            Left = 4
            Top = 4
            Width = 122
            Height = 14
            Align = alClient
            Alignment = taRightJustify
            DataField = 'CaYR_ESTI'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel31: TPanel
          Left = 438
          Top = 0
          Width = 130
          Height = 22
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 4
          object DBText9: TDBText
            Left = 4
            Top = 4
            Width = 122
            Height = 14
            Align = alClient
            Alignment = taRightJustify
            DataField = 'CaYR_RSLT'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel32: TPanel
          Left = 568
          Top = 0
          Width = 130
          Height = 22
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 5
          object DBText10: TDBText
            Left = 4
            Top = 4
            Width = 122
            Height = 14
            Align = alClient
            Alignment = taRightJustify
            DataField = 'CaQ_BUD'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel33: TPanel
          Left = 698
          Top = 0
          Width = 130
          Height = 22
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 6
          object DBText11: TDBText
            Left = 4
            Top = 4
            Width = 122
            Height = 14
            Align = alClient
            Alignment = taRightJustify
            DataField = 'CaQ_ESTI'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
        object Panel34: TPanel
          Left = 828
          Top = 0
          Width = 161
          Height = 22
          Align = alLeft
          BevelOuter = bvLowered
          BorderWidth = 3
          ParentColor = True
          TabOrder = 7
          object DBText12: TDBText
            Left = 4
            Top = 4
            Width = 153
            Height = 14
            Align = alClient
            Alignment = taRightJustify
            DataField = 'CaQ_RSLT'
            DataSource = DS2
            Transparent = True
            WordWrap = True
            OnMouseMove = resetDBTextHint
          end
        end
      end
    end
    object Panel5: TPanel
      Left = 1
      Top = 1
      Width = 961
      Height = 36
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel5'
      TabOrder = 0
      object Panel8: TPanel
        Left = 309
        Top = 1
        Width = 260
        Height = 18
        Caption = #44144#47000#52376#47749
        Color = 14342874
        TabOrder = 2
      end
      object Panel6: TPanel
        Left = 51
        Top = 1
        Width = 188
        Height = 18
        Caption = #44228#51221#44284#47785
        Color = 14342874
        TabOrder = 0
      end
      object Panel7: TPanel
        Left = 239
        Top = 1
        Width = 70
        Height = 18
        Caption = #52292#51452
        Color = 14342874
        TabOrder = 1
      end
      object Panel13: TPanel
        Left = 51
        Top = 19
        Width = 130
        Height = 17
        Caption = #44552#50529
        Color = 14342874
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object Panel14: TPanel
        Left = 2
        Top = 1
        Width = 49
        Height = 35
        Caption = #49692#48264
        Color = 14342874
        TabOrder = 4
      end
      object Panel16: TPanel
        Left = 181
        Top = 19
        Width = 128
        Height = 17
        Caption = #50672#44036#49444#51221#50529
        Color = 14342874
        TabOrder = 6
      end
      object Panel17: TPanel
        Left = 309
        Top = 19
        Width = 130
        Height = 17
        Caption = #50672#44036#52628#49328#50529
        Color = 14342874
        TabOrder = 7
      end
      object Panel18: TPanel
        Left = 439
        Top = 19
        Width = 130
        Height = 17
        Caption = #50672#44036#52628#49328#51092#50529
        Color = 14342874
        TabOrder = 8
      end
      object Panel19: TPanel
        Left = 828
        Top = 19
        Width = 161
        Height = 17
        Caption = #48516#44592#52628#49328#51092#50529
        Color = 14342874
        TabOrder = 9
      end
      object Panel20: TPanel
        Left = 698
        Top = 19
        Width = 130
        Height = 17
        Caption = #48516#44592#52628#49328#50529
        Color = 14342874
        TabOrder = 10
      end
      object Panel21: TPanel
        Left = 569
        Top = 19
        Width = 129
        Height = 17
        Caption = #48516#44592#49444#51221#50529
        Color = 14342874
        TabOrder = 11
      end
      object Panel15: TPanel
        Left = 569
        Top = 1
        Width = 420
        Height = 18
        Caption = #51201'   '#50836
        Color = 14342874
        TabOrder = 5
      end
    end
    object DBLCBX_ACCT: TDBLookupComboBox
      Left = 52
      Top = 38
      Width = 62
      Height = 18
      BevelEdges = []
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      DataField = 'ACCT_CD'
      DataSource = DS2
      DropDownRows = 15
      DropDownWidth = 200
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_CD;ACCT_NM'
      ListSource = DSAC
      ParentCtl3D = False
      TabOrder = 2
      Visible = False
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 88
    Top = 155
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 169
    Top = 155
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    BeforeInsert = CDSet1BeforeInsert
    AfterScroll = CDSet1AfterScroll
    Parameters = <>
    SQL.Strings = (
      
        'SELECT  A.SLP_ACT_CD                                        AGRE' +
        '_STEP,'
      '            CASE A.SLP_ACT_CD WHEN '#39'1'#39' THEN '#39#39
      '                              WHEN '#39'2'#39' THEN '#39'2 '#50696#49328#48152#47140#39
      
        '                                         ELSE '#39'3 '#50696#49328#54801#51032#39' END    AG' +
        'RE_FLAG,'
      
        '            SUBSTRING(A.BUD_AGRE_NO,1,8)                        ' +
        'BUD_DTE  ,'
      
        '            A.FIS_DTE                                           ' +
        'FIS_DTE  ,'
      
        '            A.REGDTE                                            ' +
        'REGDTE   ,'
      
        '            A.SLP_CD                                            ' +
        'SLP_CD,'
      
        '            A.SEQNO                                             ' +
        'SEQNO,'
      
        '            A.FIS_DTE + A.SLP_CD + A.SEQNO                      ' +
        'BUD_REQ_NO,'
      
        '            A.FIS_DTE + A.SLP_CD + A.BIL_NO                     ' +
        ' BUD_REQ_NO2,'
      
        '            A.COST_UNT                                          ' +
        ' COST_UNT,'
      
        '            A.DEPT_CD                                           ' +
        'DEPT_CD    ,'
      '            CASE COUNT(*) WHEN 1 THEN MAX(B.ACCT_NM)'
      
        '                                 ELSE MAX(B.ACCT_NM) + '#39#50808#39' + CON' +
        'VERT(VARCHAR(3), COUNT(*) -1) + '#39#44148#39' END  ACCT_NM,'
      
        '           SUM(ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY,0))         ' +
        'TOT_MONY'
      '     FROM GCPSLPFT   A,   GCCACCTT B'
      '    WHERE 1=0'
      
        ' GROUP BY A.FIS_DTE, A.REGDTE, SUBSTRING(A.BUD_AGRE_NO,1,8), A.F' +
        'IS_DTE + A.SLP_CD + A.SEQNO, A.SLP_CD, A.SEQNO, A.DEPT_CD,A.SLP_' +
        'ACT_CD')
    Left = 55
    Top = 155
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #49888#52397#48512#49436
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      ReadOnly = True
      Size = 50
      Lookup = True
    end
    object CDSet1BUD_DTE: TStringField
      DisplayLabel = #54801#51032#51068#51088
      FieldName = 'BUD_DTE'
      EditMask = '####-##-##;0;_'
    end
    object CDSet1AGRE_FLAG: TStringField
      DisplayLabel = #54801#51032#50668#48512
      FieldName = 'AGRE_FLAG'
      OnChange = CDSet1AGRE_FLAGChange
    end
    object CDSet1LuAGRE_STEP: TStringField
      DisplayLabel = #51204#54364#45800#44228
      FieldKind = fkLookup
      FieldName = 'LuAGRE_STEP'
      LookupDataSet = GC7DMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'AGRE_STEP'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1FIS_DTE: TStringField
      DisplayLabel = #51648#52636#50696#51221#51068
      FieldName = 'FIS_DTE'
      ReadOnly = True
      EditMask = '####-##-##;0;_'
    end
    object CDSet1BUD_REQ_NO: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436' '#48264#54840
      DisplayWidth = 20
      FieldName = 'BUD_REQ_NO'
      ReadOnly = True
      EditMask = '########-#-###;0;_'
    end
    object CDSet1ACCT_NM: TStringField
      DisplayLabel = #44228#51221#47749
      FieldName = 'ACCT_NM'
      Size = 38
    end
    object CDSet1TOT_MONY: TFloatField
      DisplayLabel = #44552#50529
      FieldName = 'TOT_MONY'
      ReadOnly = True
      currency = True
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #49888#52397#48512#49436
      FieldName = 'COST_UNT'
      ReadOnly = True
    end
    object CDSet1AGRE_STEP: TStringField
      FieldName = 'AGRE_STEP'
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1BUD_REQ_NO2: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436' '#48264#54840
      DisplayWidth = 20
      FieldName = 'BUD_REQ_NO2'
      ReadOnly = True
      EditMask = '########-#-###;0;_'
    end
  end
  object CDSet2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSet2AfterOpen
    BeforeClose = CDSet2BeforeClose
    AfterScroll = CDSet2AfterScroll
    OnCalcFields = CDSet2CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT A.FIS_DTE                  BUD_DTE , '
      'SUBSTRING(A.FIS_DTE,1,4)   FIS_YR  ,'
      'A.COST_UNT                 COST_UNT, '
      'B.BUD_CD                   BUD_CD  ,   '
      'A.ACCT_CD,'
      'B.ACCT_NM                  ACCT_NM , '
      'ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY, 0)     ESTI_MONY, '
      'A.SLP_ACT_CD               AGRE_STEP,                   '
      '0                          AGRENO   ,                '
      'A.VENDOR                   VENDOR   ,          '
      'A.TITLE                    TITLE           ,           '
      'A.REGDTE                   REGDTE   ,      '
      'A.SLP_CD                   SLP_CD   ,       '
      'A.SEQNO                    SEQNO    ,       '
      'A.ROWNO                    ROWNO,'
      #39'Y'#39' caAgreNo'
      'FROM  GCPSLPFT A, GCCACCTT B '
      'where 1=0')
    Left = 137
    Top = 155
    object CDSet2BUD_DTE: TStringField
      FieldName = 'BUD_DTE'
      Size = 211
    end
    object CDSet2FIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 211
    end
    object CDSet2COST_UNT: TStringField
      FieldName = 'COST_UNT'
    end
    object CDSet2BUD_CD: TStringField
      FieldName = 'BUD_CD'
    end
    object CDSet2TITLE: TStringField
      FieldName = 'TITLE'
      Size = 50
    end
    object CDSet2ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      OnChange = CDSet2ACCT_CDChange
    end
    object CDSet2ESTI_MONY: TFloatField
      FieldName = 'ESTI_MONY'
      currency = True
    end
    object CDSet2AGRE_STEP: TStringField
      FieldName = 'AGRE_STEP'
    end
    object CDSet2AGRENO: TIntegerField
      FieldName = 'AGRENO'
    end
    object CDSet2ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
    end
    object CDSet2VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet2LuVENDOR: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVENDOR'
      LookupDataSet = GC7DMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet2CaRecNo: TIntegerField
      DisplayLabel = 'NO'
      FieldKind = fkCalculated
      FieldName = 'CaRecNo'
      Calculated = True
    end
    object CDSet2CaYR_BUD: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaYR_BUD'
      DisplayFormat = '\#,##0;\-#,##0'
      Calculated = True
    end
    object CDSet2CaYR_ESTI: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaYR_ESTI'
      DisplayFormat = '\#,##0;\-#,##0'
      Calculated = True
    end
    object CDSet2CaYR_RSLT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaYR_RSLT'
      DisplayFormat = '\#,##0;\-#,##0'
      Calculated = True
    end
    object CDSet2CaQ_RSLT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaQ_RSLT'
      DisplayFormat = '\#,##0;\-#,##0'
      Calculated = True
    end
    object CDSet2CaQ_ESTI: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaQ_ESTI'
      DisplayFormat = '\#,##0;\-#,##0'
      Calculated = True
    end
    object CDSet2CaQ_BUD: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaQ_BUD'
      DisplayFormat = '\#,##0;\-#,##0'
      Calculated = True
    end
    object CDSet2REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet2SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet2SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet2ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet2caAgreNo: TStringField
      FieldName = 'caAgreNo'
      Size = 1
    end
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ACCT_BLN, ACCT_CD, ACCT_NM, '
      
        '            LEFT(ACCT_CD+'#39'    '#39',8) + ACCT_NM ACCT_CDNM, LEVL, BU' +
        'D_CD'
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'AND BUD_CD >= '#39'1'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL')
    Left = 236
    Top = 155
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 269
    Top = 155
  end
end
