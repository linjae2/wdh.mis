object GE3108S0: TGE3108S0
  Left = 283
  Top = 235
  Width = 958
  Height = 638
  Caption = 'GE3108S0  '#51025#52272#50629#52404' '#54408#47785#48324' '#45209#52272'  '#46321#47197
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
    Width = 950
    Height = 553
    Align = alClient
    Caption = ' '
    TabOrder = 0
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 948
      Height = 72
      Align = alTop
      TabOrder = 0
      object Label8: TLabel
        Left = 771
        Top = 13
        Width = 63
        Height = 13
        Caption = #51089#50629' '#51068#51088
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label30: TLabel
        Left = 217
        Top = 19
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
        Left = 340
        Top = 19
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
        Left = 274
        Top = 19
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
        Left = 129
        Top = 19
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
      object Label4: TLabel
        Left = 397
        Top = 19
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
      object rg1: TRadioGroup
        Left = 581
        Top = 7
        Width = 172
        Height = 37
        Caption = #51312#54924#44396#48516
        Columns = 3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clFuchsia
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 2
        Items.Strings = (
          #45209#52272
          #50976#52272
          #51204#52404)
        ParentFont = False
        TabOrder = 6
      end
      object sedYear: TSpinEdit
        Left = 286
        Top = 14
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
        TabOrder = 2
        Value = 1999
      end
      object stxType: TStaticText
        Left = 204
        Top = 17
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
        TabOrder = 0
      end
      object stxDept: TStaticText
        Left = 228
        Top = 15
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
        TabOrder = 1
      end
      object bbtSearch: TBitBtn
        Left = 471
        Top = 9
        Width = 84
        Height = 37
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
      object DTP1: TDateTimePicker
        Left = 840
        Top = 10
        Width = 98
        Height = 21
        Date = 36296.406023263890000000
        Time = 36296.406023263890000000
        Enabled = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 7
      end
      object edtNum: TNumEdit
        Left = 350
        Top = 15
        Width = 43
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 3
        Text = '0'
        ErrorMessage = '[No Text]'
      end
      object edtNum_Bidseq: TNumEdit
        Left = 425
        Top = 16
        Width = 42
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
        TabOrder = 4
        Text = '    1'
        Value = 1.000000000000000000
        ErrorMessage = '[No Text]'
      end
    end
    object PageControl1: TPageControl
      Left = 3
      Top = 72
      Width = 945
      Height = 482
      ActivePage = TabSheet1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      PopupMenu = PopupMenu1
      TabOrder = 1
      OnChange = PageControl1Change
      object TabSheet1: TTabSheet
        Caption = #54408#47785#48324' '#45800#44032
        object s: TDBGrid
          Left = 1
          Top = 25
          Width = 936
          Height = 429
          DataSource = dsr3
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          PopupMenu = PopupMenu1
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnEditButtonClick = sEditButtonClick
          OnKeyDown = sKeyDown
          OnTitleClick = sTitleClick
          Columns = <
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_BID_GRP_CD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44396#47353
              Width = 30
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_SEQ_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50672#48264
              Width = 31
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_BID_CLS_CD'
              ReadOnly = True
              Title.Caption = #51077#52272#48169#48277
              Width = 0
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 82
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_MTR_NM_KOR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932' '#54408' '#47749
              Width = 97
              Visible = True
            end
            item
              Color = clAqua
              Expanded = False
              FieldName = 'WIN_CNT'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Caption = #45209#52272#49688
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 43
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_WIN_VEN_CD'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #50629#52404#53076#46300
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clTeal
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 66
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'WIN_VEN_NM'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50629#52404' '#47749
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clTeal
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 72
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_QTY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49688' '#47049
              Width = 0
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_SER_PRC'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51312#49324#44032
              Width = 107
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_MONY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#44032
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clRed
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 95
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'WIN_MIN_MONY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#52264#50529
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 93
              Visible = True
            end
            item
              Alignment = taCenter
              ButtonStyle = cbsEllipsis
              Expanded = False
              FieldName = 'A_END_YN'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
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
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_CONT_NO'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#48264#54840
              Width = 130
              Visible = True
            end>
        end
        object dbgd21: TDBGrid
          Left = 2
          Top = 337
          Width = 936
          Height = 100
          DataSource = DS_W_3
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ReadOnly = True
          TabOrder = 1
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          Columns = <
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'rownum'
              Title.Alignment = taCenter
              Title.Caption = #48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 50
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'ASSET_CLS'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clPurple
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #51088#49328
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 37
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_CD'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 71
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_SUBCD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clPurple
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = 'SUB'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 33
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NM_KOR'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 288
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_VEN_NO'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#50629#52404' '#53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 100
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_VENDOR_NM'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272' '#50629#52404' '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 200
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_MONY'
              Title.Alignment = taCenter
              Title.Caption = #45209' '#52272' '#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end>
        end
      end
      object TabSheet2: TTabSheet
        Caption = #54408#47785#48324' '#48708#50984
        ImageIndex = 1
        object ListBox1: TListBox
          Left = 56
          Top = 168
          Width = 121
          Height = 97
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          TabOrder = 0
        end
        object dbgd3: TDBGrid
          Left = 1
          Top = 25
          Width = 933
          Height = 428
          DataSource = dsr3
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          PopupMenu = PopupMenu1
          TabOrder = 1
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnEditButtonClick = sEditButtonClick
          OnKeyDown = sKeyDown
          OnTitleClick = sTitleClick
          Columns = <
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_BID_GRP_CD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44396#47353
              Width = 29
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_SEQ_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50672#48264
              Width = 31
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_BID_CLS_CD'
              ReadOnly = True
              Title.Caption = #51077#52272#48169#48277
              Width = 0
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NO'
              ReadOnly = True
              Title.Caption = #47932#54408#53076#46300
              Width = 68
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_MTR_NM_KOR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932' '#54408' '#47749
              Width = 97
              Visible = True
            end
            item
              Color = clAqua
              Expanded = False
              FieldName = 'WIN_CNT'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Caption = #45209#52272#49688
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 43
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_WIN_VEN_CD'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #50629#52404#53076#46300
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clTeal
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 66
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'WIN_VEN_NM'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50629#52404' '#47749
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clTeal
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
              FieldName = 'luMakerNm'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clMaroon
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51228#51312#54924#49324' '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clMaroon
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 100
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'C_INS_MO'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clMaroon
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #48372#54744#50557#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clMaroon
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_SER_RAT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51312#49324#48708#50984
              Width = 60
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_RAT'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#48708#50984
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clRed
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 60
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'WIN_MIN_MONY'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#52264
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 70
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_MONY'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 71
              Visible = True
            end
            item
              Alignment = taCenter
              ButtonStyle = cbsEllipsis
              Expanded = False
              FieldName = 'A_END_YN'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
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
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_CONT_NO'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#48264#54840
              Width = 130
              Visible = True
            end>
        end
        object dbgd31: TDBGrid
          Left = 1
          Top = 335
          Width = 933
          Height = 100
          DataSource = DS_W_1
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ReadOnly = True
          TabOrder = 2
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          Columns = <
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'rownum'
              Title.Alignment = taCenter
              Title.Caption = #48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 50
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'ASSET_CLS'
              Title.Alignment = taCenter
              Title.Caption = #51088#49328
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 36
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_CD'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_SUBCD'
              Title.Alignment = taCenter
              Title.Caption = 'SUB'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 30
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NM_KOR'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 260
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_VEN_NO'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#50629#52404' '#53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 100
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_VENDOR_NM'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272' '#50629#52404' '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 200
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_RAT'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#48708#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end>
        end
      end
      object TabSheet3: TTabSheet
        Caption = #44536#47353#48324' '#48708#50984
        ImageIndex = 2
        object StringGrid1: TStringGrid
          Left = 2
          Top = 24
          Width = 937
          Height = 294
          ColCount = 14
          DefaultColWidth = 10
          DefaultRowHeight = 18
          RowCount = 2
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goAlwaysShowEditor]
          PopupMenu = PopupMenu1
          TabOrder = 1
          OnClick = StringGrid1Click
          OnDrawCell = StringGrid1DrawCell
          OnSelectCell = StringGrid1SelectCell
          ColWidths = (
            10
            51
            179
            55
            79
            79
            76
            71
            63
            63
            153
            52
            65
            23)
        end
        object dbgd41: TDBGrid
          Left = 1
          Top = 320
          Width = 937
          Height = 135
          DataSource = dsr3
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 0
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
              Width = 38
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NO'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 92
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
              Width = 261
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
              FieldName = 'A_SER_RAT'
              Title.Alignment = taCenter
              Title.Caption = #51312#49324#48708#50984
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_RAT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#48708#50984
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#44032
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = True
            end>
        end
        object dbgd42: TDBGrid
          Left = 1
          Top = 378
          Width = 936
          Height = 77
          DataSource = DS_W_2
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 2
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'EXP_NM'
              Title.Alignment = taCenter
              Title.Caption = #44148#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 218
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_VEN_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#50629#52404#53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_VENDOR_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#50629#52404' '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 184
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_RAT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#48708#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 98
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'C_MAKER_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51228#51312#54924#49324' '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 158
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_INS_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #48372#54744#50557#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 132
              Visible = True
            end>
        end
      end
      object TabSheet4: TTabSheet
        Caption = #44536#47353#48324' '#45800#44032
        ImageIndex = 3
        object dbgd51: TDBGrid
          Left = 1
          Top = 321
          Width = 937
          Height = 134
          DataSource = dsr3
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 0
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
              FieldName = 'MTR_NO'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 69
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
              Width = 300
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
              Width = 111
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_MONY'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#44032
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 119
              Visible = True
            end>
        end
        object StringGrid2: TStringGrid
          Left = 0
          Top = 24
          Width = 937
          Height = 296
          ColCount = 14
          DefaultColWidth = 10
          DefaultRowHeight = 18
          RowCount = 2
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goAlwaysShowEditor]
          PopupMenu = PopupMenu1
          TabOrder = 1
          OnClick = StringGrid2Click
          OnDrawCell = StringGrid2DrawCell
          OnSelectCell = StringGrid2SelectCell
          ColWidths = (
            10
            51
            179
            55
            79
            79
            76
            71
            63
            63
            58
            52
            65
            23)
        end
        object dbgd52: TDBGrid
          Left = 1
          Top = 380
          Width = 936
          Height = 75
          DataSource = DS_W_4
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 2
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'EXP_NM'
              Title.Alignment = taCenter
              Title.Caption = #44148#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 312
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_VEN_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#50629#52404#53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_VENDOR_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#50629#52404' '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 227
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 135
              Visible = True
            end>
        end
      end
      object TabSheet5: TTabSheet
        Caption = #44552#50529' '#52509#50529
        ImageIndex = 4
        object dbgd61: TDBGrid
          Left = 1
          Top = 324
          Width = 936
          Height = 133
          DataSource = dsr3
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 0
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
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NO'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 76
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
              Width = 90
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
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_MONY'
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#44032
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 107
              Visible = True
            end>
        end
        object StringGrid3: TStringGrid
          Left = 0
          Top = 24
          Width = 937
          Height = 299
          ColCount = 14
          DefaultColWidth = 10
          DefaultRowHeight = 18
          RowCount = 2
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goAlwaysShowEditor]
          PopupMenu = PopupMenu1
          TabOrder = 1
          OnClick = StringGrid3Click
          OnDrawCell = StringGrid3DrawCell
          OnSelectCell = StringGrid3SelectCell
          ColWidths = (
            10
            51
            179
            55
            79
            79
            76
            71
            63
            63
            58
            52
            65
            23)
        end
        object dbgd62: TDBGrid
          Left = 1
          Top = 383
          Width = 936
          Height = 72
          DataSource = DS_W_5
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 2
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'EXP_NM'
              Title.Alignment = taCenter
              Title.Caption = #44148#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 302
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_VEN_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#50629#52404#53076#46300
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_VENDOR_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#50629#52404' '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 211
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_APP_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51025#52272#44032
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clPurple
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 146
              Visible = True
            end>
        end
      end
      object TabSheet6: TTabSheet
        Caption = #51077#52272#45236#50857'('#51204#52404')'
        ImageIndex = 5
        object dbgd7: TDBGrid
          Left = 0
          Top = 22
          Width = 936
          Height = 429
          DataSource = dsr3
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          PopupMenu = PopupMenu1
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnEditButtonClick = sEditButtonClick
          OnKeyDown = sKeyDown
          OnTitleClick = sTitleClick
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_BID_CLS_CD'
              ReadOnly = True
              Title.Caption = #51077#52272#48169#48277
              Width = 32
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_BID_GRP_CD'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44396#47353
              Width = 35
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_SEQ_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50672#48264
              Width = 36
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 65
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'B_MTR_NM_KOR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932' '#54408' '#47749
              Width = 97
              Visible = True
            end
            item
              Color = clAqua
              Expanded = False
              FieldName = 'WIN_CNT'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Caption = #45209#52272#49688
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 43
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_WIN_VEN_CD'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Title.Alignment = taCenter
              Title.Caption = #50629#52404#53076#46300
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clTeal
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 66
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'WIN_VEN_NM'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #50629#52404' '#47749
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clTeal
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 72
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_QTY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49688' '#47049
              Width = 63
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_SER_PRC'
              Title.Alignment = taCenter
              Title.Caption = #51312#49324#44032
              Width = 90
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_MONY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#44032
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 95
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_SER_RAT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51312#49324#48708#50984
              Width = 59
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_WIN_RAT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#48708#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 61
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_MONY'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44552' '#50529
              Width = 100
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'WIN_MIN_MONY'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45209#52272#52264#50529
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlue
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 93
              Visible = True
            end
            item
              Alignment = taCenter
              ButtonStyle = cbsEllipsis
              Expanded = False
              FieldName = 'A_END_YN'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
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
              Color = clInfoBk
              Expanded = False
              FieldName = 'A_CONT_NO'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#48264#54840
              Width = 130
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_CHO_MAKER_NO'
              ReadOnly = True
              Title.Caption = #49440#53469#51228#51312#54924#49324
              Visible = False
            end>
        end
      end
    end
    object gbx1: TGroupBox
      Left = 483
      Top = 180
      Width = 459
      Height = 225
      Caption = #51025#52272#50629#52404#48324' '#51025#52272#45236#50857
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Visible = False
      object dbgd8: TDBGrid
        Left = 9
        Top = 24
        Width = 441
        Height = 183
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
        Visible = False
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
  end
  object Panel1: TPanel
    Left = 0
    Top = 553
    Width = 950
    Height = 58
    Align = alBottom
    TabOrder = 1
    object spb2: TSpeedButton
      Left = 258
      Top = 8
      Width = 61
      Height = 41
      Hint = #45796#49688#51032' '#45209#52272#50629#52404' '#51473' '#49440#53469#46108' '#50629#52404#47484' '#49440#53469' '#54616#49888' '#54980' Click'#54616#49464#50836'!!'
      Caption = #49440#53469
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clTeal
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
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
      NumGlyphs = 2
      ParentFont = False
      Visible = False
      OnClick = spb2Click
    end
    object spb5: TSpeedButton
      Left = 258
      Top = 8
      Width = 62
      Height = 41
      Caption = #49440#53469
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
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
      ParentFont = False
      Visible = False
      OnClick = spb5Click
    end
    object spb1: TSpeedButton
      Left = 144
      Top = 8
      Width = 114
      Height = 41
      Hint = #45209#52272#50629#52404' '#51312#54924#45716' '#45209#52272' '#49688#44032'  '#45796#49688#51068' '#44221#50864' '#49324#50857#54633#45768#45796'.'
      Caption = #45209#52272#50629#52404#51312#54924
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clTeal
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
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
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = spb1Click
    end
    object spb3: TSpeedButton
      Left = 320
      Top = 8
      Width = 112
      Height = 41
      Caption = #51025#52272#50629#52404#51312#54924
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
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
      ParentFont = False
      OnClick = spb3Click
    end
    object spb4: TSpeedButton
      Left = 433
      Top = 8
      Width = 59
      Height = 41
      Caption = #52712#49548
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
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
      ParentFont = False
      Visible = False
      OnClick = spb4Click
    end
    object bbtExit: TBitBtn
      Left = 849
      Top = 8
      Width = 96
      Height = 41
      Hint = #51089#50629#51012' '#51333#47308' '#51204' '#51200#51109' '#54980' '#51333#47308#47484' '#49440#53469#54616#49464#50836'!!'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbtExitClick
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
    object bbtAuto_Win: TBitBtn
      Left = 4
      Top = 8
      Width = 140
      Height = 41
      Hint = #45209#52272#51012' '#52286#50500#51452#47728' '#51089#44144#45208', '#44057#51008', '#47566#51008' '#49692#51004#47196' '#51088#47308#47484' '#52286#49845#45768#45796'!!'
      Caption = #51088#46041#45209#52272#51089#50629'(&A)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbtAuto_WinClick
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
      Left = 753
      Top = 8
      Width = 96
      Height = 41
      Hint = #45209#52272' '#45236#50857#51012' '#51200#51109' '#49884' '#49440#53469#54633#45768#45796'!!'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object bbtCont_win: TBitBtn
      Left = 625
      Top = 8
      Width = 128
      Height = 41
      Hint = #45209#52272#51089#50629' '#54980' '#44228#50557#51004#47196' '#51060#46041' '#49884' '#49440#53469#54616#44256' '#54788#51116' '#49440#53469#46108' '#51460#51032' '#45209#52272#50629#52404#50752' '#47728#51012' '#51088#46041#51004#47196' '#44032#51256#44049#45768#45796'.'
      Caption = #45209#52272' '#44228#50557' '#51060#46041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbtCont_winClick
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
    object bbtCont_loss: TBitBtn
      Left = 498
      Top = 8
      Width = 127
      Height = 41
      Hint = #54408#51032#48264#54840' '#51312#54924' '#54980' '#51077#52272#48264#54840#47484' '#52628#44032#54616#44256#51088' '#54624' '#46412' Click'#54633#45768#45796'.'
      Caption = #50976#52272' '#44228#50557' '#51060#46041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbtCont_lossClick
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
  end
  object dsr2: TDataSource
    DataSet = CDSet2
    Left = 432
    Top = 168
  end
  object dsr3: TDataSource
    DataSet = CDSet3
    OnDataChange = dsr3DataChange
    Left = 432
    Top = 216
  end
  object DS_W_3: TDataSource
    DataSet = CDS_W_3
    Left = 432
    Top = 382
  end
  object PopupMenu1: TPopupMenu
    Left = 228
    Top = 301
    object N2: TMenuItem
      Caption = #54872#50984' '#51312#54924
      OnClick = N2Click
    end
    object N1: TMenuItem
      Caption = #51025#52272' '#50629#52404#48324' '#51312#54924
      OnClick = N1Click
    end
    object N3: TMenuItem
      Caption = #51025#52272' '#47932#54408#48324' '#51312#54924
      OnClick = N3Click
    end
    object N5: TMenuItem
      Caption = #45209#52272' '#50629#52404#48324' '#51312#54924
      OnClick = N5Click
    end
    object N6: TMenuItem
      Caption = #45209#52272' '#47932#54408#48324' '#51312#54924
      OnClick = N6Click
    end
    object N4: TMenuItem
      Caption = #51333#51204' '#44032#44201#51088#47308' '#51312#54924
      OnClick = N4Click
    end
  end
  object DS_GRP: TDataSource
    DataSet = CDS_GRP
    Left = 125
    Top = 299
  end
  object DS_W_1: TDataSource
    DataSet = CDS_W_1
    Left = 432
    Top = 287
  end
  object DS_W_4: TDataSource
    DataSet = CDS_W_4
    Left = 432
    Top = 430
  end
  object DS_W_5: TDataSource
    DataSet = CDS_W_5
    Left = 432
    Top = 478
  end
  object DS_W_2: TDataSource
    DataSet = CDS_W_2
    Left = 432
    Top = 334
  end
  object DS_T1: TDataSource
    DataSet = CDS_T1
    Left = 125
    Top = 347
  end
  object DS_T2: TDataSource
    DataSet = CDS_T2
    Left = 125
    Top = 391
  end
  object CDS_M_Cnslt: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 159
    Top = 160
  end
  object CDS_Vend: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_VENDOR_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '#9'VENDOR_CD,'
      #9#9'VENDOR_NM,'
      #9#9'REG_DEPT_CD,'
      #9#9'REG_USR,'
      #9#9'REGDTE,'
      #9#9'VALID,'
      #9#9'BIZSNO,'
      #9#9'PRESI,'
      #9#9'ADDR,'
      #9#9'ZIPCODE,'
      #9#9'PHONE1,'
      #9#9'PHONE2,'
      #9#9'FAX1,'
      #9#9'FAX2,'
      #9#9'BIZ_CLS,'
      #9#9'BIZ_TYPE,'
      #9#9'EMAIL,'
      #9#9'VENDOR_CLS_CD,'
      #9#9'CHK1_YN,'
      #9#9'CHK2_YN,'
      #9#9'ACCNO,'
      #9#9'BNK_CD,'
      #9#9'SVG_OWNR,'
      #9#9'OLD_VENDOR_CD'
      '   from'
      #9'GEVNDIFT'
      '  where'
      '        VENDOR_CD = :I_VENDOR_CD')
    Left = 159
    Top = 208
  end
  object CDS_Mak: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_MAKER_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select'#9'MAKER_CD,                '
      #9'MAKER_NM,                '
      #9'NAT_YN,                  '
      #9'BIZNO,                   '
      #9'PRESI,                   '
      '  ZIPCODE,                 '
      #9'ADDR,                    '
      #9'EMAIL,                   '
      #9'PHONE1,                  '
      #9'PHONE2,                  '
      #9'FAX1,                    '
      #9'FAX2,                    '
      #9'BIZ_CLS,                 '
      #9'BIZ_TYPE,                '
      #9'ID,                      '
      #9'USER_DATE                '
      '  from                               '
      'GEMANCOT                         '
      ' where                               '
      '       MAKER_CD = :I_MAKER_CD')
    Left = 160
    Top = 256
  end
  object CDS_GRP: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_MAKER_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select'#9'MAKER_CD,                '
      #9'MAKER_NM,                '
      #9'NAT_YN,                  '
      #9'BIZNO,                   '
      #9'PRESI,                   '
      '  ZIPCODE,                 '
      #9'ADDR,                    '
      #9'EMAIL,                   '
      #9'PHONE1,                  '
      #9'PHONE2,                  '
      #9'FAX1,                    '
      #9'FAX2,                    '
      #9'BIZ_CLS,                 '
      #9'BIZ_TYPE,                '
      #9'ID,                      '
      #9'USER_DATE                '
      '  from                               '
      'GEMANCOT                         '
      ' where                               '
      '       MAKER_CD = :I_MAKER_CD')
    Left = 168
    Top = 296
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
      Size = 40
      Lookup = True
    end
    object CDS_GRPA_INS_M1: TFloatField
      FieldName = 'A_INS_M1'
      DisplayFormat = '###,###,###,##0'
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
    object CDS_GRPA_WIN_RAT: TFloatField
      FieldName = 'A_WIN_RAT'
    end
    object CDS_GRPC_MAKER_CD: TStringField
      FieldName = 'C_MAKER_CD'
    end
    object CDS_GRPC_INS_MO: TFloatField
      FieldName = 'C_INS_MO'
    end
  end
  object CDS_T1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 175
    Top = 344
    object CDS_T1A_APP_VEN_NO: TStringField
      FieldName = 'A_APP_VEN_NO'
    end
    object CDS_T1A_BID_CLS: TStringField
      FieldName = 'A_BID_CLS'
    end
    object CDS_T1A_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDS_T1A_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDS_T1A_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDS_T1A_BID_SEQ: TIntegerField
      FieldName = 'A_BID_SEQ'
    end
    object CDS_T1A_BID_CLS_CD: TStringField
      FieldName = 'A_BID_CLS_CD'
    end
    object CDS_T1A_BID_GRP_CD: TStringField
      FieldName = 'A_BID_GRP_CD'
    end
    object CDS_T1A_APP_MONY: TFloatField
      FieldName = 'A_APP_MONY'
      DisplayFormat = '###,##0'
    end
    object CDS_T1A_APP_RAT: TFloatField
      Alignment = taLeftJustify
      FieldName = 'A_APP_RAT'
      DisplayFormat = '###,##0.00'
    end
    object CDS_T1A_WIN_MIN_MONY: TFloatField
      FieldName = 'A_WIN_MIN_MONY'
      DisplayFormat = '###,##0'
    end
    object CDS_T1A_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
      DisplayFormat = '###,##0'
    end
    object CDS_T1A_WIN_CLS_CD: TStringField
      FieldName = 'A_WIN_CLS_CD'
    end
    object CDS_T1A_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
    end
    object CDS_T1A_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
      DisplayFormat = '###,##0'
    end
    object CDS_T1A_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDS_T1B_APP_VEN_NM: TStringField
      FieldName = 'B_APP_VEN_NM'
    end
    object CDS_T1W_BID_CLS_NM: TStringField
      FieldName = 'W_BID_CLS_NM'
    end
  end
  object CDS_T2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 175
    Top = 392
  end
  object CDS_Count: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 176
    Top = 440
  end
  object CDS_Count1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 175
    Top = 488
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 479
    Top = 168
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 479
    Top = 216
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
    object CDSet3MTR_NO: TStringField
      FieldName = 'MTR_NO'
    end
  end
  object CDS_W_1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_LINE_NO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_LINE_NO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select    1 rownum,'
      '          A.APP_VEN_NO     A_APP_VEN_NO,'
      '          A.APP_RAT        A_APP_RAT,'
      '          A.MAKER_CD       A_MAKER_CD,'
      '          A.INS_MONY       A_INS_MONY,'
      '          C.MAKER_NM       C_MAKER_NM,'
      '          B.VENDOR_NM      B_VENDOR_NM,'
      '          '#39#39' ASSET_CLS,'
      '          '#39#39' MTR_CD,'
      '          '#39#39' MTR_SUBCD,'
      '          '#39#39' MTR_NM_KOR       '
      'From   GEAPPCDT A, GEVNDIFT B, GEMANCOT C'
      'where  A.APP_VEN_NO   *= B.VENDOR_CD'
      'and    A.MAKER_CD     *= C.MAKER_CD'
      'and    A.WIN_CLS_CD  IS NULL'
      'and    A.BID_CLS      = :I_BID_CLS'
      'and    A.DEPT_CD      = :I_DEPT_CD'
      'and    A.YR           = :I_YR'
      'and    A.SEQ          = :I_SEQ'
      'and    A.BID_SEQ      = :I_BID_SEQ'
      'and    A.BID_CLS_CD   = :I_BID_CLS_CD'
      'and    A.BID_GRP_CD   = :I_LINE_NO'
      'and    A.APP_RAT      = (Select Min(A.APP_RAT)'
      '                         From   GEAPPCDT A, GEBIDDDT B'
      '                         Where  A.BID_CLS          = B.BID_CLS'
      '                         and    A.DEPT_CD          = B.DEPT_CD'
      '                         and    A.YR               = B.YR'
      '                         and    A.SEQ              = B.SEQ'
      '                         and    A.BID_GRP_CD       = B.LINE_NO'
      '                         and    A.WIN_CLS_CD      IS NULL'
      '                         and    A.APP_RAT         <> 0'
      '                         and    A.BID_CLS          = :I1_BID_CLS'
      '                         and    A.DEPT_CD          = :I1_DEPT_CD'
      '                         and    A.YR               = :I1_YR'
      '                         and    A.SEQ              = :I1_SEQ'
      '                         and    A.BID_SEQ          = :I1_BID_SEQ'
      
        '                         and    A.BID_CLS_CD       = :I1_BID_CLS' +
        '_CD'
      '                         and    A.BID_GRP_CD       = :I1_LINE_NO'
      '                         and    A.APP_RAT         <= B.SER_RAT)')
    Left = 479
    Top = 288
  end
  object CDS_W_2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_GRP_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_GRP_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select  1 rownum,'
      '        A.APP_VEN_NO      A_APP_VEN_NO,'
      '        A.APP_MONY        A_APP_MONY,'
      '        A.APP_RAT         A_APP_RAT,'
      '        A.MAKER_CD        A_MAKER_CD,'
      '        A.INS_MONY        A_INS_MONY,'
      '        B.VENDOR_NM       B_VENDOR_NM,'
      '        C.MAKER_NM        C_MAKER_NM,'
      '        '#39#39' EXP_NM,'
      '        '#39#39' ASSET_CLS,'
      '        '#39#39' MTR_CD,'
      '        '#39#39' MTR_SUBCD,'
      '        '#39#39' MTR_NM_KOR'
      '   From'
      '        GEAPPCDT A, GEVNDIFT B, GEMANCOT C'
      '  where'
      '        A.APP_VEN_NO   *= B.VENDOR_CD'
      '    and A.MAKER_CD     *= C.MAKER_CD'
      '    and A.WIN_CLS_CD  IS NULL'
      '    and A.BID_CLS      = :I_BID_CLS'
      '    and A.DEPT_CD      = :I_DEPT_CD'
      '    and A.YR           = :I_YR'
      '    and A.SEQ          = :I_SEQ'
      '    and A.BID_SEQ      = :I_BID_SEQ'
      '    and A.BID_CLS_CD   = :I_BID_CLS_CD'
      '    and A.BID_GRP_CD   = :I_BID_GRP_CD'
      '    and A.APP_RAT      = (Select Min(A.APP_RAT)'
      '                            From'
      '                                 GEAPPCDT A, GEBIDDDT B'
      '                           Where'
      '                                 A.BID_CLS     = B.BID_CLS'
      '                             and A.DEPT_CD     = B.DEPT_CD'
      '                             and A.YR          = B.YR'
      '                             and A.SEQ         = B.SEQ'
      '                             and A.BID_GRP_CD  = B.BID_GRP_CD'
      '                             and A.WIN_CLS_CD IS NULL'
      '                             and A.APP_RAT    <> 0'
      '                             and A.BID_CLS     = :I1_BID_CLS'
      '                             and A.DEPT_CD     = :I1_DEPT_CD'
      '                             and A.YR          = :I1_YR'
      '                             and A.SEQ         = :I1_SEQ'
      '                             and A.BID_SEQ     = :I1_BID_SEQ'
      '                             and A.BID_CLS_CD  = :I1_BID_CLS_CD'
      '                             and A.BID_GRP_CD  = :I1_BID_GRP_CD'
      '                             and A.APP_RAT    <= B.SER_RAT)')
    Left = 479
    Top = 336
    object CDS_W_2rownum: TIntegerField
      FieldName = 'rownum'
    end
    object CDS_W_2A_APP_VEN_NO: TStringField
      FieldName = 'A_APP_VEN_NO'
    end
    object CDS_W_2A_APP_MONY: TFloatField
      FieldName = 'A_APP_MONY'
      DisplayFormat = '###,###,##0'
    end
    object CDS_W_2A_APP_RAT: TFloatField
      FieldName = 'A_APP_RAT'
      DisplayFormat = '##0.00'
    end
    object CDS_W_2A_MAKER_CD: TStringField
      FieldName = 'A_MAKER_CD'
    end
    object CDS_W_2A_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
    end
    object CDS_W_2B_VENDOR_NM: TStringField
      FieldName = 'B_VENDOR_NM'
    end
    object CDS_W_2C_MAKER_NM: TStringField
      FieldName = 'C_MAKER_NM'
    end
    object CDS_W_2EXP_NM: TStringField
      FieldName = 'EXP_NM'
      Size = 40
    end
    object CDS_W_2ASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
    end
    object CDS_W_2MTR_CD: TStringField
      FieldName = 'MTR_CD'
    end
    object CDS_W_2MTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
    end
    object CDS_W_2MTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
    end
  end
  object CDS_W_3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_LINE_NO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_LINE_NO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select    1 rownum,'
      '          A.APP_VEN_NO     A_APP_VEN_NO,'
      '          A.APP_MONY       A_APP_MONY,'
      '          B.VENDOR_NM      B_VENDOR_NM,'
      '          '#39#39' ASSET_CLS,'
      '          '#39#39' MTR_CD,'
      '          '#39#39' MTR_SUBCD,'
      '          '#39#39' MTR_NM_KOR'
      'From   GEAPPCDT A, GEVNDIFT B'
      'where  A.APP_VEN_NO   = B.VENDOR_CD'
      'and    A.WIN_CLS_CD  IS NULL'
      'and    A.BID_CLS      = :I_BID_CLS'
      'and    A.DEPT_CD      = :I_DEPT_CD'
      'and    A.YR           = :I_YR'
      'and    A.SEQ          = :I_SEQ'
      'and    A.BID_SEQ      = :I_BID_SEQ'
      'and    A.BID_CLS_CD   = :I_BID_CLS_CD'
      'and    A.BID_GRP_CD   = :I_LINE_NO'
      'and    A.APP_MONY     = (Select Min(A.APP_MONY)'
      '                         From   GEAPPCDT A, GEBIDDDT B'
      '                         Where  A.BID_CLS      = B.BID_CLS'
      '                         and    A.DEPT_CD      = B.DEPT_CD'
      '                         and    A.YR           = B.YR'
      '                         and    A.SEQ          = B.SEQ'
      '                         and    A.BID_GRP_CD   = B.LINE_NO'
      '                         and    A.WIN_CLS_CD  IS NULL'
      '                         and    A.APP_MONY    <> 0'
      '                         and    A.BID_CLS      = :I1_BID_CLS'
      '                         and    A.DEPT_CD      = :I1_DEPT_CD'
      '                         and    A.YR           = :I1_YR'
      '                         and    A.SEQ          = :I1_SEQ'
      '                         and    A.BID_SEQ      = :I1_BID_SEQ'
      '                         and    A.BID_CLS_CD   = :I1_BID_CLS_CD'
      '                         and    A.BID_GRP_CD   = :I1_LINE_NO'
      '                         and    A.APP_MONY    <= B.SER_PRC)')
    Left = 479
    Top = 384
  end
  object CDS_W_4: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_GRP_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_GRP_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_GRP_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select  1 rownum,'
      '        A.APP_VEN_NO        A_APP_VEN_NO,'
      '        A.APP_MONY          A_APP_MONY,'
      '        A.MAKER_CD          A_MAKER_CD,'
      '        A.INS_MONY          A_INS_MONY,'
      '        B.VENDOR_NM         B_VENDOR_NM,'
      '        '#39#39' ASSET_CLS'
      '        '#39#39' MTR_CD,'
      '        '#39#39' MTR_SUBCD,'
      '        '#39#39' MTR_NM_KOR,'
      '        '#39#39' EXP_NM'
      '   From'
      '        GEAPPCDT A, GEVNDIFT B'
      '  where'
      '        A.APP_VEN_NO   = B.VENDOR_CD'
      '    and A.WIN_CLS_CD  IS NULL'
      '    and A.BID_CLS      = :I_BID_CLS'
      '    and A.DEPT_CD      = :I_DEPT_CD'
      '    and A.YR           = :I_YR'
      '    and A.SEQ          = :I_SEQ'
      '    and A.BID_SEQ      = :I_BID_SEQ'
      '    and A.BID_CLS_CD   = :I_BID_CLS_CD'
      '    and A.BID_GRP_CD   = :I_BID_GRP_CD'
      '    and A.APP_MONY     = (Select Min(A.APP_MONY)'
      '                            From'
      '                                 GEAPPCDT A, GEBIDDDT B'
      '                           Where'
      '                                 A.BID_CLS     = B.BID_CLS'
      '                             and A.DEPT_CD     = B.DEPT_CD'
      '                             and A.YR          = B.YR'
      '                             and A.SEQ         = B.SEQ'
      '                             and A.BID_GRP_CD  = B.BID_GRP_CD'
      '                             and A.WIN_CLS_CD IS NULL'
      '                             and A.APP_MONY   <> 0 '
      '                             and A.BID_CLS     = :I1_BID_CLS'
      '                             and A.DEPT_CD     = :I1_DEPT_CD'
      '                             and A.YR          = :I1_YR'
      '                             and A.SEQ         = :I1_SEQ'
      '                             and A.BID_SEQ     = :I1_BID_SEQ'
      '                             and A.BID_CLS_CD  = :I1_BID_CLS_CD'
      '                             and A.BID_GRP_CD  = :I1_BID_GRP_CD'
      
        '                             and A.APP_MONY   <= (Select Sum(B.S' +
        'ER_PRC)'
      '                                                   From'
      
        '                                                        GEAPPCDT' +
        ' A, GEBIDDDT B'
      '                                                   Where'
      
        '                                                         A.BID_C' +
        'LS     = B.BID_CLS'
      
        '                                                     and A.DEPT_' +
        'CD     = B.DEPT_CD'
      
        '                                                     and A.YR   ' +
        '       = B.YR'
      
        '                                                     and A.SEQ  ' +
        '       = B.SEQ'
      
        '                                                     and A.BID_C' +
        'LS_CD  = B.BID_CLS_CD'
      
        '                                                     and A.BID_G' +
        'RP_CD  = B.BID_GRP_CD'
      
        '                                                     and A.WIN_C' +
        'LS_CD IS NULL'
      
        '                                                     and A.BID_C' +
        'LS     = :I2_BID_CLS'
      
        '                                                     and A.DEPT_' +
        'CD     = :I2_DEPT_CD'
      
        '                                                     and A.YR   ' +
        '       = :I2_YR'
      
        '                                                     and A.SEQ  ' +
        '       = :I2_SEQ'
      
        '                                                     and A.BID_S' +
        'EQ     = :I2_BID_SEQ'
      
        '                                                     and A.BID_C' +
        'LS_CD  = :I2_BID_CLS_CD'
      
        '                                                     and A.BID_G' +
        'RP_CD  = :I2_BID_GRP_CD))'
      '        ;                                          ')
    Left = 479
    Top = 432
  end
  object CDS_W_5: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_BID_GRP_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I1_BID_GRP_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_SEQ'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I2_BID_GRP_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select   1 rownum,'
      '         A.APP_VEN_NO         A_APP_VEN_NO,'
      '         A.APP_MONY           A_APP_MONY,'
      '         A.MAKER_CD           A_MAKER_CD,'
      '         A.INS_MONY           A_INS_MONY,'
      '         B.VENDOR_NM          B_VENDOR_NM,'
      '         '#39#39' ASSET_CLS,'
      '         '#39#39' MTR_CD,'
      '         '#39#39' MTR_SUBCD,'
      '         '#39#39' MTR_NM_KOR,'
      '         '#39#39' EXP_NM'
      '   From'
      '        GEAPPCDT A, GEVNDIFT B'
      '  where'
      '        A.APP_VEN_NO   = B.VENDOR_CD'
      '    and A.WIN_CLS_CD  IS NULL'
      '    and A.BID_CLS      = :I_BID_CLS'
      '    and A.DEPT_CD      = :I_DEPT_CD'
      '    and A.YR           = :I_YR'
      '    and A.SEQ          = :I_SEQ'
      '    and A.BID_SEQ      = :I_BID_SEQ'
      '    and A.BID_CLS_CD   = :I_BID_CLS_CD'
      '    and A.BID_GRP_CD   = :I_BID_GRP_CD'
      '    and A.APP_MONY     = (Select Min(A.APP_MONY)'
      '                            From'
      '                                 GEAPPCDT A, GEBIDDDT B'
      '                           Where'
      '                                 A.BID_CLS     = B.BID_CLS'
      '                             and A.DEPT_CD     = B.DEPT_CD'
      '                             and A.YR          = B.YR'
      '                             and A.SEQ         = B.SEQ'
      '                             and A.BID_GRP_CD  = B.BID_GRP_CD'
      '                             and A.WIN_CLS_CD IS NULL'
      '                             and A.APP_MONY   <> 0'
      '                             and A.BID_CLS     = :I1_BID_CLS'
      '                             and A.DEPT_CD     = :I1_DEPT_CD'
      '                             and A.YR          = :I1_YR'
      '                             and A.SEQ         = :I1_SEQ'
      '                             and A.BID_SEQ     = :I1_BID_SEQ'
      '                             and A.BID_CLS_CD  = :I1_BID_CLS_CD'
      '                             and A.BID_GRP_CD  = :I1_BID_GRP_CD'
      
        '                             and A.APP_MONY   <= (Select Sum(B.M' +
        'ONY)'
      '                                                   From'
      
        '                                                        GEAPPCDT' +
        ' A, GEBIDDDT B'
      '                                                   Where'
      
        '                                                         A.BID_C' +
        'LS     = B.BID_CLS'
      
        '                                                     and A.DEPT_' +
        'CD     = B.DEPT_CD'
      
        '                                                     and A.YR   ' +
        '       = B.YR'
      
        '                                                     and A.SEQ  ' +
        '       = B.SEQ'
      
        '                                                     and A.BID_C' +
        'LS_CD  = B.BID_CLS_CD'
      
        '                                                     and A.BID_G' +
        'RP_CD  = B.BID_GRP_CD'
      
        '                                                     and A.WIN_C' +
        'LS_CD IS NULL'
      
        '                                                     and A.BID_C' +
        'LS     = :I2_BID_CLS'
      
        '                                                     and A.DEPT_' +
        'CD     = :I2_DEPT_CD'
      
        '                                                     and A.YR   ' +
        '       = :I2_YR'
      
        '                                                     and A.SEQ  ' +
        '       = :I2_SEQ'
      
        '                                                     and A.BID_S' +
        'EQ     = :I2_BID_SEQ'
      
        '                                                     and A.BID_C' +
        'LS_CD  = :I2_BID_CLS_CD'
      
        '                                                     and A.BID_G' +
        'RP_CD  = :I2_BID_GRP_CD))')
    Left = 479
    Top = 480
  end
end
