object GE4101S0: TGE4101S0
  Left = 2206
  Top = 218
  BorderStyle = bsSingle
  Caption = 'GE4101S0  '#51077#44256' '#44288#47532
  ClientHeight = 560
  ClientWidth = 971
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label12: TLabel
    Left = 48
    Top = 21
    Width = 84
    Height = 13
    Caption = #51077#44256#51648#49884#48264#54840
  end
  object Label14: TLabel
    Left = 281
    Top = 19
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label15: TLabel
    Left = 191
    Top = 19
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label16: TLabel
    Left = 353
    Top = 20
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label17: TLabel
    Left = 741
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label18: TLabel
    Left = 677
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label19: TLabel
    Left = 803
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 971
    Height = 509
    Align = alClient
    Caption = ' '
    TabOrder = 0
    object dbgd_In: TDBGrid
      Left = 1
      Top = 115
      Width = 969
      Height = 393
      TabStop = False
      Align = alClient
      DataSource = DS_ConSendNo
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      PopupMenu = PopupMenu1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgd_InColExit
      OnEditButtonClick = dbgd_InEditButtonClick
      OnKeyDown = dbgd_InKeyDown
      Columns = <
        item
          ButtonStyle = cbsEllipsis
          Color = clWhite
          Expanded = False
          FieldName = 'SelectCd'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49440#53469
          Title.Color = 12176070
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 31
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_ASSET_CLS'
          ReadOnly = True
          Title.Caption = #51088#49328#44396#48516
          Title.Color = 12176070
          Width = 32
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_MTR_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Title.Color = 12176070
          Width = 72
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_MTR_SUBCD'
          ReadOnly = True
          Title.Caption = 'SUB'
          Title.Color = 12176070
          Width = 31
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'C_MTR_NM_KOR'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932' '#54408' '#47749
          Title.Color = 12176070
          Width = 224
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'C_SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508' '#44201
          Title.Color = 12176070
          Width = 49
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'C_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Title.Color = 12176070
          Width = 37
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'CASE_UNT'
          ReadOnly = True
          Title.Caption = #54252#51109#45800#50948
          Title.Color = 12176070
          Width = 31
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'CONV_QTY'
          ReadOnly = True
          Title.Caption = #54872#49328#49688#47049
          Title.Color = 12176070
          Width = 31
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_CONT_POINT_QTY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48156#51452#49688#47049
          Title.Color = 12176070
          Width = 63
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clWhite
          Expanded = False
          FieldName = 'NON_IN_QTY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48120#51077#44256#47049
          Title.Color = 12176070
          Width = 65
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'QTY'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#49688#47049
          Title.Color = 12176070
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 60
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_PRC'
          Title.Alignment = taCenter
          Title.Caption = #45800#44032
          Title.Color = 12176070
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 77
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'Sum_mony'
          Title.Alignment = taCenter
          Title.Caption = #44552' '#50529
          Title.Color = 12176070
          Width = 79
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_MAKER_CD'
          Title.Alignment = taCenter
          Title.Caption = #51228#51312#50629#52404
          Title.Color = 12176070
          Visible = False
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_PUTIN_END_YN'
          Title.Alignment = taCenter
          Title.Caption = #50756#47308
          Title.Color = 12176070
          Visible = False
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'B_CONT_DTE'
          Title.Color = 12176070
          Visible = False
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'StateFlag'
          Title.Color = 12176070
          Visible = False
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'A_LINE_NO'
          Title.Color = 12176070
          Visible = False
        end
        item
          Alignment = taCenter
          Color = 14013909
          Expanded = False
          FieldName = 'EZTRAN'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = 'EZ_'#44228#50557
          Title.Color = 14013909
          Visible = True
        end>
    end
    object sgd_In: TStringGrid
      Left = 112
      Top = 267
      Width = 297
      Height = 113
      ColCount = 4
      DefaultRowHeight = 17
      FixedCols = 0
      TabOrder = 2
      Visible = False
      ColWidths = (
        72
        73
        67
        64)
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 969
      Height = 114
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 736
        Top = 14
        Width = 63
        Height = 13
        Caption = #47932#54408' '#44148#49688
      end
      object Label13: TLabel
        Left = 560
        Top = 70
        Width = 70
        Height = 13
        Caption = #44144#47000#52376#53076#46300
      end
      object Label7: TLabel
        Left = 560
        Top = 43
        Width = 63
        Height = 13
        Caption = #51077#44256' '#48512#49436
      end
      object Label8: TLabel
        Left = 560
        Top = 14
        Width = 63
        Height = 13
        Caption = #51077#44256' '#51068#51088
      end
      object Label6: TLabel
        Left = 736
        Top = 42
        Width = 63
        Height = 13
        Caption = #54633#44228' '#44552#50529
      end
      object Label20: TLabel
        Left = 156
        Top = 62
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label21: TLabel
        Left = 226
        Top = 61
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label22: TLabel
        Left = 283
        Top = 60
        Width = 7
        Height = 13
        Caption = '-'
      end
      object sbt_Send: TSpeedButton
        Left = 14
        Top = 56
        Width = 118
        Height = 23
        Caption = #45225#54408#51648#49884#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = sbt_SendClick
      end
      object ImageN: TImage
        Left = 446
        Top = 3
        Width = 14
        Height = 14
        AutoSize = True
        Picture.Data = {
          07544269746D61709E020000424D9E0200000000000036000000280000000E00
          00000E000000010018000000000068020000C40E0000C40E0000000000000000
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFF7F7F7FDFDFDFDFDFDFDFDFDFDFDFDF
          DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFF0000FFFFFF7F7F7F
          000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDF
          DFFFFFFF0000FFFFFF7F7F7F000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFF0000FFFF
          FF7F7F7F000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFF
          0000FFFFFF7F7F7F000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F
          000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDF
          DFFFFFFF0000FFFFFF7F7F7F0000000000000000000000000000000000000000
          00000000000000000000DFDFDFFFFFFF0000FFFFFF7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF0000FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF0000}
        Visible = False
      end
      object ImageY: TImage
        Left = 480
        Top = 0
        Width = 14
        Height = 14
        AutoSize = True
        Picture.Data = {
          07544269746D61709E020000424D9E0200000000000036000000280000000E00
          00000E000000010018000000000068020000C40E0000C40E0000000000000000
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFF7F7F7FDFDFDFDFDFDFDFDFDFDFDFDF
          DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFF0000FFFFFF7F7F7F
          000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDF
          DFFFFFFF0000FFFFFF7F7F7F000000FFFFFFFFFFFFFFFFFF000000FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FFFFFFFFFF
          FF000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFF0000FFFF
          FF7F7F7F000000FFFFFF000000000000000000000000000000FFFFFFFFFFFFFF
          FFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FFFFFF000000000000FFFFFF00
          0000000000000000FFFFFFFFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FF
          FFFF000000FFFFFFFFFFFFFFFFFF000000000000000000FFFFFFDFDFDFFFFFFF
          0000FFFFFF7F7F7F000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000
          000000FFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F000000FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFDFDFDFFFFFFF0000FFFFFF7F7F7F
          000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDF
          DFFFFFFF0000FFFFFF7F7F7F0000000000000000000000000000000000000000
          00000000000000000000DFDFDFFFFFFF0000FFFFFF7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF0000FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF0000}
        Visible = False
      end
      object Label11: TLabel
        Left = 853
        Top = 13
        Width = 42
        Height = 13
        Caption = 'EZ'#51204#49569
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object pn_RClicked: TPanel
        Left = 345
        Top = 52
        Width = 92
        Height = 33
        Caption = 'Panel4'
        Color = 1048575
        TabOrder = 16
        Visible = False
      end
      object pn_AClicked: TPanel
        Left = 345
        Top = 13
        Width = 92
        Height = 34
        Color = 1048575
        TabOrder = 15
        Visible = False
      end
      object stx_InDeptNm: TStaticText
        Left = 631
        Top = 39
        Width = 95
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 0
      end
      object stx_VendorNm: TStaticText
        Left = 684
        Top = 66
        Width = 278
        Height = 20
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 1
      end
      object dtp_Dte: TDateTimePicker
        Left = 631
        Top = 10
        Width = 95
        Height = 21
        Date = 36098.425363541670000000
        Time = 36098.425363541670000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 6
        OnChange = dtp_DteChange
        OnEnter = dtp_DteEnter
      end
      object stx_SumMony: TStaticText
        Left = 803
        Top = 39
        Width = 160
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 5
      end
      object stx_MtrCnt: TStaticText
        Left = 803
        Top = 10
        Width = 48
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 7
      end
      object stx_Vendor: TStaticText
        Left = 632
        Top = 66
        Width = 48
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 15663103
        ParentColor = False
        TabOrder = 8
      end
      object Combx_ConSendDept: TComboBox
        Left = 165
        Top = 57
        Width = 59
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        MaxLength = 5
        TabOrder = 2
        OnClick = Combx_ConSendDeptClick
      end
      object ed_Seq: TEdit
        Left = 293
        Top = 57
        Width = 49
        Height = 23
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 4
        OnKeyDown = ed_SeqKeyDown
      end
      object bbt_InSearch: TBitBtn
        Left = 348
        Top = 16
        Width = 83
        Height = 26
        Hint = #51077#44256#48264#54924' '#51312#54924
        Caption = #51312#54924'(&F)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 9
        TabStop = False
        OnClick = bbt_InSearchClick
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
      object stx_ConSend: TStaticText
        Left = 140
        Top = 57
        Width = 14
        Height = 20
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = 'R'
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 10
      end
      object Panel3: TPanel
        Left = 11
        Top = 14
        Width = 333
        Height = 30
        BevelInner = bvLowered
        Color = 16769505
        TabOrder = 11
        object Label9: TLabel
          Left = 25
          Top = 9
          Width = 68
          Height = 13
          Caption = #51077#44256' '#48264#54840
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 268
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label3: TLabel
          Left = 137
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label23: TLabel
          Left = 205
          Top = 9
          Width = 7
          Height = 13
          Caption = '-'
        end
        object stx_PutinCls: TStaticText
          Left = 118
          Top = 5
          Width = 14
          Height = 20
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = 'A'
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object ed_InSeq: TEdit
          Left = 279
          Top = 4
          Width = 49
          Height = 23
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          TabOrder = 2
          OnKeyDown = ed_InSeqKeyDown
        end
        object ed_InYr: TEdit
          Left = 220
          Top = 4
          Width = 42
          Height = 23
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 1
          Text = '1999'
        end
        object stx_Dept: TStaticText
          Left = 150
          Top = 5
          Width = 50
          Height = 20
          Alignment = taCenter
          AutoSize = False
          BorderStyle = sbsSingle
          Caption = 'PHM'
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
        object ed_Dept: TEdit
          Left = 149
          Top = 5
          Width = 51
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 0
          OnExit = ed_DeptExit
          OnKeyDown = ed_DeptKeyDown
        end
      end
      object ed_Yr: TEdit
        Left = 237
        Top = 57
        Width = 42
        Height = 23
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 3
        Text = '1999'
        OnChange = ed_YrChange
      end
      object DBNavigator1: TDBNavigator
        Left = 1
        Top = 91
        Width = 967
        Height = 22
        DataSource = DM0.DS151
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbDelete, nbEdit, nbPost, nbCancel]
        Align = alBottom
        ConfirmDelete = False
        TabOrder = 12
        BeforeAction = DBNavigator1BeforeAction
      end
      object Bbt_ConSendSearch: TBitBtn
        Left = 348
        Top = 55
        Width = 83
        Height = 26
        Hint = #45225#54408#51648#49884#48264#54840' '#51312#54924
        Caption = #51312#54924'(&G)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 13
        TabStop = False
        OnClick = Bbt_ConSendSearchClick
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
      object bbt_SelectAll: TBitBtn
        Left = 444
        Top = 16
        Width = 101
        Height = 58
        Caption = #51204#52404#49440#53469'OFF'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 14
        TabStop = False
        OnClick = bbt_SelectAllClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333FFFFF3333333333000003333333333F777773FF333333008877700
          33333337733FFF773F33330887000777033333733F777FFF73F3308800000007
          703337F37777777FF7F33080000000007033373777777777F73F087000111000
          77037F3777333777FF7F08000111110007037F777F3333777F7F0F0001111100
          07037F777F3333777F7F0F000811110008037F777FF33377737F0F7000881000
          780373F777FFF777F373308000000000803337F77777777737F330F800000008
          8033373F777777733733330F8700078803333373FF77733F733333300FFF8800
          3333333773FFFF77333333333000003333333333377777333333}
        NumGlyphs = 2
      end
      object ed_Trans_Result: TStaticText
        Left = 898
        Top = 10
        Width = 65
        Height = 19
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 17
      end
    end
    object Memo1: TMemo
      Left = 648
      Top = 240
      Width = 305
      Height = 177
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 3
      Visible = False
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 509
    Width = 971
    Height = 51
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 866
      Top = 6
      Width = 96
      Height = 39
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      TabStop = False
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
    object bbt_Save: TBitBtn
      Left = 770
      Top = 6
      Width = 96
      Height = 39
      Caption = #51200#51109'(&S)'
      TabOrder = 1
      OnClick = bbt_SaveClick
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
      Left = 6
      Top = 6
      Width = 171
      Height = 39
      Caption = #44144#47000#47749#49464#49436' '#52636#47141'(&P)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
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
      Left = 177
      Top = 6
      Width = 171
      Height = 39
      Caption = #44144#47000#47749#49464#49436' '#48120#47532#48372#44592
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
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
    end
    object Bbt_Delete: TBitBtn
      Left = 674
      Top = 6
      Width = 96
      Height = 39
      Caption = #49325#51228'(&D)'
      TabOrder = 4
      OnClick = Bbt_DeleteClick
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
    object Bbt_Transmit: TBitBtn
      Left = 348
      Top = 6
      Width = 90
      Height = 39
      Caption = 'EZ'#51204#49569
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = Bbt_TransmitClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
    end
    object Bbt_Cancle: TBitBtn
      Left = 439
      Top = 6
      Width = 90
      Height = 39
      Caption = #51204#49569#52712#49548
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = Bbt_CancleClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF33339993707399933333773337F3777FF3399933000339
        9933377333777F3377F3399333707333993337733337333337FF993333333333
        399377F33333F333377F993333303333399377F33337FF333373993333707333
        333377F333777F333333993333101333333377F333777F3FFFFF993333000399
        999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
        99933773FF777F3F777F339993707399999333773F373F77777F333999999999
        3393333777333777337333333999993333333333377777333333}
      NumGlyphs = 2
    end
    object cbUsedDept_IN: TCheckBox
      Left = 541
      Top = 7
      Width = 112
      Height = 33
      Caption = #51088#52404#49324#50857#48512#49436#51077#44256#52376#47532
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      Visible = False
      WordWrap = True
    end
  end
  object DS_ConSendNo: TDataSource
    DataSet = CDSet_ConSendNo
    OnStateChange = DS_ConSendNoStateChange
    OnDataChange = DS_ConSendNoDataChange
    Left = 504
    Top = 168
  end
  object ImageList1: TImageList
    Left = 488
    Top = 80
    Bitmap = {
      494C010102000500040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      00000000000000000000000000000000000000FFFF0000FFFF0000FFFF000000
      000000FFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      000000000000000000000000000000FFFF0000FFFF0000FFFF0000FFFF000000
      000000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      00000000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000
      000000FFFF0000FFFF0000FFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000
      000000FFFF0000FFFF0000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B000000000000000000DEDEDE00FFFFFF00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000DEDEDE00FFFFFF00BDBDBD00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000DEDEDE00FFFFFF00BDBDBD007B7B
      7B00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
      FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
      FF00BDBDBD00FFFFFF00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000DEDEDE00FFFFFF00BDBDBD007B7B
      7B00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBD
      BD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBD
      BD00FFFFFF00FFFFFF00BDBDBD00BDBDBD00BDBDBD0000000000000000000000
      000000000000000000000000000000000000BDBDBD0000000000BDBDBD000000
      0000BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00000000007B7B
      7B00BDBDBD00BDBDBD000000000000000000000000007B7B7B00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD007B7B7B00000000000000000000000000BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000DEDEDE00FFFFFF00BDBDBD007B7B
      7B00BDBDBD0000000000000000000000000000000000FFFFFF00BDBDBD00FFFF
      FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF000000000000000000000000000000
      000000000000FFFFFF00BDBDBD00BDBDBD00BDBDBD0000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00000000000000
      0000BDBDBD00BDBDBD00BDBDBD00BDBDBD00000000000000000000000000BDBD
      BD00BDBDBD00000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000DEDEDE00FFFFFF00BDBDBD007B7B
      7B00FFFFFF00BDBDBD000000000000000000FFFFFF00BDBDBD00FFFFFF00BDBD
      BD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF0000000000000000000000
      0000FFFFFF00FFFFFF00BDBDBD00BDBDBD00BDBDBD0000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      00007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00000000000000
      00000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000DEDEDE00FFFFFF00BDBDBD007B7B
      7B00BDBDBD00FFFFFF00BDBDBD0000000000BDBDBD00FFFFFF00BDBDBD00FFFF
      FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD000000000000000000FFFF
      FF00BDBDBD00FFFFFF00BDBDBD00BDBDBD00BDBDBD0000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      000000000000BDBDBD007B7B7B00000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00000000007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      000000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD000000000000000000BDBDBD00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000000000000000
      000000000000BDBDBD00BDBDBD007B7B7B007B7B7B007B7B7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD00BDBDBD007B7B7B007B7B7B007B7B7B00000000000000
      000000000000000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      000000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000000000000000000000000000BDBD
      BD00BDBDBD007B7B7B000000000000000000000000007B7B7B007B7B7B007B7B
      7B0000000000000000000000000000000000000000000000000000000000BDBD
      BD00BDBDBD007B7B7B000000000000000000000000007B7B7B007B7B7B007B7B
      7B0000000000000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000BDBDBD00BDBD
      BD0000000000FFFFFF000000FF00FFFFFF000000FF00FFFFFF00000000007B7B
      7B007B7B7B000000000000000000000000000000000000000000BDBDBD00BDBD
      BD00000000000000000000000000000000000000000000000000000000007B7B
      7B007B7B7B00000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00000000007B7B7B00BDBDBD00000000007B7B7B00BDBDBD00BDBDBD000000
      000000000000BDBDBD00BDBDBD007B7B7B0000000000BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000BDBDBD000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      00007B7B7B000000000000000000000000000000000000000000BDBDBD000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7B7B00000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      00007B7B7B00BDBDBD00BDBDBD00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B00000000000000000000000000BDBDBD007B7B7B00FFFF
      FF0000000000000000000000FF0000007B0000007B000000000000000000FFFF
      FF007B7B7B007B7B7B00000000000000000000000000BDBDBD007B7B7B000000
      0000000000000000000000007B0000007B0000007B0000000000000000000000
      00007B7B7B007B7B7B000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00000000007B7B
      7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      000000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B00000000000000000000000000BDBDBD00000000000000
      FF00000000000000FF0000007B000000FF0000007B0000007B00000000000000
      FF00000000007B7B7B00000000000000000000000000BDBDBD00000000000000
      00000000000000007B0000007B0000007B0000007B0000007B00000000000000
      0000000000007B7B7B000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD007B7B7B00000000000000
      000000000000000000007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B00000000000000000000000000FFFFFF0000000000FFFF
      FF00000000000000FF000000FF000000FF000000FF0000007B0000000000FFFF
      FF00000000007B7B7B00000000000000000000000000FFFFFF00000000000000
      00000000000000007B0000007B0000007B0000007B0000007B00000000000000
      0000000000007B7B7B000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00000000007B7B7B00BDBDBD00BDBDBD007B7B7B0000000000BDBD
      BD00BDBDBD00000000007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B00000000000000000000000000FFFFFF00000000000000
      FF0000000000FFFFFF000000FF000000FF0000007B000000FF00000000000000
      FF0000000000BDBDBD00000000000000000000000000FFFFFF00000000000000
      000000000000BDBDBD0000007B0000007B0000007B0000007B00000000000000
      000000000000BDBDBD000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00000000007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000FFFFFF0000000000FFFFFF007B7B7B00FFFF
      FF000000000000000000FFFFFF00FFFFFF000000FF000000000000000000FFFF
      FF007B7B7B00BDBDBD00000000000000000000000000FFFFFF007B7B7B000000
      00000000000000000000BDBDBD00BDBDBD0000007B0000000000000000000000
      00007B7B7B00BDBDBD000000000000000000BDBDBD0000000000BDBDBD000000
      0000BDBDBD0000000000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      00007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD007B7B7B0000000000BDBD
      BD00BDBDBD00000000007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000BDBDBD000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      0000BDBDBD000000000000000000000000000000000000000000BDBDBD000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BDBDBD00000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000FFFFFF00BDBD
      BD0000000000FFFFFF000000FF00FFFFFF000000FF00FFFFFF0000000000BDBD
      BD00BDBDBD000000000000000000000000000000000000000000FFFFFF00BDBD
      BD0000000000000000000000000000000000000000000000000000000000BDBD
      BD00BDBDBD00000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B000000000000000000000000000000000000000000FFFF
      FF00BDBDBD007B7B7B000000000000000000000000007B7B7B00BDBDBD00BDBD
      BD0000000000000000000000000000000000000000000000000000000000FFFF
      FF00BDBDBD007B7B7B000000000000000000000000007B7B7B00BDBDBD00BDBD
      BD0000000000000000000000000000000000BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD007B7B7B0000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00BDBDBD00BDBDBD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00BDBDBD00BDBDBD00000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFF00000000F83FF83F00000000
      E00FE00F00000000C007C0070000000080038003000000008003800300000000
      0001000100000000000100010000000000010001000000000001000100000000
      000100010000000080038003000000008003800341000004C007C0077E203C00
      E00FE00F165D7000F83FF83F6800700000000000000000000000000000000000
      000000000000}
  end
  object PopupMenu1: TPopupMenu
    Left = 259
    Top = 148
    object copymenu: TMenuItem
      Caption = #48373' '#49324
      ShortCut = 16451
      OnClick = copymenuClick
    end
    object Pastemenu: TMenuItem
      Caption = #48537#51060#44592
      ShortCut = 16470
      OnClick = PastemenuClick
    end
  end
  object CDSet_ConSendNo: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_ConSendNoAfterOpen
    AfterEdit = CDSet_ConSendNoAfterEdit
    BeforePost = CDSet_ConSendNoBeforePost
    AfterPost = CDSet_ConSendNoAfterPost
    BeforeCancel = CDSet_ConSendNoBeforeCancel
    BeforeDelete = CDSet_ConSendNoBeforeDelete
    AfterDelete = CDSet_ConSendNoAfterDelete
    Parameters = <>
    SQL.Strings = (
      'SELECT  A.DEPT_CD               A_DEPT_CD   ,'
      '        A.LINE_NO               A_LINE_NO,'
      '        A.ASSET_CLS             A_ASSET_CLS,'
      '        A.MTR_CD                A_MTR_CD,'
      '        A.MTR_SUBCD             A_MTR_SUBCD,'
      '        C.MTR_NM_KOR            C_MTR_NM_KOR,'
      '        C.SZ                    C_SZ,'
      '        C.UNT                   C_UNT,'
      '        A.CASE_UNT              CASE_UNT,'
      '        isnull(A.CONT_POINT_QTY,0) A_CONT_POINT_QTY,'
      '        A.ACCT_CD               A_ACCT_CD,'
      
        '        isnull(A.CONT_POINT_QTY,0) - isnull(A.PUTIN_SUM_QTY,0) N' +
        'ON_IN_QTY,'
      '        isnull(A.PUTIN_SUM_QTY,0)   A_PUTIN_SUM_QTY,'
      '        B.CONT_EDTE             B_CONT_EDTE,'
      '        B.CONT_DTE              B_CONT_DTE,'
      '        B.CONT_CLS              B_CONT_CLS,'
      '        isnull(A.PRC,0)         A_PRC,'
      '        A.MAKER_CD              A_MAKER_CD,'
      '        C.EDI_NO                EDI_NO,'
      '        A.LST_PUTIN_DTE         A_LST_PUTIN_DTE,'
      '        B.VENDOR_CD             B_VENDOR_CD,'
      '        D.VENDOR_NM             B_VENDOR_NM,'
      '        A.PUTIN_END_YN          A_PUTIN_END_YN,'
      '        '#39' '#39'                   SUB_DOC_NO,'
      '        '#39' '#39'                   SelectCd,'
      '        isnull(A.MONY,0)        Sum_mony,'
      '        isnull(A.CONV_QTY,1)    CONV_QTY,'
      '        CONVERT(numeric(12,2), 0.0)  QTY,'
      '        '#39' '#39'                   B_PUTIN_DTE,'
      '        '#39' '#39'                   B_SEND_DEPT_CD,'
      '        '#39' '#39'                     SLP_YN,'
      '        A.FXASSET_MGTNO         FXASSET_MGTNO,'
      '        '#39' '#39'                   StateFlag,'
      ''
      '        isnull(B.BUD_AGRE_YN, '#39'N'#39') BUD_AGRE_YN,'
      '        B.DEPT_CD               DEPT_CD_CHK,'
      '        A.EZTRAN                EZTRAN,'
      '        B.REQ_DEPT_CD           REQ_DEPT_CD,'
      '        NULL IP_SEQ'
      'FROM    GECDDETT   A'
      '       ,GECDCMNT   B'
      '       ,GEMTCDIT   C'
      '       ,GEVNDIFT   D'
      '          WHERE   A.CONT_SEND_CD  = B.CONT_SEND_CD'
      '          AND     A.DEPT_CD       = B.DEPT_CD'
      '          AND     A.YR            = B.YR'
      '          AND     A.SEQ           = B.SEQ'
      '          AND     A.ASSET_CLS     = C.ASSET_CLS'
      '          AND     A.MTR_CD        = C.MTR_CD'
      '          AND     B.VENDOR_CD        = D.VENDOR_CD'
      '          AND     A.MTR_SUBCD     = C.MTR_SUBCD'
      '          AND     C.BUY_REQ_YN    = '#39'Y'#39
      '          AND     A.DEPT_CD       = '#39'22BB'#39
      '          AND     A.YR            = '#39'2005'#39
      '          AND     A.SEQ           = 1789'
      '')
    Left = 405
    Top = 169
    object CDSet_ConSendNoLuInDeptNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuInDeptNm'
      LookupDataSet = DM1.CDSet_Dept
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'A_DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet_ConSendNoLuVendorNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVendorNm'
      LookupDataSet = DM1.CDSet_VendorNm
      LookupKeyFields = 'VENDOR_CD'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'B_VENDOR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet_ConSendNoA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
      Size = 5
    end
    object CDSet_ConSendNoA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_ConSendNoA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSet_ConSendNoA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSet_ConSendNoA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSet_ConSendNoC_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_ConSendNoC_SZ: TStringField
      FieldName = 'C_SZ'
      Size = 30
    end
    object CDSet_ConSendNoC_UNT: TStringField
      FieldName = 'C_UNT'
      Size = 4
    end
    object CDSet_ConSendNoCASE_UNT: TStringField
      FieldName = 'CASE_UNT'
      Size = 4
    end
    object CDSet_ConSendNoA_CONT_POINT_QTY: TBCDField
      FieldName = 'A_CONT_POINT_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_ConSendNoA_ACCT_CD: TStringField
      FieldName = 'A_ACCT_CD'
      Size = 5
    end
    object CDSet_ConSendNoNON_IN_QTY: TBCDField
      FieldName = 'NON_IN_QTY'
      DisplayFormat = '#,##0'
      Precision = 13
      Size = 14
    end
    object CDSet_ConSendNoA_PUTIN_SUM_QTY: TBCDField
      FieldName = 'A_PUTIN_SUM_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 13
    end
    object CDSet_ConSendNoB_CONT_EDTE: TStringField
      FieldName = 'B_CONT_EDTE'
      Size = 10
    end
    object CDSet_ConSendNoB_CONT_DTE: TStringField
      FieldName = 'B_CONT_DTE'
      Size = 10
    end
    object CDSet_ConSendNoA_PRC: TBCDField
      FieldName = 'A_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 17
      Size = 18
    end
    object CDSet_ConSendNoA_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
      Size = 5
    end
    object CDSet_ConSendNoEDI_NO: TStringField
      FieldName = 'EDI_NO'
      Size = 14
    end
    object CDSet_ConSendNoA_LST_PUTIN_DTE: TStringField
      FieldName = 'A_LST_PUTIN_DTE'
      Size = 10
    end
    object CDSet_ConSendNoB_VENDOR_CD: TStringField
      FieldName = 'B_VENDOR_CD'
      Size = 5
    end
    object CDSet_ConSendNoA_PUTIN_END_YN: TStringField
      FieldName = 'A_PUTIN_END_YN'
      Size = 1
    end
    object CDSet_ConSendNoSUB_DOC_NO: TStringField
      DisplayWidth = 30
      FieldName = 'SUB_DOC_NO'
      Size = 30
    end
    object CDSet_ConSendNoSelectCd: TStringField
      FieldName = 'SelectCd'
      Size = 1
    end
    object CDSet_ConSendNoSum_mony: TBCDField
      FieldName = 'Sum_mony'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 17
    end
    object CDSet_ConSendNoCONV_QTY: TBCDField
      FieldName = 'CONV_QTY'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 11
    end
    object CDSet_ConSendNoQTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 13
    end
    object CDSet_ConSendNoB_PUTIN_DTE: TStringField
      DisplayWidth = 30
      FieldName = 'B_PUTIN_DTE'
      Size = 30
    end
    object CDSet_ConSendNoB_SEND_DEPT_CD: TStringField
      DisplayWidth = 10
      FieldName = 'B_SEND_DEPT_CD'
      Size = 10
    end
    object CDSet_ConSendNoSLP_YN: TStringField
      FieldName = 'SLP_YN'
      Size = 1
    end
    object CDSet_ConSendNoFXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 10
    end
    object CDSet_ConSendNoStateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 1
    end
    object CDSet_ConSendNoBUD_AGRE_YN: TStringField
      FieldName = 'BUD_AGRE_YN'
      Size = 1
    end
    object CDSet_ConSendNoDEPT_CD_CHK: TStringField
      FieldName = 'DEPT_CD_CHK'
      Size = 5
    end
    object CDSet_ConSendNoREQ_DEPT_CD: TStringField
      FieldName = 'REQ_DEPT_CD'
      Size = 5
    end
    object CDSet_ConSendNoIP_SEQ: TIntegerField
      FieldName = 'IP_SEQ'
    end
    object CDSet_ConSendNoEZTRAN: TStringField
      FieldName = 'EZTRAN'
      Size = 1
    end
    object CDSet_ConSendNoB_CONT_CLS: TStringField
      FieldName = 'B_CONT_CLS'
      Size = 1
    end
    object CDSet_ConSendNoB_VENDOR_NM: TStringField
      FieldName = 'B_VENDOR_NM'
      Size = 40
    end
  end
  object CDSet_Cloned: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 149
    Top = 209
  end
  object CDSet_2nd: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 255
    Top = 208
  end
end
