object GB5300S: TGB5300S
  Left = 233
  Top = 75
  BorderStyle = bsSingle
  Caption = 'GB5300S-'#50672#47568#51221#49328' '#52376#47532
  ClientHeight = 646
  ClientWidth = 924
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object gbx_ReAdjmt_Id: TGroupBox
    Left = 385
    Top = 120
    Width = 539
    Height = 456
    Align = alClient
    Caption = #44060#51064#48324' '#52376#47532
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object pn_PersonAct: TPanel
      Left = 2
      Top = 15
      Width = 535
      Height = 41
      Align = alTop
      BevelOuter = bvLowered
      TabOrder = 0
      object lb_Id: TLabel
        Left = 9
        Top = 10
        Width = 76
        Height = 22
        Alignment = taCenter
        AutoSize = False
        Caption = #44060#51064#48264#54840
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object bbt_Id_Insert: TBitBtn
        Left = 159
        Top = 6
        Width = 82
        Height = 30
        Hint = #44060#51064#48324' '#52376#47532#50640' '#44060#51064#51012' '#52628#44032#54633#45768#45796'.'
        Caption = #44060#51064#52628#44032
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = bbt_Id_InsertClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333033333
          33333333373F33333333333330B03333333333337F7F33333333333330F03333
          333333337F7FF3333333333330B00333333333337F773FF33333333330F0F003
          333333337F7F773F3333333330B0B0B0333333337F7F7F7F3333333300F0F0F0
          333333377F73737F33333330B0BFBFB03333337F7F33337F33333330F0FBFBF0
          3333337F7333337F33333330BFBFBFB033333373F3333373333333330BFBFB03
          33333337FFFFF7FF3333333300000000333333377777777F333333330EEEEEE0
          33333337FFFFFF7FF3333333000000000333333777777777F33333330000000B
          03333337777777F7F33333330000000003333337777777773333}
        NumGlyphs = 2
      end
      object bbt_Id_Delete: TBitBtn
        Left = 252
        Top = 6
        Width = 82
        Height = 30
        Hint = #44060#51064#48324' '#52376#47532#50640#49436' '#44060#51064#51012' '#49325#51228#54633#45768#45796'.'
        Caption = #44060#51064#49325#51228
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = bbt_Id_DeleteClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
          333333777777777F33333330B00000003333337F7777777F3333333000000000
          333333777777777F333333330EEEEEE033333337FFFFFF7F3333333300000000
          333333377777777F3333333330BFBFB03333333373333373F33333330BFBFBFB
          03333337F33333F7F33333330FBFBF0F03333337F33337F7F33333330BFBFB0B
          03333337F3F3F7F7333333330F0F0F0033333337F7F7F773333333330B0B0B03
          3333333737F7F7F333333333300F0F03333333337737F7F33333333333300B03
          333333333377F7F33333333333330F03333333333337F7F33333333333330B03
          3333333333373733333333333333303333333333333373333333}
        NumGlyphs = 2
      end
      object ed_Id: TEdit
        Left = 87
        Top = 10
        Width = 49
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 2
        OnExit = ed_IdExit
        OnKeyDown = ed_IdKeyDown
      end
      object bbt_Clear: TBitBtn
        Left = 346
        Top = 6
        Width = 100
        Height = 30
        Hint = #44060#51064#48324' '#44228#49328' '#52376#47532#50640#49436' '#51204#52404' '#49325#51228#54633#45768#45796'.'
        Caption = #51204#52404'Clear'
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = bbt_ClearClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
          333333777777777F33333330B00000003333337F7777777F3333333000000000
          333333777777777F333333330EEEEEE033333337FFFFFF7F3333333300000000
          333333377777777F3333333330BFBFB03333333373333373F33333330BFBFBFB
          03333337F33333F7F33333330FBFBF0F03333337F33337F7F33333330BFBFB0B
          03333337F3F3F7F7333333330F0F0F0033333337F7F7F773333333330B0B0B03
          3333333737F7F7F333333333300F0F03333333337737F7F33333333333300B03
          333333333377F7F33333333333330F03333333333337F7F33333333333330B03
          3333333333373733333333333333303333333333333373333333}
        NumGlyphs = 2
      end
    end
    object DBGrid1: TDBGrid
      Left = 2
      Top = 56
      Width = 535
      Height = 398
      Align = alClient
      Color = clSilver
      DataSource = DS2
      FixedColor = clTeal
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ParentShowHint = False
      ReadOnly = True
      ShowHint = False
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clAqua
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NM'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_JikJong'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_JikGub'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NEW_PYSTEP'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IN_HOSPI_DT'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_CostUntCd'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_Lg_Jobtype'
          Title.Alignment = taCenter
          Visible = True
        end>
    end
    object Memo1: TMemo
      Left = 24
      Top = 104
      Width = 457
      Height = 153
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 2
      Visible = False
    end
  end
  object pg1: TPageControl
    Left = 0
    Top = 120
    Width = 385
    Height = 456
    ActivePage = tabs_1
    Align = alLeft
    TabOrder = 1
    object tabs_1: TTabSheet
      Caption = #51649#51333#48324' '#45236#50669
      object Label3: TLabel
        Left = 125
        Top = 19
        Width = 17
        Height = 15
        Caption = #52509
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 216
        Top = 19
        Width = 17
        Height = 15
        Caption = #45224
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 294
        Top = 19
        Width = 17
        Height = 15
        Caption = #45376
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lb_Cnt_1_1: TLabel
        Left = 143
        Top = 18
        Width = 61
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_Cnt_1_2: TLabel
        Left = 234
        Top = 18
        Width = 49
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_Cnt_1_3: TLabel
        Left = 312
        Top = 18
        Width = 49
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object DBGEH_Jik: TDBGridEH
        Left = 0
        Top = 53
        Width = 377
        Height = 375
        Align = alBottom
        Color = clSilver
        DataSource = DS_List1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDblClick = DBGEH_JikDblClick
        FooterRowCount = 0
        FrozenCols = 0
        TitleHeight = 0
        TitleLines = 0
        RowsHeight = 0
        RowLines = 0
        DrawMemoText = False
        Columns = <
          item
            FieldName = 'Lu_JikJong'
            Title.Alignment = taCenter
            Title.Caption = #51649'  '#51333
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 150
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'TOT_CNT'
            Title.Alignment = taCenter
            Title.Caption = #52509#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 60
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'M_CNT'
            Title.Alignment = taCenter
            Title.Caption = #45224#51088#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 60
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'F_CNT'
            Title.Alignment = taCenter
            Title.Caption = #50668#51088#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 60
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end>
      end
    end
    object tabs_2: TTabSheet
      Caption = #51068#51088#48324' '#45236#50669
      ImageIndex = 1
      object Label2: TLabel
        Left = 122
        Top = 19
        Width = 17
        Height = 15
        Caption = #52509
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 216
        Top = 19
        Width = 17
        Height = 15
        Caption = #45224
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 294
        Top = 19
        Width = 17
        Height = 15
        Caption = #45376
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lb_Cnt_2_1: TLabel
        Left = 140
        Top = 18
        Width = 66
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_Cnt_2_2: TLabel
        Left = 234
        Top = 18
        Width = 49
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_Cnt_2_3: TLabel
        Left = 312
        Top = 18
        Width = 49
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object DBGEH_Day: TDBGridEH
        Left = 0
        Top = 53
        Width = 377
        Height = 375
        Align = alBottom
        Color = clSilver
        DataSource = DS_List2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDblClick = DBGEH_DayDblClick
        FooterRowCount = 0
        FrozenCols = 0
        TitleHeight = 0
        TitleLines = 0
        RowsHeight = 0
        RowLines = 0
        DrawMemoText = False
        Columns = <
          item
            Alignment = taCenter
            FieldName = 'ADJMT_DT'
            Title.Alignment = taCenter
            Title.Caption = #51089#50629#51068#51088
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 120
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'TOT_CNT'
            Title.Alignment = taCenter
            Title.Caption = #52509#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 70
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'M_CNT'
            Title.Alignment = taCenter
            Title.Caption = #45224#51088#51064#50896
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 70
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'F_CNT'
            Title.Alignment = taCenter
            Title.Caption = #50668#51088#51064#50896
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
    object tabs_3: TTabSheet
      Caption = #49464#48512' '#45236#50669
      ImageIndex = 2
      object DBGEH_Detail: TDBGridEH
        Left = 0
        Top = 48
        Width = 377
        Height = 380
        Align = alBottom
        Color = clSilver
        DataSource = DS_List3
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDblClick = DBGEH_DetailDblClick
        FooterRowCount = 0
        FrozenCols = 0
        TitleHeight = 0
        TitleLines = 0
        RowsHeight = 0
        RowLines = 0
        DrawMemoText = False
        Columns = <
          item
            FieldName = 'ID'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 58
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'NM'
            Title.Alignment = taCenter
            Title.Caption = #49457'  '#47749
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 58
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'Lu_JikJong'
            Title.Alignment = taCenter
            Title.Caption = #51649'  '#51333
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 70
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'IN_HOSPI_DT'
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'SSN'
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            Width = 144
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end>
      end
    end
  end
  object bbt_Result: TBitBtn
    Left = 9
    Top = 152
    Width = 109
    Height = 35
    Caption = #51312'  '#54924
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = False
    TabOrder = 2
    OnClick = bbt_ResultClick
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
  object Panel1: TPanel
    Left = 0
    Top = 576
    Width = 924
    Height = 51
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object bbt_5310: TBitBtn
      Left = 13
      Top = 8
      Width = 357
      Height = 34
      Hint = '12'#50900' '#44553#50668#51648#44553#51088#50752' '#50672#47568#51221#49328#45824#49345#51088'('#44592#52488#51088#47308#51077#47141#51088')'#50752#51032' '#44148#49688' '#52264#51060#47484' '#54869#51064#54616#44592' '#50948#54620' '#48260#53948#51076'.'
      Caption = #50900#48324#44553#50668' MASTER '#50672#47568#51221#49328' MASTER CROSS CHECKING'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_5310Click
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
      Spacing = 7
    end
    object BitBtn1: TBitBtn
      Left = 531
      Top = 8
      Width = 280
      Height = 34
      Caption = #50672#47568#51221#49328' '#48176#48512#51109#51012' PY01'#47560#49828#53552#50640' SET'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000055
        555557777777775F55550FFFFFFFFF0555557F5555555F7FFF5F0FEEEEEE0000
        05007F555555777775770FFFFFF0BFBFB00E7F5F5557FFF557770F0EEEE000FB
        FB0E7F75FF57775555770FF00F0FBFBFBF0E7F57757FFFF555770FE0B00000FB
        FB0E7F575777775555770FFF0FBFBFBFBF0E7F5575FFFFFFF5770FEEE0000000
        FB0E7F555777777755770FFFFF0B00BFB0007F55557577FFF7770FEEEEE0B000
        05557F555557577775550FFFFFFF0B0555557FF5F5F57575F55500F0F0F0F0B0
        555577F7F7F7F7F75F5550707070700B055557F7F7F7F7757FF5507070707050
        9055575757575757775505050505055505557575757575557555}
      NumGlyphs = 2
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 627
    Width = 924
    Height = 19
    Panels = <>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 924
    Height = 120
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 5
    object Label4: TLabel
      Left = 11
      Top = 18
      Width = 76
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #51221#49328#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label1: TLabel
      Left = 597
      Top = 20
      Width = 97
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #44553#50668#44228#49328#51068#51088
      Color = clNavy
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object rg_Act_Cls: TRadioGroup
      Left = 10
      Top = 51
      Width = 189
      Height = 48
      Caption = #52376#47532#44396#48516
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #51221#49328
        #51116#51221#49328)
      ParentFont = False
      TabOrder = 0
    end
    object dtp_Adj_Dt: TDateTimePicker
      Left = 90
      Top = 18
      Width = 110
      Height = 21
      Date = 36125.923615972220000000
      Time = 36125.923615972220000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object rg_JobType: TRadioGroup
      Left = 208
      Top = 7
      Width = 380
      Height = 43
      Caption = #52376#47532#45824#49345' '#51649#51333
      Columns = 5
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #51204' '#52404
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
      ParentFont = False
      TabOrder = 2
    end
    object bbt_GBY_P_01: TBitBtn
      Left = 208
      Top = 57
      Width = 180
      Height = 44
      Caption = #44540#47196#49548#46301#51221#49328
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_GBY_P_01Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
        73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
        0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
        0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
        0333337F777777737F333308888888880333337F333333337F33330888888888
        03333373FFFFFFFF733333700000000073333337777777773333}
      NumGlyphs = 2
    end
    object rg_Plus_Minus: TRadioGroup
      Left = 433
      Top = 51
      Width = 154
      Height = 64
      Caption = #52376#47532' '#44396#48516
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #52264#44048#51669#49688#50529' '#54633#49328
        #52264#44048#51669#49688#50529' '#44048#49328)
      ParentFont = False
      TabOrder = 4
    end
    object dtp_Pay_Dt: TDateTimePicker
      Left = 698
      Top = 20
      Width = 110
      Height = 21
      Date = 36125.923615972220000000
      Time = 36125.923615972220000000
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
    end
    object bbt_GBY_P_02: TBitBtn
      Left = 599
      Top = 62
      Width = 143
      Height = 42
      Caption = #49464#44552#51669#49688#52376#47532
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = bbt_GBY_P_02Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
    end
    object bbt_Exit: TBitBtn
      Left = 811
      Top = 20
      Width = 82
      Height = 56
      Caption = #51333#47308'(&X)'
      TabOrder = 7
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
      Layout = blGlyphTop
    end
  end
  object ListBox1: TListBox
    Left = 24
    Top = 256
    Width = 321
    Height = 393
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    ItemHeight = 13
    TabOrder = 6
    Visible = False
  end
  object DS_Id: TDataSource
    DataSet = CDSet_Id
    Left = 864
    Top = 234
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 862
    Top = 282
  end
  object DS_List1: TDataSource
    DataSet = CDSet_List1
    Left = 178
    Top = 239
  end
  object DBSL_1: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'TOT_CNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'M_CNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'F_CNT'
      end>
    DataSet = CDSet_List1
    SumListChanged = DBSL_1SumListChanged
    Left = 226
    Top = 239
  end
  object DBSL_2: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'TOT_CNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'M_CNT'
      end
      item
        GroupOperation = goSum
        FieldName = 'F_CNT'
      end>
    DataSet = CDSet_List2
    SumListChanged = DBSL_2SumListChanged
    Left = 234
    Top = 319
  end
  object DS_List2: TDataSource
    DataSet = CDSet_List2
    Left = 178
    Top = 311
  end
  object DS_List3: TDataSource
    DataSet = CDSet_List3
    Left = 178
    Top = 431
  end
  object CDSet_List1: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 116
    Top = 240
    object CDSet_List1Lu_JikJong: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_List1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_List1IntegerField: TIntegerField
      FieldName = 'TOT_CNT'
    end
    object CDSet_List1IntegerField2: TIntegerField
      FieldName = 'M_CNT'
    end
    object CDSet_List1IntegerField3: TIntegerField
      FieldName = 'F_CNT'
    end
  end
  object CDSet_List2: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 124
    Top = 312
    object CDSet_List2ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet_List2TOT_CNT: TIntegerField
      FieldName = 'TOT_CNT'
    end
    object CDSet_List2M_CNT: TIntegerField
      FieldName = 'M_CNT'
    end
    object CDSet_List2F_CNT: TIntegerField
      FieldName = 'F_CNT'
    end
  end
  object CDSet_List3: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 124
    Top = 432
    object CDSet_List3Lu_JikJong: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_List3ID: TStringField
      Alignment = taCenter
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet_List3ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
    end
    object CDSet_List3JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_List3NM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet_List3SSN: TStringField
      Alignment = taCenter
      DisplayLabel = #51452#48124#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet_List3JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_List3POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_List3COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet_List3CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
    end
    object CDSet_List3IN_HOSPI_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_List3ADDR: TStringField
      FieldName = 'ADDR'
    end
  end
  object CDSet_Id: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 785
    Top = 232
    object CDSet_IdID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet_IdNM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet_IdLu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet_IdLu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet_IdNEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_IdIN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_IdLu_CostUntCd: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntCd'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet_IdLu_Lg_Jobtype: TStringField
      DisplayLabel = #54028#53944#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'Lu_Lg_Jobtype'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet_IdJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Visible = False
    end
    object CDSet_IdJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Visible = False
    end
    object CDSet_IdPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Visible = False
    end
    object CDSet_IdCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Visible = False
    end
    object CDSet_IdSSN: TStringField
      FieldName = 'SSN'
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 801
    Top = 288
    object CDSet2ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet2NM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet2Lu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_JikGub: TStringField
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2NEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet2IN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet2Lu_CostUntCd: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntCd'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_Lg_Jobtype: TStringField
      DisplayLabel = #54028#53944#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'Lu_Lg_Jobtype'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Visible = False
    end
    object CDSet2JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Visible = False
    end
    object CDSet2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Visible = False
    end
    object CDSet2COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Visible = False
    end
    object CDSet2SSN: TStringField
      FieldName = 'SSN'
    end
  end
end
