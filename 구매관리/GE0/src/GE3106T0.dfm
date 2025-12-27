object GE3106S0: TGE3106S0
  Left = 278
  Top = 221
  Width = 982
  Height = 630
  Caption = 'GE3106S0  '#51025#52272#50629#52404' '#48372#51613#44552' '#46321#47197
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label17: TLabel
    Left = 63
    Top = 14
    Width = 90
    Height = 13
    Caption = #44396#47588#50836#44396#48264#54840
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label18: TLabel
    Left = 296
    Top = 12
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label19: TLabel
    Left = 206
    Top = 12
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label20: TLabel
    Left = 365
    Top = 13
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label1: TLabel
    Left = 753
    Top = 12
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label5: TLabel
    Left = 687
    Top = 12
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label6: TLabel
    Left = 819
    Top = 13
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 974
    Height = 545
    Align = alClient
    Caption = ' '
    TabOrder = 0
    object dbgdDetail: TDBGrid
      Left = 1
      Top = 80
      Width = 972
      Height = 439
      Align = alClient
      DataSource = dsr3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Visible = False
      Columns = <
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_SEQ_NO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #50672#48264
          Width = 37
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'lupBidNM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44228#50557#48169#48277
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clPurple
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 60
          Visible = True
        end
        item
          Alignment = taRightJustify
          Color = clSilver
          Expanded = False
          FieldName = 'A_BID_GRP_CD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44396#47353
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clPurple
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 34
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'lupAccNM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 62
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clSilver
          Expanded = False
          FieldName = 'A_ASSET_CLS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51088
          Width = 25
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_MTR_CD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Width = 63
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_MTR_SUBCD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = 'SUB'
          Width = 26
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'B_MTR_NM_KOR'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 184
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'B_SZ'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 116
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'B_UNT'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 35
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_QTY'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #49688#47049
          Width = 95
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_INS_M1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44204#51201#44032'1'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clTeal
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_INS_M2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44204#51201#44032'2'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clTeal
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_INS_M3'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44204#51201#44032'3'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clTeal
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_INS_M4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #49892#50696#44032'1'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clTeal
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_INS_M5'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #49892#50696#44032'2'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clTeal
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_BEF_PRC'
          Title.Alignment = taCenter
          Title.Caption = #51333#51204#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 89
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_SER_PRC'
          Title.Alignment = taCenter
          Title.Caption = #51312#49324#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 92
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_MONY'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44552' '#50529
          Width = 89
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_REM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #48708#44256
          Width = 52
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_END_YN'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #50756#47308
          Width = 38
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'calMode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          Visible = True
        end>
    end
    object dbgd1: TDBGrid
      Left = 1
      Top = 80
      Width = 972
      Height = 439
      Hint = 'Title'#51012' Click'#54616#49884#47732' '#51221#47148#46121#45768#45796'.'
      Align = alClient
      DataSource = DS_M
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clTeal
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ParentShowHint = False
      PopupMenu = PopupMenu1
      ShowHint = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgd1ColExit
      OnKeyDown = dbgd1KeyDown
      OnTitleClick = dbgd1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'A_APP_VEN_NO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clPurple
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51025#52272#50629#52404#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clPurple
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 86
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_VENDOR_NM'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51025#52272' '#50629#52404' '#47749
          Width = 136
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_APP_EVI_MONY'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clPurple
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #48372' '#51613' '#44552
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clPurple
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_CASH_CD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          PickList.Strings = (
            '1'
            '2')
          Title.Caption = #48708#44256
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clMaroon
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 32
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_PRESI'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45824#54364#51088
          Width = 97
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_BIZSNO'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51088#46321#47197' '#48264#54840
          Width = 109
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_PHONE1'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51204#54868' '#48264#54840
          Width = 106
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_ADDR'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51452' '#49548
          Width = 216
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'StateFlg'
          Visible = False
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 972
      Height = 79
      Align = alTop
      TabOrder = 1
      object Label30: TLabel
        Left = 205
        Top = 16
        Width = 7
        Height = 13
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label31: TLabel
        Left = 328
        Top = 16
        Width = 7
        Height = 13
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label29: TLabel
        Left = 262
        Top = 16
        Width = 7
        Height = 13
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label28: TLabel
        Left = 117
        Top = 16
        Width = 68
        Height = 13
        Caption = #51077#52272' '#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 757
        Top = 20
        Width = 70
        Height = 13
        Caption = #54408#51032#49436#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 327
        Top = 47
        Width = 28
        Height = 13
        Caption = #48708#44256
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object spb0: TSpeedButton
        Left = 75
        Top = 42
        Width = 114
        Height = 23
        Hint = #48512#49436#51312#54924
        Caption = #44144#47000#52376' '#51312#54924
        Enabled = False
        Flat = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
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
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = spb0Click
      end
      object Label4: TLabel
        Left = 389
        Top = 15
        Width = 28
        Height = 13
        Caption = #54924#52264
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object edtNum_Bidseq: TNumEdit
        Left = 422
        Top = 12
        Width = 41
        Height = 21
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 4
        ParentFont = False
        TabOrder = 9
        Text = '    1'
        Value = 1.000000000000000000
        ErrorMessage = '[No Text]'
      end
      object sedYear: TSpinEdit
        Left = 274
        Top = 11
        Width = 52
        Height = 22
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        MaxLength = 4
        MaxValue = 2500
        MinValue = 1900
        ParentFont = False
        TabOrder = 0
        Value = 1999
      end
      object stxType: TStaticText
        Left = 192
        Top = 14
        Width = 11
        Height = 17
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = 'O'
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 7
      end
      object stxDept: TStaticText
        Left = 216
        Top = 12
        Width = 43
        Height = 21
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = 'PU'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 4
      end
      object edtNum: TNumEdit
        Left = 337
        Top = 12
        Width = 41
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 1
        Text = '    0'
        ErrorMessage = '[No Text]'
      end
      object bbtSearch: TBitBtn
        Left = 469
        Top = 5
        Width = 103
        Height = 35
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = bbtSearchClick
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
      object stCnslt_no: TStaticText
        Left = 829
        Top = 16
        Width = 135
        Height = 20
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object DBEdit2: TDBEdit
        Left = 357
        Top = 43
        Width = 307
        Height = 21
        DataField = 'A_REM'
        DataSource = DS_M
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
      end
      object DTP1: TDateTimePicker
        Left = 608
        Top = 11
        Width = 49
        Height = 21
        Date = 36296.406023263890000000
        Time = 36296.406023263890000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 6
        Visible = False
      end
      object stVenNm: TStaticText
        Left = 191
        Top = 43
        Width = 116
        Height = 21
        AutoSize = False
        BorderStyle = sbsSunken
        TabOrder = 8
      end
    end
    object DBNavigator1: TDBNavigator
      Left = 1
      Top = 519
      Width = 972
      Height = 25
      DataSource = DS_M
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alBottom
      Hints.Strings = (
        #47592#50526
        #50526#51004#47196
        #46244#47196
        #47592#46244
        #52628#44032
        #49325#51228
        #49688#51221
        #51200#51109
        #52712#49548
        #44256#52824#44592)
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 545
    Width = 974
    Height = 58
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 867
      Top = 8
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
    object bbt_Ven_Man: TBitBtn
      Left = 7
      Top = 8
      Width = 108
      Height = 41
      Hint = #51025#52272#50629#52404#47484' '#51312#54924#54616#44256#51088' '#54624' '#46412' Click'#54633#45768#45796'!!'
      Caption = #44144#47000#52376' '#44288#47532
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_Ven_ManClick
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
    object bbtInsertM: TBitBtn
      Left = 461
      Top = 8
      Width = 155
      Height = 41
      Hint = #51077#52272#48264#54840#50640' '#45824#54620' '#51025#52272#50629#52404' '#48372#51613#44552#51012' '#46321#47197' '#54616#49888' '#54980'  Click'#54633#45768#45796'.'
      Caption = #51204' '#51025#52272#50629#52404#46321#47197'(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbtInsertMClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
        333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
        0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
        0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
        33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
        B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
        3BB33773333773333773B333333B3333333B7333333733333337}
      NumGlyphs = 2
    end
    object bbtDeleteM: TBitBtn
      Left = 616
      Top = 8
      Width = 155
      Height = 41
      Hint = #51077#52272#48264#54840#50640' '#44288#47144#46108' '#51204#52404' '#51025#52272#50629#52404#47484' '#49325#51228#54616#44256#51088' '#54624' '#46412' Click'#54633#45768#45796'.'
      Caption = #51204' '#51025#52272#50629#52404#49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbtDeleteMClick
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
    object bbtSave: TBitBtn
      Left = 771
      Top = 8
      Width = 96
      Height = 41
      Hint = #51088#47308#47484'  '#52628#44032', '#49688#51221' '#49884' Click'#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbtSaveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
        000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
        00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
        F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
        0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
        FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
        FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
        0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
        00333377737FFFFF773333303300000003333337337777777333}
      NumGlyphs = 2
    end
    object bbtNew_Bidseq: TBitBtn
      Left = 324
      Top = 8
      Width = 137
      Height = 41
      Hint = #54788#51116#51032' '#51077#52272' '#48264#54840#50640' '#49352#47196#50868' '#54924#52264#47484' '#52628#44032' '#49884' '#49440#53469#54633#45768#45796'.'
      Caption = #49352' '#54924#52264' '#49373#49457
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbtNew_BidseqClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
        333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
        0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
        0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
        33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
        B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
        3BB33773333773333773B333333B3333333B7333333733333337}
      NumGlyphs = 2
    end
    object bbt3107: TBitBtn
      Left = 116
      Top = 9
      Width = 173
      Height = 41
      Hint = #51077#52272#51089#50629' '#50756#47308' '#54980' '#50629#52404#48324' '#48372#51613#44552' '#46321#47197#51004#47196' '#51060#46041' '#49884' '#49440#53469' '#54620#45796'!!'
      Caption = #51025#52272#50629#52404#48324' '#51025#52272#44032' '#44288#47532
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      OnClick = bbt3107Click
    end
  end
  object dsr2: TDataSource
    DataSet = CDSet2
    Left = 116
    Top = 149
  end
  object dsr3: TDataSource
    DataSet = CDSet3
    Left = 116
    Top = 197
  end
  object DS_M: TDataSource
    DataSet = CDS_M
    OnStateChange = DS_MStateChange
    Left = 588
    Top = 172
  end
  object DS_Vend: TDataSource
    DataSet = CDS_Vend
    Left = 116
    Top = 249
  end
  object DS_T: TDataSource
    DataSet = CDS_T
    Left = 588
    Top = 228
  end
  object PopupMenu1: TPopupMenu
    Left = 400
    Top = 197
    object N2: TMenuItem
      Caption = #54872#50984' '#51312#54924
      OnClick = N2Click
    end
    object N1: TMenuItem
      Caption = #51077#52272' '#52280#44032#50896' '#47749#48512' '#52636#47141
      OnClick = N1Click
    end
    object N3: TMenuItem
      Caption = #51077#52272#50629#52404' '#51077#52272#51312#49436' '#52636#47141
      OnClick = N3Click
    end
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 176
    Top = 152
    object CDSet2BID_CLS: TStringField
      FieldName = 'BID_CLS'
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2YR: TStringField
      FieldName = 'YR'
    end
    object CDSet2SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet2NAT_CLS: TStringField
      FieldName = 'NAT_CLS'
    end
    object CDSet2WRK_DTE: TStringField
      FieldName = 'WRK_DTE'
    end
    object CDSet2INS_PER: TFloatField
      FieldName = 'INS_PER'
    end
    object CDSet2TOT_MONY: TFloatField
      FieldName = 'TOT_MONY'
      currency = True
    end
    object CDSet2PROC_END_CD: TStringField
      FieldName = 'PROC_END_CD'
    end
    object CDSet2PROC_END_DTE: TStringField
      FieldName = 'PROC_END_DTE'
    end
    object CDSet2CNSLT_NO: TStringField
      FieldName = 'CNSLT_NO'
    end
    object CDSet2BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
    end
    object CDSet2BUD_AGRE_MONY: TFloatField
      FieldName = 'BUD_AGRE_MONY'
    end
    object CDSet2REM: TStringField
      FieldName = 'REM'
    end
    object CDSet2ID: TStringField
      FieldName = 'ID'
    end
    object CDSet2USER_DATE: TStringField
      FieldName = 'USER_DATE'
    end
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 176
    Top = 200
    object CDSet3A_BID_CLS: TStringField
      FieldName = 'A_BID_CLS'
    end
    object CDSet3A_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDSet3A_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDSet3A_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDSet3A_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet3A_SEQ_NO: TIntegerField
      FieldName = 'A_SEQ_NO'
    end
    object CDSet3A_ACCT_CD: TStringField
      FieldName = 'A_ACCT_CD'
    end
    object CDSet3A_BID_CLS_CD: TStringField
      FieldName = 'A_BID_CLS_CD'
    end
    object CDSet3A_BID_GRP_CD: TStringField
      FieldName = 'A_BID_GRP_CD'
    end
    object CDSet3A_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDSet3A_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDSet3A_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDSet3A_MAKER_CD_1: TStringField
      FieldName = 'A_MAKER_CD_1'
    end
    object CDSet3A_INS_M1: TFloatField
      FieldName = 'A_INS_M1'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_MAKER_CD_2: TStringField
      FieldName = 'A_MAKER_CD_2'
    end
    object CDSet3A_INS_M2: TFloatField
      FieldName = 'A_INS_M2'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_MAKER_CD_3: TStringField
      FieldName = 'A_MAKER_CD_3'
    end
    object CDSet3A_INS_M3: TFloatField
      FieldName = 'A_INS_M3'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_MAKER_CD_4: TStringField
      FieldName = 'A_MAKER_CD_4'
    end
    object CDSet3A_INS_M4: TFloatField
      FieldName = 'A_INS_M4'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_MAKER_CD_5: TStringField
      FieldName = 'A_MAKER_CD_5'
    end
    object CDSet3A_INS_M5: TFloatField
      FieldName = 'A_INS_M5'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_INS_BO: TFloatField
      FieldName = 'A_INS_BO'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_INS_PER: TFloatField
      FieldName = 'A_INS_PER'
      DisplayFormat = '#,##0'
    end
    object CDSet3A_BEF_PRC: TFloatField
      FieldName = 'A_BEF_PRC'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_QTY: TFloatField
      FieldName = 'A_QTY'
      DisplayFormat = '#,##0'
    end
    object CDSet3A_SER_PRC: TFloatField
      FieldName = 'A_SER_PRC'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_SER_RAT: TFloatField
      FieldName = 'A_SER_RAT'
      DisplayFormat = '#,##0'
    end
    object CDSet3A_MONY: TFloatField
      FieldName = 'A_MONY'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet3A_WIN_VEN_CD: TStringField
      FieldName = 'A_WIN_VEN_CD'
    end
    object CDSet3A_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
      currency = True
    end
    object CDSet3A_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDSet3A_BUD_AGRE_NO: TStringField
      FieldName = 'A_BUD_AGRE_NO'
    end
    object CDSet3A_BUD_AGRE_MONY: TFloatField
      FieldName = 'A_BUD_AGRE_MONY'
    end
    object CDSet3A_CNSLT_NO: TStringField
      FieldName = 'A_CNSLT_NO'
    end
    object CDSet3A_CONT_NO: TStringField
      FieldName = 'A_CONT_NO'
    end
    object CDSet3A_NOWIN_CNT: TIntegerField
      FieldName = 'A_NOWIN_CNT'
    end
    object CDSet3A_MID_MAN_YN: TStringField
      FieldName = 'A_MID_MAN_YN'
    end
    object CDSet3A_END_YN: TStringField
      FieldName = 'A_END_YN'
    end
    object CDSet3B_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDSet3B_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
    end
    object CDSet3B_SZ: TStringField
      FieldName = 'B_SZ'
    end
    object CDSet3B_UNT: TStringField
      FieldName = 'B_UNT'
    end
    object CDSet3lupAccNM: TStringField
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'lupAccNM'
      LookupDataSet = DM2.CDSet01
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'B_ACCT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3lupMaker1: TStringField
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'lupMaker1'
      LookupDataSet = DM2.CDS_Maker
      LookupKeyFields = 'MAKER_CD'
      LookupResultField = 'MAKER_NM'
      KeyFields = 'A_MAKER_CD_1'
      LookupCache = True
      Size = 40
      Lookup = True
    end
    object CDSet3lupMaker2: TStringField
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'lupMaker2'
      LookupDataSet = DM2.CDS_Maker
      LookupKeyFields = 'MAKER_CD'
      LookupResultField = 'MAKER_NM'
      KeyFields = 'A_MAKER_CD_2'
      LookupCache = True
      Size = 40
      Lookup = True
    end
    object CDSet3lupMaker3: TStringField
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'lupMaker3'
      LookupDataSet = DM2.CDS_Maker
      LookupKeyFields = 'MAKER_CD'
      LookupResultField = 'MAKER_NM'
      KeyFields = 'A_MAKER_CD_3'
      LookupCache = True
      Size = 40
      Lookup = True
    end
    object CDSet3lupMaker4: TStringField
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'lupMaker4'
      LookupDataSet = DM2.CDS_Maker
      LookupKeyFields = 'MAKER_CD'
      LookupResultField = 'MAKER_NM'
      KeyFields = 'A_MAKER_CD_4'
      LookupCache = True
      Size = 40
      Lookup = True
    end
    object CDSet3lupMaker5: TStringField
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'lupMaker5'
      LookupDataSet = DM2.CDS_Maker
      LookupKeyFields = 'MAKER_CD'
      LookupResultField = 'MAKER_NM'
      KeyFields = 'A_MAKER_CD_5'
      LookupCache = True
      Size = 40
      Lookup = True
    end
    object CDSet3BUY_REQ_NO: TStringField
      FieldName = 'BUY_REQ_NO'
    end
    object CDSet3A_INS_S_MONY: TFloatField
      FieldName = 'A_INS_S_MONY'
    end
    object CDSet3WIN_MIN_MONY: TFloatField
      FieldName = 'WIN_MIN_MONY'
    end
    object CDSet3WIN_CNT: TIntegerField
      FieldName = 'WIN_CNT'
    end
  end
  object CDS_Vend: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 176
    Top = 248
  end
  object CDS_M: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterEdit = CDS_M_1AfterEdit
    BeforeDelete = CDS_M_1BeforeDelete
    Parameters = <>
    Left = 648
    Top = 176
    object CDS_MA_APP_VEN_NO: TStringField
      FieldName = 'A_APP_VEN_NO'
    end
    object CDS_MA_BID_CLS: TStringField
      FieldName = 'A_BID_CLS'
    end
    object CDS_MA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDS_MA_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDS_MA_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDS_MA_NAT_CLS: TStringField
      FieldName = 'A_NAT_CLS'
    end
    object CDS_MA_APP_DTE: TStringField
      FieldName = 'A_APP_DTE'
    end
    object CDS_MA_APP_EVI_MONY: TFloatField
      FieldName = 'A_APP_EVI_MONY'
      DisplayFormat = '###,###,##0'
    end
    object CDS_MA_APP_TOT_MONY: TFloatField
      FieldName = 'A_APP_TOT_MONY'
    end
    object CDS_MA_BID_SEQ: TStringField
      FieldName = 'A_BID_SEQ'
    end
    object CDS_MA_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDS_MA_CASH_CD: TStringField
      FieldName = 'A_CASH_CD'
    end
    object CDS_MA_ID: TStringField
      FieldName = 'A_ID'
    end
    object CDS_MA_USER_DATE: TStringField
      FieldName = 'A_USER_DATE'
    end
    object CDS_MB_VENDOR_NM: TStringField
      FieldName = 'B_VENDOR_NM'
    end
    object CDS_MB_PRESI: TStringField
      FieldName = 'B_PRESI'
    end
    object CDS_MB_ADDR: TStringField
      DisplayWidth = 100
      FieldName = 'B_ADDR'
      Size = 100
    end
    object CDS_MB_BIZSNO: TStringField
      FieldName = 'B_BIZSNO'
    end
    object CDS_MB_PHONE1: TStringField
      FieldName = 'B_PHONE1'
    end
    object CDS_MStateFlg: TStringField
      FieldName = 'StateFlg'
    end
  end
  object CDS_T: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 656
    Top = 232
  end
end
