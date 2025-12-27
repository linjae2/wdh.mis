object GE5220S0: TGE5220S0
  Left = 238
  Top = 133
  BorderStyle = bsSingle
  Caption = 'GE5220S0 '#50696#49328#51665#54665#45236#50669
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
  OnCreate = FormCreate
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
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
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
        FieldName = 'QR_ESTI_MONY'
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
        FieldName = 'QR_USED_MONY'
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
        FieldName = 'R_ESTI_MONY'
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
        FieldName = 'R_USED_MONY'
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
    object Label3: TLabel
      Left = 439
      Top = 35
      Width = 7
      Height = 13
      Caption = '~'
    end
    object bbt_select: TBitBtn
      Left = 908
      Top = 15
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
    object combx_MgtDept: TComboBox
      Left = 329
      Top = 7
      Width = 104
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 3
      OnClick = combx_MgtDeptClick
    end
    object stx_MgtDeptNm: TStaticText
      Left = 432
      Top = 7
      Width = 160
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = 15663103
      ParentColor = False
      TabOrder = 4
    end
    object combx_acct_f: TComboBox
      Left = 330
      Top = 31
      Width = 105
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 5
    end
    object combx_acct_t: TComboBox
      Left = 451
      Top = 31
      Width = 105
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 6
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
    Width = 229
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 328
    Top = 216
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'select JJ.ACCT_CD                   ACCT_CD'
      '     , JJ.ACCT_NM                   ACCT_NM'
      '     ,FLOOR(SUM(ISNULL(Q_BASE     ,0))/1000)   Q_BASE'
      '     ,FLOOR(SUM(ISNULL(Q_ESTI_MONY,0))/1000)   Q_ESTI_MONY'
      '     ,FLOOR(SUM(ISNULL(Q_USED_MONY,0))/1000)   Q_USED_MONY'
      
        '     ,FLOOR(SUM(ISNULL(Q_BASE     ,0))-SUM(ISNULL(Q_ESTI_MONY,0)' +
        ')/1000) QR_ESTI_MONY'
      
        '     ,FLOOR(SUM(ISNULL(Q_BASE     ,0))-SUM(ISNULL(Q_USED_MONY,0)' +
        ')/1000) QR_USED_MONY'
      '     ,FLOOR(SUM(ISNULL(YR_BASE    ,0))/1000)   YR_BASE'
      '     ,FLOOR(SUM(ISNULL(ESTI_MONY  ,0))/1000)   ESTI_MONY'
      '     ,FLOOR(SUM(ISNULL(USED_MONY  ,0))/1000)   USED_MONY'
      
        '     ,FLOOR(SUM(ISNULL(YR_BASE    ,0))-SUM(ISNULL(ESTI_MONY  ,0)' +
        ')/1000) R_ESTI_MONY'
      
        '     ,FLOOR(SUM(ISNULL(YR_BASE    ,0))-SUM(ISNULL(USED_MONY  ,0)' +
        ')/1000) R_USED_MONY'
      'from GCCACCTT JJ'
      '   ,(SELECT ACCT_CD'
      
        '          , ISNULL(BASE_BUD,0)+ISNULL(ADD_BUD,0)+ ISNULL(TRANS_B' +
        'UD,0)     YR_BASE'
      
        '          , (case when (FIS_MONTH between '#39'01'#39' and '#39'03'#39') then IS' +
        'NULL(BASE_BUD,0)+ISNULL(ADD_BUD,0)+ ISNULL(TRANS_BUD,0)'
      '                  else 0'
      '             end) Q_BASE'
      '          , 0 Q_ESTI_MONY'
      '          , 0 ESTI_MONY'
      '          , 0 Q_USED_MONY'
      '          , 0 USED_MONY'
      '     FROM GCBGEXTT'
      '    WHERE FIS_YR     =   '#39'2005'#39
      '      AND COST_UNT  LIKE '#39'22BB'#39
      '      AND ACCT_CD   LIKE '#39'%'#39
      '      AND BUD_CD    LIKE '#39'3'#39
      '    union all'
      '    select A.ACCT_CD     ACCT_CD'
      '          , 0  YR_BASE'
      '          , 0  Q_BASE'
      
        '          ,(case when (B.DTE between '#39'2005-02-01'#39' and '#39'2005-02-2' +
        '8'#39') then A.MONY'
      '                  else 0'
      '             end     )   Q_ESTI_MONY'
      '          ,A.MONY        ESTI_MONY'
      '          ,0             Q_USED_MONY'
      '          ,0             USED_MONY'
      '      from GEBRDEST A, GEBRCMST B'
      '     where B.DTE     between '#39'2005-01-01'#39' and '#39'2005-02-28'#39
      '       and B.DEPT_CD = '#39'22BB'#39
      '       and A.BUY_CLS = B.BUY_CLS'
      '       and A.DEPT_CD = B.DEPT_CD'
      '       and A.YR      = B.YR'
      '       and A.SEQ     = B.SEQ'
      '       and BUY_REQ_CLS = '#39'1'#39
      '       and B.EZ_DEL_DATE is null'
      '     UNION ALL'
      '    select A.ACCT_CD     ACCT_CD'
      '          , 0  YR_BASE'
      '          , 0  Q_BASE'
      
        '          ,(case when (B.CONT_DTE between '#39'2005-02-01'#39' and '#39'2005' +
        '-02-28'#39') then A.MONY'
      '                  else 0'
      '             end     )   Q_ESTI_MONY'
      '          ,A.MONY        ESTI_MONY'
      '          ,0             Q_USED_MONY'
      '          ,0             USED_MONY'
      '      from GECDDETT A, GECDCMNT B'
      '     where B.CONT_DTE between '#39'2005-01-01'#39' and '#39'2005-02-28'#39
      '       and B.DEPT_CD = '#39'22BB'#39
      '       and A.CONT_SEND_CD    = B.CONT_SEND_CD'
      '       and A.DEPT_CD = B.DEPT_CD'
      '       and A.YR      = B.YR'
      '       and A.SEQ     = B.SEQ'
      '       and A.CONT_SEND_CD  = '#39'R'#39
      ''
      '       UNION ALL'
      '    select C.ACCT_CD     ACCT_CD'
      '          ,0             YR_BASE'
      '          ,0             Q_BASE'
      '          ,0             Q_ESTI_MONY'
      '          ,0             ESTI_MONY'
      
        '          ,(case when (B.PUTIN_DTE between '#39'2005-02-01'#39' and '#39'200' +
        '5-02-28'#39') then A.PUTIN_MONY'
      '                  else 0'
      '             end     )   Q_USED_MONY'
      '          ,A.PUTIN_MONY  USED_MONY'
      '      from GEMDPIDT A, GEMDPICT B, GEMTCDIT C'
      '     where B.PUTIN_DTE between '#39'2005-01-01'#39' and '#39'2005-02-28'#39
      '       and B.DEPT_CD = '#39'22BB'#39
      '       and A.PUTIN_CLS    = B.PUTIN_CLS'
      '       and A.DEPT_CD = B.DEPT_CD'
      '       and A.YR      = B.YR'
      '       and A.SEQ     = B.SEQ'
      '       and A.PUTIN_CLS  = '#39'A'#39
      '       and C.ASSET_CLS = A.ASSET_CLS'
      '       and C.MTR_CD    = A.MTR_CD'
      '       and C.MTR_SUBCD = A.MTR_SUBCD'
      '        )  KK'
      'where  KK.ACCT_CD = JJ.ACCT_CD'
      'and JJ.BUD_CD = '#39'3'#39'        '
      'GROUP BY  KK.ACCT_CD  , JJ.ACCT_NM'
      ''
      ''
      ''
      ''
      '')
    Left = 296
    Top = 216
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      DisplayLabel = #44228#51221#47749
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1Q_BASE: TBCDField
      DisplayLabel = #48516#44592#50696#49328#50529
      FieldName = 'Q_BASE'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1Q_ESTI_MONY: TBCDField
      DisplayLabel = #52628#49328#50529
      FieldName = 'Q_ESTI_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1Q_USED_MONY: TBCDField
      DisplayLabel = #51665#54665#50529
      FieldName = 'Q_USED_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1QR_ESTI_MONY: TBCDField
      DisplayLabel = #51092#50529'1'
      FieldName = 'QR_ESTI_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1QR_USED_MONY: TBCDField
      DisplayLabel = #51092#50529'2'
      FieldName = 'QR_USED_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1YR_BASE: TBCDField
      DisplayLabel = #50672#44036#50696#49328#50529
      FieldName = 'YR_BASE'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1ESTI_MONY: TBCDField
      DisplayLabel = #52628#49328#50529#45572#44228
      FieldName = 'ESTI_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1USED_MONY: TBCDField
      DisplayLabel = #51665#54665#50529#45572#44228
      FieldName = 'USED_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 0
    end
    object CDSet1R_ESTI_MONY: TBCDField
      DisplayLabel = #51092#50529'1'#45572#44228
      FieldName = 'R_ESTI_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1R_USED_MONY: TBCDField
      DisplayLabel = #51092#50529'2'#45572#44228
      FieldName = 'R_USED_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
end
