object GC8800S: TGC8800S
  Left = 10
  Top = 63
  Width = 1009
  Height = 601
  Caption = 'GC8800S  '#48120#51648#44553#51060#51088' '#48143' '#51221#49328#45236#50669'(OECF)'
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1001
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 34
      Top = 16
      Width = 56
      Height = 13
      Caption = #51312#54924#45380#46020
    end
    object Label2: TLabel
      Left = 149
      Top = 16
      Width = 21
      Height = 13
      Caption = #45380' '
    end
    object Label3: TLabel
      Left = 213
      Top = 16
      Width = 14
      Height = 13
      Caption = #50900
    end
    object Label4: TLabel
      Left = 228
      Top = 11
      Width = 13
      Height = 24
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 289
      Top = 16
      Width = 14
      Height = 13
      Caption = #50900
    end
    object Label6: TLabel
      Left = 493
      Top = 22
      Width = 353
      Height = 15
      Caption = #45817#54644#49345#54872#50896#44552' '#215#51060#51088#50984' '#215'('#51068#49688'/365) '#215#54872#50984
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtnSel: TBitBtn
      Left = 897
      Top = 7
      Width = 96
      Height = 29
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
      OnClick = BitBtnSelClick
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
    object Spe_SMon: TSpinEdit
      Left = 170
      Top = 12
      Width = 42
      Height = 22
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      TabOrder = 1
      Value = 1
    end
    object Spe_EMon: TSpinEdit
      Left = 246
      Top = 12
      Width = 42
      Height = 22
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      TabOrder = 2
      Value = 12
    end
    object Spe_Year: TSpinEdit
      Left = 94
      Top = 12
      Width = 54
      Height = 22
      MaxLength = 4
      MaxValue = 2020
      MinValue = 1995
      TabOrder = 3
      Value = 1999
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 533
    Width = 1001
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtnSav: TBitBtn
      Left = 801
      Top = 5
      Width = 96
      Height = 32
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnSavClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object BitBtnEnd: TBitBtn
      Left = 897
      Top = 5
      Width = 96
      Height = 32
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnEndClick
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
    object BitBtnNew: TBitBtn
      Left = 609
      Top = 5
      Width = 96
      Height = 32
      Hint = #51088#47308#47484' '#52628#44032' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnNewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtnDel: TBitBtn
      Left = 705
      Top = 5
      Width = 96
      Height = 32
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnDelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object bbt_RPC: TBitBtn
      Left = 8
      Top = 5
      Width = 122
      Height = 32
      Hint = #51312#54924#46108' '#51088#47308#47484' '#51204#54364#47196' '#45824#52404#52376#47532' '#54633#45768#45796'.'
      Caption = #45824#52404#52376#47532'(&R)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbt_RPCClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 1001
    Height = 492
    Align = alClient
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 999
      Height = 245
      Align = alTop
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = DBGrid1ColExit
      OnKeyPress = DBGrid1KeyPress
      Columns = <
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'BOR_GBN'
          Title.Alignment = taCenter
          Title.Caption = #52264#44288#51333#47448
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPY_PRINCP'
          Title.Alignment = taCenter
          Title.Caption = #45817#54644#49345#54872#50896#44552
          Width = 150
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'EXC_RATE'
          Title.Alignment = taCenter
          Title.Caption = #50900#47568#54872#50984
          Width = 130
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'SDTE'
          Title.Alignment = taCenter
          Title.Caption = #49884#51089#51068#51088
          Width = 110
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'EDTE'
          Title.Alignment = taCenter
          Title.Caption = #51333#47308#51068#51088
          Width = 110
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IJA_RAT'
          Title.Alignment = taCenter
          Title.Caption = #51060#51088#50984
          Width = 130
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'REM_PRINCP'
          Title.Alignment = taCenter
          Title.Caption = #48120#51648#44553#51221#49328#44552#50529
          Width = 150
          Visible = True
        end>
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 246
      Width = 999
      Height = 245
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnKeyPress = DBGrid2KeyPress
      Columns = <
        item
          Expanded = False
          FieldName = 'JAN_MON'
          Title.Alignment = taCenter
          Title.Caption = '1'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FEB_MON'
          Title.Alignment = taCenter
          Title.Caption = '2'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MAR_MON'
          Title.Alignment = taCenter
          Title.Caption = '3'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'APR_MON'
          Title.Alignment = taCenter
          Title.Caption = '4'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MAY_MON'
          Title.Alignment = taCenter
          Title.Caption = '5'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'JUN_MON'
          Title.Alignment = taCenter
          Title.Caption = '6'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'JUL_MON'
          Title.Alignment = taCenter
          Title.Caption = '7'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'AUG_MON'
          Title.Alignment = taCenter
          Title.Caption = '8'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEP_MON'
          Title.Alignment = taCenter
          Title.Caption = '9'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'OCT_MON'
          Title.Alignment = taCenter
          Title.Caption = '10'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOV_MON'
          Title.Alignment = taCenter
          Title.Caption = '11'#50900
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEC_MON'
          Title.Alignment = taCenter
          Title.Caption = '12'#50900
          Width = 80
          Visible = True
        end>
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 65
    Top = 86
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select b.BOR_GBN                 BOR_GBN,'
      '       b.HOSPI                   HOSPI,'
      '       b.LEASE_MGTNO             LEASE_MGTNO,'
      '       a.YEAR                    YEAR,'
      '       ISNULL(a.RPY_PRINCP, 0)   RPY_PRINCP,'
      '       ISNULL(a.EXC_RATE,   0)   EXC_RATE,'
      '       a.SDTE                    SDTE,'
      '       a.EDTE                    EDTE,'
      '       ISNULL(a.IJA_RAT, 0)      IJA_RAT,'
      '       ISNULL(a.REM_PRINCP, 0)   REM_PRINCP,'
      '       ISNULL(a.JAN_MON, 0)      JAN_MON,'
      '       ISNULL(a.FEB_MON, 0)      FEB_MON,'
      '       ISNULL(a.MAR_MON, 0)      MAR_MON,'
      '       ISNULL(a.APR_MON, 0)      APR_MON,'
      '       ISNULL(a.MAY_MON, 0)      MAY_MON,'
      '       ISNULL(a.JUN_MON, 0)      JUN_MON,'
      '       ISNULL(a.JUL_MON, 0)      JUL_MON,'
      '       ISNULL(a.AUG_MON, 0)      AUG_MON,'
      '       ISNULL(a.SEP_MON, 0)      SEP_MON,'
      '       ISNULL(a.OCT_MON, 0)      OCT_MON,'
      '       ISNULL(a.NOV_MON, 0)      NOV_MON,'
      '       ISNULL(a.DEC_MON, 0)      DEC_MON,'
      '       a.REG_USR                 REG_USR,'
      '       a.REGDTE                  REGDTE      '
      '  from GCBORRPC a, GCLEAMBT b'
      ' where a.YEAR         = '#39'1'#39
      '   and b.LEASE_CLS_CD = '#39'1'#39
      '   and a.LEASE_MGTNO  =* b.LEASE_MGTNO'
      ' order by b.BOR_GBN')
    Left = 48
    Top = 89
    object CDSet1BOR_GBN: TStringField
      FieldName = 'BOR_GBN'
      Size = 10
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1LEASE_MGTNO: TStringField
      FieldName = 'LEASE_MGTNO'
      Size = 8
    end
    object CDSet1YEAR: TStringField
      FieldName = 'YEAR'
      Size = 4
    end
    object CDSet1RPY_PRINCP: TBCDField
      FieldName = 'RPY_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSet1EXC_RATE: TBCDField
      FieldName = 'EXC_RATE'
      Precision = 7
    end
    object CDSet1SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet1IJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      Precision = 7
    end
    object CDSet1REM_PRINCP: TBCDField
      FieldName = 'REM_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSet1JAN_MON: TBCDField
      FieldName = 'JAN_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1FEB_MON: TBCDField
      FieldName = 'FEB_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1MAR_MON: TBCDField
      FieldName = 'MAR_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1APR_MON: TBCDField
      FieldName = 'APR_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1MAY_MON: TBCDField
      FieldName = 'MAY_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1JUN_MON: TBCDField
      FieldName = 'JUN_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1JUL_MON: TBCDField
      FieldName = 'JUL_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1AUG_MON: TBCDField
      FieldName = 'AUG_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1SEP_MON: TBCDField
      FieldName = 'SEP_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1OCT_MON: TBCDField
      FieldName = 'OCT_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1NOV_MON: TBCDField
      FieldName = 'NOV_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1DEC_MON: TBCDField
      FieldName = 'DEC_MON'
      Precision = 16
      Size = 2
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
  end
end
