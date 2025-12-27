object GBP000S: TGBP000S
  Left = 285
  Top = 140
  BorderStyle = bsSingle
  Caption = #44060#51064' '#44553#50668' '#45236#50669' '#51312#54924
  ClientHeight = 591
  ClientWidth = 947
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object stgd_List: TStringGrid
    Left = 173
    Top = 41
    Width = 774
    Height = 531
    TabStop = False
    Align = alClient
    BiDiMode = bdRightToLeft
    ColCount = 8
    DefaultColWidth = 95
    DefaultRowHeight = 19
    FixedCols = 0
    RowCount = 26
    FixedRows = 0
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = #44404#47548
    Font.Style = []
    Options = [goVertLine, goHorzLine, goDrawFocusSelected]
    ParentBiDiMode = False
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 3
    OnDrawCell = stgd_ListDrawCell
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 947
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 3
      Top = 12
      Width = 42
      Height = 16
      AutoSize = False
      Caption = #49324'  '#48264
    end
    object Label2: TLabel
      Left = 98
      Top = 12
      Width = 40
      Height = 16
      AutoSize = False
      Caption = #49457' '#47749
    end
    object Label3: TLabel
      Left = 231
      Top = 12
      Width = 41
      Height = 16
      AutoSize = False
      Caption = #48512' '#49436
    end
    object Ed_ID: TStaticText
      Left = 42
      Top = 10
      Width = 51
      Height = 20
      AutoSize = False
      BevelKind = bkTile
      Caption = '02370'
      TabOrder = 0
    end
    object StaticText2: TStaticText
      Left = 134
      Top = 10
      Width = 91
      Height = 20
      AutoSize = False
      BevelKind = bkTile
      Caption = #51221#52285#50864
      TabOrder = 1
    end
    object StaticText3: TStaticText
      Left = 267
      Top = 10
      Width = 111
      Height = 20
      AutoSize = False
      BevelKind = bkTile
      Caption = #54665#51221#44284
      TabOrder = 2
    end
    object bbt_Preview: TBitBtn
      Left = 690
      Top = 3
      Width = 83
      Height = 34
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_PreviewClick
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
      Spacing = 2
    end
    object bbt_Print: TBitBtn
      Left = 775
      Top = 3
      Width = 83
      Height = 34
      Caption = #51064#49604'(&P)'
      TabOrder = 4
      OnClick = bbt_PreviewClick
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
      Left = 860
      Top = 3
      Width = 83
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 5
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
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 572
    Width = 947
    Height = 19
    Panels = <
      item
        Width = 1120
      end>
  end
  object Memo1: TMemo
    Left = 496
    Top = 400
    Width = 401
    Height = 153
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 1
    Visible = False
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 173
    Height = 531
    Align = alLeft
    BevelInner = bvLowered
    TabOrder = 4
    object Label9: TLabel
      Left = 5
      Top = 11
      Width = 102
      Height = 15
      Caption = #44553#50668#51648#44553#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object sped_Year: TSpinEdit
      Left = 109
      Top = 8
      Width = 56
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 0
      MinValue = 0
      ParentFont = False
      TabOrder = 0
      Value = 1000
      OnChange = sped_YearChange
    end
    object bbt_Y_Result: TBitBtn
      Left = 4
      Top = 40
      Width = 159
      Height = 45
      Cursor = crHandPoint
      Hint = #54644#45817' '#44553#50668#51648#44553#45380#46020#51032' '#44553#50668#51648#44553#51064#50896#51012' '#54869#51064#54633#45768#45796'.'
      Caption = #45380#48324#44553#50668#44208#44284
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_Y_ResultClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
        300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
        330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
        333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
        339977FF777777773377000BFB03333333337773FF733333333F333000333333
        3300333777333333337733333333333333003333333333333377333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object DBGEH_Year: TDBGridEH
      Left = 2
      Top = 97
      Width = 169
      Height = 432
      Align = alBottom
      Color = clSilver
      DataSource = DataSource1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGEH_YearDblClick
      FooterRowCount = 0
      FrozenCols = 0
      TitleHeight = 0
      TitleLines = 0
      RowsHeight = 0
      RowLines = 0
      DrawMemoText = False
      Columns = <
        item
          FieldName = 'PY_DT'
          Title.Alignment = taCenter
          Title.Caption = #44553#50668#51068#51088
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 80
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'PY_GBN'
          Title.Alignment = taCenter
          Title.Caption = #51648#44553#44553#50668
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 70
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '  SELECT   ID,'
      
        '                /*'#48376#48393'100%*/             SUM(A.PYMT_HUND)         ' +
        'PYMT_HUND,'
      
        '                /*'#48376#48393'*/                 SUM(A.PYMT_BON)          ' +
        'PYMT_BON,  '
      
        '                /*'#51649#52293#49688#45817'*/             SUM(A.DUTY_ALW)          DU' +
        'TY_ALW,  '
      
        '                /*'#51649#47924#49688#45817'*/             SUM(A.JOB_ALW)           JO' +
        'B_ALW,   '
      
        '                /*'#51652#47308#49688#45817'*/             SUM(A.TRT_ALW)           TR' +
        'T_ALW,   '
      
        '                /*'#51648#51221#51652#47308#49688#45817'*/         SUM(A.PRTRT_ALW)         PRTR' +
        'T_ALW, '
      
        '                /*'#44592#49696#49688#45817'*/             SUM(A.TECH_ALW)          TE' +
        'CH_ALW,  '
      
        '                /*'#52636#45225#49688#45817'*/             SUM(A.MNTR_ALW)          MN' +
        'TR_ALW,  '
      
        '                /*'#48324#51221#49688#45817'*/             SUM(A.SPEC_ALW)          SP' +
        'EC_ALW,  '
      
        '                /*'#44048#49324#49688#45817'*/             SUM(A.AUDT_ALW)          AU' +
        'DT_ALW,  '
      
        '                /*'#48708#49436#49688#45817'*/             SUM(A.SEC_ALW)           SE' +
        'C_ALW,   '
      
        '                /*'#48152#51109#49688#45817'*/             SUM(A.LDR_ALW)           LD' +
        'R_ALW,   '
      
        '                /*'#51221#50529#49688#45817'*/             SUM(A.FXMN_ALW)          FX' +
        'MN_ALW,  '
      
        '                /*'#51109#44592#44540#49549#49688#45817'*/         SUM(A.LTERM_ALW)         LTER' +
        'M_ALW, '
      
        '                /*'#44032#44228#48372#51312#49688#45817'*/         SUM(A.LVSPRT_ALW)        LVSP' +
        'RT_ALW,  '
      
        '                /*'#44553#49885#48372#51312#48708'*/           SUM(A.MEAL_SPRT_M)       MEA' +
        'L_SPRT_M, '
      
        '                /*'#44368#53685#48372#51312#48708'*/           SUM(A.TRAF_SPRT_M)       TRA' +
        'F_SPRT_M, '
      
        '                /*'#44032#51313#49688#45817'*/             SUM(A.FAMLY_ALW)         FA' +
        'MLY_ALW,  '
      
        '                /*'#50948#54744#49688#45817'*/             SUM(A.DNGR_ALW)          DN' +
        'GR_ALW,   '
      
        '                /*'#45824#50864#49688#45817'*/             SUM(A.DWOO_ALW)          DW' +
        'OO_ALW,   '
      
        '                /*'#44592#53440#49688#45817'1*/            SUM(A.OTH1_ALW)          OT' +
        'H1_ALW,   '
      
        '                /*'#44592#53440#49688#45817'2*/            SUM(A.OTH2_ALW)          OT' +
        'H2_ALW,   '
      
        '                /*'#44592#53440#49688#45817'3*/            SUM(A.OTH3_ALW)          OT' +
        'H3_ALW,   '
      
        '                /*'#44592#53440#51648#44553'1*/            SUM(A.OTHER_PY1)         OT' +
        'HER_PY1,  '
      
        '                /*'#44592#53440#51648#44553'2*/            SUM(A.OTHER_PY2)         OT' +
        'HER_PY2,  '
      
        '                /*'#51473#44256#54617#51088#44552'*/           SUM(A.TEEN_FEE)          TEE' +
        'N_FEE,   '
      
        '                /*'#45824#54617#54617#48708#48372#51312'*/         SUM(A.UNIV_SPRT)         UNIV' +
        '_SPRT,  '
      
        '                /*'#50629#47924#48372#51312#48708'*/           SUM(A.PRMT_ALW)          PRM' +
        'T_ALW,   '
      
        '                /*'#55092#51068#44540#47924#49688#45817'*/         SUM(A.HOLI_ALW)          HOLI' +
        '_ALW,   '
      
        '                /*'#49884#44036#50808#49688#45817'*/           SUM(A.OT_ALW)            OT_' +
        'ALW,     '
      
        '                /*'#50556#44036#44540#47924#49688#45817'*/         SUM(A.NGT_ALW)           NGT_' +
        'ALW,    '
      
        '                /*'#53685#49345#50556#44540#49688#45817'*/         SUM(A.NNGT_ALW)          NNGT' +
        '_ALW,   '
      
        '                /*'#49884#44036#51228#49884#44036#44553'*/         SUM(A.PTM_PTMPY)         PTM_' +
        'PTMPY,  '
      
        '                /*'#49884#44036#51228#65327#65332#49688#45817'*/       SUM(A.PTM_OTPY)          PTM_O' +
        'TPY,   '
      
        '                /*'#49345#50668#44552'*/               SUM(A.BNS)               B' +
        'NS,        '
      
        '                /*'#53945#48324#49345#50668#44552'*/           SUM(A.SPC_BNS)           SPC' +
        '_BNS,    '
      
        '                /*'#52404#47141#45800#47144#48708'*/           SUM(A.PTRAIN_MN)         PTR' +
        'AIN_MN,  '
      
        '                /*'#51221#44540#49688#45817'*/             SUM(A.ATT_ALW)           AT' +
        'T_ALW,    '
      
        '                /*'#49457#44284#44553'*/               SUM(A.INCNTIV)           I' +
        'NCNTIV,    '
      
        '                /*'#50672#50900#52264#49688#45817'*/           SUM(A.NOREST_ALW)        NOR' +
        'EST_ALW, '
      
        '                /*'#44553#50668#44049#44540#49464'*/           SUM(A.PY_GATAX)          PY_' +
        'GATAX,   '
      
        '                /*'#44553#50668#49464#50529#44277#51228'*/         SUM(A.PY_TAX_D)          PY_T' +
        'AX_D,   '
      
        '                /*'#44553#50668#44592#44552#52636#50672#44552'*/       SUM(A.PY_FUND_MN)        PY_FU' +
        'ND_MN, '
      
        '                /*'#44049#44540#49464#51669#49688#50529'*/         SUM(A.PY_GATAX_C)        PY_G' +
        'ATAX_C, '
      
        '                /*'#44553#50668#51452#48124#49464'*/           SUM(A.PY_RES_TAX)        PY_' +
        'RES_TAX, '
      
        '                /*'#49345#50668#44049#44540#49464'*/           SUM(A.BNS_GATAX)         BNS' +
        '_GATAX,  '
      
        '                /*'#49345#50668#49464#50529#44277#51228'*/         SUM(A.BNS_TAX_D)         BNS_' +
        'TAX_D,  '
      
        '                /*'#49345#50668#44592#44552#52636#50672'*/         SUM(A.BNS_FUND_MN)       BNS_' +
        'FUND_MN,'
      
        '                /*'#49345#50668#44049#44540#49464#51669#49688'*/       SUM(A.BNS_GATAX_C)       BNS_G' +
        'ATAX_C,'
      
        '                /*'#49345#50668#51452#48124#49464'*/           SUM(A.BNS_RES_TAX)       BNS' +
        '_RES_TAX,'
      
        '                /*'#51116#54805#51200#52629'*/             SUM(A.JAEH_SVG)          JA' +
        'EH_SVG,   '
      
        '                /*'#44540#47196#51088#51109#44592#51200#52629'*/       SUM(A.WKER_SVG)          WKER_' +
        'SVG,   '
      
        '                /*'#45453#50612#52492#53945#48324#49464'*/         SUM(A.RURAL_TAX)         RURA' +
        'L_TAX,  '
      
        '                /*'#48708#44284#49464'*/               SUM(A.EXEMPT)            E' +
        'XEMPT,     '
      
        '                /*'#44368#50896#44277#51228#44552'*/           SUM(A.TEACH_MN)          TEA' +
        'CH_MN,   '
      
        '                /*'#44368#50896#44277#51228#45824#52636'*/         SUM(A.TEACH_LND)         TEAC' +
        'H_LND,  '
      
        '                /*'#44397#48124#50672#44552'*/             SUM(A.NPEN_MONY)         NP' +
        'EN_MONY,  '
      
        '                /*'#51032#47308#48372#54744#47308'*/           SUM(A.CAREINS_MN)        CAR' +
        'EINS_MN, '
      
        '                /*'#47560#51012#44552#44256#49345#54872'*/         SUM(A.VILBNK_RPY)        VILB' +
        'NK_RPY, '
      
        '                /*'#45432#51312#54924#48708'*/             SUM(A.UNFEE_DED)         UN' +
        'FEE_DED,  '
      
        '                /*'#44592#49689#49324#48708'*/             SUM(A.DON_DED)           DO' +
        'N_DED,    '
      
        '                /*'#51109#44592#48156#51204#44592#44552'*/         SUM(A.LFUND_DED)         LFUN' +
        'D_DED,  '
      
        '                /*'#44036#54840#54801#54924#48708'*/           SUM(A.ASCN_DED)          ASC' +
        'N_DED,   '
      
        '                /*'#54632#49688#54924#48708'*/             SUM(A.HAMSU_DED)         HA' +
        'MSU_DED,  '
      
        '                /*'#51452#52264#50836#44552'*/             SUM(A.PARKI_DED)         PA' +
        'RKI_DED,  '
      
        '                /*'#51008#54665#45824#52636#49345#54872'*/         SUM(A.BNKLN_DED)         BNKL' +
        'N_DED,  '
      
        '                /*'#44592#48512#44552'*/               SUM(A.DONAT_MONY)        D' +
        'ONAT_MONY, '
      
        '                /*'#44592#53440#53580#45768#49828'*/           SUM( CASE A.JOBTYPE1_CD WHEN' +
        ' '#39'3'#39' THEN A.OTH_TENNIS ELSE 0 END ) OTH_TENNIS1,  '
      
        '                /*'#44592#53440#51032#44397'*/             SUM(A.OTH_DR)            OT' +
        'H_DR,     '
      
        '                /*'#44592#53440#45236#44284#51076#49345'*/         SUM(A.OTH_INLAB)         OTH_' +
        'INLAB,  '
      
        '                /*'#44592#53440#44277#51228#44552#50529'1*/        SUM(A.OTH_D_MN1)         OTH_' +
        'D_MN1,  '
      
        '                /*'#44592#53440#44277#51228#44552#50529'2*/        SUM(A.OTH_D_MN2)         OTH_' +
        'D_MN2,  '
      
        '                /*'#51221#49328#50696#52824#44552'*/           SUM(A.DEPOSIT)           DEP' +
        'OSIT,    '
      
        '                /*'#51032#44284#52824#44284#54924#48708'*/         SUM( CASE A.JOBTYPE1_CD WHEN ' +
        #39'2'#39' THEN A.OTH_TENNIS ELSE 0 END )  OTH_TENNIS2, '
      
        '                /*'#44256#50857#48372#54744'*/             SUM(A.EMP_INS)           EM' +
        'P_INS,     '
      
        '                /*'#49328#51116#48372#54744'*/             SUM(A.INDI_INS)          IN' +
        'DI_INS,    '
      
        '                /*'#44277#51228#50529#44228'*/             SUM(A.D_MONY_SUM)        D_' +
        'MONY_SUM,  '
      
        '                /*'#44553#50668#52509#50529'*/             SUM(A.PY_T_SUM)          PY' +
        '_T_SUM,    '
      
        '                /*'#49892#49688#47161#50529'*/             SUM(A.NETINCOM)          NE' +
        'TINCOM,    '
      
        '                /*'#52292#44428#44032#50517#47448'*/           SUM(A.CREDIT_FS)         CRE' +
        'DIT_FS,   '
      
        '                /*'#45817#51649#48708'*/               SUM(A.ONWTCH_MN)         O' +
        'NWTCH_MN,   '
      
        '                /*'#47749#51208#55092#44032#48708'*/           SUM(A.TVAC_BON)          TVA' +
        'C_BON,    '
      
        '                /*'#50672#44396#48372#51312#48708'*/           SUM(A.RSRCH_ALW)         RSR' +
        'CH_ALW,   '
      
        '                /*'#44397#44256#44368#50896#48372#51312'*/         SUM(A.NT_TEACH_S)        NT_T' +
        'EACH_S,  '
      
        '                /*'#51221#50529#44368#50977#51648#50896#48708'*/       SUM(A.FX_EDU_S)          FX_ED' +
        'U_S,    '
      
        '                /*'#44368#51116#50672#44396#48708'*/           SUM(A.TEXT_RSRCH)        TEX' +
        'T_RSRCH,  '
      
        '                /*'#44368#49688#51649#50672#44396#48708'*/         SUM(A.PROF_RSRCH)        PROF' +
        '_RSRCH,  '
      
        '                /*'#44368#49688#51649#52824#44284#49457#44284#44553'*/     SUM(A.PROF_DENBN)        PROF_D' +
        'ENBN,  '
      
        '                /*'#47749#51208#44540#47924#49688#45817'*/         SUM(A.TVAC_WKALW)        TVAC' +
        '_WKALW,  '
      
        '                /*'#48324#51221#51649#52293#49688#45817'*/         SUM(A.SP_C_ALW)          SP_C' +
        '_ALW,    '
      
        '                /*'#48324#51221#50629#47924#48372#51312#49688#45817'*/     SUM(A.SP_P_ALW)          SP_P_A' +
        'LW,    '
      
        '                /*'#48324#51221#51204#47928#51649#49688#45817'*/       SUM(A.SP_E_ALW)          SP_E_' +
        'ALW,    '
      
        '                /*'#53685#49345#51076#44552'*/             SUM(A.NORMAL_SAL)        NO' +
        'RMAL_SAL,'
      
        '                                         SUM(A.TRA_SPRT_ALW)    ' +
        '  TRA_SPRT_ALW,'
      
        '                                         SUM(A.COO_TRT_ALW)     ' +
        '    COO_TRT_ALW,'
      
        '                /*'#45817#51649#48708#44228#49328'*/           MAX(B.ONWATCH)           ONW' +
        'ATCH_TOT  '
      
        '     FROM GBMOSALT A,                                           ' +
        '               '
      
        '               (  /*'#45817#51649#48708' '#44396#54616#44592'*/                                   ' +
        '         '
      
        '            SELECT                                              ' +
        '               '
      
        '                       SUM(C.ITM_MN * A.ONWATCH1 + D.ITM_MN * A.' +
        'ONWATCH2)        ONWATCH  '
      
        '            FROM GBONWATT A, GBSALBCT B, GBPYNMMT C, GBPYNMMT D ' +
        '               '
      '            WHERE 1   =    1   '
      '              AND A.YR_MON = '#39'200409'#39'  '
      '              AND B.ID = ISNULL('#39'02370'#39', B.ID )  '
      
        '              AND B.ID = A.ID                                   ' +
        '               '
      '              AND C.ITM_LAR_CD = '#39'EG'#39'    '
      
        '              AND C.ITM_SMA_CD = '#39'IL'#39'                           ' +
        '             '
      
        '              AND D.ITM_LAR_CD = '#39'EG'#39'                           ' +
        '             '
      
        '              AND D.ITM_SMA_CD = '#39'SUK'#39'  ) B                     ' +
        '             '
      '   WHERE 1    =   1 '
      '     AND A.PY_DT       LIKE '#39'200409'#39' ||'#39'%'#39'   '
      '     AND A.ID = ISNULL('#39'02370'#39', A.ID ) ')
    Left = 344
    Top = 184
    object CDSet1PYMT_HUND: TBCDField
      FieldName = 'PYMT_HUND'
      Precision = 32
      Size = 2
    end
    object CDSet1PYMT_BON: TBCDField
      FieldName = 'PYMT_BON'
      Precision = 32
      Size = 2
    end
    object CDSet1DUTY_ALW: TBCDField
      FieldName = 'DUTY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1JOB_ALW: TBCDField
      FieldName = 'JOB_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1TRT_ALW: TBCDField
      FieldName = 'TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1PRTRT_ALW: TBCDField
      FieldName = 'PRTRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1TECH_ALW: TBCDField
      FieldName = 'TECH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1MNTR_ALW: TBCDField
      FieldName = 'MNTR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SPEC_ALW: TBCDField
      FieldName = 'SPEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1AUDT_ALW: TBCDField
      FieldName = 'AUDT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SEC_ALW: TBCDField
      FieldName = 'SEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1LDR_ALW: TBCDField
      FieldName = 'LDR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1FXMN_ALW: TBCDField
      FieldName = 'FXMN_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1LTERM_ALW: TBCDField
      FieldName = 'LTERM_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1LVSPRT_ALW: TBCDField
      FieldName = 'LVSPRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1MEAL_SPRT_M: TBCDField
      FieldName = 'MEAL_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet1TRAF_SPRT_M: TBCDField
      FieldName = 'TRAF_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet1FAMLY_ALW: TBCDField
      FieldName = 'FAMLY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1DNGR_ALW: TBCDField
      FieldName = 'DNGR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1DWOO_ALW: TBCDField
      FieldName = 'DWOO_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH1_ALW: TBCDField
      FieldName = 'OTH1_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH2_ALW: TBCDField
      FieldName = 'OTH2_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH3_ALW: TBCDField
      FieldName = 'OTH3_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTHER_PY1: TBCDField
      FieldName = 'OTHER_PY1'
      Precision = 32
      Size = 2
    end
    object CDSet1OTHER_PY2: TBCDField
      FieldName = 'OTHER_PY2'
      Precision = 32
      Size = 2
    end
    object CDSet1TEEN_FEE: TBCDField
      FieldName = 'TEEN_FEE'
      Precision = 32
      Size = 2
    end
    object CDSet1UNIV_SPRT: TBCDField
      FieldName = 'UNIV_SPRT'
      Precision = 32
      Size = 2
    end
    object CDSet1PRMT_ALW: TBCDField
      FieldName = 'PRMT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1HOLI_ALW: TBCDField
      FieldName = 'HOLI_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OT_ALW: TBCDField
      FieldName = 'OT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NGT_ALW: TBCDField
      FieldName = 'NGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NNGT_ALW: TBCDField
      FieldName = 'NNGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1PTM_PTMPY: TBCDField
      FieldName = 'PTM_PTMPY'
      Precision = 32
      Size = 2
    end
    object CDSet1PTM_OTPY: TBCDField
      FieldName = 'PTM_OTPY'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS: TBCDField
      FieldName = 'BNS'
      Precision = 32
      Size = 2
    end
    object CDSet1SPC_BNS: TBCDField
      FieldName = 'SPC_BNS'
      Precision = 32
      Size = 2
    end
    object CDSet1PTRAIN_MN: TBCDField
      FieldName = 'PTRAIN_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1ATT_ALW: TBCDField
      FieldName = 'ATT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1INCNTIV: TBCDField
      FieldName = 'INCNTIV'
      Precision = 32
      Size = 2
    end
    object CDSet1NOREST_ALW: TBCDField
      FieldName = 'NOREST_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_GATAX: TBCDField
      FieldName = 'PY_GATAX'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_TAX_D: TBCDField
      FieldName = 'PY_TAX_D'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_FUND_MN: TBCDField
      FieldName = 'PY_FUND_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_GATAX_C: TBCDField
      FieldName = 'PY_GATAX_C'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_RES_TAX: TBCDField
      FieldName = 'PY_RES_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_GATAX: TBCDField
      FieldName = 'BNS_GATAX'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_TAX_D: TBCDField
      FieldName = 'BNS_TAX_D'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_FUND_MN: TBCDField
      FieldName = 'BNS_FUND_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_GATAX_C: TBCDField
      FieldName = 'BNS_GATAX_C'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_RES_TAX: TBCDField
      FieldName = 'BNS_RES_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet1JAEH_SVG: TBCDField
      FieldName = 'JAEH_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet1WKER_SVG: TBCDField
      FieldName = 'WKER_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet1RURAL_TAX: TBCDField
      FieldName = 'RURAL_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet1EXEMPT: TBCDField
      FieldName = 'EXEMPT'
      Precision = 32
      Size = 2
    end
    object CDSet1TEACH_MN: TBCDField
      FieldName = 'TEACH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1TEACH_LND: TBCDField
      FieldName = 'TEACH_LND'
      Precision = 32
      Size = 2
    end
    object CDSet1NPEN_MONY: TBCDField
      FieldName = 'NPEN_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet1CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1VILBNK_RPY: TBCDField
      FieldName = 'VILBNK_RPY'
      Precision = 32
      Size = 0
    end
    object CDSet1UNFEE_DED: TBCDField
      FieldName = 'UNFEE_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1DON_DED: TBCDField
      FieldName = 'DON_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1LFUND_DED: TBCDField
      FieldName = 'LFUND_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1ASCN_DED: TBCDField
      FieldName = 'ASCN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1HAMSU_DED: TBCDField
      FieldName = 'HAMSU_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1PARKI_DED: TBCDField
      FieldName = 'PARKI_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1BNKLN_DED: TBCDField
      FieldName = 'BNKLN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1DONAT_MONY: TBCDField
      FieldName = 'DONAT_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_TENNIS1: TBCDField
      FieldName = 'OTH_TENNIS1'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_DR: TBCDField
      FieldName = 'OTH_DR'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_INLAB: TBCDField
      FieldName = 'OTH_INLAB'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_D_MN1: TBCDField
      FieldName = 'OTH_D_MN1'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_D_MN2: TBCDField
      FieldName = 'OTH_D_MN2'
      Precision = 32
      Size = 2
    end
    object CDSet1DEPOSIT: TBCDField
      FieldName = 'DEPOSIT'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_TENNIS2: TBCDField
      FieldName = 'OTH_TENNIS2'
      Precision = 32
      Size = 2
    end
    object CDSet1EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      Precision = 32
      Size = 2
    end
    object CDSet1INDI_INS: TBCDField
      FieldName = 'INDI_INS'
      Precision = 32
      Size = 2
    end
    object CDSet1D_MONY_SUM: TBCDField
      FieldName = 'D_MONY_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_T_SUM: TBCDField
      FieldName = 'PY_T_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1NETINCOM: TBCDField
      FieldName = 'NETINCOM'
      Precision = 32
      Size = 2
    end
    object CDSet1CREDIT_FS: TBCDField
      FieldName = 'CREDIT_FS'
      Precision = 32
      Size = 2
    end
    object CDSet1ONWTCH_MN: TBCDField
      FieldName = 'ONWTCH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1TVAC_BON: TBCDField
      FieldName = 'TVAC_BON'
      Precision = 32
      Size = 2
    end
    object CDSet1RSRCH_ALW: TBCDField
      FieldName = 'RSRCH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NT_TEACH_S: TBCDField
      FieldName = 'NT_TEACH_S'
      Precision = 32
      Size = 2
    end
    object CDSet1FX_EDU_S: TBCDField
      FieldName = 'FX_EDU_S'
      Precision = 32
      Size = 2
    end
    object CDSet1TEXT_RSRCH: TBCDField
      FieldName = 'TEXT_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet1PROF_RSRCH: TBCDField
      FieldName = 'PROF_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet1PROF_DENBN: TBCDField
      FieldName = 'PROF_DENBN'
      Precision = 32
      Size = 2
    end
    object CDSet1TVAC_WKALW: TBCDField
      FieldName = 'TVAC_WKALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SP_C_ALW: TBCDField
      FieldName = 'SP_C_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SP_P_ALW: TBCDField
      FieldName = 'SP_P_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SP_E_ALW: TBCDField
      FieldName = 'SP_E_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      Precision = 32
      Size = 2
    end
    object CDSet1ONWATCH_TOT: TBCDField
      FieldName = 'ONWATCH_TOT'
      Precision = 32
      Size = 2
    end
    object CDSet1TRA_SPRT_ALW: TBCDField
      FieldName = 'TRA_SPRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1COO_TRT_ALW: TBCDField
      FieldName = 'COO_TRT_ALW'
      Precision = 32
      Size = 2
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select PY_DT,PY_CD FROM GBMOSALT')
    Left = 224
    Top = 168
  end
  object DataSource1: TDataSource
    DataSet = CDSet3
    Left = 80
    Top = 224
  end
  object CDSet3: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      'select PY_DT,PY_CD,END_CLS,JOBTYPE1_CD FROM GBMOSALT')
    Left = 80
    Top = 176
    object CDSet3PY_DT: TStringField
      FieldName = 'PY_DT'
      Size = 8
    end
    object CDSet3PY_GBN: TStringField
      FieldKind = fkCalculated
      FieldName = 'PY_GBN'
      Calculated = True
    end
    object CDSet3PY_CD: TStringField
      FieldName = 'PY_CD'
      Size = 2
    end
    object CDSet3END_CLS: TStringField
      FieldName = 'END_CLS'
      Size = 1
    end
    object CDSet3JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 20000
    OnTimer = Timer1Timer
    Left = 328
    Top = 120
  end
end
