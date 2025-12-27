object GE3401S0: TGE3401S0
  Left = 262
  Top = 193
  Width = 1004
  Height = 599
  Caption = 'GE3401S0-'#51025#52272' '#50629#52404#48324' '#47932#54408#48324' '#51312#54924
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 80
    Width = 995
    Height = 491
    ActivePage = TabSheet1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = #50629#52404#48324' '#51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object GroupBox1: TGroupBox
        Left = 208
        Top = 1
        Width = 779
        Height = 474
        Caption = #51025#52272' '#45236#50857
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object PageControl2: TPageControl
          Left = 2
          Top = 18
          Width = 776
          Height = 439
          ActivePage = TabSheet4
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = PageControl2Change
          object TabSheet3: TTabSheet
            Caption = #54408#47785#48324' '#45800#44032
            object dbgd2: TDBGrid
              Left = 0
              Top = 24
              Width = 766
              Height = 390
              Hint = #51025#52272#44032#47484' '#51077#47141#54616#49888' '#54980' '#50500#47000' '#54868#49332#54364#47484' '#52824#49464#50836'!!'
              DataSource = DS_TT3
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnTitleClick = dbgd2TitleClick
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_SEQ_NO'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #50672#48264
                  Width = 40
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_MTR_NM_KOR'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Width = 226
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_SZ'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44508' '#44201
                  Width = 107
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_UNT'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45800#50948
                  Width = 40
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_QTY'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #49688' '#47049
                  Width = 90
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_APP_MONY'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51025#52272#44032
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlue
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 124
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_WIN_CLS_CD'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clRed
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45209#52272
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clRed
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 36
                  Visible = True
                end>
            end
          end
          object TabSheet4: TTabSheet
            Caption = #54408#47785#48324' '#48708#50984
            ImageIndex = 1
            object dbgd3: TDBGrid
              Left = 0
              Top = 24
              Width = 766
              Height = 391
              DataSource = DS_TT1
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnTitleClick = dbgd3TitleClick
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_SEQ_NO'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #50672#48264
                  Width = 40
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_MTR_NM_KOR'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Width = 118
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_SZ'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44508' '#44201
                  Width = 56
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_UNT'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45800#50948
                  Width = 40
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_QTY'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #49688' '#47049
                  Width = 76
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_MAKER_CD'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324
                  Width = 69
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'W_MAKER_NM'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324' '#47749
                  Width = 83
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_INS_MONY'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48372#54744#50557#44032
                  Width = 102
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_APP_RAT'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48708#50984' %'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlue
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 72
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_WIN_CLS_CD'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clRed
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45209#52272
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clRed
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 36
                  Visible = True
                end>
            end
          end
          object TabSheet5: TTabSheet
            Caption = #44536#47353#48324' '#48708#50984
            ImageIndex = 2
            object dbgd4: TDBGrid
              Left = 0
              Top = 24
              Width = 765
              Height = 392
              Hint = #44536#47353' '#48708#50984' '#51025#52272#51088#47308
              DataSource = DS_T
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnTitleClick = dbgd4TitleClick
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_BID_GRP_CD'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44536#47353
                  Width = 90
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'EXP_NM'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44148' '#47749
                  Width = 200
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_MAKER_CD'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324
                  Width = 67
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'lupMaker'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324' '#47749
                  Width = 100
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_INS_MONY'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48372#54744#50557#44032
                  Width = 101
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_APP_RAT'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48708#50984' %'
                  Width = 77
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_WIN_CLS_CD'
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = clRed
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45209#52272
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clRed
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 43
                  Visible = True
                end>
            end
            object dbgd41: TDBGrid
              Left = 1
              Top = 295
              Width = 765
              Height = 118
              Hint = #44536#47353' '#48708#50984' '#51077#52272' '#49464#48512' '#51088#47308
              DataSource = DS_GRP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete]
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_SEQ_NO'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #50672#48264
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlue
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 50
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_MTR_NM_KOR'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Width = 184
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_SZ'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44508#44201
                  Width = 116
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_UNT'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45800#50948
                  Width = 35
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_QTY'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #49688#47049
                  Width = 95
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'lupMaker1'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324'1'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clMaroon
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 111
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_INS_M1'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clTeal
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48372#54744#50557#44032'1'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clTeal
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 75
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'lupMaker2'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324'2'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clMaroon
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 102
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_INS_M2'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clTeal
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48372#54744#50557#44032'2'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clTeal
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 75
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'lupMaker3'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324'3'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clMaroon
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 108
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_INS_M3'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clTeal
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48372#54744#50557#44032'3'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clTeal
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 75
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'lupMaker4'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324'4'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clMaroon
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 112
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_INS_M4'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clTeal
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48372#54744#50557#44032'4'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clTeal
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 75
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'lupMaker5'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51228#51312#54924#49324'5'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clMaroon
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 111
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_INS_M5'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clTeal
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #48372#54744#50557#44032'5'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clTeal
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 75
                  Visible = True
                end>
            end
          end
          object TabSheet6: TTabSheet
            Caption = #44536#47353#48324' '#45800#44032
            ImageIndex = 3
            object dbgd5: TDBGrid
              Left = 0
              Top = 24
              Width = 765
              Height = 404
              Hint = #44536#47353' '#45800#44032' '#51025#52272#51088#47308
              DataSource = DS_T
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_BID_GRP_CD'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44536#47353
                  Width = 90
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'EXP_NM'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44148' '#47749
                  Width = 423
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_APP_MONY'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51025#52272#45800#44032' '#52509#50529
                  Width = 117
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_WIN_CLS_CD'
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = clRed
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45209#52272
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clRed
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 35
                  Visible = True
                end>
            end
            object dbgd51: TDBGrid
              Left = 1
              Top = 295
              Width = 765
              Height = 117
              Hint = #44536#47353' '#45800#44032' '#51077#52272' '#49464#48512' '#51088#47308
              DataSource = DS_GRP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete]
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_SEQ_NO'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #50672#48264
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlue
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 50
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_MTR_NM_KOR'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Width = 184
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_SZ'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44508#44201
                  Width = 116
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_UNT'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45800#50948
                  Width = 35
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_QTY'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #49688#47049
                  Width = 95
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_SER_PRC'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51312#49324#44032
                  Width = 105
                  Visible = True
                end>
            end
          end
          object TabSheet7: TTabSheet
            Caption = #44552#50529' '#52509#50529
            ImageIndex = 4
            object dbgd6: TDBGrid
              Left = 0
              Top = 24
              Width = 768
              Height = 403
              Hint = #44536#47353' '#44552#50529#52509#50529' '#51025#52272#51088#47308
              DataSource = DS_T
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnTitleClick = dbgd6TitleClick
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_BID_GRP_CD'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44536#47353
                  Width = 90
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'EXP_NM'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44148' '#47749
                  Width = 435
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_APP_MONY'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51025#52272#44552#50529' '#52509#50529
                  Width = 117
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_WIN_CLS_CD'
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = clRed
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45209#52272
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clRed
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 41
                  Visible = True
                end>
            end
            object dbgd61: TDBGrid
              Left = 1
              Top = 295
              Width = 767
              Height = 116
              Hint = #44536#47353' '#44552#50529#52509#50529' '#51077#52272' '#49464#48512' '#51088#47308
              DataSource = DS_GRP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete]
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              Columns = <
                item
                  Alignment = taCenter
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_SEQ_NO'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #50672#48264
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlue
                  Title.Font.Height = -13
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 50
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_MTR_NM_KOR'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #47932#54408#47749
                  Width = 302
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_SZ'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44508#44201
                  Width = 116
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'B_UNT'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #45800#50948
                  Width = 35
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_QTY'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #49688#47049
                  Width = 107
                  Visible = True
                end
                item
                  Color = clInfoBk
                  Expanded = False
                  FieldName = 'A_SER_PRC'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #51312#49324#44032
                  Width = 105
                  Visible = True
                end>
            end
          end
        end
      end
      object dbgd1: TDBGrid
        Left = 0
        Top = 8
        Width = 210
        Height = 450
        Color = clTeal
        DataSource = DS_M
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnKeyDown = dbgd1KeyDown
        OnTitleClick = dbgd1TitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'A_APP_VEN_NO'
            Title.Alignment = taCenter
            Title.Caption = #51025#52272#44144#47000#52376
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'B_VENDOR_NM'
            Title.Alignment = taCenter
            Title.Caption = #51025#52272' '#44144#47000#52376#47749
            Width = 98
            Visible = True
          end>
      end
    end
    object TabSheet2: TTabSheet
      Caption = #47932#54408#48324' '#51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object GroupBox2: TGroupBox
        Left = 536
        Top = 0
        Width = 451
        Height = 460
        Caption = #51025#52272' '#45236#50857
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object dbgd8: TDBGrid
          Left = 2
          Top = 17
          Width = 445
          Height = 441
          DataSource = DS_T1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clBlue
          TitleFont.Height = -15
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'W_BID_CLS_NM'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clMaroon
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51077#52272#48169#48277
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clMaroon
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 66
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_VEN_NO'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 51
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_APP_VEN_NM'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50629#52404#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 137
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_MONY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 85
              Visible = True
            end
            item
              Alignment = taRightJustify
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_RAT'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taRightJustify
              Title.Caption = #51025#52272#48708#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 63
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_CLS_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = False
            end>
        end
      end
      object dbgd7: TDBGrid
        Left = 3
        Top = 7
        Width = 529
        Height = 449
        DataSource = dsr3
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = dbgd2TitleClick
        Columns = <
          item
            Alignment = taCenter
            Color = clTeal
            Expanded = False
            FieldName = 'A_BID_CLS_CD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Caption = #51077#52272#48169#48277
            Width = 32
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clTeal
            Expanded = False
            FieldName = 'A_BID_GRP_CD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44396#47353
            Width = 35
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_SEQ_NO'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #50672#48264
            Width = 36
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_ASSET_CLS'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Caption = #51088#49328#44396#48516
            Width = 17
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_MTR_CD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Caption = #47932#54408#53076#46300
            Width = 58
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_MTR_SUBCD'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Caption = 'SUB'
            Width = 25
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932' '#54408' '#47749
            Width = 97
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_QTY'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49688' '#47049
            Width = 83
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_SER_PRC'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #51312#49324#44032
            Width = 90
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_SER_RAT'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51312#49324#48708#50984
            Width = 59
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_MONY'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44552' '#50529
            Width = 100
            Visible = True
          end
          item
            Alignment = taCenter
            ButtonStyle = cbsEllipsis
            Color = clTeal
            Expanded = False
            FieldName = 'A_END_YN'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeMode = imSAlpha
            Title.Alignment = taCenter
            Title.Caption = #45209#52272
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlue
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 39
            Visible = True
          end
          item
            Color = clTeal
            Expanded = False
            FieldName = 'A_CONT_NO'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #44228#50557#48264#54840
            Width = 130
            Visible = True
          end>
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 996
    Height = 79
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label30: TLabel
      Left = 121
      Top = 15
      Width = 7
      Height = 13
      Caption = '-'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 244
      Top = 15
      Width = 7
      Height = 13
      Caption = '-'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label29: TLabel
      Left = 178
      Top = 15
      Width = 7
      Height = 13
      Caption = '-'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label28: TLabel
      Left = 38
      Top = 15
      Width = 68
      Height = 13
      Caption = #51077#52272' '#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 301
      Top = 15
      Width = 28
      Height = 13
      Caption = #54924#52264
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object All_Preview: TBitBtn
      Left = 785
      Top = 11
      Width = 99
      Height = 53
      Caption = #51204#52404#52636#47141
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      OnClick = All_PreviewClick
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
    object bbt_Preview: TBitBtn
      Left = 785
      Top = 11
      Width = 100
      Height = 28
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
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
      NumGlyphs = 2
      Spacing = 7
    end
    object bbt_Exit: TBitBtn
      Left = 887
      Top = 11
      Width = 96
      Height = 54
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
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
    object sedYear: TSpinEdit
      Left = 190
      Top = 10
      Width = 52
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxLength = 4
      MaxValue = 2500
      MinValue = 1900
      ParentFont = False
      TabOrder = 1
      Value = 1999
    end
    object stxType: TStaticText
      Left = 108
      Top = 13
      Width = 11
      Height = 17
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'O'
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 2
    end
    object stxDept: TStaticText
      Left = 132
      Top = 11
      Width = 43
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'PU'
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
    object edtNum: TNumEdit
      Left = 253
      Top = 11
      Width = 41
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '    0'
      ErrorMessage = '[No Text]'
    end
    object bbtSearch: TBitBtn
      Left = 282
      Top = 38
      Width = 93
      Height = 31
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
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
    object edtNum_Bidseq: TNumEdit
      Left = 332
      Top = 11
      Width = 42
      Height = 21
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      ParentFont = False
      TabOrder = 6
      Text = '    1'
      Value = 1.000000000000000000
      ErrorMessage = '[No Text]'
    end
    object bbt_Print: TBitBtn
      Left = 785
      Top = 39
      Width = 100
      Height = 26
      Caption = #52636#47141'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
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
      Spacing = 7
    end
    object rg2: TRadioGroup
      Left = 409
      Top = 6
      Width = 296
      Height = 58
      Caption = #52636#47141#49440#53469
      Columns = 3
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #54408#47785#48324#45800#44032
        #54408#47785#48324#48708#50984
        #44536#47353#48324#48708#50984
        #44536#47353#48324#45800#44032
        #44552#50529' '#52509#50529
        #51204' '#52404)
      ParentFont = False
      TabOrder = 9
      OnClick = rg2Click
    end
    object rg0: TRadioGroup
      Left = 705
      Top = 6
      Width = 77
      Height = 58
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51204'  '#52404
        #50629#52404#48324)
      ParentFont = False
      TabOrder = 10
    end
  end
  object DS_M: TDataSource
    DataSet = CDS_M
    OnDataChange = DS_MDataChange
    Left = 128
    Top = 164
  end
  object DS_T: TDataSource
    DataSet = CDS_T
    OnDataChange = DS_TDataChange
    Left = 128
    Top = 220
  end
  object DS_GRP: TDataSource
    DataSet = CDS_GRP
    Left = 128
    Top = 268
  end
  object dsr2: TDataSource
    DataSet = CDSet2
    Left = 572
    Top = 224
  end
  object dsr3: TDataSource
    DataSet = CDSet3
    OnDataChange = dsr3DataChange
    Left = 572
    Top = 272
  end
  object DS_T1: TDataSource
    DataSet = CDS_T1
    OnDataChange = DS_TDataChange
    Left = 572
    Top = 332
  end
  object DS_TT3: TDataSource
    DataSet = CDS_TT3
    OnDataChange = DS_TDataChange
    Left = 128
    Top = 388
  end
  object DS_TT1: TDataSource
    DataSet = CDS_TT1
    OnDataChange = DS_TDataChange
    Left = 128
    Top = 340
  end
  object CDS_M: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 172
    Top = 163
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
      currency = True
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
      FieldName = 'B_ADDR'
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
    Left = 172
    Top = 219
    object CDS_TA_APP_VEN_NO: TStringField
      FieldName = 'A_APP_VEN_NO'
    end
    object CDS_TA_BID_CLS: TStringField
      FieldName = 'A_BID_CLS'
    end
    object CDS_TA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDS_TA_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDS_TA_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDS_TA_BID_SEQ: TIntegerField
      FieldName = 'A_BID_SEQ'
    end
    object CDS_TA_BID_CLS_CD: TStringField
      FieldName = 'A_BID_CLS_CD'
    end
    object CDS_TA_BID_GRP_CD: TStringField
      FieldName = 'A_BID_GRP_CD'
    end
    object CDS_TA_APP_MONY: TFloatField
      FieldName = 'A_APP_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_TA_APP_RAT: TFloatField
      FieldName = 'A_APP_RAT'
      DisplayFormat = '###,###,##0.00'
    end
    object CDS_TA_WIN_MIN_MONY: TFloatField
      FieldName = 'A_WIN_MIN_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_TA_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_TA_WIN_CLS_CD: TStringField
      FieldName = 'A_WIN_CLS_CD'
    end
    object CDS_TA_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
    end
    object CDS_TA_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
    end
    object CDS_TA_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDS_TStateFlag: TStringField
      FieldName = 'StateFlag'
    end
    object CDS_TW_SEQ_NO: TIntegerField
      FieldName = 'W_SEQ_NO'
    end
    object CDS_TW_MTR_NM_KOR: TStringField
      FieldName = 'W_MTR_NM_KOR'
    end
    object CDS_TW_SZ: TStringField
      FieldName = 'W_SZ'
    end
    object CDS_TW_UNT: TStringField
      FieldName = 'W_UNT'
    end
    object CDS_TW_QTY: TFloatField
      FieldName = 'W_QTY'
    end
    object CDS_TEXP_NM: TStringField
      FieldName = 'EXP_NM'
      Size = 40
    end
    object CDS_TW_ASSET_CLS: TStringField
      FieldName = 'W_ASSET_CLS'
    end
    object CDS_TW_MTR_CD: TStringField
      FieldName = 'W_MTR_CD'
    end
    object CDS_TW_MTR_SUBCD: TStringField
      FieldName = 'W_MTR_SUBCD'
    end
    object CDS_TlupMaker: TStringField
      FieldKind = fkLookup
      FieldName = 'lupMaker'
      LookupDataSet = DM2.CDS_Maker
      LookupKeyFields = 'MAKER_CD'
      LookupResultField = 'MAKER_NM'
      KeyFields = 'A_MAKER_CD'
      LookupCache = True
      Lookup = True
    end
  end
  object CDS_GRP: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 176
    Top = 272
    object CDS_GRPA_SEQ_NO: TIntegerField
      FieldName = 'A_SEQ_NO'
    end
    object CDS_GRPA_ACCT_CD: TStringField
      FieldName = 'A_ACCT_CD'
    end
    object CDS_GRPA_BID_CLS_CD: TStringField
      FieldName = 'A_BID_CLS_CD'
    end
    object CDS_GRPA_BID_GRP_CD: TStringField
      FieldName = 'A_BID_GRP_CD'
    end
    object CDS_GRPA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDS_GRPA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDS_GRPA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDS_GRPA_MAKER_CD_1: TStringField
      FieldName = 'A_MAKER_CD_1'
    end
    object CDS_GRPlupMaker1: TStringField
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
    object CDS_GRPA_INS_M1: TFloatField
      FieldName = 'A_INS_M1'
    end
    object CDS_GRPA_MAKER_CD_2: TStringField
      FieldName = 'A_MAKER_CD_2'
    end
    object CDS_GRPlupMaker2: TStringField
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
    object CDS_GRPA_INS_M2: TFloatField
      FieldName = 'A_INS_M2'
    end
    object CDS_GRPA_MAKER_CD_3: TStringField
      FieldName = 'A_MAKER_CD_3'
    end
    object CDS_GRPlupMaker3: TStringField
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
    object CDS_GRPA_INS_M3: TFloatField
      FieldName = 'A_INS_M3'
    end
    object CDS_GRPA_MAKER_CD_4: TStringField
      FieldName = 'A_MAKER_CD_4'
    end
    object CDS_GRPlupMaker4: TStringField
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
    object CDS_GRPA_INS_M4: TFloatField
      FieldName = 'A_INS_M4'
    end
    object CDS_GRPA_MAKER_CD_5: TStringField
      FieldName = 'A_MAKER_CD_5'
    end
    object CDS_GRPlupMaker5: TStringField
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
    object CDS_GRPA_INS_M5: TFloatField
      FieldName = 'A_INS_M5'
    end
    object CDS_GRPA_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
    end
    object CDS_GRPA_INS_BO: TFloatField
      FieldName = 'A_INS_BO'
    end
    object CDS_GRPA_INS_PER: TFloatField
      FieldName = 'A_INS_PER'
    end
    object CDS_GRPA_INS_S_MONY: TFloatField
      FieldName = 'A_INS_S_MONY'
    end
    object CDS_GRPA_BEF_PRC: TFloatField
      FieldName = 'A_BEF_PRC'
    end
    object CDS_GRPA_QTY: TFloatField
      FieldName = 'A_QTY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_GRPA_SER_PRC: TFloatField
      FieldName = 'A_SER_PRC'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_GRPA_SER_RAT: TFloatField
      FieldName = 'A_SER_RAT'
      DisplayFormat = '###,###,##0.00'
    end
    object CDS_GRPA_MONY: TFloatField
      FieldName = 'A_MONY'
    end
    object CDS_GRPA_WIN_VEN_CD: TStringField
      FieldName = 'A_WIN_VEN_CD'
    end
    object CDS_GRPA_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
    end
    object CDS_GRPA_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDS_GRPA_BUD_AGRE_NO: TStringField
      FieldName = 'A_BUD_AGRE_NO'
    end
    object CDS_GRPA_BUD_AGRE_MONY: TFloatField
      FieldName = 'A_BUD_AGRE_MONY'
    end
    object CDS_GRPA_CNSLT_NO: TStringField
      FieldName = 'A_CNSLT_NO'
    end
    object CDS_GRPA_CONT_NO: TStringField
      FieldName = 'A_CONT_NO'
    end
    object CDS_GRPA_NOWIN_CNT: TIntegerField
      FieldName = 'A_NOWIN_CNT'
    end
    object CDS_GRPA_MID_MAN_YN: TStringField
      FieldName = 'A_MID_MAN_YN'
    end
    object CDS_GRPA_END_YN: TStringField
      FieldName = 'A_END_YN'
    end
    object CDS_GRPB_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDS_GRPlupAccNM: TStringField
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
    object CDS_GRPB_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
    end
    object CDS_GRPB_SZ: TStringField
      FieldName = 'B_SZ'
    end
    object CDS_GRPB_UNT: TStringField
      FieldName = 'B_UNT'
    end
  end
  object CDS_TT1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 172
    Top = 339
    object CDS_TT1A_APP_VEN_NO: TStringField
      FieldName = 'A_APP_VEN_NO'
    end
    object CDS_TT1A_BID_NO: TStringField
      FieldName = 'A_BID_NO'
    end
    object CDS_TT1A_BID_CLS: TStringField
      FieldName = 'A_BID_CLS'
    end
    object CDS_TT1A_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDS_TT1A_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDS_TT1A_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDS_TT1A_BID_SEQ: TIntegerField
      FieldName = 'A_BID_SEQ'
    end
    object CDS_TT1A_BID_CLS_CD: TStringField
      FieldName = 'A_BID_CLS_CD'
    end
    object CDS_TT1A_BID_GRP_CD: TStringField
      FieldName = 'A_BID_GRP_CD'
    end
    object CDS_TT1A_APP_MONY: TFloatField
      FieldName = 'A_APP_MONY'
      DisplayFormat = '###,###,##0'
    end
    object CDS_TT1A_APP_RAT: TFloatField
      FieldName = 'A_APP_RAT'
      DisplayFormat = '###,##0.00'
    end
    object CDS_TT1A_WIN_MIN_MONY: TFloatField
      FieldName = 'A_WIN_MIN_MONY'
      DisplayFormat = '###,###,##0'
    end
    object CDS_TT1A_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
    end
    object CDS_TT1A_WIN_CLS_CD: TStringField
      FieldName = 'A_WIN_CLS_CD'
    end
    object CDS_TT1A_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
    end
    object CDS_TT1A_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
      DisplayFormat = '###,###,##0'
    end
    object CDS_TT1A_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDS_TT1W_MAKER_NM: TStringField
      FieldName = 'W_MAKER_NM'
    end
    object CDS_TT1W_VENDOR_NM: TStringField
      FieldName = 'W_VENDOR_NM'
    end
    object CDS_TT1W_SEQ_NO: TIntegerField
      FieldName = 'W_SEQ_NO'
    end
    object CDS_TT1W_QTY: TFloatField
      FieldName = 'W_QTY'
    end
    object CDS_TT1W_MTR_NO: TStringField
      FieldName = 'W_MTR_NO'
    end
    object CDS_TT1W_ASSET_CLS: TStringField
      FieldName = 'W_ASSET_CLS'
    end
    object CDS_TT1W_MTR_CD: TStringField
      FieldName = 'W_MTR_CD'
    end
    object CDS_TT1W_MTR_SUBCD: TStringField
      FieldName = 'W_MTR_SUBCD'
    end
    object CDS_TT1W_MTR_NM_KOR: TStringField
      FieldName = 'W_MTR_NM_KOR'
    end
    object CDS_TT1W_SZ: TStringField
      FieldName = 'W_SZ'
    end
    object CDS_TT1W_UNT: TStringField
      FieldName = 'W_UNT'
    end
    object CDS_TT1StateFlag: TStringField
      FieldName = 'StateFlag'
    end
    object CDS_TT1EXP_NM: TStringField
      FieldName = 'EXP_NM'
    end
  end
  object CDS_TT3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 172
    Top = 395
    object CDS_TT3A_APP_VEN_NO: TStringField
      FieldName = 'A_APP_VEN_NO'
    end
    object CDS_TT3A_BID_NO: TStringField
      FieldName = 'A_BID_NO'
    end
    object CDS_TT3A_BID_CLS: TStringField
      FieldName = 'A_BID_CLS'
    end
    object CDS_TT3A_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDS_TT3A_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDS_TT3A_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDS_TT3A_BID_SEQ: TIntegerField
      FieldName = 'A_BID_SEQ'
    end
    object CDS_TT3A_BID_CLS_CD: TStringField
      FieldName = 'A_BID_CLS_CD'
    end
    object CDS_TT3A_BID_GRP_CD: TStringField
      FieldName = 'A_BID_GRP_CD'
    end
    object CDS_TT3A_APP_MONY: TFloatField
      FieldName = 'A_APP_MONY'
      DisplayFormat = '###,###,##0'
    end
    object CDS_TT3A_APP_RAT: TFloatField
      FieldName = 'A_APP_RAT'
    end
    object CDS_TT3A_WIN_MIN_MONY: TFloatField
      FieldName = 'A_WIN_MIN_MONY'
    end
    object CDS_TT3A_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
    end
    object CDS_TT3A_WIN_CLS_CD: TStringField
      FieldName = 'A_WIN_CLS_CD'
    end
    object CDS_TT3A_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
    end
    object CDS_TT3A_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
    end
    object CDS_TT3A_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDS_TT3W_MAKER_NM: TStringField
      FieldName = 'W_MAKER_NM'
    end
    object CDS_TT3W_VENDOR_NM: TStringField
      FieldName = 'W_VENDOR_NM'
    end
    object CDS_TT3W_SEQ_NO: TIntegerField
      FieldName = 'W_SEQ_NO'
    end
    object CDS_TT3W_QTY: TFloatField
      FieldName = 'W_QTY'
    end
    object CDS_TT3W_MTR_NO: TStringField
      FieldName = 'W_MTR_NO'
    end
    object CDS_TT3W_ASSET_CLS: TStringField
      FieldName = 'W_ASSET_CLS'
    end
    object CDS_TT3W_MTR_CD: TStringField
      FieldName = 'W_MTR_CD'
    end
    object CDS_TT3W_MTR_SUBCD: TStringField
      FieldName = 'W_MTR_SUBCD'
    end
    object CDS_TT3W_MTR_NM_KOR: TStringField
      FieldName = 'W_MTR_NM_KOR'
    end
    object CDS_TT3W_SZ: TStringField
      FieldName = 'W_SZ'
    end
    object CDS_TT3W_UNT: TStringField
      FieldName = 'W_UNT'
    end
    object CDS_TT3StateFlag: TStringField
      FieldName = 'StateFlag'
    end
    object CDS_TT3EXP_NM: TStringField
      FieldName = 'EXP_NM'
    end
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 612
    Top = 227
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 612
    Top = 275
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
    end
    object CDSet3A_MAKER_CD_2: TStringField
      FieldName = 'A_MAKER_CD_2'
    end
    object CDSet3A_INS_M2: TFloatField
      FieldName = 'A_INS_M2'
    end
    object CDSet3A_MAKER_CD_3: TStringField
      FieldName = 'A_MAKER_CD_3'
    end
    object CDSet3A_INS_M3: TFloatField
      FieldName = 'A_INS_M3'
    end
    object CDSet3A_MAKER_CD_4: TStringField
      FieldName = 'A_MAKER_CD_4'
    end
    object CDSet3A_INS_M4: TFloatField
      FieldName = 'A_INS_M4'
    end
    object CDSet3A_MAKER_CD_5: TStringField
      FieldName = 'A_MAKER_CD_5'
    end
    object CDSet3A_INS_M5: TFloatField
      FieldName = 'A_INS_M5'
    end
    object CDSet3A_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
    end
    object CDSet3A_INS_BO: TFloatField
      FieldName = 'A_INS_BO'
    end
    object CDSet3A_INS_PER: TFloatField
      FieldName = 'A_INS_PER'
    end
    object CDSet3A_INS_S_MONY: TFloatField
      FieldName = 'A_INS_S_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDSet3A_BEF_PRC: TFloatField
      FieldName = 'A_BEF_PRC'
      DisplayFormat = '###,###,###,##0'
    end
    object CDSet3A_QTY: TFloatField
      FieldName = 'A_QTY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDSet3A_SER_PRC: TFloatField
      FieldName = 'A_SER_PRC'
      DisplayFormat = '###,###,###,##0'
    end
    object CDSet3A_SER_RAT: TFloatField
      FieldName = 'A_SER_RAT'
      DisplayFormat = '##0.00'
    end
    object CDSet3A_MONY: TFloatField
      FieldName = 'A_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDSet3A_WIN_VEN_CD: TStringField
      FieldName = 'A_WIN_VEN_CD'
    end
    object CDSet3A_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDSet3A_WIN_RAT: TFloatField
      FieldName = 'A_WIN_RAT'
      DisplayFormat = '##0.00'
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
    object CDSet3WIN_MIN_MONY: TFloatField
      FieldName = 'WIN_MIN_MONY'
      DisplayFormat = '###,###,###,##0.'
    end
    object CDSet3BUY_REQ_NO: TStringField
      FieldName = 'BUY_REQ_NO'
    end
    object CDSet3WIN_CNT: TIntegerField
      FieldName = 'WIN_CNT'
    end
    object CDSet3WIN_VEN_NM: TStringField
      FieldName = 'WIN_VEN_NM'
    end
    object CDSet3A_CHO_MAKER_NO: TIntegerField
      FieldName = 'A_CHO_MAKER_NO'
    end
    object CDSet3C_MAKER_CD: TStringField
      FieldName = 'C_MAKER_CD'
    end
    object CDSet3luMakerNm: TStringField
      FieldKind = fkLookup
      FieldName = 'luMakerNm'
      LookupDataSet = DM2.CDS_Maker
      LookupKeyFields = 'MAKER_CD'
      LookupResultField = 'MAKER_NM'
      KeyFields = 'C_MAKER_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3C_INS_MO: TFloatField
      FieldName = 'C_INS_MO'
      DisplayFormat = '###,###,###,##0'
    end
  end
  object CDS_T1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 612
    Top = 339
  end
end
