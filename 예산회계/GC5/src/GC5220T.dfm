object GC5220S: TGC5220S
  Left = 247
  Top = 233
  BorderStyle = bsSingle
  Caption = 'GC5220S '#50696#49328#54633#51032'('#51649#51217#51077#47141')'
  ClientHeight = 578
  ClientWidth = 936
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
  OnCloseQuery = FormCloseQuery
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label23: TLabel
    Left = 14
    Top = 161
    Width = 24
    Height = 12
    Caption = #50672#44036
    Color = 14342874
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object Label24: TLabel
    Left = 14
    Top = 176
    Width = 24
    Height = 12
    Caption = #48516#44592
    Color = 14342874
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 298
    Width = 936
    Height = 236
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    OnKeyDown = DBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'LuAGRE_STEP'
        ReadOnly = True
        Title.Alignment = taCenter
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BUD_DTE'
        Title.Alignment = taCenter
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'COST_UNT'
        Title.Alignment = taCenter
        Width = 32
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuCOST_UNT'
        Title.Alignment = taCenter
        Width = 93
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ACCT_CD'
        Title.Alignment = taCenter
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuACCT_CD'
        Title.Alignment = taCenter
        Width = 127
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VENDOR'
        Title.Alignment = taCenter
        Width = 108
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TITLE'
        Title.Alignment = taCenter
        Width = 186
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ESTI_MONY'
        Title.Alignment = taCenter
        Width = 92
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USED_MONY'
        ReadOnly = True
        Title.Alignment = taCenter
        Width = 91
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 60
    Width = 936
    Height = 238
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object pn_data: TPanel
      Left = 369
      Top = 5
      Width = 562
      Height = 228
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 1
      object Label31: TLabel
        Left = 13
        Top = 101
        Width = 48
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #52292#51452
      end
      object Label33: TLabel
        Left = 13
        Top = 126
        Width = 48
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51201#50836
      end
      object Label34: TLabel
        Left = 13
        Top = 150
        Width = 48
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #52628#49328#50529
      end
      object Label12: TLabel
        Left = 13
        Top = 175
        Width = 48
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51665#54665#50529
      end
      object dbed_vendor: TDBEdit
        Left = 68
        Top = 97
        Width = 153
        Height = 20
        DataField = 'VENDOR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnChange = dbed_vendorChange
      end
      object dblcombx_vendor: TDBLookupComboBox
        Left = 224
        Top = 97
        Width = 216
        Height = 20
        DataField = 'VENDOR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'BIZSNO'
        ListField = 'VENDOR_NM'
        ListSource = GC7DMS.DSVC
        TabOrder = 1
        TabStop = False
      end
      object dbed_title: TDBEdit
        Left = 68
        Top = 122
        Width = 479
        Height = 20
        DataField = 'TITLE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
      end
      object dbed_est1_mony: TDBEdit
        Left = 68
        Top = 147
        Width = 153
        Height = 20
        DataField = 'ESTI_MONY'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        OnKeyDown = dbed_est1_monyKeyDown
      end
      object dbed_used_mony: TDBEdit
        Left = 68
        Top = 172
        Width = 153
        Height = 20
        DataField = 'USED_MONY'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
        OnKeyDown = dbed_used_monyKeyDown
      end
      object pn_key: TPanel
        Left = 6
        Top = 6
        Width = 550
        Height = 84
        Align = alTop
        TabOrder = 6
        object Label29: TLabel
          Left = 9
          Top = 11
          Width = 48
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #54633#51032#51068#51088
        end
        object Label30: TLabel
          Left = 9
          Top = 35
          Width = 48
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #48512#49436
        end
        object Label32: TLabel
          Left = 9
          Top = 59
          Width = 48
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44228#51221#44284#47785
        end
        object dbed_bud_dte: TDBEdit
          Left = 64
          Top = 7
          Width = 77
          Height = 20
          DataField = 'BUD_DTE'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 7
          OnChange = dbed_bud_dteChange
        end
        object dtp_bud_dte: TDateTimePicker
          Left = 64
          Top = 7
          Width = 153
          Height = 20
          Date = 36060.546890046290000000
          Time = 36060.546890046290000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
          TabStop = False
          OnChange = dtp_bud_dteChange
          OnEnter = dtp_bud_dteEnter
        end
        object dbed_Dept: TDBEdit
          Left = 64
          Top = 31
          Width = 153
          Height = 20
          CharCase = ecUpperCase
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 1
          OnChange = dbed_DeptChange
        end
        object DBLookupComboBox1: TDBLookupComboBox
          Left = 220
          Top = 31
          Width = 216
          Height = 20
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = GC7DMS.DSCU
          TabOrder = 2
          TabStop = False
        end
        object BitBtn3: TBitBtn
          Left = 438
          Top = 31
          Width = 24
          Height = 21
          TabOrder = 3
          OnClick = BitBtn3Click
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
        object BitBtn4: TBitBtn
          Left = 438
          Top = 56
          Width = 24
          Height = 21
          TabOrder = 6
          OnClick = BitBtn4Click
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
        object dblcombx_acctnm: TDBLookupComboBox
          Left = 220
          Top = 56
          Width = 216
          Height = 20
          DataField = 'ACCT_CD'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'ACCT_CD'
          ListField = 'ACCT_NM'
          ListSource = GC7DMS.DSACBUD
          TabOrder = 5
          TabStop = False
        end
        object dbed_acct: TDBEdit
          Left = 64
          Top = 56
          Width = 153
          Height = 20
          DataField = 'ACCT_CD'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 6
          TabOrder = 4
          OnChange = dbed_acctChange
        end
      end
      object BitBtn5: TBitBtn
        Left = 442
        Top = 97
        Width = 24
        Height = 21
        TabOrder = 2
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
    end
    object Panel2: TPanel
      Left = 5
      Top = 5
      Width = 364
      Height = 228
      Align = alLeft
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 0
      object Panel13: TPanel
        Left = 69
        Top = 6
        Width = 289
        Height = 216
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 289
          Height = 32
          Align = alTop
          BorderWidth = 4
          Color = 14342874
          TabOrder = 0
          object Label5: TLabel
            Left = 5
            Top = 5
            Width = 279
            Height = 11
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = #48176#51221#50529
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
            Left = 5
            Top = 16
            Width = 140
            Height = 11
            Align = alLeft
            Alignment = taCenter
            AutoSize = False
            Caption = #51204#52404
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label16: TLabel
            Left = 145
            Top = 16
            Width = 139
            Height = 11
            Align = alClient
            Alignment = taCenter
            AutoSize = False
            Caption = #44228#51221
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
        end
        object Panel10: TPanel
          Left = 0
          Top = 32
          Width = 289
          Height = 40
          Align = alTop
          TabOrder = 1
          object sttxt_YrBud: TStaticText
            Left = 3
            Top = 3
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object sttxt_QBud: TStaticText
            Left = 3
            Top = 20
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object sttxt_Acct_Q: TStaticText
            Left = 145
            Top = 20
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object sttxt_Acct_YR: TStaticText
            Left = 145
            Top = 3
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
        end
        object Panel8: TPanel
          Left = 0
          Top = 72
          Width = 289
          Height = 32
          Align = alTop
          BorderWidth = 4
          Color = 14342874
          TabOrder = 2
          object Label14: TLabel
            Left = 5
            Top = 5
            Width = 279
            Height = 11
            Align = alTop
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
          object Label19: TLabel
            Left = 5
            Top = 16
            Width = 140
            Height = 11
            Align = alLeft
            Alignment = taCenter
            AutoSize = False
            Caption = #51204#52404
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label35: TLabel
            Left = 145
            Top = 16
            Width = 139
            Height = 11
            Align = alClient
            Alignment = taCenter
            AutoSize = False
            Caption = #44228#51221
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
        end
        object Panel11: TPanel
          Left = 0
          Top = 104
          Width = 289
          Height = 40
          Align = alTop
          TabOrder = 3
          object sttxt_YrEst1: TStaticText
            Left = 3
            Top = 3
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object sttxt_QEst1: TStaticText
            Left = 3
            Top = 20
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object sttxt_Acct_QEst1: TStaticText
            Left = 145
            Top = 20
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object sttxt_Acct_Est1: TStaticText
            Left = 145
            Top = 3
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
        end
        object Panel9: TPanel
          Left = 0
          Top = 144
          Width = 289
          Height = 32
          Align = alTop
          BorderWidth = 4
          Color = 14342874
          TabOrder = 4
          object Label6: TLabel
            Left = 5
            Top = 5
            Width = 279
            Height = 11
            Align = alTop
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
          object Label10: TLabel
            Left = 5
            Top = 16
            Width = 140
            Height = 11
            Align = alLeft
            Alignment = taCenter
            AutoSize = False
            Caption = #51204#52404
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label15: TLabel
            Left = 145
            Top = 16
            Width = 139
            Height = 11
            Align = alClient
            Alignment = taCenter
            AutoSize = False
            Caption = #44228#51221
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
        end
        object Panel12: TPanel
          Left = 0
          Top = 176
          Width = 289
          Height = 40
          Align = alClient
          TabOrder = 5
          object sttxt_YrRslt: TStaticText
            Left = 3
            Top = 3
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object sttxt_QRslt: TStaticText
            Left = 3
            Top = 20
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object sttxt_Acct_QRslt: TStaticText
            Left = 145
            Top = 20
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object sttxt_Acct_YrRslt: TStaticText
            Left = 145
            Top = 3
            Width = 140
            Height = 17
            Alignment = taRightJustify
            AutoSize = False
            BorderStyle = sbsSunken
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
        end
      end
      object Panel6: TPanel
        Left = 6
        Top = 6
        Width = 63
        Height = 216
        Align = alLeft
        BorderWidth = 4
        Color = 14342874
        TabOrder = 0
        object Label36: TLabel
          Left = 5
          Top = 5
          Width = 18
          Height = 206
          Align = alLeft
          AutoSize = False
          Caption = '    '#50696'     '#49328'     '#54788'     '#54889
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          WordWrap = True
        end
        object Panel7: TPanel
          Left = 23
          Top = 5
          Width = 35
          Height = 206
          Align = alClient
          BevelOuter = bvNone
          BorderWidth = 5
          ParentColor = True
          TabOrder = 0
          object Label17: TLabel
            Left = 5
            Top = 5
            Width = 25
            Height = 29
            Align = alTop
            AutoSize = False
            Caption = #44396#48516
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label28: TLabel
            Left = 5
            Top = 151
            Width = 25
            Height = 26
            Align = alTop
            AutoSize = False
            Caption = #44396#48516
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label27: TLabel
            Left = 5
            Top = 77
            Width = 25
            Height = 26
            Align = alTop
            AutoSize = False
            Caption = #44396#48516
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label11: TLabel
            Left = 5
            Top = 34
            Width = 25
            Height = 16
            Align = alTop
            AutoSize = False
            Caption = #50672#44036
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label13: TLabel
            Left = 5
            Top = 50
            Width = 25
            Height = 27
            Align = alTop
            AutoSize = False
            Caption = #48516#44592
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label21: TLabel
            Left = 5
            Top = 103
            Width = 25
            Height = 20
            Align = alTop
            AutoSize = False
            Caption = #50672#44036
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label22: TLabel
            Left = 5
            Top = 123
            Width = 25
            Height = 28
            Align = alTop
            AutoSize = False
            Caption = #48516#44592
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label25: TLabel
            Left = 5
            Top = 177
            Width = 25
            Height = 17
            Align = alTop
            AutoSize = False
            Caption = #50672#44036
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label26: TLabel
            Left = 5
            Top = 194
            Width = 25
            Height = 12
            Align = alTop
            AutoSize = False
            Caption = #48516#44592
            Color = 14342874
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
        end
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 534
    Width = 936
    Height = 44
    Align = alBottom
    TabOrder = 1
    object bbt_New: TBitBtn
      Left = 503
      Top = 8
      Width = 85
      Height = 31
      Cursor = crHandPoint
      Caption = #49888#44508'(&N)'
      TabOrder = 0
      OnClick = bbt_NewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        033333777777777773333330777777703333333773F333773333333330888033
        33333FFFF7FFF7FFFFFF0000000000000003777777777777777F0FFFFFFFFFF9
        FF037F3333333337337F0F78888888887F037F33FFFFFFFFF37F0F7000000000
        8F037F3777777777F37F0F70AAAAAAA08F037F37F3333337F37F0F70ADDDDDA0
        8F037F37F3333337F37F0F70A99A99A08F037F37F3333337F37F0F70A99A99A0
        8F037F37F3333337F37F0F70AAAAAAA08F037F37FFFFFFF7F37F0F7000000000
        8F037F3777777777337F0F77777777777F037F3333333333337F0FFFFFFFFFFF
        FF037FFFFFFFFFFFFF7F00000000000000037777777777777773}
      NumGlyphs = 2
    end
    object bbt_undo: TBitBtn
      Left = 589
      Top = 8
      Width = 85
      Height = 31
      Caption = #52712#49548'(&C)'
      TabOrder = 1
      OnClick = bbt_undoClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF3333993333339993333377FF3333377FF3399993333339
        993337777FF3333377F3393999333333993337F777FF333337FF993399933333
        399377F3777FF333377F993339993333399377F33777FF33377F993333999333
        399377F333777FF3377F993333399933399377F3333777FF377F993333339993
        399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
        99333773FF3333777733339993333339933333773FFFFFF77333333999999999
        3333333777333777333333333999993333333333377777333333}
      NumGlyphs = 2
    end
    object bbt_save: TBitBtn
      Left = 675
      Top = 8
      Width = 85
      Height = 31
      Caption = #51200#51109'(&S)'
      TabOrder = 2
      OnClick = bbt_saveClick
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
    object bbt_delete: TBitBtn
      Left = 760
      Top = 8
      Width = 85
      Height = 31
      Caption = #49325#51228'(&D)'
      TabOrder = 3
      OnClick = bbt_deleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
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
    object bbt_Exit: TBitBtn
      Left = 845
      Top = 8
      Width = 85
      Height = 31
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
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
    object bbt_Print1: TBitBtn
      Left = 9
      Top = 7
      Width = 126
      Height = 30
      Caption = #44288#47532#48512#52636#47141'(&P)'
      TabOrder = 5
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
    object bbt_Excel: TBitBtn
      Left = 137
      Top = 7
      Width = 126
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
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
    Top = 0
    Width = 936
    Height = 60
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 40
      Top = 10
      Width = 48
      Height = 12
      Caption = #54633#51032#51068#51088
    end
    object Label7: TLabel
      Left = 185
      Top = 11
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label2: TLabel
      Left = 407
      Top = 10
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label3: TLabel
      Left = 68
      Top = 35
      Width = 24
      Height = 12
      Caption = #54200#49457
    end
    object Label4: TLabel
      Left = 379
      Top = 35
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object dtp_From: TDateTimePicker
      Left = 97
      Top = 7
      Width = 97
      Height = 20
      Date = 36136.666351041670000000
      Time = 36136.666351041670000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object dtp_To: TDateTimePicker
      Left = 200
      Top = 7
      Width = 97
      Height = 20
      Date = 36137.444003240740000000
      Time = 36137.444003240740000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object ed_Dept: TEdit
      Left = 436
      Top = 7
      Width = 51
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_Dept: TDBLookupComboBox
      Left = 488
      Top = 7
      Width = 177
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_AcctClick
    end
    object BitBtn2: TBitBtn
      Left = 665
      Top = 7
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
    object dblcombx_BudCd: TDBLookupComboBox
      Left = 97
      Top = 32
      Width = 97
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS03
      TabOrder = 4
      OnKeyDown = dblcombx_BudCdKeyDown
    end
    object ed_Acct: TEdit
      Left = 436
      Top = 32
      Width = 51
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
      OnChange = ed_AcctChange
    end
    object dblcombx_Acct: TDBLookupComboBox
      Left = 488
      Top = 32
      Width = 177
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DSACBUD
      TabOrder = 6
      OnClick = dblcombx_AcctClick
    end
    object BitBtn1: TBitBtn
      Left = 665
      Top = 31
      Width = 24
      Height = 21
      TabOrder = 9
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
    object bbt_Select2: TBitBtn
      Left = 842
      Top = 7
      Width = 86
      Height = 28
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
      TabOrder = 7
      OnClick = bbt_Select2Click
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
    object bbtnDateSelector: TBitBtn
      Left = 300
      Top = 7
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
      TabOrder = 10
      OnClick = bbtnDateSelectorClick
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 59
    Top = 356
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterDelete = CDSet1AfterDelete
    AfterScroll = CDSet1AfterScroll
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'select * from GCBGAGRT')
    Left = 28
    Top = 356
    object CDSet1LuAGRE_STEP: TStringField
      DisplayLabel = #54633#51032
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuAGRE_STEP'
      LookupDataSet = GC7DMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'AGRE_STEP'
      LookupCache = True
      Lookup = True
    end
    object CDSet1BUD_DTE: TStringField
      DisplayLabel = #54633#51032#51068#51088
      DisplayWidth = 10
      FieldName = 'BUD_DTE'
      EditMask = '9999-99-99;0'
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #48512#49436
      DisplayWidth = 5
      FieldName = 'COST_UNT'
    end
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
      DisplayLabel = #44228#51221
      DisplayWidth = 20
      FieldName = 'ACCT_CD'
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 12
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1VENDOR: TStringField
      DisplayLabel = #52292#51452
      DisplayWidth = 30
      FieldName = 'VENDOR'
      Size = 30
    end
    object CDSet1TITLE: TStringField
      DisplayLabel = #51201#50836
      DisplayWidth = 50
      FieldName = 'TITLE'
      Size = 50
    end
    object CDSet1ESTI_MONY: TFloatField
      DisplayLabel = #52628#49328#50529
      DisplayWidth = 15
      FieldName = 'ESTI_MONY'
      currency = True
    end
    object CDSet1USED_MONY: TFloatField
      DisplayLabel = #51665#54665#50529
      FieldName = 'USED_MONY'
      currency = True
    end
    object CDSet1FIS_YR: TStringField
      DisplayWidth = 4
      FieldName = 'FIS_YR'
    end
    object CDSet1LuCOST_UNT1: TStringField
      FieldKind = fkCalculated
      FieldName = 'LuCOST_UNT1'
      LookupCache = True
      Calculated = True
    end
    object CDSet1LuVENDOR_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_CD'
      LookupDataSet = GC7DMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1BUD_CD: TStringField
      DisplayWidth = 4
      FieldName = 'BUD_CD'
    end
    object CDSet1CaBUD_DTE: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaBUD_DTE'
      Size = 10
      Calculated = True
    end
    object CDSet1REGDTE: TStringField
      DisplayWidth = 10
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0;'
    end
    object CDSet1BUD_SEQ: TStringField
      FieldName = 'BUD_SEQ'
    end
    object CDSet1AGRE_STEP: TStringField
      DisplayWidth = 8
      FieldName = 'AGRE_STEP'
    end
    object CDSet1FIS_MONTH: TStringField
      DisplayWidth = 2
      FieldName = 'FIS_MONTH'
    end
    object CDSet1BUD_REQ_NO: TStringField
      FieldName = 'BUD_REQ_NO'
    end
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1AGRENO: TStringField
      FieldName = 'AGRENO'
    end
    object CDSet1OLD_BUD_DTE: TStringField
      FieldName = 'OLD_BUD_DTE'
    end
    object CDSet1OLD_COST_UNT: TStringField
      FieldName = 'OLD_COST_UNT'
    end
    object CDSet1OLD_BUD_CD: TStringField
      FieldName = 'OLD_BUD_CD'
    end
    object CDSet1OLD_ACCT_CD: TStringField
      FieldName = 'OLD_ACCT_CD'
    end
    object CDSet1OLD_EST1: TFloatField
      FieldName = 'OLD_EST1'
    end
    object CDSet1OLD_USED: TFloatField
      FieldName = 'OLD_USED'
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
    end
    object CDSet1BUD_SEQNO: TStringField
      FieldName = 'BUD_SEQNO'
    end
    object CDSet1NEWUP: TStringField
      FieldName = 'NEWUP'
    end
  end
end
