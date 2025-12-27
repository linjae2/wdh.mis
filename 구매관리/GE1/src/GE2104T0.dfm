object GE2104S0: TGE2104S0
  Left = 93
  Top = 43
  Width = 981
  Height = 655
  Caption = 'GE2104S0  '#44396#47588#50836#44396#44288#47532'('#50868#50689#48512#49436')-'#52712#54633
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
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 973
    Height = 574
    Align = alClient
    Caption = 'K'
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 94
      Width = 623
      Height = 479
      Align = alClient
      DataSource = DS_AdmSum
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnEditButtonClick = DBGrid1EditButtonClick
      Columns = <
        item
          Alignment = taCenter
          ButtonStyle = cbsEllipsis
          Expanded = False
          FieldName = 'SelectCd'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          Title.Alignment = taCenter
          Title.Caption = #49440#53469
          Width = 30
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'CaBuyReqNo'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44396#47588#48264#54840'('#49888#52397')'
          Width = 120
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'DTE'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49888#52397#51068#51088
          Width = 75
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'BUY_REQ_RSN'
          Title.Caption = #44396#47588#49324#50976
          Width = 97
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'SUM_BUY_NO'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44396#47588#48264#54840'('#50868#50689')'
          Width = 127
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'PROC_END_DTE'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #52712#54633#51068#51088
          Width = 83
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'PROC_END_YN'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #50756#47308
          Width = 38
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SelectCd'
          Title.Caption = #49888#52397
          Visible = True
        end>
    end
    object DBGrid2: TDBGrid
      Left = 624
      Top = 94
      Width = 348
      Height = 479
      Align = alRight
      DataSource = DS_MtrQry
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_ASSET_CLS'
          Title.Caption = #51088#49328#44396#48516
          Width = 31
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Width = 75
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_MTR_NM'
          Title.Alignment = taCenter
          Title.Caption = #47932' '#54408' '#47749
          Visible = True
        end
        item
          Color = clSilver
          Expanded = False
          FieldName = 'A_MTR_SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 78
          Visible = True
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 971
      Height = 93
      Align = alTop
      TabOrder = 2
      object Panel4: TPanel
        Left = 10
        Top = 12
        Width = 577
        Height = 69
        BevelInner = bvLowered
        TabOrder = 0
        object Label8: TLabel
          Left = 11
          Top = 41
          Width = 63
          Height = 13
          Caption = #49888#52397' '#44592#44036
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 179
          Top = 42
          Width = 8
          Height = 13
          Caption = '~'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 301
          Top = 41
          Width = 56
          Height = 13
          Caption = #52712#54633#51068#51088
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 12
          Top = 13
          Width = 63
          Height = 13
          Caption = #50868#50689' '#48512#49436
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label13: TLabel
          Left = 298
          Top = 14
          Width = 60
          Height = 13
          Caption = #44288#47532#48512#49436
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dtp_f: TDateTimePicker
          Left = 79
          Top = 37
          Width = 95
          Height = 21
          Date = 36098.425363541670000000
          Time = 36098.425363541670000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
        end
        object dtp_t: TDateTimePicker
          Left = 193
          Top = 37
          Width = 95
          Height = 21
          Date = 36098.425363541670000000
          Time = 36098.425363541670000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
        end
        object dtp_Dte: TDateTimePicker
          Left = 365
          Top = 37
          Width = 95
          Height = 21
          Date = 36098.425363541670000000
          Time = 36098.425363541670000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
        end
        object Combx_AdmDept: TComboBox
          Left = 80
          Top = 9
          Width = 80
          Height = 21
          AutoComplete = False
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          TabOrder = 3
          OnChange = Combx_AdmDeptChange
          OnClick = Combx_AdmDeptClick
          OnExit = Combx_AdmDeptExit
        end
        object stx_AdmDept: TStaticText
          Left = 161
          Top = 9
          Width = 126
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
          TabOrder = 4
        end
        object Bbt_Search: TBitBtn
          Left = 473
          Top = 33
          Width = 95
          Height = 30
          Caption = #51312#54924'(&F)'
          TabOrder = 5
          OnClick = Bbt_SearchClick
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
        object Combx_MgtDept: TComboBox
          Left = 366
          Top = 9
          Width = 73
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          TabOrder = 6
          OnClick = Combx_MgtDeptClick
        end
        object stx_MgtDeptNm: TStaticText
          Left = 441
          Top = 9
          Width = 127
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
          TabOrder = 7
        end
      end
      object Panel5: TPanel
        Left = 585
        Top = 12
        Width = 377
        Height = 69
        BevelInner = bvLowered
        Caption = 'Panel4'
        TabOrder = 1
        object Panel3: TPanel
          Left = 5
          Top = 17
          Width = 367
          Height = 33
          BevelInner = bvLowered
          Color = 16766421
          TabOrder = 0
          object Label9: TLabel
            Left = 7
            Top = 8
            Width = 154
            Height = 15
            Caption = #44396#47588#50836#44396#48264#54840'('#50868#50689')'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clPurple
            Font.Height = -15
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label3: TLabel
            Left = 180
            Top = 9
            Width = 8
            Height = 15
            Caption = '-'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 239
            Top = 9
            Width = 8
            Height = 15
            Caption = '-'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label11: TLabel
            Left = 295
            Top = 9
            Width = 8
            Height = 15
            Caption = '-'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object StaticText1: TStaticText
            Left = 166
            Top = 6
            Width = 13
            Height = 20
            BorderStyle = sbsSunken
            Caption = 'K'
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 0
          end
          object stx_Seq: TStaticText
            Left = 305
            Top = 6
            Width = 55
            Height = 20
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object ed_Yr: TEdit
            Left = 249
            Top = 5
            Width = 43
            Height = 23
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 2
            Text = '1999'
          end
          object ed_Dept: TEdit
            Left = 191
            Top = 5
            Width = 48
            Height = 21
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            TabOrder = 3
            OnChange = ed_DeptChange
          end
        end
      end
    end
    object DBGrid3: TDBGrid
      Left = 40
      Top = 336
      Width = 817
      Height = 176
      DataSource = DS_Sum
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 3
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Visible = False
      Columns = <
        item
          Expanded = False
          FieldName = 'A_ASSET_CLS'
          Width = 43
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MTR_CD'
          Width = 74
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MTR_NM'
          Width = 89
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MTR_SZ'
          Width = 69
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_UNT'
          Width = 53
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NewSumDte'
          Width = 59
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_REQ_QTY'
          Width = 84
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NewLine_No'
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_PROC_END_DTE'
          Width = 52
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_PROC_END_YN'
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_SUM_BUY_NO'
          Width = 53
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_SUM_CHO_CD'
          Width = 114
          Visible = True
        end>
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 574
    Width = 973
    Height = 54
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 860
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
    object BitBtn4: TBitBtn
      Left = 14
      Top = 8
      Width = 190
      Height = 41
      Caption = #44396#47588#50836#44396#44288#47532'('#50868#50689#48512#49436')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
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
    object BitBtn5: TBitBtn
      Left = 763
      Top = 8
      Width = 96
      Height = 41
      Caption = #51200#51109'(&S)'
      TabOrder = 2
      OnClick = BitBtn5Click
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
    object Bbt_Assemble: TBitBtn
      Left = 424
      Top = 9
      Width = 124
      Height = 39
      Caption = #49440#53469' '#47784#51004#44592
      TabOrder = 3
      Visible = False
      OnClick = Bbt_AssembleClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        3333333777777777F3333330F77777703333333733F3F3F73F33330FF0808077
        0333337F37F7F7F37F33330FF0807077033333733737F73F73F330FF77808707
        703337F37F37F37F37F330FF08807807703037F37F37F37F37F700FF08808707
        700377F37337F37F377330FF778078077033373F73F7F3733733330FF0808077
        0333337F37F7F7F37F33330FF08070770333337FF7F7F7FF7F33330000000000
        03333377777777777F33330F888777770333337FFFFFFFFF7F33330000000000
        033333777777777773333333307770333333333337FFF7F33333333330000033
        3333333337777733333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object DS_AdmSum: TDataSource
    DataSet = CDSet_AdmSum
    OnDataChange = DS_AdmSumDataChange
    Left = 360
    Top = 176
  end
  object DS_MtrQry: TDataSource
    DataSet = CDSet_MtrQry
    Left = 856
    Top = 232
  end
  object DS_Sum: TDataSource
    DataSet = CDSet_Sum
    Left = 352
    Top = 264
  end
  object CDSet_AdmSum: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet_AdmSum1CalcFields
    Parameters = <>
    Left = 440
    Top = 176
    object CDSet_AdmSumCaBuyReqNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaBuyReqNo'
      Calculated = True
    end
    object CDSet_AdmSumSelectCd: TStringField
      FieldName = 'SelectCd'
    end
    object CDSet_AdmSumBUY_CLS: TStringField
      FieldName = 'BUY_CLS'
    end
    object CDSet_AdmSumDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet_AdmSumYR: TStringField
      FieldName = 'YR'
    end
    object CDSet_AdmSumSEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet_AdmSumDTE: TStringField
      FieldName = 'DTE'
    end
    object CDSet_AdmSumADM_DEPT: TStringField
      FieldName = 'ADM_DEPT'
    end
    object CDSet_AdmSumPROC_END_YN: TStringField
      FieldName = 'PROC_END_YN'
    end
    object CDSet_AdmSumPROC_END_DTE: TStringField
      FieldName = 'PROC_END_DTE'
    end
    object CDSet_AdmSumSUM_BUY_NO: TStringField
      FieldName = 'SUM_BUY_NO'
    end
    object CDSet_AdmSumSUM_CHO_CD: TStringField
      FieldName = 'SUM_CHO_CD'
    end
    object CDSet_AdmSumID: TStringField
      FieldName = 'ID'
    end
    object CDSet_AdmSumUSER_DATE: TStringField
      FieldName = 'USER_DATE'
    end
    object CDSet_AdmSumStateFlag: TStringField
      FieldName = 'StateFlag'
    end
    object CDSet_AdmSumBUY_REQ_RSN: TStringField
      FieldName = 'BUY_REQ_RSN'
    end
  end
  object CDSet_Sum: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 456
    Top = 264
    object CDSet_SumA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDSet_SumA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDSet_SumA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDSet_SumA_MTR_NM: TStringField
      FieldName = 'A_MTR_NM'
    end
    object CDSet_SumA_MTR_SZ: TStringField
      FieldName = 'A_MTR_SZ'
    end
    object CDSet_SumA_UNT: TStringField
      FieldName = 'A_UNT'
    end
    object CDSet_SumCaBuyReqNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaBuyReqNo'
      Calculated = True
    end
    object CDSet_SumA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_SumA_REQ_DTE: TStringField
      FieldName = 'A_REQ_DTE'
    end
    object CDSet_SumA_REQ_QTY: TFloatField
      FieldName = 'A_REQ_QTY'
    end
    object CDSet_SumB_BUY_CLS: TStringField
      FieldName = 'B_BUY_CLS'
    end
    object CDSet_SumB_DEPT_CD: TStringField
      FieldName = 'B_DEPT_CD'
    end
    object CDSet_SumB_YR: TStringField
      FieldName = 'B_YR'
    end
    object CDSet_SumB_SEQ: TIntegerField
      FieldName = 'B_SEQ'
    end
    object CDSet_SumB_DTE: TStringField
      FieldName = 'B_DTE'
    end
    object CDSet_SumB_MTR_CNT: TIntegerField
      FieldName = 'B_MTR_CNT'
    end
    object CDSet_SumB_PROC_END_YN: TStringField
      FieldName = 'B_PROC_END_YN'
    end
    object CDSet_SumB_PROC_END_DTE: TStringField
      FieldName = 'B_PROC_END_DTE'
    end
    object CDSet_SumB_SUM_BUY_NO: TStringField
      FieldName = 'B_SUM_BUY_NO'
    end
    object CDSet_SumB_SUM_CHO_CD: TStringField
      FieldName = 'B_SUM_CHO_CD'
    end
    object CDSet_SumNewSumDte: TStringField
      FieldName = 'NewSumDte'
    end
    object CDSet_SumNewLine_No: TStringField
      FieldName = 'NewLine_No'
    end
    object CDSet_SumACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 30
    end
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet_MtrQry1CalcFields
    Parameters = <>
    Left = 912
    Top = 304
    object CDSet_MtrQryA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDSet_MtrQryA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDSet_MtrQryA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDSet_MtrQryA_MTR_NM: TStringField
      FieldName = 'A_MTR_NM'
    end
    object CDSet_MtrQryA_MTR_SZ: TStringField
      FieldName = 'A_MTR_SZ'
    end
    object CDSet_MtrQryA_UNT: TStringField
      FieldName = 'A_UNT'
    end
    object CDSet_MtrQryCaBuyReqNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaBuyReqNo'
      Calculated = True
    end
    object CDSet_MtrQryA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_MtrQryA_REQ_DTE: TStringField
      FieldName = 'A_REQ_DTE'
    end
    object CDSet_MtrQryA_REQ_QTY: TFloatField
      FieldName = 'A_REQ_QTY'
    end
    object CDSet_MtrQryB_BUY_CLS: TStringField
      FieldName = 'B_BUY_CLS'
    end
    object CDSet_MtrQryB_DEPT_CD: TStringField
      FieldName = 'B_DEPT_CD'
    end
    object CDSet_MtrQryB_YR: TStringField
      FieldName = 'B_YR'
    end
    object CDSet_MtrQryB_SEQ: TIntegerField
      FieldName = 'B_SEQ'
    end
    object CDSet_MtrQryB_DTE: TStringField
      FieldName = 'B_DTE'
    end
    object CDSet_MtrQryB_MTR_CNT: TIntegerField
      FieldName = 'B_MTR_CNT'
    end
    object CDSet_MtrQryB_PROC_END_YN: TStringField
      FieldName = 'B_PROC_END_YN'
    end
    object CDSet_MtrQryB_PROC_END_DTE: TStringField
      FieldName = 'B_PROC_END_DTE'
    end
    object CDSet_MtrQryB_SUM_BUY_NO: TStringField
      FieldName = 'B_SUM_BUY_NO'
    end
    object CDSet_MtrQryB_SUM_CHO_CD: TStringField
      FieldName = 'B_SUM_CHO_CD'
    end
    object CDSet_MtrQryNewSumDte: TStringField
      FieldName = 'NewSumDte'
    end
    object CDSet_MtrQryNewLine_No: TStringField
      FieldName = 'NewLine_No'
    end
    object CDSet_MtrQryACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 30
    end
  end
end
