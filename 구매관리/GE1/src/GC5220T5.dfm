object GC5220S5: TGC5220S5
  Left = 12
  Top = 103
  BorderStyle = bsSingle
  Caption = 'GC5220S5 '#50696#49328#51665#54665#45236#50669
  ClientHeight = 574
  ClientWidth = 1001
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 61
    Width = 1001
    Height = 472
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'ACCT_CD'
        Width = 44
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'ACCT_NM'
        Title.Alignment = taCenter
        Title.Caption = #44228#51221#44284#47785
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 114
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'LuCOST_UNT'
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Q_BASE'
        Title.Alignment = taCenter
        Title.Caption = #50696#49328#50529
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Q_ESTI_MONY'
        Title.Alignment = taCenter
        Title.Caption = #52628#49328#50529
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Q_USED_MONY'
        Title.Alignment = taCenter
        Title.Caption = #51665#54665#50529
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CaJAN1'
        Title.Alignment = taCenter
        Title.Caption = #51092#50529
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CaJAN2'
        Title.Alignment = taCenter
        Title.Caption = #51088
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'YR_BASE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ESTI_MONY'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USED_MONY'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CaJAN3'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CaJAN4'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -37
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 73
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1001
    Height = 61
    Align = alTop
    Caption = ' '
    TabOrder = 1
    object Label1: TLabel
      Left = 10
      Top = 11
      Width = 28
      Height = 13
      Caption = #51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 133
      Top = 12
      Width = 21
      Height = 13
      Caption = ' - '
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 297
      Top = 11
      Width = 28
      Height = 13
      Caption = #48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 269
      Top = 37
      Width = 56
      Height = 13
      Caption = #44228#51221#44284#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 654
      Top = 11
      Width = 28
      Height = 13
      Caption = #54200#49457
    end
    object bbt_select: TBitBtn
      Left = 908
      Top = 5
      Width = 85
      Height = 30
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
      TabOrder = 0
      OnClick = bbt_selectClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object dtp_From: TDateTimePicker
      Left = 42
      Top = 8
      Width = 97
      Height = 21
      Date = 36136.666351041670000000
      Time = 36136.666351041670000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object dtp_To: TDateTimePicker
      Left = 150
      Top = 8
      Width = 97
      Height = 21
      Date = 36137.444003240740000000
      Time = 36137.444003240740000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 2
    end
    object ed_Dept: TEdit
      Left = 327
      Top = 8
      Width = 51
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 3
      OnChange = ed_DeptChange
    end
    object dblcombx_Dept: TDBLookupComboBox
      Left = 378
      Top = 8
      Width = 220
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
      TabOrder = 4
      OnClick = dblcombx_DeptClick
    end
    object ed_Acct: TEdit
      Left = 327
      Top = 32
      Width = 51
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
      OnChange = ed_AcctChange
    end
    object dblcombx_Acct: TDBLookupComboBox
      Left = 378
      Top = 32
      Width = 220
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = DSAC
      ParentFont = False
      TabOrder = 6
      OnClick = dblcombx_AcctClick
    end
    object BitBtn1: TBitBtn
      Left = 597
      Top = 8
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
    object BitBtn2: TBitBtn
      Left = 597
      Top = 32
      Width = 24
      Height = 21
      TabOrder = 8
      OnClick = BitBtn2Click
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
    object dblcombx_Bud_Cd: TDBLookupComboBox
      Left = 684
      Top = 8
      Width = 92
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS03
      TabOrder = 9
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 533
    Width = 1001
    Height = 41
    Align = alBottom
    Caption = ' '
    TabOrder = 2
    object bbt_Exit: TBitBtn
      Left = 908
      Top = 6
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
      TabOrder = 0
      OnClick = bbt_ExitClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        1800000000003804000000000000000000000000000000000000BFBFBFBFBFBF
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
    object bbt_print: TBitBtn
      Left = 11
      Top = 6
      Width = 102
      Height = 30
      Caption = #52636#47141'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_printClick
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
  end
  object Memo1: TMemo
    Left = 736
    Top = 392
    Width = 225
    Height = 121
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object Panel3: TPanel
    Left = 14
    Top = 63
    Width = 159
    Height = 41
    Caption = #44228#51221#44284#47785
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object Panel4: TPanel
    Left = 244
    Top = 63
    Width = 369
    Height = 21
    Caption = #50900'   '#51665'  '#54665'  '#49892'  '#51201
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
  end
  object Panel5: TPanel
    Left = 244
    Top = 84
    Width = 73
    Height = 20
    Caption = #50696#49328#50529
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
  end
  object Panel7: TPanel
    Left = 318
    Top = 84
    Width = 73
    Height = 20
    Caption = #52628#49328#50529
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
  end
  object Panel6: TPanel
    Left = 392
    Top = 84
    Width = 73
    Height = 20
    Caption = #51665#54665#50529
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
  end
  object Panel8: TPanel
    Left = 466
    Top = 84
    Width = 73
    Height = 20
    Caption = #51092#50529'1'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
  end
  object Panel9: TPanel
    Left = 540
    Top = 84
    Width = 73
    Height = 20
    Caption = #51092#50529'2'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
  end
  object Panel10: TPanel
    Left = 614
    Top = 63
    Width = 369
    Height = 21
    Caption = #45572'     '#44228
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 11
  end
  object Panel11: TPanel
    Left = 614
    Top = 84
    Width = 73
    Height = 20
    Caption = #50696#49328#50529
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
  end
  object Panel12: TPanel
    Left = 688
    Top = 84
    Width = 73
    Height = 20
    Caption = #52628#49328#50529
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 13
  end
  object Panel13: TPanel
    Left = 762
    Top = 84
    Width = 73
    Height = 20
    Caption = #51665#54665#50529
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 14
  end
  object Panel14: TPanel
    Left = 836
    Top = 84
    Width = 73
    Height = 20
    Caption = #51092#50529'1'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 15
  end
  object Panel15: TPanel
    Left = 910
    Top = 84
    Width = 73
    Height = 20
    Caption = #51092#50529'2'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 16
  end
  object Panel16: TPanel
    Left = 174
    Top = 63
    Width = 69
    Height = 41
    Caption = #48512#49436#47749
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 17
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 328
    Top = 216
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      ' SELECT E.ACCT_CD                           ACCT_CD   ,'
      '        E.ACCT_NM                           ACCT_NM  ,'
      '        A.COST_UNT                          COST_UNT  ,'
      '        FLOOR(ISNULL(A.YR_BASE,0)/1000)     YR_BASE   ,'
      '        FLOOR(ISNULL(B.Q_BASE,0)/1000)      Q_BASE ,'
      '        FLOOR(ISNULL(C.ESTI_MONY,0)/1000)   ESTI_MONY   ,'
      '        FLOOR(ISNULL(C.USED_MONY,0)/1000)   USED_MONY   ,'
      '        FLOOR(ISNULL(D.ESTI_MONY,0)/1000)   Q_ESTI_MONY   ,'
      '        FLOOR(ISNULL(D.USED_MONY,0)/1000)   Q_USED_MONY'
      '   FROM GCCACCTT E,'
      '        ( SELECT ACCT_CD'
      '               , COST_UNT'
      '               , ISNULL(SUM(BASE_BUD),0)  YR_BASE'
      '            FROM GCBGEXTT'
      '           WHERE FIS_YR     = '#39'2004'#39
      '             AND COST_UNT  LIKE '#39'%'#39
      '             AND ACCT_CD   LIKE '#39'%'#39
      '             AND BUD_CD    LIKE '#39'3%'#39
      '           GROUP BY ACCT_CD, COST_UNT )  A,'
      '        ( SELECT ACCT_CD,'
      '                 COST_UNT'
      '               , ISNULL(SUM(BASE_BUD),0)  Q_BASE'
      '            FROM GCBGEXTT'
      '           WHERE FIS_YR     = '#39'2004'#39
      '             AND COST_UNT  LIKE '#39'%'#39
      '             AND ACCT_CD   LIKE '#39'%'#39
      '             AND BUD_CD    LIKE '#39'3%'#39
      '             AND FIS_MONTH = '#39'07'#39
      '           GROUP BY ACCT_CD, COST_UNT )  B,'
      '        ( SELECT ACCT_CD,'
      '                 COST_UNT,'
      '                 ISNULL(SUM(ESTI_MONY),0) ESTI_MONY,'
      '                 ISNULL(SUM(USED_MONY),0) USED_MONY'
      '            FROM GCBGAGRT'
      '           WHERE SUBSTRING(BUD_DTE,1,4) = '#39'2004'#39
      '             AND COST_UNT  LIKE '#39'%'#39
      '             AND ACCT_CD   LIKE '#39'%'#39
      '             AND BUD_CD    LIKE '#39'3%'#39
      '             AND AGRE_STEP = '#39'3'#39
      '           GROUP BY ACCT_CD, COST_UNT ) C,'
      '        ( SELECT ACCT_CD,'
      '                 COST_UNT,'
      '                 ISNULL(SUM(ESTI_MONY),0) ESTI_MONY,'
      '                 ISNULL(SUM(USED_MONY),0) USED_MONY'
      '            FROM GCBGAGRT'
      '           WHERE BUD_DTE BETWEEN '#39'20040901'#39' AND '#39'20041031'#39
      '             AND COST_UNT  LIKE '#39'%'#39
      '             AND ACCT_CD   LIKE '#39'%'#39
      '             AND BUD_CD    LIKE '#39'3%'#39
      '             AND AGRE_STEP = '#39'3'#39
      '           GROUP BY ACCT_CD, COST_UNT ) D'
      '  WHERE E.BUD_CD LIKE '#39'3%'#39
      '    AND A.ACCT_CD  =* E.ACCT_CD'
      '    AND B.ACCT_CD  =* E.ACCT_CD'
      '    AND C.ACCT_CD  =* E.ACCT_CD'
      '    AND D.ACCT_CD  =* E.ACCT_CD'
      '    AND B.COST_UNT =* A.COST_UNT'
      '    AND C.COST_UNT =* A.COST_UNT'
      '    AND D.COST_UNT =* A.COST_UNT')
    Left = 296
    Top = 216
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      DisplayWidth = 12
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1YR_BASE: TBCDField
      FieldName = 'YR_BASE'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1Q_BASE: TBCDField
      FieldName = 'Q_BASE'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1ESTI_MONY: TBCDField
      FieldName = 'ESTI_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1USED_MONY: TBCDField
      FieldName = 'USED_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1Q_ESTI_MONY: TBCDField
      FieldName = 'Q_ESTI_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1Q_USED_MONY: TBCDField
      FieldName = 'Q_USED_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1CaJAN1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaJAN1'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1CaJAN2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaJAN2'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1CaJAN3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaJAN3'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1CaJAN4: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaJAN4'
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object CDSetAC: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ACCT_CD, ACCT_NM'
      'FROM GCCACCTT'
      'WHERE BUD_CD LIKE '#39'3%'#39
      'ORDER BY ACCT_CD')
    Left = 448
    Top = 184
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 480
    Top = 184
  end
end
