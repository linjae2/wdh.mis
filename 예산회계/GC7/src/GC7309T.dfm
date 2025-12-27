object GC7309S: TGC7309S
  Left = 269
  Top = 148
  Width = 500
  Height = 385
  Caption = 'GC7309S- '#44048#44033#49345#44033#44228#49328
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 492
    Height = 351
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 8
    TabOrder = 0
    object Label2: TLabel
      Left = 111
      Top = 53
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label3: TLabel
      Left = 111
      Top = 86
      Width = 48
      Height = 12
      Caption = #44288#47532#48512#49436
    end
    object Label5: TLabel
      Left = 111
      Top = 118
      Width = 48
      Height = 12
      Caption = #44396'    '#48516
    end
    object Label7: TLabel
      Left = 111
      Top = 177
      Width = 48
      Height = 12
      Caption = #51088#49328#44396#48516
      Visible = False
    end
    object Panel3: TPanel
      Left = 99
      Top = 134
      Width = 313
      Height = 41
      BevelOuter = bvNone
      TabOrder = 4
      object Label1: TLabel
        Left = 12
        Top = 15
        Width = 48
        Height = 12
        Caption = #44228#51221#44284#47785
      end
      object Label4: TLabel
        Left = 181
        Top = 15
        Width = 6
        Height = 12
        Caption = '~'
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
      Left = 102
      Top = 134
      Width = 313
      Height = 41
      BevelOuter = bvNone
      TabOrder = 5
      Visible = False
      object Label6: TLabel
        Left = 10
        Top = 15
        Width = 48
        Height = 12
        Caption = #44288#47532#48264#54840
      end
      object edMgtno: TEdit
        Left = 84
        Top = 11
        Width = 97
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object edSeqNO: TEdit
        Left = 183
        Top = 11
        Width = 41
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        Text = '1'
      end
    end
    object ed_year: TEdit
      Left = 185
      Top = 48
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 0
      Text = '1999'
    end
    object UpDown2: TUpDown
      Left = 226
      Top = 48
      Width = 15
      Height = 20
      Associate = ed_year
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 1
      Thousands = False
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 185
      Top = 82
      Width = 125
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCUFA
      TabOrder = 2
      OnClick = DBLCBoxCUFAClick
      OnKeyDown = DBLCBoxCUFAKeyDown
    end
    object rg1: TRadioGroup
      Left = 185
      Top = 104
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
    object cbx_asset_kbn: TComboBox
      Left = 186
      Top = 172
      Width = 85
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 6
      Visible = False
      OnKeyDown = cbx_asset_kbnKeyDown
      Items.Strings = (
        '1 '#51088#52404#51088#49328
        '2 '#44397#50976#51088#49328)
    end
    object pl_info: TPanel
      Left = 10
      Top = 261
      Width = 472
      Height = 32
      Align = alBottom
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 7
      object Gauge1: TGauge
        Left = 6
        Top = 6
        Width = 460
        Height = 20
        Align = alClient
        BackColor = clBtnFace
        BorderStyle = bsNone
        ForeColor = clBlue
        Progress = 0
      end
    end
    object Panel5: TPanel
      Left = 10
      Top = 293
      Width = 472
      Height = 48
      Align = alBottom
      BorderWidth = 8
      TabOrder = 8
      object lbl_msg: TLabel
        Left = 9
        Top = 9
        Width = 308
        Height = 30
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4227327
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object BitBtn2: TBitBtn
        Left = 318
        Top = 4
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
    object bbtSave: TBitBtn
      Left = 68
      Top = 202
      Width = 60
      Height = 30
      Hint = '01'
      Caption = '01 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 127
      Top = 202
      Width = 60
      Height = 30
      Hint = '02'
      Caption = '02 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 10
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn3: TBitBtn
      Left = 186
      Top = 202
      Width = 60
      Height = 30
      Hint = '03'
      Caption = '03 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 11
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn4: TBitBtn
      Left = 245
      Top = 202
      Width = 60
      Height = 30
      Hint = '04'
      Caption = '04 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 12
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn5: TBitBtn
      Left = 304
      Top = 202
      Width = 60
      Height = 30
      Hint = '05'
      Caption = '05 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 13
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn6: TBitBtn
      Left = 363
      Top = 202
      Width = 60
      Height = 30
      Hint = '06'
      Caption = '06 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 14
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn7: TBitBtn
      Left = 68
      Top = 231
      Width = 60
      Height = 30
      Hint = '07'
      Caption = '07 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 15
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn8: TBitBtn
      Left = 127
      Top = 231
      Width = 60
      Height = 30
      Hint = '08'
      Caption = '08 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 16
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn9: TBitBtn
      Left = 186
      Top = 231
      Width = 60
      Height = 30
      Hint = '09'
      Caption = '09 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 17
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn10: TBitBtn
      Left = 245
      Top = 231
      Width = 60
      Height = 30
      Hint = '10'
      Caption = '10 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 18
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn11: TBitBtn
      Left = 304
      Top = 231
      Width = 60
      Height = 30
      Hint = '11'
      Caption = '11 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 19
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
    object BitBtn12: TBitBtn
      Left = 363
      Top = 231
      Width = 60
      Height = 30
      Hint = '12'
      Caption = '12 '#50900
      ParentShowHint = False
      ShowHint = True
      TabOrder = 20
      OnClick = bbtSaveClick
      NumGlyphs = 2
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 32
    Top = 41
  end
  object CDSET_SEQ: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 389
    Top = 42
  end
end
