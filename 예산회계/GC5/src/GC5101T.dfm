object GC5101S: TGC5101S
  Left = 2524
  Top = 271
  BorderStyle = bsSingle
  Caption = 'GC5101S '#44033#51333' '#48372#44256#49436' '#44288#47532
  ClientHeight = 446
  ClientWidth = 644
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 644
    Height = 446
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object Label2: TLabel
      Left = 285
      Top = 95
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label3: TLabel
      Left = 313
      Top = 146
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label5: TLabel
      Left = 313
      Top = 121
      Width = 24
      Height = 12
      Caption = #54200#49457
    end
    object Label4: TLabel
      Left = 285
      Top = 173
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Bevel1: TBevel
      Left = 9
      Top = 9
      Width = 626
      Height = 46
      Align = alTop
      Style = bsRaised
    end
    object Label9: TLabel
      Left = 285
      Top = 199
      Width = 48
      Height = 12
      Alignment = taCenter
      Caption = #52636#47141#48276#50948
    end
    object Label10: TLabel
      Left = 457
      Top = 122
      Width = 48
      Height = 12
      Caption = #52636#47141#44396#48516
    end
    object Panel1: TPanel
      Left = 9
      Top = 55
      Width = 253
      Height = 337
      Align = alLeft
      BorderWidth = 8
      TabOrder = 14
      object rdg_RepKbn: TRadioGroup
        Left = 9
        Top = 9
        Width = 235
        Height = 319
        Align = alClient
        ItemIndex = 0
        Items.Strings = (
          ' 1. '#50672#44036#50696#49328#50836#44396#49436
          ' 2. '#48516#44592#48324#50696#49328#48176#51221#49436
          ' 3. '#51032#47308#44592#44592' '#46020#51077#51652#54665' '#45236#50669#49436
          ' 4. '#51032#47308#44592#44592' '#44284#48324' '#54788#54889
          ' 5. '#51032#47308#44592#44592' '#48372#50976' '#54788#54889
          ' 6. '#50672#44036#50696#49328' '#51312#51221#54788#54889
          ' 7. '#50696#49328#50836#44396' '#48143' '#51312#51221' '#52509#44292#54364
          ' 8. '#50696#49328#44288#47532#48512
          ' 9. '#50696#49328#51665#54665#45236#50669#49436
          '10. '#50696#49328#51665#54665#49892#51201#54788#54889
          '11. '#50696#49328#51665#54665#49892#51201#54788#54889'('#50836#50557')'
          '12. '#50696#49328#44288#47532#48512'('#52628#49328#50529' '#51088#47308')')
        TabOrder = 0
        OnClick = rdg_RepKbnClick
      end
    end
    object pn_MM: TPanel
      Left = 273
      Top = 216
      Width = 292
      Height = 26
      BevelOuter = bvNone
      ParentColor = True
      TabOrder = 11
      Visible = False
      object Label6: TLabel
        Left = 26
        Top = 9
        Width = 36
        Height = 12
        Caption = #44592#51456#50900
      end
      object Label8: TLabel
        Left = 103
        Top = 8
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
      object ed_FromMM: TEdit
        Left = 70
        Top = 5
        Width = 24
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        TabOrder = 0
        Text = '1'
      end
      object UpDown2: TUpDown
        Left = 94
        Top = 5
        Width = 15
        Height = 20
        Associate = ed_FromMM
        Min = 1
        Max = 12
        Position = 1
        TabOrder = 1
        Thousands = False
      end
      object UpDown3: TUpDown
        Left = 143
        Top = 5
        Width = 15
        Height = 20
        Associate = ed_ToMM
        Min = 1
        Max = 12
        Position = 1
        TabOrder = 2
        Thousands = False
      end
      object ed_ToMM: TEdit
        Left = 119
        Top = 5
        Width = 24
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        TabOrder = 3
        Text = '1'
      end
    end
    object pn_date: TPanel
      Left = 273
      Top = 216
      Width = 340
      Height = 26
      BevelOuter = bvNone
      ParentColor = True
      TabOrder = 7
      Visible = False
      object Label1: TLabel
        Left = 12
        Top = 6
        Width = 48
        Height = 12
        Caption = #44592#51456#51068#51088
      end
      object Label7: TLabel
        Left = 160
        Top = 8
        Width = 18
        Height = 12
        Caption = ' - '
      end
      object dtp_From: TDateTimePicker
        Left = 70
        Top = 3
        Width = 97
        Height = 20
        Date = 36136.666351041670000000
        Time = 36136.666351041670000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object dtp_To: TDateTimePicker
        Left = 175
        Top = 3
        Width = 97
        Height = 20
        Date = 36137.444003240740000000
        Time = 36137.444003240740000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
      object bbtnDateSelector: TBitBtn
        Left = 274
        Top = 3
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
        TabOrder = 2
        OnClick = bbtnDateSelectorClick
      end
    end
    object UpDown1: TUpDown
      Left = 381
      Top = 91
      Width = 15
      Height = 20
      Associate = ed_YR
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 8
      Thousands = False
    end
    object ed_YR: TEdit
      Left = 343
      Top = 91
      Width = 38
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 0
      Text = '1999'
      OnChange = ed_YRChange
    end
    object ed_Dept: TEdit
      Left = 343
      Top = 143
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_dept: TDBLookupComboBox
      Left = 393
      Top = 143
      Width = 205
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_deptClick
    end
    object dblcombx_Bud_Cd: TDBLookupComboBox
      Left = 343
      Top = 117
      Width = 87
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS03
      TabOrder = 1
      OnClick = dblcombx_Bud_CdClick
      OnKeyDown = dblcombx_Bud_CdKeyDown
    end
    object ed_Acct: TEdit
      Left = 343
      Top = 169
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnChange = ed_AcctChange
      OnEnter = ed_AcctEnter
      OnExit = ed_AcctExit
    end
    object dblcombx_Acct_cd: TDBLookupComboBox
      Left = 393
      Top = 169
      Width = 205
      Height = 20
      BiDiMode = bdLeftToRight
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DSACBUD
      ParentBiDiMode = False
      TabOrder = 5
      OnClick = dblcombx_Acct_cdClick
    end
    object BitBtn2: TBitBtn
      Left = 598
      Top = 142
      Width = 24
      Height = 21
      TabOrder = 9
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
    object BitBtn1: TBitBtn
      Left = 598
      Top = 169
      Width = 24
      Height = 21
      TabOrder = 10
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
    object combx_levl: TComboBox
      Left = 343
      Top = 195
      Width = 87
      Height = 20
      Style = csDropDownList
      Color = 14342874
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ItemIndex = 0
      TabOrder = 6
      Text = #47785
      Items.Strings = (
        #47785
        #49464#47785
        #48372#51312#44228#51221)
    end
    object Panel4: TPanel
      Left = 204
      Top = 16
      Width = 235
      Height = 29
      BorderWidth = 1
      Caption = #44033#51333' '#48372#44256#49436' '#44288#47532
      Color = 14345971
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
    end
    object Panel3: TPanel
      Left = 9
      Top = 392
      Width = 626
      Height = 45
      Align = alBottom
      TabOrder = 13
      object bbt_print: TBitBtn
        Left = 440
        Top = 8
        Width = 85
        Height = 30
        Caption = #52636#47141'(&P)'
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
        Left = 531
        Top = 8
        Width = 85
        Height = 30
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
        Left = 8
        Top = 8
        Width = 113
        Height = 30
        Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
        Caption = #50641#49472#51200#51109'(&E)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = bbt_printClick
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
    object cb_rptkind: TComboBox
      Left = 510
      Top = 118
      Width = 87
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ItemIndex = 0
      TabOrder = 15
      Text = #48512#49436#53076#46300#48324
      Items.Strings = (
        #48512#49436#53076#46300#48324
        #44228#51221#44284#47785#48324
        #51204#45380#45824#48708#54364)
    end
  end
  object CDSetTemp: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT          C.HOSPI                                        ' +
        '   ['#49324#50629#51109']      ,'
      
        '         C.BUD_CD                                          ['#54200#49457#44396#48516 +
        ']    ,'
      '         C.ACCT_CD                ['#44228#51221#53076#46300']    ,'
      
        '         C.ACCT_CD   + CHAR(10) +  A.ACCT_NM               ['#44228#51221#44284#47785 +
        ']    ,'
      
        '         C.COST_UNT  + CHAR(10) +  D.DEPT_NM               ['#48512#49436'] ' +
        '       ,'
      ''
      
        '         CONVERT(VARCHAR(4), C.BUD_SEQNO)                  ['#51068#47144#48264#54840 +
        ']    ,'
      ''
      
        '         ISNULL(C.COMMENTS,'#39#39')                           ['#45236#50669']   ' +
        '     ,'
      
        '         ISNULL(C.PRE_COMMENTS,'#39#39')                       ['#51204#45380#46020' '#45236#50669 +
        '] ,'
      
        '         ISNULL(C.CHG_RSN,'#39#39')                            ['#51613#44048#49324#50976'] ' +
        '   ,'
      
        '         ISNULL(C.CTRL_RSN,'#39#39')                           ['#51312#51221#49324#50976'] ' +
        '   ,'
      ''
      
        '         FLOOR(ISNULL(C.PRE_ALLO_MONY /1000, 0)) * (CASE WHEN A.' +
        'BUD_CD = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) ['#51204#45380#46020' '#50836#44396#50696#49328']   ' +
        '   ,'
      
        '         FLOOR(ISNULL(C.REQ_MONY /1000, 0)) * (CASE WHEN A.BUD_C' +
        'D = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)      ['#50836#44396#50696#49328']       ' +
        '      ,'
      ''
      
        '         FLOOR(ISNULL(C.CTRL_MONY/1000, 0)) * (CASE WHEN A.BUD_C' +
        'D = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)      ['#51312#51221#50696#49328']  ,'
      
        '         FLOOR(ISNULL(C.ALLO_MONY/1000, 0)) * (CASE WHEN A.BUD_C' +
        'D = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)      ['#48176#51221#50696#49328']  ,'
      ''
      
        '         FLOOR(ISNULL(C.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [1'#48516#44592#50836#44396'] ,'
      
        '         FLOOR(ISNULL(C.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [2'#48516#44592#50836#44396'] ,'
      
        '         FLOOR(ISNULL(C.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [3'#48516#44592#50836#44396'] ,'
      
        '         FLOOR(ISNULL(C.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [4'#48516#44592#50836#44396'] ,'
      ''
      
        '         FLOOR(ISNULL(B.BASE_BUD/1000, 0)) * (CASE WHEN A.BUD_CD' +
        ' = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)       ['#44592#48376#50696#49328']  ,'
      
        '         FLOOR(ISNULL(B.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [1'#48516#44592#48176#51221'] ,'
      
        '         FLOOR(ISNULL(B.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [2'#48516#44592#48176#51221'] ,'
      
        '         FLOOR(ISNULL(B.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [3'#48516#44592#48176#51221'] ,'
      
        '         FLOOR(ISNULL(B.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             [4'#48516#44592#48176#51221'] ,'
      
        '         FLOOR(ISNULL(B.Q5/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39 +
        ' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END)             ['#49688#49884#48176#51221']'
      '    FROM GCCACCTT A, CCDEPART D,'
      '        (SELECT COST_UNT                    COST_UNT  ,'
      '                ACCT_CD                     ACCT_CD   ,'
      '                HOSPI                       HOSPI     ,'
      '                BUD_CD                      BUD_CD    ,'
      '                BUD_SEQNO                   BUD_SEQNO ,'
      '                SUM(ISNULL(BASE_BUD,0))     BASE_BUD  ,'
      
        '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)' +
        '*3+1 WHEN 1  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q1,'
      
        '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)' +
        '*3+1 WHEN 4  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q2,'
      
        '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)' +
        '*3+1 WHEN 7  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q3,'
      
        '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)' +
        '*3+1 WHEN 10 THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q4,'
      
        '                SUM(CASE FIS_MONTH WHEN '#39'99'#39' THEN ISNULL(BASE_BU' +
        'D,0) ELSE 0 END) Q5'
      '           FROM GCBGEXTT'
      '          WHERE FIS_YR     = '#39'2006'#39
      '           AND COST_UNT LIKE '#39'22BB%'#39
      '           AND ACCT_CD  LIKE '#39'51331%'#39
      '           AND BUD_CD   LIKE '#39'2%'#39
      
        '          GROUP BY FIS_YR,COST_UNT,ACCT_CD,BUD_CD,BUD_SEQNO,HOSP' +
        'I ) B,'
      '        (SELECT COST_UNT        COST_UNT  ,'
      '                ACCT_CD         ACCT_CD   ,'
      '    '#9'          HOSPI           HOSPI     ,'
      '                BUD_CD          BUD_CD    ,'
      '                BUD_SEQNO       BUD_SEQNO ,'
      
        '                MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN COMMENTS  ELSE ' +
        'null       END)    COMMENTS,'
      
        '                MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN null      ELSE ' +
        'COMMENTS   END)    PRE_COMMENTS,'
      
        '                MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN CHG_RSN   ELSE ' +
        'null       END)    CHG_RSN ,'
      
        '                MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN CTRL_RSN  ELSE ' +
        'null       END)    CTRL_RSN,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(REQ_MONY' +
        ',0)  ELSE 0 END)   REQ_MONY,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(CTRL_MON' +
        'Y,0) ELSE 0 END)   CTRL_MONY,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN (CASE ACT_STEP ' +
        'WHEN '#39'1'#39' THEN 0 ELSE ISNULL(ALLO_MONY,0) END) ELSE 0 END) ALLO_M' +
        'ONY,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN 0 ELSE (CASE AC' +
        'T_STEP WHEN '#39'1'#39' THEN 0 ELSE ISNULL(ALLO_MONY,0) END )END) PRE_AL' +
        'LO_MONY,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q1,0) EL' +
        'SE 0 END)  Q1,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q2,0) EL' +
        'SE 0 END)  Q2,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q3,0) EL' +
        'SE 0 END)  Q3,'
      
        '                SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q4,0) EL' +
        'SE 0 END)  Q4'
      '           FROM GCBGBGTT  A'
      '          WHERE FIS_YR    IN ('#39'2006'#39', '#39'2005'#39' )'
      '           AND COST_UNT  LIKE  '#39'22BB%'#39
      '           AND ACCT_CD   LIKE  '#39'51331%'#39
      '           AND ACT_STEP  LIKE  '#39'%'#39
      '           AND BUD_CD    LIKE  '#39'2%'#39
      
        '            AND COST_UNT IN (SELECT COST_UNT FROM GCBGBGTT WHERE' +
        ' FIS_YR = '#39'2006'#39')'
      
        '          GROUP BY COST_UNT, ACCT_CD, BUD_CD, BUD_SEQNO, HOSPI )' +
        ' C'
      '  WHERE C.COST_UNT  *= B.COST_UNT'
      '    AND C.ACCT_CD   *= B.ACCT_CD'
      '    AND C.HOSPI     *= B.HOSPI'
      '    AND C.BUD_CD    *= B.BUD_CD'
      '    AND C.BUD_SEQNO *= B.BUD_SEQNO'
      '    AND C.ACCT_CD   = A.ACCT_CD'
      '    AND C.COST_UNT  *= D.DEPT_CD'
      'ORDER BY 1, 2, 3, 4, 5')
    Left = 429
    Top = 68
    object CDSetTempDSDesigner: TStringField
      FieldName = #49324#50629#51109
      Size = 1
    end
    object CDSetTempDSDesigner2: TStringField
      FieldName = #54200#49457#44396#48516
      Size = 1
    end
    object CDSetTempStringField2: TStringField
      FieldKind = fkLookup
      FieldName = #44288
      LookupDataSet = CDSetAcctLevel
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'KWAN'
      KeyFields = #44228#51221#53076#46300
      LookupCache = True
      Lookup = True
    end
    object CDSetTempStringField: TStringField
      FieldKind = fkLookup
      FieldName = #54637
      LookupDataSet = CDSetAcctLevel
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'HANG'
      KeyFields = #44228#51221#53076#46300
      LookupCache = True
      Lookup = True
    end
    object CDSetTempField: TStringField
      FieldKind = fkLookup
      FieldName = #47785
      LookupDataSet = CDSetAcctLevel
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'MOK'
      KeyFields = #44228#51221#53076#46300
      LookupCache = True
      Lookup = True
    end
    object CDSetTempDSDesigner3: TStringField
      DisplayLabel = #49464#47785
      FieldName = #44228#51221#44284#47785
      Size = 110
    end
    object CDSetTempDSDesigner4: TStringField
      FieldName = #48512#49436
      Size = 56
    end
    object CDSetTempDSDesigner5: TStringField
      FieldName = #51068#47144#48264#54840
      Size = 4
    end
    object CDSetTempDSDesigner6: TStringField
      FieldName = #45236#50669
      Size = 230
    end
    object CDSetTempDSDesigner7: TStringField
      FieldName = #51204#45380#46020' '#45236#50669
      Size = 200
    end
    object CDSetTempDSDesigner8: TStringField
      FieldName = #51613#44048#49324#50976
      Size = 100
    end
    object CDSetTempDSDesigner9: TStringField
      FieldName = #51312#51221#49324#50976
      Size = 200
    end
    object CDSetTempDSDesigner10: TBCDField
      FieldName = #51204#45380#46020' '#50836#44396#50696#49328
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner11: TBCDField
      FieldName = #50836#44396#50696#49328
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner12: TBCDField
      FieldName = #51312#51221#50696#49328
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner13: TBCDField
      FieldName = #48176#51221#50696#49328
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner1: TBCDField
      FieldName = '1'#48516#44592#50836#44396
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner22: TBCDField
      FieldName = '2'#48516#44592#50836#44396
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner32: TBCDField
      FieldName = '3'#48516#44592#50836#44396
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner42: TBCDField
      FieldName = '4'#48516#44592#50836#44396
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner14: TBCDField
      FieldName = #44592#48376#50696#49328
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner15: TBCDField
      FieldName = '1'#48516#44592#48176#51221
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner23: TBCDField
      FieldName = '2'#48516#44592#48176#51221
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner33: TBCDField
      FieldName = '3'#48516#44592#48176#51221
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner43: TBCDField
      FieldName = '4'#48516#44592#48176#51221
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner16: TBCDField
      FieldName = #49688#49884#48176#51221
      Precision = 32
      Size = 0
    end
    object CDSetTempDSDesigner17: TStringField
      FieldName = #44228#51221#53076#46300
      Size = 9
    end
  end
  object CDSetAcctLevel: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      'C.ACCT_CD,'
      
        '(SELECT ACCT_CD + '#39' '#39'+CHAR(10) + ACCT_NM FROM GCCACCTT WHERE ACC' +
        'T_CD = A.ACCT1) KWAN,'
      
        '(SELECT ACCT_CD + '#39' '#39'+CHAR(10) + ACCT_NM FROM GCCACCTT WHERE ACC' +
        'T_CD = A.ACCT2) HANG,'
      
        '(SELECT ACCT_CD + '#39' '#39'+CHAR(10) + ACCT_NM FROM GCCACCTT WHERE ACC' +
        'T_CD = A.ACCT3) MOK,'
      
        '(SELECT ACCT_CD + '#39' '#39'+CHAR(10) + ACCT_NM FROM GCCACCTT WHERE ACC' +
        'T_CD = A.ACCT4) SEMOK,'
      
        '(SELECT ACCT_CD + '#39' '#39'+CHAR(10) + ACCT_NM FROM GCCACCTT WHERE ACC' +
        'T_CD = A.ACCT5) BOJO'
      'FROM GCCACCTT_CON A, GCCACCTT C'
      'WHERE C.ACCT_CD IN (A.ACCT3, A.ACCT4, A.ACCT5)'
      'AND C.ACCT_CD = A.ACCT_CD'
      'AND C.BUD_CD >= '#39'1'#39)
    Left = 510
    Top = 68
    object CDSetAcctLevelKWAN: TStringField
      FieldName = 'KWAN'
      Size = 110
    end
    object CDSetAcctLevelHANG: TStringField
      FieldName = 'HANG'
      Size = 110
    end
    object CDSetAcctLevelMOK: TStringField
      FieldName = 'MOK'
      Size = 110
    end
    object CDSetAcctLevelSEMOK: TStringField
      FieldName = 'SEMOK'
      Size = 110
    end
    object CDSetAcctLevelBOJO: TStringField
      FieldName = 'BOJO'
      Size = 110
    end
    object CDSetAcctLevelACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
  end
end
