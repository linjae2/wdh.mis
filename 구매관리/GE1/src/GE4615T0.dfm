object GE4615S0: TGE4615S0
  Left = 412
  Top = 267
  BorderStyle = bsSingle
  Caption = 'GE4615S0  '#48120#45800#44032' '#44228#50557' '#47932#54408' '#47749#49464
  ClientHeight = 252
  ClientWidth = 528
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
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
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 528
    Height = 196
    Align = alClient
    Caption = ' '
    TabOrder = 0
    object Label11: TLabel
      Left = 83
      Top = 104
      Width = 68
      Height = 13
      Caption = #44592#51456' '#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 329
      Top = 71
      Width = 119
      Height = 13
      Caption = '('#48120' '#51077#47141' '#49884' '#51204#52404')'
    end
    object Label2: TLabel
      Left = 83
      Top = 39
      Width = 68
      Height = 13
      Caption = #51088#49328' '#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 83
      Top = 72
      Width = 68
      Height = 13
      Caption = #44228#51221' '#44284#47785
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 237
      Top = 70
      Width = 7
      Height = 13
      Caption = '~'
    end
    object Label10: TLabel
      Left = 79
      Top = 138
      Width = 75
      Height = 13
      Caption = #52636#47141#47932#54408#47749
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DTP: TDateTimePicker
      Left = 161
      Top = 99
      Width = 96
      Height = 21
      Date = 36117.428685763880000000
      Time = 36117.428685763880000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object Combx_MgtDept: TComboBox
      Left = 161
      Top = 35
      Width = 73
      Height = 21
      Style = csSimple
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 1
      OnClick = Combx_MgtDeptClick
      OnKeyDown = Combx_MgtDeptKeyDown
    end
    object combx_AcctCd: TComboBox
      Left = 161
      Top = 67
      Width = 72
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 5
      TabOrder = 3
      OnChange = combx_AcctCdChange
    end
    object combx_AcctCd_T: TComboBox
      Left = 248
      Top = 67
      Width = 75
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 5
      TabOrder = 4
    end
    object rg_MtrNm: TRadioGroup
      Left = 160
      Top = 128
      Width = 177
      Height = 31
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #54620#44544#47749
        #50689#47928#47749)
      TabOrder = 5
    end
    object Combx_MgtDeptnm: TComboBox
      Left = 237
      Top = 36
      Width = 159
      Height = 21
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 6
      OnClick = Combx_MgtDeptnmClick
    end
    object stx_MgtDeptNm: TStaticText
      Left = 236
      Top = 36
      Width = 142
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Color = 14942207
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 196
    Width = 528
    Height = 56
    Align = alBottom
    TabOrder = 1
    object BitBtn2: TBitBtn
      Left = 14
      Top = 9
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      TabOrder = 0
      OnClick = Bbt_PreviewClick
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
    object Bbt_Preview: TBitBtn
      Left = 120
      Top = 8
      Width = 96
      Height = 41
      Caption = #48120#47532#48372#44592
      TabOrder = 1
      OnClick = Bbt_PreviewClick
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
      NumGlyphs = 2
    end
    object BitBtn9: TBitBtn
      Left = 356
      Top = 10
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtn1Click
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
  end
  object DS_NonPrc: TDataSource
    DataSet = CDSet_NonPrc
    Left = 432
    Top = 56
  end
  object CDSet_NonPrc: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_MGT_DEPT'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_LAST_CONT_EDTE'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACCT_CD_F'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACCT_CD_T'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      ' select A.ASSET_CLS           A_ASSET_CLS        '
      '      , A.MTR_CD              A_MTR_CD           '
      '      , A.MTR_SUBCD           A_MTR_SUBCD        '
      '      , A.MTR_NM_KOR          A_MTR_NM_KOR       '
      '      , A.MTR_NM_ENG2         A_MTR_NM_ENG2      '
      '      , A.SZ                  A_SZ               '
      '      , A.UNT                 A_UNT              '
      '      , A.LST_PRC             A_LST_PRC          '
      '      , A.LAST_CONT_EDTE      A_LAST_CONT_EDTE   '
      '      , A.VENDOR_CD           A_VENDOR_CD        '
      '      , A.MGT_DEPT            A_MGT_DEPT         '
      '      , A.MAKER_CD            A_MAKER_CD         '
      
        '      , Max((case when B.CHO_RANK =1 then B.MAKER_CD else '#39#39' end' +
        ')) maker1 '
      
        '      , Max((case when B.CHO_RANK =2 then B.MAKER_CD else '#39#39' end' +
        ')) maker2 '
      
        '      , Max((case when B.CHO_RANK =3 then B.MAKER_CD else '#39#39' end' +
        ')) maker3 '
      
        '      , Max((case when B.CHO_RANK =4 then B.MAKER_CD else '#39#39' end' +
        ')) maker4 '
      
        '      , Max((case when B.CHO_RANK =5 then B.MAKER_CD else '#39#39' end' +
        ')) maker5'
      '   from         '
      '        GEMTCDIT A, GEDRGCPT B'
      '  Where A.ASSET_CLS    = B.ASSET_CLS'
      '   And  A.MTR_CD       = B.MTR_CD  '
      '   And  A.MTR_SUBCD    = B.MTR_SUBCD'
      '   And  A.BUY_REQ_YN   = '#39'Y'#39'   '
      '   And  A.PRC_CONT_YN  = '#39'N'#39
      '   And  A.MGT_DEPT     = :I_MGT_DEPT'
      '   And  A.LAST_CONT_EDTE <= :I_LAST_CONT_EDTE'
      
        '   And  A.ACCT_CD between  isnull(rtrim( :ACCT_CD_F ) , A.ACCT_C' +
        'D) '
      
        '                      and  isnull(rtrim( :ACCT_CD_T ) , A.ACCT_C' +
        'D)'
      
        'Group by A.ASSET_CLS, A.MTR_CD,A.MTR_SUBCD,A.MTR_NM_KOR, A.SZ, A' +
        '.UNT, A.LST_PRC,       '
      
        '         A.LAST_CONT_EDTE,A.VENDOR_CD, A.MGT_DEPT, A.MAKER_CD,A.' +
        'MTR_NM_ENG2 ')
    Left = 384
    Top = 72
    object CDSet_NonPrcCaMtrCd: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaMtrCd'
      Calculated = True
    end
    object CDSet_NonPrcA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSet_NonPrcA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSet_NonPrcA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSet_NonPrcA_MTR_NM_KOR: TStringField
      FieldName = 'A_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_NonPrcA_MTR_NM_ENG2: TStringField
      FieldName = 'A_MTR_NM_ENG2'
      Size = 50
    end
    object CDSet_NonPrcA_SZ: TStringField
      FieldName = 'A_SZ'
      Size = 40
    end
    object CDSet_NonPrcA_UNT: TStringField
      FieldName = 'A_UNT'
      Size = 4
    end
    object CDSet_NonPrcA_LST_PRC: TBCDField
      FieldName = 'A_LST_PRC'
      Precision = 16
      Size = 2
    end
    object CDSet_NonPrcA_LAST_CONT_EDTE: TStringField
      FieldName = 'A_LAST_CONT_EDTE'
      Size = 10
    end
    object CDSet_NonPrcA_VENDOR_CD: TStringField
      FieldName = 'A_VENDOR_CD'
      Size = 5
    end
    object CDSet_NonPrcA_MGT_DEPT: TStringField
      FieldName = 'A_MGT_DEPT'
      Size = 5
    end
    object CDSet_NonPrcA_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
      Size = 5
    end
    object CDSet_NonPrcmaker1: TStringField
      FieldName = 'maker1'
      Size = 5
    end
    object CDSet_NonPrcmaker2: TStringField
      FieldName = 'maker2'
      Size = 5
    end
    object CDSet_NonPrcmaker3: TStringField
      FieldName = 'maker3'
      Size = 5
    end
    object CDSet_NonPrcmaker4: TStringField
      FieldName = 'maker4'
      Size = 5
    end
    object CDSet_NonPrcmaker5: TStringField
      FieldName = 'maker5'
      Size = 5
    end
  end
  object CDSet_NonPrc1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_MGT_DEPT'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_LAST_CONT_EDTE'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACCT_CD_F'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ACCT_CD_T'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      ' select A.ASSET_CLS           A_ASSET_CLS        '
      '      , A.MTR_CD              A_MTR_CD           '
      '      , A.MTR_SUBCD           A_MTR_SUBCD        '
      '      , A.MTR_NM_KOR          A_MTR_NM_KOR       '
      '      , A.MTR_NM_ENG2         A_MTR_NM_ENG2      '
      '      , A.SZ                  A_SZ               '
      '      , A.UNT                 A_UNT              '
      '      , A.LST_PRC             A_LST_PRC          '
      '      , A.LAST_CONT_EDTE      A_LAST_CONT_EDTE   '
      '      , A.VENDOR_CD           A_VENDOR_CD        '
      '      , A.MGT_DEPT            A_MGT_DEPT         '
      '      , A.MAKER_CD            A_MAKER_CD         '
      
        '      , Max((case when B.CHO_RANK =1 then B.MAKER_CD else '#39#39' end' +
        ')) maker1 '
      
        '      , Max((case when B.CHO_RANK =2 then B.MAKER_CD else '#39#39' end' +
        ')) maker2 '
      
        '      , Max((case when B.CHO_RANK =3 then B.MAKER_CD else '#39#39' end' +
        ')) maker3 '
      
        '      , Max((case when B.CHO_RANK =4 then B.MAKER_CD else '#39#39' end' +
        ')) maker4 '
      
        '      , Max((case when B.CHO_RANK =5 then B.MAKER_CD else '#39#39' end' +
        ')) maker5'
      '   from         '
      '        GEMTCDIT A, GEDRGCPT B'
      '  Where A.ASSET_CLS    = B.ASSET_CLS'
      '   And  A.MTR_CD       = B.MTR_CD  '
      '   And  A.MTR_SUBCD    = B.MTR_SUBCD'
      '   And  A.BUY_REQ_YN   = '#39'Y'#39'   '
      '   And  A.PRC_CONT_YN  = '#39'N'#39
      '   And  A.MGT_DEPT     = :I_MGT_DEPT'
      '   And  A.LAST_CONT_EDTE <= :I_LAST_CONT_EDTE'
      
        '   And  A.ACCT_CD between  isnull(rtrim( :ACCT_CD_F ) , A.ACCT_C' +
        'D) '
      
        '                      and  isnull(rtrim( :ACCT_CD_T ) , A.ACCT_C' +
        'D)'
      
        'Group by A.ASSET_CLS, A.MTR_CD,A.MTR_SUBCD,A.MTR_NM_KOR, A.SZ, A' +
        '.UNT, A.LST_PRC,       '
      
        '         A.LAST_CONT_EDTE,A.VENDOR_CD, A.MGT_DEPT, A.MAKER_CD,A.' +
        'MTR_NM_ENG2 ')
    Left = 336
    Top = 120
    object StringField1: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaMtrCd'
      Calculated = True
    end
    object StringField2: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object StringField3: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object StringField4: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object StringField5: TStringField
      FieldName = 'A_MTR_NM_KOR'
      Size = 50
    end
    object StringField6: TStringField
      FieldName = 'A_MTR_NM_ENG2'
      Size = 50
    end
    object StringField7: TStringField
      FieldName = 'A_SZ'
      Size = 40
    end
    object StringField8: TStringField
      FieldName = 'A_UNT'
      Size = 4
    end
    object BCDField1: TBCDField
      FieldName = 'A_LST_PRC'
      Precision = 16
      Size = 2
    end
    object StringField9: TStringField
      FieldName = 'A_LAST_CONT_EDTE'
      Size = 10
    end
    object StringField10: TStringField
      FieldName = 'A_VENDOR_CD'
      Size = 5
    end
    object StringField11: TStringField
      FieldName = 'A_MGT_DEPT'
      Size = 5
    end
    object StringField12: TStringField
      FieldName = 'A_MAKER_CD'
      Size = 5
    end
    object CDSet_NonPrc1B_VENDOR_NM: TStringField
      FieldName = 'B_VENDOR_NM'
    end
  end
  object DS_NonPrc1: TDataSource
    DataSet = CDSet_NonPrc1
    Left = 400
    Top = 120
  end
end
