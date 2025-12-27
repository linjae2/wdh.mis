object GC1560S: TGC1560S
  Left = 580
  Top = 317
  BorderStyle = bsNone
  Caption = 'GC1560S  '#50976#47924#54805#51088#49328' '#44048#44032#49345#44033' '#44208#51032#44288#47532
  ClientHeight = 567
  ClientWidth = 983
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 983
    Height = 41
    Align = alTop
    Caption = '  '
    TabOrder = 0
    object Label1: TLabel
      Left = 46
      Top = 14
      Width = 36
      Height = 12
      Caption = #44592#51456#50900
    end
    object Label5: TLabel
      Left = 193
      Top = 15
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object dtp_FisMonth: TDateTimePicker
      Left = 94
      Top = 10
      Width = 73
      Height = 20
      Date = 36474.879042361110000000
      Format = 'yyyy-MM'
      Time = 36474.879042361110000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_FisMonthChange
    end
    object ed_Hospi: TEdit
      Left = 239
      Top = 10
      Width = 32
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 1
      OnChange = ed_HospiChange
    end
    object dblcombx_hospi: TDBLookupComboBox
      Left = 272
      Top = 10
      Width = 145
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS18
      TabOrder = 2
      OnClick = dblcombx_hospiClick
    end
    object bbt_select: TBitBtn
      Left = 892
      Top = 5
      Width = 85
      Height = 30
      Hint = #54788#51116' '#49440#53469#54620' '#54168#51060#51648#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_selectClick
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
  end
  object ps_Data: TPageControl
    Left = 0
    Top = 41
    Width = 983
    Height = 485
    Hint = #49440#53469#49884' '#54168#51060#51648#51221#48372#47484' '#51312#54924#54633#45768#45796'.'
    ActivePage = ts_DprcList
    Align = alClient
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnChange = ps_DataChange
    object ts_MonthList: TTabSheet
      Caption = #44288#47532#50900#48372
      ImageIndex = 2
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 975
        Height = 18
        Align = alTop
        Caption = #50976' '#47924' '#54805' '#51088' '#49328
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DBGrid4: TDBGrid
        Left = 0
        Top = 18
        Width = 975
        Height = 183
        Align = alTop
        DataSource = DS_Month
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 47
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuAcct_cd'
            Title.Alignment = taCenter
            Width = 210
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRE_TOT'
            Title.Alignment = taCenter
            Title.Caption = #51204#50900#47568#51092#50529
            Width = 156
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_ADD'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#51613#44032
            Width = 173
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_DIS'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#44048#49548
            Width = 181
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_TOT'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#47568#51092#50529
            Width = 170
            Visible = True
          end>
      end
      object Panel8: TPanel
        Left = 0
        Top = 201
        Width = 975
        Height = 18
        Align = alTop
        Caption = #44048' '#44032' '#49345' '#44033' '#44228' '#49345' '
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object DBGrid5: TDBGrid
        Left = 0
        Top = 219
        Width = 975
        Height = 239
        Align = alClient
        DataSource = DS_Month
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 3
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'CACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 47
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuCACCT_CD'
            Title.Alignment = taCenter
            Width = 212
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DRPC_PRE'
            Title.Alignment = taCenter
            Title.Caption = #51204#50900#47568#51092#50529
            Width = 135
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DRPC_ADD'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#51613#44032
            Width = 152
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DRPC_DIS'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#44048#49548
            Width = 143
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DRPC_CURR'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#47568#51092#50529
            Width = 131
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_RSLT'
            Title.Alignment = taCenter
            Title.Caption = #48120#49345#44033#51092#50529
            Width = 116
            Visible = True
          end>
      end
    end
    object ts_DprcList: TTabSheet
      Caption = #50900#47568' '#44048#44032#49345#44033#44208#51032
      object Panel3: TPanel
        Left = 0
        Top = 427
        Width = 975
        Height = 31
        Align = alBottom
        Caption = '    '
        TabOrder = 0
        object Label4: TLabel
          Left = 20
          Top = 10
          Width = 52
          Height = 12
          Caption = #54924#44228#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 377
          Top = 10
          Width = 52
          Height = 12
          Caption = #54633#44228#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dtp_FisDteDrpc: TDateTimePicker
          Left = 83
          Top = 6
          Width = 102
          Height = 20
          Date = 36474.879042361110000000
          Time = 36474.879042361110000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
        end
        object sttxt_totTrs: TStaticText
          Left = 614
          Top = 8
          Width = 174
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '                         '
          Color = 14342874
          ParentColor = False
          TabOrder = 1
        end
        object sttxt_totDprc: TStaticText
          Left = 439
          Top = 8
          Width = 174
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '                         '
          Color = 14342874
          ParentColor = False
          TabOrder = 2
        end
      end
      object DBGrid1: TDBGrid
        Left = 0
        Top = 18
        Width = 975
        Height = 183
        Align = alTop
        DataSource = DS_Dprc
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'COST_UNT'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'LuAcct_cd'
            Title.Alignment = taCenter
            Width = 212
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRE_TOT'
            Title.Alignment = taCenter
            Title.Caption = #51204#50900#47568#51092#50529
            Width = 167
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_ADD'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#51613#44032
            Width = 171
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_DIS'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#44048#49548
            Width = 172
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_TOT'
            Title.Alignment = taCenter
            Title.Caption = #45817#50900#47568#51092#50529
            Width = 169
            Visible = True
          end>
      end
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 975
        Height = 18
        Align = alTop
        Caption = #50976' '#47924' '#54805'  '#51088'  '#49328
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object DBGrid3: TDBGrid
        Left = 0
        Top = 219
        Width = 975
        Height = 208
        Align = alClient
        DataSource = DS_Dprc
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 3
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'CACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuCACCT_CD'
            Title.Alignment = taCenter
            Width = 211
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DRPC_PRE'
            Title.Alignment = taCenter
            Title.Caption = #51204#50900#47568#51092#50529
            Width = 167
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DRPC_MONY'
            Title.Alignment = taCenter
            Title.Caption = #44048#44032#49345#44033#44228#49328#50529
            Width = 173
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'RPLC_MONY'
            Title.Alignment = taCenter
            Title.Caption = #44048#44032#49345#44033#44208#51032#50529
            Width = 173
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'RSLT_MONY'
            Title.Alignment = taCenter
            Title.Caption = #48120#49345#44033#51092#50529
            Width = 167
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SLPNO'
            Title.Alignment = taCenter
            Visible = False
          end>
      end
      object Panel7: TPanel
        Left = 0
        Top = 201
        Width = 975
        Height = 18
        Align = alTop
        Caption = #44048' '#44032' '#49345' '#44033' '
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
    end
    object ts_Deal: TTabSheet
      Caption = #50900#47568' '#48520#50857#52376#48516#44208#51032
      ImageIndex = 3
      object DBGrid6: TDBGrid
        Left = 0
        Top = 219
        Width = 975
        Height = 208
        Align = alClient
        DataSource = DS_Deal2
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'MGTNO'
            Title.Alignment = taCenter
            Title.Caption = #44288#47532#48264#54840
            Width = 61
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SEQNO'
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'MODEL_NM'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 168
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'DEAL_DTE'
            Title.Alignment = taCenter
            Title.Caption = #52376#48516#51068#51088
            Width = 72
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DEAL_MONY'
            Title.Alignment = taCenter
            Title.Caption = #52376#48516#44552#50529
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ACQ_PRC'
            Title.Alignment = taCenter
            Title.Caption = #52712#46301#44552#50529
            Width = 85
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRE_DPRC_SUM'
            Title.Alignment = taCenter
            Title.Caption = #44592#52488#49345#44033#48708
            Width = 85
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_DPRC'
            Title.Alignment = taCenter
            Title.Caption = #45817#44592#49345#44033#48708
            Width = 87
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_DPRC_SUM'
            Title.Alignment = taCenter
            Title.Caption = #44592#47568#49345#44033#48708
            Width = 89
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CaDealAdd'
            Title.Alignment = taCenter
            Width = 72
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CaDealDis'
            Title.Alignment = taCenter
            Width = 69
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'DEAL_CTNT_NM'
            Title.Alignment = taCenter
            Title.Caption = #52376#48516#45236#50669
            Width = 63
            Visible = True
          end>
      end
      object Panel9: TPanel
        Left = 0
        Top = 0
        Width = 975
        Height = 18
        Align = alTop
        Caption = #44228#51221#48324' '#52376#48516#51665#44228#45236#50669
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object Panel10: TPanel
        Left = 0
        Top = 201
        Width = 975
        Height = 18
        Align = alTop
        Caption = #44228#51221#48324' '#52376#48516#49345#49464#45236#50669
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object DBGrid7: TDBGrid
        Left = 0
        Top = 18
        Width = 975
        Height = 183
        Align = alTop
        DataSource = DS_Deal
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 3
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 43
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuAcct_cd'
            Title.Alignment = taCenter
            Width = 99
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'MODEL_NM'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 143
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DEAL_DTE'
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'DEAL_MONY'
            Title.Alignment = taCenter
            Title.Caption = #52376#48516#44552#50529
            Width = 102
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ACQ_PRC'
            Title.Alignment = taCenter
            Title.Caption = #52712#46301#44552#50529
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRE_DPRC_SUM'
            Title.Alignment = taCenter
            Title.Caption = #44592#52488#49345#44033#48708
            Width = 99
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_DPRC'
            Title.Alignment = taCenter
            Title.Caption = #45817#44592#49345#44033#48708
            Width = 97
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CURR_DPRC_SUM'
            Title.Alignment = taCenter
            Title.Caption = #44592#47568#49345#44033#48708
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CaDealAdd'
            Title.Alignment = taCenter
            Width = 72
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CaDealDis'
            Title.Alignment = taCenter
            Width = 80
            Visible = True
          end>
      end
      object Panel11: TPanel
        Left = 0
        Top = 427
        Width = 975
        Height = 31
        Align = alBottom
        Caption = '    '
        TabOrder = 4
        object Label7: TLabel
          Left = 20
          Top = 10
          Width = 52
          Height = 12
          Caption = #54924#44228#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dtp_FisDteDeal: TDateTimePicker
          Left = 83
          Top = 6
          Width = 102
          Height = 20
          Date = 36474.879042361110000000
          Time = 36474.879042361110000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
        end
      end
    end
    object ts_TrsList: TTabSheet
      Caption = #48516#44060#45236#50669
      ImageIndex = 1
      object DBGrid2: TDBGrid
        Left = 0
        Top = 21
        Width = 975
        Height = 408
        Align = alClient
        DataSource = DS_Trs
        DragCursor = crDefault
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'CaRowNo'
            Title.Alignment = taCenter
            Width = 32
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuHOSPI'
            Title.Alignment = taCenter
            Title.Caption = #49324#50629#51109
            Width = 68
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 52
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuACCT_CD'
            Title.Alignment = taCenter
            Width = 161
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TITLE'
            Title.Alignment = taCenter
            Title.Caption = #54408' '#47749
            Width = 248
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'D_MONY'
            Title.Alignment = taCenter
            Title.Caption = #52264#48320#44552#50529
            Width = 166
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_MONY'
            Title.Alignment = taCenter
            Title.Caption = #45824#48320#44552#50529
            Width = 168
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SLP_ACT_CD'
            Visible = False
          end>
      end
      object Panel4: TPanel
        Left = 0
        Top = 429
        Width = 975
        Height = 29
        Align = alBottom
        Caption = '   '
        TabOrder = 1
        object Label3: TLabel
          Left = 508
          Top = 9
          Width = 52
          Height = 12
          Caption = #54633#44228#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object PnlD_MONY: TPanel
          Left = 571
          Top = 6
          Width = 170
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          TabOrder = 0
        end
        object PnlC_MONY: TPanel
          Left = 741
          Top = 6
          Width = 170
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          TabOrder = 1
        end
      end
      object pn_SlpNo: TPanel
        Left = 0
        Top = 0
        Width = 975
        Height = 21
        Align = alTop
        BorderWidth = 4
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = #46027#50880#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 526
    Width = 983
    Height = 41
    Align = alBottom
    Caption = '   '
    TabOrder = 2
    object bbt_exit: TBitBtn
      Left = 889
      Top = 6
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_exitClick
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
    object bbt_trs: TBitBtn
      Left = 717
      Top = 6
      Width = 85
      Height = 30
      Hint = #49440#53469#54620' '#54168#51060#51648#51221#48372#47484' '#44208#51032#49436#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_trsClick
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
    object bbt_Delete: TBitBtn
      Left = 803
      Top = 6
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Hint = #49440#53469#54620' '#54168#51060#51648#44208#51032#49436#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      TabOrder = 2
      OnClick = bbt_DeleteClick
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
    object bbt_print1: TBitBtn
      Left = 10
      Top = 6
      Width = 136
      Height = 30
      Hint = #51312#54924#46108' '#51032#47308#49688#51061#54788#54889#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #44288#47532#50900#48372#52636#47141
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
      Left = 146
      Top = 6
      Width = 121
      Height = 30
      Caption = #50641#49472#51200#51109
      TabOrder = 4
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
  object DS_Dprc: TDataSource
    DataSet = CDSetDprc
    Left = 40
    Top = 241
  end
  object DS_Trs: TDataSource
    AutoEdit = False
    DataSet = CDSetTrs
    Left = 40
    Top = 288
  end
  object DS_Deal: TDataSource
    DataSet = CDSetDeal
    Left = 148
    Top = 273
  end
  object DS_Deal2: TDataSource
    DataSet = CDSetDeal2
    Left = 60
    Top = 329
  end
  object DS_Month: TDataSource
    DataSet = CDSetMonth
    Left = 40
    Top = 193
  end
  object CDSetMonth: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSetDprcAfterOpen
    AfterClose = CDSetDprcAfterClose
    BeforeInsert = CDSetDprcBeforeInsert
    OnCalcFields = CDSetMonthCalcFields
    Parameters = <>
    SQL.Strings = (
      
        '    SELECT AA.ACCT_CD                                           ' +
        ' ACCT_CD,'
      
        '           ISNULL(AA.PRE_TOT  ,0)                               ' +
        ' PRE_TOT ,'
      
        '           ISNULL(AA.CURR_ADD ,0)                               ' +
        ' CURR_ADD,'
      
        '           ISNULL(AA.CURR_DIS ,0)                               ' +
        ' CURR_DIS,'
      
        '           ISNULL(AA.CURR_TOT ,0)                               ' +
        ' CURR_TOT,'
      
        '           BB.ACCT_CD                                           ' +
        ' CACCT_CD,'
      
        '           ISNULL(BB.PRE_TOT  ,0)                               ' +
        ' DRPC_PRE,'
      
        '           ISNULL(BB.CURR_ADD ,0)                               ' +
        ' DRPC_ADD,'
      
        '           ISNULL(BB.CURR_DIS ,0)                               ' +
        ' DRPC_DIS,'
      
        '           ISNULL(BB.CURR_TOT ,0)                               ' +
        ' DRPC_CURR,'
      
        '           ISNULL(AA.CURR_TOT,0) - ISNULL(BB.CURR_TOT,0)        ' +
        ' CURR_RSLT'
      '      FROM'
      '         ('
      
        '           SELECT A.ACCT_CD                                     ' +
        '                                                                ' +
        'ACCT_CD,'
      
        '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONV' +
        'ERT(NUMERIC,'#39'01'#39')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNULL(A.MC_S' +
        'UM,0) ELSE 0 END)  PRE_TOT,'
      
        '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONV' +
        'ERT(NUMERIC,'#39'01'#39')) WHEN  0 THEN A.MD_SUM ELSE 0 END)     CURR_AD' +
        'D,'
      
        '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONV' +
        'ERT(NUMERIC,'#39'01'#39')) WHEN  0 THEN A.MC_SUM ELSE 0 END)     CURR_DI' +
        'S,'
      
        '                 SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))   ' +
        '                                                                ' +
        'CURR_TOT'
      '            FROM GCSSSMNT A, GCFXMGDT B'
      '           WHERE A.FIS_YR       = '#39'2004'#39
      '             AND A.FIS_MONTH   <= '#39'07'#39
      '             AND A.ACCT_CD     >= '#39'2200'#39'   /*'#50976#54805#51088#49328'(2200)'#48372#45796' '#53360#44163#46308' */'
      '             AND A.HOSPI     LIKE  '#39'%'#39
      '             AND A.MGTITEM1    IS NULL'
      '             AND A.MGTITEM2    IS NULL'
      '             AND A.MGTITEM3    IS NULL'
      '             AND A.ACCT_CD   = B.ACCT_CD'
      '           GROUP BY A.ACCT_CD'
      '         )  AA,'
      '        ('
      
        '          SELECT C.C_ACCT_CD                                    ' +
        '                                                                ' +
        'C_ACCT_CD,'
      
        '                 A.ACCT_CD                                      ' +
        '                                                                ' +
        'ACCT_CD,'
      
        '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONV' +
        'ERT(NUMERIC,'#39'01'#39')) WHEN -1 THEN ISNULL(A.MC_SUM,0)-ISNULL(A.MD_S' +
        'UM,0) ELSE 0 END) PRE_TOT,'
      
        '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONV' +
        'ERT(NUMERIC,'#39'01'#39')) WHEN  0 THEN A.MC_SUM ELSE 0 END)     CURR_AD' +
        'D,'
      
        '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONV' +
        'ERT(NUMERIC,'#39'01'#39')) WHEN  0 THEN A.MD_SUM ELSE 0 END)     CURR_DI' +
        'S,'
      
        '                 SUM(ISNULL(A.MC_SUM,0) - ISNULL(A.MD_SUM,0))   ' +
        '                                                                ' +
        '      CURR_TOT'
      '            FROM GCSSSMNT A, GCFXMGDT B, GCCACCTT C'
      '           WHERE A.FIS_YR       = '#39'2004'#39
      '             AND A.FIS_MONTH   <= '#39'07'#39
      '             AND A.HOSPI     LIKE '#39'%'#39
      '             AND A.MGTITEM1    IS NULL'
      '             AND A.MGTITEM2    IS NULL'
      '             AND A.MGTITEM3    IS NULL'
      '             AND C.C_ACCT_CD = B.ACCT_CD'
      '             AND A.ACCT_CD   = C.ACCT_CD'
      '           GROUP BY C.C_ACCT_CD , A.ACCT_CD'
      '        )  BB'
      '  WHERE BB.C_ACCT_CD =* AA.ACCT_CD')
    Left = 20
    Top = 193
    object CDSetMonthACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetMonthPRE_TOT: TBCDField
      FieldName = 'PRE_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthCURR_ADD: TBCDField
      FieldName = 'CURR_ADD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthCURR_DIS: TBCDField
      FieldName = 'CURR_DIS'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthCURR_TOT: TBCDField
      FieldName = 'CURR_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthCACCT_CD: TStringField
      FieldName = 'CACCT_CD'
      Size = 9
    end
    object CDSetMonthDRPC_PRE: TBCDField
      FieldName = 'DRPC_PRE'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthDRPC_ADD: TBCDField
      FieldName = 'DRPC_ADD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthDRPC_DIS: TBCDField
      FieldName = 'DRPC_DIS'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthCURR_RSLT: TBCDField
      FieldName = 'CURR_RSLT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthDRPC_CURR: TBCDField
      FieldName = 'DRPC_CURR'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetMonthCaHospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'CaHospi'
      Size = 30
      Calculated = True
    end
    object CDSetMonthLuAcct_cd: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetMonthLuCACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldKind = fkLookup
      FieldName = 'LuCACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'cacct_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
  object CDSetDprc: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSetDprcAfterOpen
    AfterClose = CDSetDprcAfterClose
    BeforeInsert = CDSetDprcBeforeInsert
    OnCalcFields = CDSetMonthCalcFields
    Parameters = <>
    SQL.Strings = (
      
        '    SELECT AA.ACCT_CD                                           ' +
        '               ACCT_CD,'
      
        '           CC.COST_UNT                                          ' +
        '               COST_UNT,'
      
        '           ISNULL(AA.PRE_TOT  ,0)                               ' +
        '               PRE_TOT ,'
      
        '           ISNULL(AA.CURR_ADD ,0)                               ' +
        '               CURR_ADD,'
      
        '           ISNULL(AA.CURR_DIS ,0)                               ' +
        '               CURR_DIS,'
      
        '           ISNULL(AA.CURR_TOT ,0)                               ' +
        '               CURR_TOT,'
      
        '           BB.ACCT_CD                                           ' +
        '               CACCT_CD,'
      
        '           ISNULL(BB.PRE_TOT  ,0)                               ' +
        '               DRPC_PRE,'
      
        '           ISNULL(BB.CURR_ADD ,0)                               ' +
        '               DRPC_ADD,'
      
        '           ISNULL(BB.CURR_DIS ,0)                               ' +
        '               DRPC_DIS,'
      
        '           ISNULL(BB.CURR_TOT ,0)                               ' +
        '               DRPC_CURR,'
      
        '           ISNULL(CC.DPRC_MONY,0)                               ' +
        '               DRPC_MONY,'
      
        '           (CASE ISNULL(DD.SLPNO,'#39#39') WHEN '#39#39' THEN CC.DPRC_MONY E' +
        'LSE DD.RPLC_MONY END) RPLC_MONY,'
      
        '           DD.SLPNO                                             ' +
        '               SLPNO,'
      
        '           ISNULL(AA.CURR_TOT,0)-ISNULL(BB.PRE_TOT, 0)-ISNULL(DD' +
        '.RPLC_MONY,0)  RSLT_MONY,'
      
        '           ISNULL(AA.CURR_TOT,0)-ISNULL(BB.CURR_TOT,0)          ' +
        '               CURR_RSLT'
      '      FROM'
      '          ('
      
        '             SELECT B.ACCT_CD                                   ' +
        '                                                                ' +
        '  ACCT_CD,'
      
        '                    SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-C' +
        'ONVERT(NUMERIC,'#39'2004'#39')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNULL(A' +
        '.MC_SUM,0) ELSE 0 END) PRE_TOT,'
      
        '                    SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-C' +
        'ONVERT(NUMERIC,'#39'2004'#39')) WHEN  0 THEN A.MD_SUM ELSE 0 END)    CUR' +
        'R_ADD,'
      
        '                    SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-C' +
        'ONVERT(NUMERIC,'#39'2004'#39')) WHEN  0 THEN A.MC_SUM ELSE 0 END)    CUR' +
        'R_DIS,'
      
        '                    SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))' +
        '                                                                ' +
        '  CURR_TOT'
      '               FROM GCSSSMNT A, GCFXMGDT B'
      '              WHERE FIS_YR     = '#39'2004'#39
      '                AND FIS_MONTH <= '#39'2004'#39
      '                AND HOSPI     LIKE rtrim('#39#39') + '#39'%'#39
      '                AND MGTITEM1  IS NULL'
      '                AND MGTITEM2  IS NULL'
      '                AND MGTITEM3  IS NULL'
      '                AND A.ACCT_CD = B.ACCT_CD'
      '              GROUP BY B.ACCT_CD'
      '          )  AA,'
      '         ('
      '             SELECT C.C_ACCT_CD                 C_ACCT_CD,'
      '                    C.ACCT_CD                   ACCT_CD,'
      '                    ISNULL(A.PRE_TOT, 0)        PRE_TOT,'
      '                    ISNULL(A.CURR_ADD,0)        CURR_ADD,'
      '                    ISNULL(A.CURR_DIS,0)        CURR_DIS,'
      '                    ISNULL(A.CURR_TOT,0)        CURR_TOT'
      '              FROM ('
      '                      SELECT ACCT_CD,'
      
        '                             SUM(CASE SIGN(CONVERT(NUMERIC,FIS_M' +
        'ONTH)-CONVERT(NUMERIC,'#39'2004'#39')) WHEN -1 THEN ISNULL(MC_SUM,0)-ISN' +
        'ULL(MD_SUM,0) ELSE 0 END)  PRE_TOT,'
      
        '                             SUM(CASE SIGN(CONVERT(NUMERIC,FIS_M' +
        'ONTH)-CONVERT(NUMERIC,'#39'2004'#39')) WHEN  0 THEN MC_SUM ELSE 0 END) C' +
        'URR_ADD,'
      
        '                             SUM(CASE SIGN(CONVERT(NUMERIC,FIS_M' +
        'ONTH)-CONVERT(NUMERIC,'#39'2004'#39')) WHEN  0 THEN MD_SUM ELSE 0 END) C' +
        'URR_DIS,'
      
        '                             SUM(ISNULL(MC_SUM,0) - ISNULL(MD_SU' +
        'M,0))'
      '                             CURR_TOT'
      '                        FROM GCSSSMNT A'
      '                       WHERE FIS_YR = '#39'2004'#39
      '                         AND FIS_MONTH <= '#39'2004'#39
      '                         AND HOSPI     LIKE rtrim('#39#39') + '#39'%'#39
      '                         AND MGTITEM1  IS NULL'
      '                         AND MGTITEM2  IS NULL'
      '                         AND MGTITEM3  IS NULL'
      '                       GROUP BY ACCT_CD'
      '                    ) A, GCFXMGDT B, GCCACCTT C'
      '              WHERE C.C_ACCT_CD = B.ACCT_CD'
      '                AND A.ACCT_CD   =* C.ACCT_CD'
      '          )  BB,'
      '         ('
      '            SELECT B.ACCT_CD            ACCT_CD ,'
      '                   MAX(D.COST_UNT)      COST_UNT,'
      
        '                   SUM(CASE CONVERT(NUMERIC, '#39'2004'#39') WHEN  1 THE' +
        'N C.DPRC01'
      
        '                                                          WHEN  ' +
        '2 THEN C.DPRC02'
      
        '                                                          WHEN  ' +
        '3 THEN C.DPRC03'
      
        '                                                          WHEN  ' +
        '4 THEN C.DPRC04'
      
        '                                                          WHEN  ' +
        '5 THEN C.DPRC05'
      
        '                                                          WHEN  ' +
        '6 THEN C.DPRC06'
      
        '                                                          WHEN  ' +
        '7 THEN C.DPRC07'
      
        '                                                          WHEN  ' +
        '8 THEN C.DPRC08'
      
        '                                                          WHEN  ' +
        '9 THEN C.DPRC09'
      
        '                                                          WHEN 1' +
        '0 THEN C.DPRC10'
      
        '                                                          WHEN 1' +
        '1 THEN C.DPRC11'
      
        '                                                          WHEN 1' +
        '2 THEN C.DPRC12 END)  DPRC_MONY'
      '               FROM GCFXASTT B,'
      '                    GCFXMGDT D,'
      '                    GCFADYDT C'
      '              WHERE C.FIS_YR           = '#39'2004'#39
      '                AND B.MGTNO            = C.MGTNO'
      '                AND B.HOSPI            LIKE rtrim('#39#39') + '#39'%'#39
      '                AND D.ACCT_CD          = B.ACCT_CD'
      '              GROUP BY B.ACCT_CD'
      '          )  CC,'
      '         ('
      
        '             SELECT ACCT_CD                                     ' +
        '       ACCT_CD,'
      
        '                    SUM(CASE CONVERT(NUMERIC, '#39'2004'#39') WHEN  1 TH' +
        'EN DPRC01'
      
        '                                                           WHEN ' +
        ' 2 THEN DPRC02'
      
        '                                                           WHEN ' +
        ' 3 THEN DPRC03'
      
        '                                                           WHEN ' +
        ' 4 THEN DPRC04'
      
        '                                                           WHEN ' +
        ' 5 THEN DPRC05'
      
        '                                                           WHEN ' +
        ' 6 THEN DPRC06'
      
        '                                                           WHEN ' +
        ' 7 THEN DPRC07'
      
        '                                                           WHEN ' +
        ' 8 THEN DPRC08'
      
        '                                                           WHEN ' +
        ' 9 THEN DPRC09'
      
        '                                                           WHEN ' +
        '10 THEN DPRC10'
      
        '                                                           WHEN ' +
        '11 THEN DPRC11'
      
        '                                                           WHEN ' +
        '12 THEN DPRC12 END)  RPLC_MONY,'
      
        '                    MAX(CASE CONVERT(NUMERIC, '#39'2004'#39') WHEN  1 TH' +
        'EN MARK01'
      
        '                                                           WHEN ' +
        ' 2 THEN MARK02'
      
        '                                                           WHEN ' +
        ' 3 THEN MARK03'
      
        '                                                           WHEN ' +
        ' 4 THEN MARK04'
      
        '                                                           WHEN ' +
        ' 5 THEN MARK05'
      
        '                                                           WHEN ' +
        ' 6 THEN MARK06'
      
        '                                                           WHEN ' +
        ' 7 THEN MARK07'
      
        '                                                           WHEN ' +
        ' 8 THEN MARK08'
      
        '                                                           WHEN ' +
        ' 9 THEN MARK09'
      
        '                                                           WHEN ' +
        '10 THEN MARK10'
      
        '                                                           WHEN ' +
        '11 THEN MARK11'
      
        '                                                           WHEN ' +
        '12 THEN MARK12 END)   SLPNO'
      '               FROM GCFXDRPT'
      '              WHERE FIS_YR    = '#39'2004'#39
      '                AND HOSPI    LIKE rtrim('#39#39') + '#39'%'#39
      '              GROUP BY ACCT_CD'
      '           ) DD'
      '     WHERE AA.ACCT_CD =* BB.C_ACCT_CD'
      '       AND CC.ACCT_CD =* BB.C_ACCT_CD'
      '       AND DD.ACCT_CD =* BB.C_ACCT_CD')
    Left = 20
    Top = 241
    object CDSetDprcCaHospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'CaHospi'
      Size = 30
      Calculated = True
    end
    object CDSetDprcLuAcct_cd: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetDprcLuCACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldKind = fkLookup
      FieldName = 'LuCACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'cacct_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSetDprcACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetDprcCOST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSetDprcPRE_TOT: TBCDField
      FieldName = 'PRE_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcCURR_ADD: TBCDField
      FieldName = 'CURR_ADD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcCURR_DIS: TBCDField
      FieldName = 'CURR_DIS'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcCURR_TOT: TBCDField
      FieldName = 'CURR_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcCACCT_CD: TStringField
      FieldName = 'CACCT_CD'
      Size = 9
    end
    object CDSetDprcDRPC_PRE: TBCDField
      FieldName = 'DRPC_PRE'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcDRPC_ADD: TBCDField
      FieldName = 'DRPC_ADD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcDRPC_DIS: TBCDField
      FieldName = 'DRPC_DIS'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcDRPC_CURR: TBCDField
      FieldName = 'DRPC_CURR'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcDRPC_MONY: TBCDField
      FieldName = 'DRPC_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcRPLC_MONY: TBCDField
      FieldName = 'RPLC_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcSLPNO: TStringField
      FieldName = 'SLPNO'
      Size = 12
    end
    object CDSetDprcRSLT_MONY: TBCDField
      FieldName = 'RSLT_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDprcCURR_RSLT: TBCDField
      FieldName = 'CURR_RSLT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
  object CDSetTrs: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSetTrsAfterOpen
    OnCalcFields = CDSetTrsCalcFields
    Parameters = <>
    SQL.Strings = (
      ' select FIS_DTE ,'
      '        SLP_CD  ,'
      '        BIL_NO  SEQNO,'
      '        ROWNO,'
      '        HOSPI,'
      '        VALID,'
      '        DET_REQ_NO  ,'
      '        BUD_AGRE_NO ,'
      '        ACCT_CD ,'
      '        DEPT_CD ,'
      '        COST_UNT,'
      '        OCC_DTE ,'
      '        REGDTE  ,'
      '        REG_USR ,'
      '        UPDT_DTE    ,'
      '        UPDTPS  ,'
      '        FUNDS_KND_CD    ,'
      '        D_MONY  ,'
      '        C_MONY  ,'
      '        FUNDS_CD,'
      '        RPLC_SLPNO  ,'
      '        SLP_ACT_CD  ,'
      '        TITLE   ,'
      '        VENDOR  ,'
      '        BNK_CD  ,'
      '        ACCNO   ,'
      '        MGTNO   ,'
      '        BIL_CD  ,'
      '        BIL_NO  ,'
      '        CUR_CD  ,'
      '        ISNULL(EXC_RAT,0)  EXC_RAT ,'
      '        SDTE    ,'
      '        EDTE    ,'
      '        COMMENTS    ,'
      '        SVG_TRS_CD,'
      '        MGTITEM1,'
      '        MGTITEM2,'
      '        MGTITEM3,'
      '        CHECK_NO'
      '   from GCSLIPFT'
      '   where FIS_DTE = '#39'2004'#39
      '     and SLP_CD  = '#39'2'#39
      '     and BIL_NO  = '#39'001'#39
      '     and DEPT_CD like rtrim('#39#39') + '#39'%'#39
      '   order by FIS_DTE,SLP_CD,BIL_NO,ROWNO')
    Left = 20
    Top = 289
    object CDSetTrsCaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      ReadOnly = True
      Calculated = True
    end
    object CDSetTrsLuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSetTrsLuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Visible = False
      Lookup = True
    end
    object CDSetTrsFIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSetTrsSLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSetTrsSEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSetTrsROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSetTrsHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSetTrsVALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSetTrsDET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSetTrsBUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSetTrsACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetTrsDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSetTrsCOST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSetTrsOCC_DTE: TStringField
      FieldName = 'OCC_DTE'
      Size = 10
    end
    object CDSetTrsREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSetTrsREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSetTrsUPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSetTrsUPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSetTrsFUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSetTrsD_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetTrsC_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetTrsFUNDS_CD: TStringField
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSetTrsRPLC_SLPNO: TStringField
      FieldName = 'RPLC_SLPNO'
      Size = 16
    end
    object CDSetTrsSLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSetTrsTITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSetTrsVENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSetTrsBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSetTrsACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSetTrsMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSetTrsBIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSetTrsBIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object CDSetTrsCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSetTrsEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSetTrsSDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSetTrsEDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSetTrsCOMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSetTrsSVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSetTrsMGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSetTrsMGTITEM2: TStringField
      FieldName = 'MGTITEM2'
      Size = 22
    end
    object CDSetTrsMGTITEM3: TStringField
      FieldName = 'MGTITEM3'
      Size = 22
    end
    object CDSetTrsCHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
  end
  object CDSetDealSlp: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    AfterClose = CDSetDealSlpAfterClose
    AfterScroll = CDSetDealSlpAfterScroll
    OnCalcFields = CDSetDealSlpCalcFields
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT  (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO END)          ' +
        ' MGTNO       ,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR, A.SEQN' +
        'O) END)           SEQNO       ,'
      '        (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)'
      
        '                          ELSE MIN(A.MODEL_NM) || '#39#50808' '#39' || CONVER' +
        'T(VARCHAR(5), COUNT(*)-1) || '#39#44148#39' END)  MODEL_NM,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE     END)    ' +
        'DEAL_DTE    ,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD END)    ' +
        'DEAL_CTNT_CD,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE B.CODNAME      END)    ' +
        'DEAL_CTNT_NM,'
      
        '        A.ACCT_CD                                               ' +
        ' ACCT_CD     ,'
      
        '        ISNULL(SUM(A.DEAL_MONY   ), 0)                          ' +
        ' DEAL_MONY   ,'
      
        '        ISNULL(SUM(A.ACQ_PRC     ), 0)                          ' +
        ' ACQ_PRC     ,'
      
        '        ISNULL(SUM(A.PRE_DPRC_SUM), 0)                          ' +
        ' PRE_DPRC_SUM,'
      
        '        ISNULL(SUM(A.CURR_DPRC   ), 0)                          ' +
        ' CURR_DPRC   ,'
      
        '        SUM(ISNULL(A.PRE_DPRC_SUM,0)+ ISNULL(A.CURR_DPRC,0) )   ' +
        ' CURR_DPRC_SUM,'
      '        MAX(A.SLPNO)                             SLPNO'
      '   FROM GCSDEALT A,'
      '       ('
      '           SELECT CCD, CODNAME'
      '             FROM CCCODEST'
      '            WHERE CODEGUBN = '#39'113'#39
      '       )  B'
      '  WHERE A.DEAL_DTE LIKE  '#39'%'#39
      '    AND A.ACCT_CD  LIKE '#39'%'#39
      '    AND A.HOSPI    LIKE rtrim('#39#39') + '#39'%'#39
      '    AND B.CCD =* A.DEAL_CTNT_CD'
      '  GROUP BY (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO END)'
      
        '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR, A.S' +
        'EQNO) END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MODEL_NM END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE B.CODNAME END)'
      '          ,A.ACCT_CD')
    Left = 116
    Top = 209
    object CDSetDealSlpCaHospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'CaHospi'
      Size = 30
      Calculated = True
    end
    object CDSetDealSlpLuAcct_cd: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetDealSlpCaDealAdd: TFloatField
      DisplayLabel = #52376#48516#51060#51061
      FieldKind = fkCalculated
      FieldName = 'CaDealAdd'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDealSlpCaDealDis: TFloatField
      DisplayLabel = #52376#48516#49552#49892
      FieldKind = fkCalculated
      FieldName = 'CaDealDis'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDealSlpMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSetDealSlpSEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 30
    end
    object CDSetDealSlpMODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 70
    end
    object CDSetDealSlpDEAL_DTE: TStringField
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSetDealSlpDEAL_CTNT_CD: TStringField
      FieldName = 'DEAL_CTNT_CD'
      Size = 2
    end
    object CDSetDealSlpDEAL_CTNT_NM: TStringField
      FieldName = 'DEAL_CTNT_NM'
      Size = 100
    end
    object CDSetDealSlpACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetDealSlpDEAL_MONY: TBCDField
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealSlpACQ_PRC: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealSlpPRE_DPRC_SUM: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealSlpCURR_DPRC: TBCDField
      FieldName = 'CURR_DPRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealSlpCURR_DPRC_SUM: TBCDField
      FieldName = 'CURR_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealSlpSLPNO: TStringField
      FieldName = 'SLPNO'
      Size = 13
    end
  end
  object CDSetDealSlp2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    OnCalcFields = CDSetDealSlp2CalcFields
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT  (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO END)          ' +
        ' MGTNO       ,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR, A.SEQN' +
        'O) END)           SEQNO       ,'
      '        (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)'
      
        '                          ELSE MIN(A.MODEL_NM) || '#39#50808' '#39' || CONVER' +
        'T(VARCHAR(5), COUNT(*)-1) || '#39#44148#39' END)  MODEL_NM,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE     END)    ' +
        'DEAL_DTE    ,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD END)    ' +
        'DEAL_CTNT_CD,'
      
        '        (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE B.CODNAME      END)    ' +
        'DEAL_CTNT_NM,'
      
        '        A.ACCT_CD                                               ' +
        ' ACCT_CD     ,'
      
        '        ISNULL(SUM(A.DEAL_MONY   ), 0)                          ' +
        ' DEAL_MONY   ,'
      
        '        ISNULL(SUM(A.ACQ_PRC     ), 0)                          ' +
        ' ACQ_PRC     ,'
      
        '        ISNULL(SUM(A.PRE_DPRC_SUM), 0)                          ' +
        ' PRE_DPRC_SUM,'
      
        '        ISNULL(SUM(A.CURR_DPRC   ), 0)                          ' +
        ' CURR_DPRC   ,'
      
        '        SUM(ISNULL(A.PRE_DPRC_SUM,0)+ ISNULL(A.CURR_DPRC,0) )   ' +
        ' CURR_DPRC_SUM,'
      '        MAX(A.SLPNO)                             SLPNO'
      '   FROM GCSDEALT A,'
      '       ('
      '           SELECT CCD, CODNAME'
      '             FROM CCCODEST'
      '            WHERE CODEGUBN = '#39'113'#39
      '       )  B'
      '  WHERE A.DEAL_DTE LIKE  '#39'%'#39
      '    AND A.ACCT_CD  LIKE '#39'%'#39
      '    AND A.HOSPI    LIKE rtrim('#39#39') + '#39'%'#39
      '    AND B.CCD =* A.DEAL_CTNT_CD'
      '  GROUP BY (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO END)'
      
        '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR, A.S' +
        'EQNO) END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MODEL_NM END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD END)'
      '          ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE B.CODNAME END)'
      '          ,A.ACCT_CD')
    Left = 116
    Top = 241
    object StringField9: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'CaHospi'
      Size = 30
      Calculated = True
    end
    object StringField10: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object FloatField7: TFloatField
      DisplayLabel = #52376#48516#51060#51061
      FieldKind = fkCalculated
      FieldName = 'CaDealAdd'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object FloatField8: TFloatField
      DisplayLabel = #52376#48516#49552#49892
      FieldKind = fkCalculated
      FieldName = 'CaDealDis'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object StringField11: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object StringField12: TStringField
      FieldName = 'SEQNO'
      Size = 30
    end
    object StringField13: TStringField
      FieldName = 'MODEL_NM'
      Size = 70
    end
    object StringField14: TStringField
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object StringField15: TStringField
      FieldName = 'DEAL_CTNT_CD'
      Size = 2
    end
    object StringField16: TStringField
      FieldName = 'DEAL_CTNT_NM'
      Size = 100
    end
    object StringField25: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object BCDField1: TBCDField
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField2: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField4: TBCDField
      FieldName = 'CURR_DPRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField5: TBCDField
      FieldName = 'CURR_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object StringField26: TStringField
      FieldName = 'SLPNO'
      Size = 13
    end
  end
  object CDSetDeal: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterClose = CDSetDealSlpAfterClose
    AfterScroll = CDSetDealAfterScroll
    OnCalcFields = CDSetDealCalcFields
    Parameters = <>
    SQL.Strings = (
      
        '     SELECT (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO END)       ' +
        ' MGTNO,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR,A.S' +
        'EQNO) END)        SEQNO,'
      '            (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)'
      
        '                           ELSE MIN(A.MODEL_NM) || '#39#50808' '#39' || CONVE' +
        'RT(VARCHAR,COUNT(*)-1) || '#39#44148#39' END)  MODEL_NM,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE END)    ' +
        ' DEAL_DTE    ,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD END)' +
        ' DEAL_CTNT_CD,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE D.CODNAME  END)    ' +
        ' DEAL_CTNT_NM,'
      
        '            A.ACCT_CD                                           ' +
        ' ACCT_CD     ,'
      
        '            ISNULL(SUM(A.DEAL_MONY)   , 0)                      ' +
        ' DEAL_MONY   ,'
      
        '            ISNULL(SUM(A.ACQ_PRC  )   , 0)                      ' +
        ' ACQ_PRC     ,'
      
        '            ISNULL(SUM(C.PRE_DPRC_SUM), 0)                      ' +
        ' PRE_DPRC_SUM,'
      '            SUM(ISNULL(C.DPRC01,0) +'
      '                                     ISNULL(C.DPRC02,0) +'
      '                                     ISNULL(C.DPRC03,0) +'
      '                                     ISNULL(C.DPRC04,0) +'
      '                                     ISNULL(C.DPRC05,0) +'
      '                                     ISNULL(C.DPRC06,0) +'
      '                                     ISNULL(C.DPRC07,0) +'
      '                                     ISNULL(C.DPRC08,0) +'
      '                                     ISNULL(C.DPRC09,0) +'
      '                                     ISNULL(C.DPRC10,0) +'
      '                                     ISNULL(C.DPRC11,0) +'
      
        '                                     ISNULL(C.DPRC12,0) )       ' +
        ' CURR_DPRC   ,'
      '            SUM(ISNULL(C.PRE_DPRC_SUM, 0) +'
      '                                     ISNULL(C.DPRC01,0) +'
      '                                     ISNULL(C.DPRC02,0) +'
      '                                     ISNULL(C.DPRC03,0) +'
      '                                     ISNULL(C.DPRC04,0) +'
      '                                     ISNULL(C.DPRC05,0) +'
      '                                     ISNULL(C.DPRC06,0) +'
      '                                     ISNULL(C.DPRC07,0) +'
      '                                     ISNULL(C.DPRC08,0) +'
      '                                     ISNULL(C.DPRC09,0) +'
      '                                     ISNULL(C.DPRC10,0) +'
      '                                     ISNULL(C.DPRC11,0) +'
      
        '                                     ISNULL(C.DPRC12,0) )       ' +
        ' CURR_DPRC_SUM'
      '      FROM GCFXASDT A,'
      '           GCFXASTT B,'
      '           GCFADYDT C,'
      '           GCFXMGDT E,'
      '          ( SELECT CCD, CODNAME'
      '              FROM CCCODEST'
      '             WHERE CODEGUBN = '#39'113'#39
      '          ) D '
      '     WHERE A.DEAL_DTE  LIKE '#39'%'#39
      '       AND A.ACCT_CD   LIKE '#39'%'#39
      '       AND E.ACCT_CD    = A.ACCT_CD'
      '       AND B.MGTNO      = A.MGTNO'
      '       AND B.HOSPI     LIKE '#39'%'#39
      '       AND B.ASSET_KBN  = '#39'1'#39
      '       AND C.FIS_YR     = '#39'2004'#39
      '       AND C.MGTNO      = A.MGTNO'
      '       AND C.SEQNO      = A.SEQNO'
      '       AND D.CCD        =* A.DEAL_CTNT_CD'
      
        '     GROUP BY (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO        EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR,A' +
        '.SEQNO) END)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MODEL_NM     EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE     EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE D.CODNAME      EN' +
        'D)'
      '             , A.ACCT_CD')
    Left = 124
    Top = 273
    object CDSetDealCaHospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'CaHospi'
      Size = 30
      Calculated = True
    end
    object CDSetDealLuAcct_cd: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetDealCaDealAdd: TFloatField
      DisplayLabel = #52376#48516#51060#51061
      FieldKind = fkCalculated
      FieldName = 'CaDealAdd'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDealCaDealDis: TFloatField
      DisplayLabel = #52376#48516#49552#49892
      FieldKind = fkCalculated
      FieldName = 'CaDealDis'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDealMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSetDealSEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 30
    end
    object CDSetDealMODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 95
    end
    object CDSetDealDEAL_DTE: TStringField
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSetDealDEAL_CTNT_CD: TStringField
      FieldName = 'DEAL_CTNT_CD'
      Size = 2
    end
    object CDSetDealDEAL_CTNT_NM: TStringField
      FieldName = 'DEAL_CTNT_NM'
      Size = 100
    end
    object CDSetDealACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetDealDEAL_MONY: TBCDField
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealACQ_PRC: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealPRE_DPRC_SUM: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealCURR_DPRC: TBCDField
      FieldName = 'CURR_DPRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetDealCURR_DPRC_SUM: TBCDField
      FieldName = 'CURR_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
  object CDSetDeal2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSetDeal2CalcFields
    Parameters = <>
    SQL.Strings = (
      
        '     SELECT (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO END)       ' +
        ' MGTNO,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR,A.S' +
        'EQNO) END)        SEQNO,'
      '            (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)'
      
        '                           ELSE MIN(A.MODEL_NM) || '#39#50808' '#39' || CONVE' +
        'RT(VARCHAR,COUNT(*)-1) || '#39#44148#39' END)  MODEL_NM,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE END)    ' +
        ' DEAL_DTE    ,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD END)' +
        ' DEAL_CTNT_CD,'
      
        '            (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE D.CODNAME  END)    ' +
        ' DEAL_CTNT_NM,'
      
        '            A.ACCT_CD                                           ' +
        ' ACCT_CD     ,'
      
        '            ISNULL(SUM(A.DEAL_MONY)   , 0)                      ' +
        ' DEAL_MONY   ,'
      
        '            ISNULL(SUM(A.ACQ_PRC  )   , 0)                      ' +
        ' ACQ_PRC     ,'
      
        '            ISNULL(SUM(C.PRE_DPRC_SUM), 0)                      ' +
        ' PRE_DPRC_SUM,'
      '            SUM(ISNULL(C.DPRC01,0) +'
      '                                     ISNULL(C.DPRC02,0) +'
      '                                     ISNULL(C.DPRC03,0) +'
      '                                     ISNULL(C.DPRC04,0) +'
      '                                     ISNULL(C.DPRC05,0) +'
      '                                     ISNULL(C.DPRC06,0) +'
      '                                     ISNULL(C.DPRC07,0) +'
      '                                     ISNULL(C.DPRC08,0) +'
      '                                     ISNULL(C.DPRC09,0) +'
      '                                     ISNULL(C.DPRC10,0) +'
      '                                     ISNULL(C.DPRC11,0) +'
      
        '                                     ISNULL(C.DPRC12,0) )       ' +
        ' CURR_DPRC   ,'
      '            SUM(ISNULL(C.PRE_DPRC_SUM, 0) +'
      '                                     ISNULL(C.DPRC01,0) +'
      '                                     ISNULL(C.DPRC02,0) +'
      '                                     ISNULL(C.DPRC03,0) +'
      '                                     ISNULL(C.DPRC04,0) +'
      '                                     ISNULL(C.DPRC05,0) +'
      '                                     ISNULL(C.DPRC06,0) +'
      '                                     ISNULL(C.DPRC07,0) +'
      '                                     ISNULL(C.DPRC08,0) +'
      '                                     ISNULL(C.DPRC09,0) +'
      '                                     ISNULL(C.DPRC10,0) +'
      '                                     ISNULL(C.DPRC11,0) +'
      
        '                                     ISNULL(C.DPRC12,0) )       ' +
        ' CURR_DPRC_SUM'
      '      FROM GCFXASDT A,'
      '           GCFXASTT B,'
      '           GCFADYDT C,'
      '           GCFXMGDT E,'
      '          ( SELECT CCD, CODNAME'
      '              FROM CCCODEST'
      '             WHERE CODEGUBN = '#39'113'#39
      '          ) D '
      '     WHERE A.DEAL_DTE  LIKE '#39'%'#39
      '       AND A.ACCT_CD   LIKE '#39'%'#39
      '       AND E.ACCT_CD    = A.ACCT_CD'
      '       AND B.MGTNO      = A.MGTNO'
      '       AND B.HOSPI     LIKE '#39'%'#39
      '       AND B.ASSET_KBN  = '#39'1'#39
      '       AND C.FIS_YR     = '#39'2004'#39
      '       AND C.MGTNO      = A.MGTNO'
      '       AND C.SEQNO      = A.SEQNO'
      '       AND D.CCD        =* A.DEAL_CTNT_CD'
      
        '     GROUP BY (CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MGTNO        EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE CONVERT(VARCHAR,A' +
        '.SEQNO) END)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.MODEL_NM     EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_DTE     EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE A.DEAL_CTNT_CD EN' +
        'D)'
      
        '             ,(CASE '#39'1'#39' WHEN '#39'0'#39' THEN '#39' '#39' ELSE D.CODNAME      EN' +
        'D)'
      '             , A.ACCT_CD')
    Left = 36
    Top = 329
    object StringField17: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'CaHospi'
      Size = 30
      Calculated = True
    end
    object StringField18: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object FloatField9: TFloatField
      DisplayLabel = #52376#48516#51060#51061
      FieldKind = fkCalculated
      FieldName = 'CaDealAdd'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object FloatField10: TFloatField
      DisplayLabel = #52376#48516#49552#49892
      FieldKind = fkCalculated
      FieldName = 'CaDealDis'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object StringField19: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object StringField20: TStringField
      FieldName = 'SEQNO'
      Size = 30
    end
    object StringField21: TStringField
      FieldName = 'MODEL_NM'
      Size = 95
    end
    object StringField22: TStringField
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object StringField23: TStringField
      FieldName = 'DEAL_CTNT_CD'
      Size = 2
    end
    object StringField24: TStringField
      FieldName = 'DEAL_CTNT_NM'
      Size = 100
    end
    object StringField27: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object BCDField6: TBCDField
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField7: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField8: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField9: TBCDField
      FieldName = 'CURR_DPRC'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object BCDField10: TBCDField
      FieldName = 'CURR_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
end
