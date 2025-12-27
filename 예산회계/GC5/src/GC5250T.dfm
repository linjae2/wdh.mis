object GC5250S: TGC5250S
  Left = 30
  Top = 148
  BorderStyle = bsSingle
  Caption = 'GC5250S '#44228#51221#48324' '#44592#44036#48324' '#51648#52636#44208#51032' '#51312#54924
  ClientHeight = 591
  ClientWidth = 969
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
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
  TextHeight = 13
  object pn_job: TPanel
    Left = 0
    Top = 548
    Width = 969
    Height = 43
    Align = alBottom
    TabOrder = 0
    object bbt_print: TBitBtn
      Left = 9
      Top = 6
      Width = 107
      Height = 30
      Caption = #52636#47141'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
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
    object bbt_Exit: TBitBtn
      Left = 862
      Top = 6
      Width = 99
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
      Left = 116
      Top = 6
      Width = 117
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
    object RadioGroup1: TRadioGroup
      Left = 253
      Top = 6
      Width = 217
      Height = 32
      Caption = #52636#47141#54868#47732#49440#53469
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #44228#51221#47749#44592#51456
        #54924#44228#51068#51088#44592#51456)
      TabOrder = 3
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 66
    Width = 969
    Height = 482
    Align = alClient
    DataSource = DataSource1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'DEPT_CD'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DEPT_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #51089#49457#48512#49436
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ACCT_CD'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #44228#51221
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ACCT_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #44228#51221#47749
        Width = 107
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REGDTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #46321#47197#51068#51088
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'FIS_DTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #54924#44228#51068#51088
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'D_MONY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #44552#50529
        Width = 117
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'COST_UNT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'COST_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #49888#52397#48512#49436
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TITLE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #51201#50836
        Width = 274
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CaVENDOR_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = #49345#45824#52376
        Width = 142
        Visible = True
      end>
  end
  object TPanel
    Left = 0
    Top = 0
    Width = 969
    Height = 66
    Align = alTop
    TabOrder = 2
    object Label4: TLabel
      Left = 145
      Top = 16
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
    object Label1: TLabel
      Left = 461
      Top = 15
      Width = 56
      Height = 13
      Caption = #44592#51456#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 462
      Top = 40
      Width = 56
      Height = 13
      Caption = #52376#47532#44396#48516
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 621
      Top = 15
      Width = 8
      Height = 13
      Caption = '-'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #46027#50880#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 633
      Top = 40
      Width = 56
      Height = 13
      Caption = #51089#49457#48512#49436
      Visible = False
    end
    object ed_Acct: TEdit
      Left = 204
      Top = 12
      Width = 49
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnChange = ed_AcctChange
    end
    object dblcombx_Acct_cd: TDBLookupComboBox
      Left = 253
      Top = 12
      Width = 171
      Height = 21
      BiDiMode = bdLeftToRight
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DS_ACCT
      ParentBiDiMode = False
      TabOrder = 7
      OnClick = dblcombx_Acct_cdClick
    end
    object edit2: TEdit
      Left = 252
      Top = 12
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 2
    end
    object edit1: TEdit
      Left = 203
      Top = 12
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 1
    end
    object dtp_Regdte: TDateTimePicker
      Left = 521
      Top = 12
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
      TabOrder = 10
    end
    object bbt_select: TBitBtn
      Left = 880
      Top = 5
      Width = 81
      Height = 32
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
      TabOrder = 13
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
    object edit3: TEdit
      Left = 300
      Top = 12
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 3
    end
    object edit4: TEdit
      Left = 348
      Top = 12
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 4
    end
    object edit5: TEdit
      Left = 396
      Top = 12
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 5
    end
    object ed_acct1: TEdit
      Left = 203
      Top = 37
      Width = 49
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 8
      OnChange = ed_AcctChange
    end
    object dblcombx_Acct_cd1: TDBLookupComboBox
      Left = 253
      Top = 37
      Width = 171
      Height = 21
      BiDiMode = bdLeftToRight
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DS_ACCT
      ParentBiDiMode = False
      TabOrder = 9
      OnClick = dblcombx_Acct_cdClick
    end
    object dtp_Regdte1: TDateTimePicker
      Left = 633
      Top = 12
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
      TabOrder = 11
    end
    object RG1: TRadioGroup
      Left = 11
      Top = 12
      Width = 126
      Height = 42
      Caption = #44228#51221#49440#53469
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #44060#48324
        #51204#52404)
      ParentFont = False
      TabOrder = 0
      OnClick = RG1Click
    end
    object DBLCBox07: TDBLookupComboBox
      Left = 522
      Top = 37
      Width = 94
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DSSLP_CD
      TabOrder = 12
    end
    object Edt_Dept: TEdit
      Left = 695
      Top = 37
      Width = 57
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 14
      Visible = False
      OnChange = Edt_DeptChange
      OnKeyPress = EnterKeyPress
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 88
    Top = 128
  end
  object DSSLP_CD: TDataSource
    DataSet = CDSetSLP_CD
    Left = 256
    Top = 176
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      ' select A.DEPT_CD     DEPT_CD     ,'
      '        B.DEPT_NM     DEPT_NM     ,'
      '        A.ACCT_CD     ACCT_CD ,'
      '        C.ACCT_NM     ACCT_NM     ,'
      '        A.REGDTE      REGDTE  ,'
      '        A.FIS_DTE     FIS_DTE ,'
      '        A.HOSPI       HOSPI       ,'
      '        A.D_MONY      D_MONY      ,'
      '        A.COST_UNT    COST_UNT    ,'
      '        D.DEPT_NM     COST_NM     ,'
      '        A.TITLE       TITLE       ,'
      '        A.VENDOR      VENDOR,'
      '        A.BIL_CD         BIL_CD'
      '   from GCPSLPFT A, CCDEPART B, GCCACCTT C ,CCDEPART D'
      '  where A.ACCT_CD IN ('#39'11113'#39')'
      '    and A.SLP_CD     = '#39'2'#39
      '    and A.FIS_DTE  Between '#39'0'#39' AND '#39'9'#39
      '    and A.SLP_ACT_CD <= '#39'9'#39
      '    and A.DEPT_CD  like rtrim('#39#39') + '#39'%'#39
      '    and A.DEPT_CD    = B.DEPT_CD'
      '    and A.COST_UNT   = D.DEPT_CD'
      '    and A.ACCT_CD    = C.ACCT_CD'
      '  order by A.ACCT_CD, A.FIS_DTE, A.DEPT_CD')
    Left = 64
    Top = 128
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1COST_NM: TStringField
      FieldName = 'COST_NM'
    end
    object CDSet1TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet1VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet1LuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuDEPT_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_NM'
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1LuVENDOR_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_NM'
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1CaVENDOR_NM: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaVENDOR_NM'
      Size = 50
      Calculated = True
    end
    object CDSet1BIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
  end
  object CDSetSLP_CD: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'103'#39
      'ORDER BY CCD')
    Left = 200
    Top = 176
  end
  object CDSetReport: TADOQuery
    Connection = GC7DMS.ADOConnection1
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      ' select A.DEPT_CD     DEPT_CD     ,'
      '        B.DEPT_NM     DEPT_NM     ,'
      '        A.ACCT_CD     ACCT_CD ,'
      '        C.ACCT_NM     ACCT_NM     ,'
      '        A.REGDTE      REGDTE  ,'
      '        A.FIS_DTE     FIS_DTE ,'
      '        A.HOSPI       HOSPI       ,'
      '        A.D_MONY      D_MONY      ,'
      '        A.COST_UNT    COST_UNT    ,'
      '        D.DEPT_NM     COST_NM     ,'
      '        A.TITLE       TITLE       ,'
      '        A.VENDOR      VENDOR,'
      '        A.BIL_CD         BIL_CD'
      '   from GCPSLPFT A, CCDEPART B, GCCACCTT C ,CCDEPART D'
      '  where A.ACCT_CD IN ('#39'11113'#39')'
      '    and A.SLP_CD     = '#39'2'#39
      '    and A.FIS_DTE  Between '#39'0'#39' AND '#39'9'#39
      '    and A.SLP_ACT_CD <= '#39'9'#39
      '    and A.DEPT_CD  like rtrim('#39#39') + '#39'%'#39
      '    and A.DEPT_CD    = B.DEPT_CD'
      '    and A.COST_UNT   = D.DEPT_CD'
      '    and A.ACCT_CD    = C.ACCT_CD'
      '  order by A.ACCT_CD, A.FIS_DTE, A.DEPT_CD')
    Left = 240
    Top = 256
    object StringField1: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object StringField2: TStringField
      FieldName = 'DEPT_NM'
    end
    object StringField3: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField4: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object StringField5: TStringField
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object StringField6: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object StringField7: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object BCDField1: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object StringField8: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object StringField9: TStringField
      FieldName = 'COST_NM'
    end
    object StringField10: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object StringField11: TStringField
      FieldName = 'VENDOR'
    end
    object StringField12: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Lookup = True
    end
    object StringField13: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_NM'
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object StringField14: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_NM'
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object StringField15: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaVENDOR_NM'
      Size = 50
      Calculated = True
    end
    object StringField16: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
  end
end
