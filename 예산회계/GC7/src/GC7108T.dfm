object GC7108S: TGC7108S
  Left = 160
  Top = 148
  Width = 617
  Height = 518
  Caption = 'GC7108S - '#44256#51221#51088#49328#45380#46020#51060#50900#51089#50629
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 601
    Height = 480
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    ParentColor = True
    TabOrder = 0
    object Label2: TLabel
      Left = 152
      Top = 111
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label3: TLabel
      Left = 152
      Top = 159
      Width = 48
      Height = 12
      Caption = #44288#47532#48512#49436
    end
    object Label5: TLabel
      Left = 152
      Top = 208
      Width = 48
      Height = 12
      Caption = #44396'    '#48516
    end
    object Label7: TLabel
      Left = 296
      Top = 110
      Width = 6
      Height = 12
      Caption = '~'
    end
    object SpeedButton1: TSpeedButton
      Left = 0
      Top = 0
      Width = 23
      Height = 22
      Hint = #51652#54665#49345#54889' '#49345#49464#48372#44592
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton1Click
    end
    object Panel3: TPanel
      Left = 140
      Top = 242
      Width = 313
      Height = 41
      BevelOuter = bvNone
      TabOrder = 4
      object Label1: TLabel
        Left = 12
        Top = 14
        Width = 48
        Height = 12
        Caption = #44228#51221#44284#47785
      end
      object Label4: TLabel
        Left = 181
        Top = 15
        Width = 7
        Height = 13
        Caption = '~'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object cbo_acct_f: TComboBox
        Left = 88
        Top = 11
        Width = 84
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 0
        OnChange = cbo_acct_fChange
      end
      object cbo_acct_t: TComboBox
        Left = 199
        Top = 11
        Width = 82
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 1
      end
    end
    object Panel4: TPanel
      Left = 135
      Top = 247
      Width = 313
      Height = 41
      BevelOuter = bvNone
      Caption = 'Panel4'
      TabOrder = 5
      Visible = False
      object Label6: TLabel
        Left = 17
        Top = 14
        Width = 48
        Height = 12
        Caption = #44288#47532#48264#54840
      end
      object ed_mgtno: TEdit
        Left = 93
        Top = 11
        Width = 97
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object ed_seqno: TEdit
        Left = 192
        Top = 11
        Width = 41
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        Text = '1'
      end
    end
    object ed_year_f: TEdit
      Left = 231
      Top = 107
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      Text = '1999'
    end
    object UpDown2: TUpDown
      Left = 272
      Top = 107
      Width = 15
      Height = 20
      Associate = ed_year_f
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 1
      Thousands = False
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 226
      Top = 155
      Width = 125
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCUFA
      TabOrder = 2
      OnClick = DBLCBoxCUFAClick
    end
    object rg1: TRadioGroup
      Left = 226
      Top = 197
      Width = 217
      Height = 34
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #44228#51221#44284#47785#48324
        #44288#47532#48264#54840#48324)
      TabOrder = 3
      OnClick = rg1Click
    end
    object ed_year_t: TEdit
      Left = 311
      Top = 107
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      Text = '2000'
    end
    object UpDown1: TUpDown
      Left = 352
      Top = 107
      Width = 15
      Height = 20
      Associate = ed_year_t
      Min = 1900
      Max = 2100
      Position = 2000
      TabOrder = 7
      Thousands = False
    end
    object Panel2: TPanel
      Left = 9
      Top = 386
      Width = 583
      Height = 34
      Align = alBottom
      BevelInner = bvLowered
      BorderWidth = 4
      Caption = 'Panel2'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      object Gauge1: TGauge
        Left = 6
        Top = 6
        Width = 571
        Height = 22
        Align = alClient
        BackColor = clBtnFace
        BorderStyle = bsNone
        ForeColor = clBlue
        Progress = 0
      end
    end
    object Panel5: TPanel
      Left = 9
      Top = 420
      Width = 583
      Height = 51
      Align = alBottom
      TabOrder = 9
      object BitBtn3: TBitBtn
        Left = 104
        Top = 6
        Width = 150
        Height = 40
        Caption = #45380#46020#51060#50900#51089#50629
        TabOrder = 1
        OnClick = BitBtn3Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
          7700333333337777777733333333008088003333333377F73377333333330088
          88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
          000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
          FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
          99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
          99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
          99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
          93337FFFF7737777733300000033333333337777773333333333}
        NumGlyphs = 2
      end
      object BitBtn2: TBitBtn
        Left = 253
        Top = 6
        Width = 150
        Height = 40
        Caption = #51333#47308
        TabOrder = 0
        OnClick = BitBtn2Click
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
    object pn_help: TPanel
      Left = 12
      Top = 12
      Width = 63
      Height = 47
      BevelInner = bvLowered
      BorderWidth = 8
      TabOrder = 10
      Visible = False
      object Splitter1: TSplitter
        Left = 10
        Top = 130
        Width = 43
        Height = 6
        Cursor = crVSplit
        Align = alTop
        Beveled = True
      end
      object Splitter2: TSplitter
        Left = 10
        Top = 256
        Width = 43
        Height = 6
        Cursor = crVSplit
        Align = alTop
        Beveled = True
      end
      object DBGrid1: TDBGrid
        Left = 10
        Top = 10
        Width = 43
        Height = 120
        Align = alTop
        BorderStyle = bsNone
        DataSource = DataSource1
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
      end
      object DBGrid2: TDBGrid
        Left = 10
        Top = 136
        Width = 43
        Height = 120
        Align = alTop
        BorderStyle = bsNone
        DataSource = DataSource2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
      end
      object DBGrid3: TDBGrid
        Left = 10
        Top = 262
        Width = 43
        Height = 116
        Align = alClient
        BorderStyle = bsNone
        DataSource = DataSource3
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 2
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
      end
    end
  end
  object CDSET1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    Parameters = <>
    Left = 20
    Top = 284
    object CDSET1MGTNO_YR: TStringField
      FieldName = 'MGTNO_YR'
    end
    object CDSET1SEQNO_YR: TIntegerField
      FieldName = 'SEQNO_YR'
    end
    object CDSET1CHK_YR: TStringField
      FieldName = 'CHK_YR'
    end
  end
  object CDSET2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    Parameters = <>
    Left = 21
    Top = 337
    object CDSET2MGTNO1: TStringField
      FieldName = 'MGTNO1'
    end
    object CDSET2SEQNO1: TIntegerField
      FieldName = 'SEQNO1'
    end
    object CDSET2FIS_YR1: TStringField
      FieldName = 'FIS_YR1'
    end
    object CDSET2DPRCSUM1: TFloatField
      FieldName = 'DPRCSUM1'
    end
    object CDSET2END_YR1: TStringField
      FieldName = 'END_YR1'
    end
    object CDSET2CHK_YR: TStringField
      FieldName = 'CHK_YR'
    end
    object CDSET2YN: TStringField
      FieldName = 'YN'
    end
  end
  object CDSET0: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '       A.MGTNO         MGTNO1,'
      '       A.SEQNO         SEQNO1,'
      '       C.FIS_YR        FIS_YR1,'
      
        '       C.PRE_DPRC_SUM + C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC0' +
        '4'
      
        '                      + C.DPRC05 + C.DPRC06 + C.DPRC07 + C.DPRC0' +
        '8'
      
        '                      + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC1' +
        '2  DPRCSUM1,'
      '       C.END_YR        END_YR1'
      '  FROM GCFXASDT A, GCFXASTT B, GCFADYDT C'
      ' WHERE'
      '       A.MGTNO = B.MGTNO'
      '   AND A.MGTNO = C.MGTNO'
      '   AND A.SEQNO = C.SEQNO')
    Left = 16
    Top = 229
    object CDSET0MGTNO1: TStringField
      FieldName = 'MGTNO1'
      Size = 9
    end
    object CDSET0SEQNO1: TIntegerField
      FieldName = 'SEQNO1'
    end
    object CDSET0FIS_YR1: TStringField
      FieldName = 'FIS_YR1'
      Size = 4
    end
    object CDSET0DPRCSUM1: TBCDField
      FieldName = 'DPRCSUM1'
      Precision = 18
      Size = 2
    end
    object CDSET0END_YR1: TStringField
      FieldName = 'END_YR1'
      Size = 4
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSET0
    Left = 58
    Top = 227
  end
  object DataSource2: TDataSource
    DataSet = CDSET1
    Left = 57
    Top = 285
  end
  object DataSource3: TDataSource
    DataSet = CDSET2
    Left = 62
    Top = 337
  end
end
