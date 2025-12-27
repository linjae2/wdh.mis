object GE3107S0: TGE3107S0
  Left = 90
  Top = 118
  Width = 987
  Height = 621
  Caption = 'GE3107S0  '#51025#52272#50629#52404' '#51025#52272#44032' '#46321#47197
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
    Width = 979
    Height = 536
    Align = alClient
    TabOrder = 0
    object Label10: TLabel
      Left = 368
      Top = 120
      Width = 49
      Height = 13
      Caption = 'Label10'
    end
    object SpeedButton1: TSpeedButton
      Left = 360
      Top = 120
      Width = 23
      Height = 22
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 977
      Height = 96
      Align = alTop
      TabOrder = 0
      object Label8: TLabel
        Left = 768
        Top = 14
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
      object Label7: TLabel
        Left = 123
        Top = 42
        Width = 75
        Height = 13
        Caption = #44144#47000#52376#53076#46300
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label30: TLabel
        Left = 212
        Top = 13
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
        Left = 335
        Top = 13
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
        Left = 269
        Top = 13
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
        Top = 13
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
        Left = 392
        Top = 13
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
      object Label2: TLabel
        Left = 636
        Top = 40
        Width = 42
        Height = 13
        Caption = #48372#51613#44552
        FocusControl = dbed20
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clFuchsia
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 788
        Top = 40
        Width = 42
        Height = 13
        Caption = '* 20 ='
        FocusControl = dbed20
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clFuchsia
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object spb1: TSpeedButton
        Left = 640
        Top = 61
        Width = 196
        Height = 22
        Caption = #51025#52272#48372#51613#44552' 20'#48176#49688' '#52488#44284' '#51216#44160
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clPurple
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        OnClick = spb1Click
      end
      object rg1: TRadioGroup
        Left = 559
        Top = 5
        Width = 71
        Height = 68
        Caption = #51312#54924
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 2
        Items.Strings = (
          #45209#52272
          #50976#52272
          #51204#52404)
        ParentFont = False
        TabOrder = 3
      end
      object sedYear: TSpinEdit
        Left = 281
        Top = 8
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
        Left = 199
        Top = 11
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
        TabOrder = 4
      end
      object stxDept: TStaticText
        Left = 223
        Top = 9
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
        TabOrder = 5
      end
      object edtNum: TNumEdit
        Left = 344
        Top = 9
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
        Left = 470
        Top = 8
        Width = 84
        Height = 25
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
      object dbed1: TDBEdit
        Left = 255
        Top = 38
        Width = 300
        Height = 21
        Color = clSilver
        DataField = 'B_VENDOR_NM'
        DataSource = DS_M
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 6
      end
      object dbed0: TDBEdit
        Left = 199
        Top = 37
        Width = 53
        Height = 21
        Color = clSilver
        DataField = 'A_APP_VEN_NO'
        DataSource = DS_T
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 7
      end
      object DTP1: TDateTimePicker
        Left = 836
        Top = 9
        Width = 116
        Height = 21
        Date = 36296.406023263890000000
        Time = 36296.406023263890000000
        Enabled = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 8
      end
      object edtNum_Bidseq: TNumEdit
        Left = 423
        Top = 9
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
        TabOrder = 9
        Text = '    1'
        Value = 1.000000000000000000
        ErrorMessage = '[No Text]'
      end
      object dbed20: TDBEdit
        Left = 681
        Top = 37
        Width = 101
        Height = 21
        Color = clInfoBk
        DataField = 'A_APP_EVI_MONY'
        DataSource = DS_M
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 10
      end
      object stMony20: TStaticText
        Left = 837
        Top = 37
        Width = 115
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = '0'
        Color = clInfoBk
        ParentColor = False
        TabOrder = 11
      end
      object stMonyApp: TStaticText
        Left = 837
        Top = 61
        Width = 115
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = '0'
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 12
      end
    end
    object PageControl1: TPageControl
      Left = 208
      Top = 96
      Width = 796
      Height = 444
      ActivePage = TabSheet1
      Enabled = False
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
        object Label11: TLabel
          Left = 10
          Top = 6
          Width = 62
          Height = 13
          Caption = 'GO('#50672#48264')'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbt1: TSpeedButton
          Left = 128
          Top = 2
          Width = 70
          Height = 22
          Caption = #51060#46041
          Flat = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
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
          OnClick = sbt1Click
        end
        object dbgd2: TDBGrid
          Left = 0
          Top = 28
          Width = 766
          Height = 386
          Hint = #51025#52272#44032#47484' '#51077#47141#54616#49888' '#54980' '#50500#47000' '#54868#49332#54364#47484' '#52824#49464#50836'!!'
          DataSource = DS_T
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs]
          ParentShowHint = False
          PopupMenu = PopupMenu1
          ShowHint = True
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnKeyDown = dbgd2KeyDown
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
              Expanded = False
              FieldName = 'A_APP_MONY'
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
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49345#53468
              Width = 40
              Visible = True
            end>
        end
        object ed1: TEdit
          Left = 76
          Top = 2
          Width = 49
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
          OnKeyDown = ed1KeyDown
        end
      end
      object TabSheet2: TTabSheet
        Caption = #54408#47785#48324' '#48708#50984
        ImageIndex = 1
        object Label12: TLabel
          Left = 10
          Top = 6
          Width = 62
          Height = 13
          Caption = 'GO('#50672#48264')'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbt2: TSpeedButton
          Left = 128
          Top = 2
          Width = 70
          Height = 22
          Caption = #51060#46041
          Flat = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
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
          OnClick = sbt2Click
        end
        object dbgd3: TDBGrid
          Left = 1
          Top = 29
          Width = 766
          Height = 385
          DataSource = DS_T
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs]
          ParentShowHint = False
          PopupMenu = PopupMenu1
          ShowHint = True
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = dbgd3ColExit
          OnKeyDown = dbgd3KeyDown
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
              Expanded = False
              FieldName = 'W_MAKER_NM'
              Title.Alignment = taCenter
              Title.Caption = #51228#51312#54924#49324' '#47749
              Width = 150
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
              Expanded = False
              FieldName = 'A_APP_RAT'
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
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag'
              Title.Caption = #49345#53468
              Width = 32
              Visible = True
            end>
        end
        object ed2: TEdit
          Left = 76
          Top = 2
          Width = 49
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
          OnKeyDown = ed2KeyDown
        end
        object ListIns: TListBox
          Left = 64
          Top = 152
          Width = 121
          Height = 97
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          TabOrder = 2
          Visible = False
        end
        object ListCd: TListBox
          Left = 192
          Top = 152
          Width = 121
          Height = 97
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          TabOrder = 3
          Visible = False
        end
      end
      object TabSheet3: TTabSheet
        Caption = #44536#47353#48324' '#48708#50984
        ImageIndex = 2
        object Label13: TLabel
          Left = 10
          Top = 6
          Width = 62
          Height = 13
          Caption = 'GO('#44536#47353')'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbt3: TSpeedButton
          Left = 128
          Top = 2
          Width = 70
          Height = 22
          Caption = #51060#46041
          Flat = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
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
          OnClick = sbt3Click
        end
        object dbgd4: TDBGrid
          Left = 0
          Top = 24
          Width = 765
          Height = 392
          DataSource = DS_T
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs]
          ParentShowHint = False
          PopupMenu = PopupMenu1
          ShowHint = True
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = dbgd4ColExit
          OnKeyDown = dbgd4KeyDown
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
              Expanded = False
              FieldName = 'W_MAKER_NM'
              Title.Alignment = taCenter
              Title.Caption = #51228#51312#54924#49324' '#47749
              Width = 167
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
              Expanded = False
              FieldName = 'A_APP_RAT'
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
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49345#53468
              Width = 42
              Visible = True
            end>
        end
        object dbgd41: TDBGrid
          Left = 1
          Top = 279
          Width = 764
          Height = 135
          DataSource = DS_GRP
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
          ParentFont = False
          ParentShowHint = False
          PopupMenu = PopupMenu1
          ShowHint = False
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
        object ed3: TEdit
          Left = 76
          Top = 2
          Width = 49
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          OnKeyDown = ed3KeyDown
        end
        object ListCd1: TListBox
          Left = 56
          Top = 168
          Width = 121
          Height = 97
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          TabOrder = 3
          Visible = False
        end
        object ListIns1: TListBox
          Left = 184
          Top = 168
          Width = 121
          Height = 97
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          TabOrder = 4
          Visible = False
        end
      end
      object TabSheet4: TTabSheet
        Caption = #44536#47353#48324' '#45800#44032
        ImageIndex = 3
        object Label14: TLabel
          Left = 10
          Top = 6
          Width = 62
          Height = 13
          Caption = 'GO('#44536#47353')'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbt4: TSpeedButton
          Left = 128
          Top = 2
          Width = 70
          Height = 22
          Caption = #51060#46041
          Flat = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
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
          OnClick = sbt4Click
        end
        object dbgd5: TDBGrid
          Left = 0
          Top = 24
          Width = 765
          Height = 387
          DataSource = DS_T
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs]
          ParentShowHint = False
          PopupMenu = PopupMenu1
          ShowHint = True
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnKeyDown = dbgd5KeyDown
          OnTitleClick = dbgd5TitleClick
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
              Expanded = False
              FieldName = 'A_APP_MONY'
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
              Title.Alignment = taCenter
              Title.Caption = #45209#52272
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clRed
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 35
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag'
              Title.Alignment = taCenter
              Title.Caption = #49345#53468
              Width = 32
              Visible = True
            end>
        end
        object dbgd51: TDBGrid
          Left = 1
          Top = 279
          Width = 765
          Height = 134
          DataSource = DS_GRP
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
          ParentFont = False
          ParentShowHint = False
          PopupMenu = PopupMenu1
          ShowHint = False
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
        object ed4: TEdit
          Left = 76
          Top = 2
          Width = 49
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          OnKeyDown = ed4KeyDown
        end
      end
      object TabSheet5: TTabSheet
        Caption = #44552#50529' '#52509#50529
        ImageIndex = 4
        object Label15: TLabel
          Left = 10
          Top = 6
          Width = 62
          Height = 13
          Caption = 'GO('#44536#47353')'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbt5: TSpeedButton
          Left = 128
          Top = 2
          Width = 70
          Height = 22
          Caption = #51060#46041
          Flat = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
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
          OnClick = sbt5Click
        end
        object dbgd6: TDBGrid
          Left = 0
          Top = 24
          Width = 768
          Height = 385
          DataSource = DS_T
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs]
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnKeyDown = dbgd6KeyDown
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
              Expanded = False
              FieldName = 'A_APP_MONY'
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
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49345#53468
              Width = 41
              Visible = True
            end>
        end
        object dbgd61: TDBGrid
          Left = 1
          Top = 279
          Width = 767
          Height = 133
          DataSource = DS_GRP
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete]
          ParentFont = False
          ParentShowHint = False
          PopupMenu = PopupMenu1
          ShowHint = False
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
        object ed5: TEdit
          Left = 76
          Top = 2
          Width = 49
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          OnKeyDown = ed5KeyDown
        end
      end
    end
    object dbgd1: TDBGrid
      Left = 1
      Top = 97
      Width = 208
      Height = 438
      Hint = #50864#52769' '#48260#53948#51012' '#45572#47476#47732' '#47700#45684#44032' '#45208#50741#45768#45796'!!'
      Align = alLeft
      Color = clInfoBk
      DataSource = DS_M
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentShowHint = False
      PopupMenu = PopupMenu1
      ReadOnly = True
      ShowHint = True
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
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
  object Panel1: TPanel
    Left = 0
    Top = 536
    Width = 979
    Height = 58
    Align = alBottom
    TabOrder = 1
    object bbtExit: TBitBtn
      Left = 868
      Top = 8
      Width = 96
      Height = 41
      Hint = #51333#47308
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
    object bbtSave: TBitBtn
      Left = 769
      Top = 8
      Width = 96
      Height = 41
      Hint = #51200#51109#51008' '#44033' '#50629#52404#48324#47196' '#51025#52272#44032' '#46321#47197' '#54980' '#53364#47533' '#54616#49464#50836'!!'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Visible = False
      OnClick = bbtSaveClick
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
    object bbt3108: TBitBtn
      Left = 12
      Top = 9
      Width = 173
      Height = 41
      Hint = #51077#52272#51089#50629' '#50756#47308' '#54980' '#50629#52404#48324' '#48372#51613#44552' '#46321#47197#51004#47196' '#51060#46041' '#49884' '#49440#53469' '#54620#45796'!!'
      Caption = #51025#52272#50629#52404#48324' '#45209#52272#44032' '#44288#47532
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt3108Click
    end
  end
  object DS_M: TDataSource
    DataSet = CDS_M
    OnDataChange = DS_MDataChange
    Left = 120
    Top = 156
  end
  object DS_T: TDataSource
    DataSet = CDS_T
    OnDataChange = DS_TDataChange
    Left = 120
    Top = 212
  end
  object PopupMenu1: TPopupMenu
    Left = 76
    Top = 277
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
  end
  object DS_LINE: TDataSource
    Left = 116
    Top = 337
  end
  object DS_GRP: TDataSource
    Left = 116
    Top = 393
  end
  object CDS_M: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 160
    Top = 160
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
    Left = 160
    Top = 216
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
      DisplayFormat = '##0.00'
      EditFormat = '#0.00'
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
      DisplayFormat = '###,###,###,##0'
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
    object CDS_TW_MAKER_NM: TStringField
      FieldName = 'W_MAKER_NM'
    end
  end
  object CDS_LINE: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 168
    Top = 336
    object CDS_LINEA_SEQ_NO: TIntegerField
      FieldName = 'A_SEQ_NO'
    end
    object CDS_LINEA_ACCT_CD: TStringField
      FieldName = 'A_ACCT_CD'
    end
    object CDS_LINEA_BID_CLS_CD: TStringField
      FieldName = 'A_BID_CLS_CD'
    end
    object CDS_LINEA_BID_GRP_CD: TStringField
      FieldName = 'A_BID_GRP_CD'
    end
    object CDS_LINEA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDS_LINEA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDS_LINEA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDS_LINEA_MAKER_CD_1: TStringField
      FieldName = 'A_MAKER_CD_1'
    end
    object CDS_LINEA_INS_M1: TFloatField
      FieldName = 'A_INS_M1'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_MAKER_CD_2: TStringField
      FieldName = 'A_MAKER_CD_2'
    end
    object CDS_LINEA_INS_M2: TFloatField
      FieldName = 'A_INS_M2'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_MAKER_CD_3: TStringField
      FieldName = 'A_MAKER_CD_3'
    end
    object CDS_LINEA_INS_M3: TFloatField
      FieldName = 'A_INS_M3'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_MAKER_CD_4: TStringField
      FieldName = 'A_MAKER_CD_4'
    end
    object CDS_LINEA_INS_M4: TFloatField
      FieldName = 'A_INS_M4'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_MAKER_CD_5: TStringField
      FieldName = 'A_MAKER_CD_5'
    end
    object CDS_LINEA_INS_M5: TFloatField
      FieldName = 'A_INS_M5'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_INS_MONY: TFloatField
      FieldName = 'A_INS_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_INS_BO: TFloatField
      FieldName = 'A_INS_BO'
    end
    object CDS_LINEA_INS_PER: TFloatField
      FieldName = 'A_INS_PER'
    end
    object CDS_LINEA_INS_S_MONY: TFloatField
      FieldName = 'A_INS_S_MONY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_BEF_PRC: TFloatField
      FieldName = 'A_BEF_PRC'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_QTY: TFloatField
      FieldName = 'A_QTY'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_SER_PRC: TFloatField
      FieldName = 'A_SER_PRC'
      DisplayFormat = '###,###,###,##0'
    end
    object CDS_LINEA_SER_RAT: TFloatField
      FieldName = 'A_SER_RAT'
      DisplayFormat = '###,###,##0.00'
    end
    object CDS_LINEA_MONY: TFloatField
      FieldName = 'A_MONY'
    end
    object CDS_LINEA_WIN_VEN_CD: TStringField
      FieldName = 'A_WIN_VEN_CD'
    end
    object CDS_LINEA_WIN_MONY: TFloatField
      FieldName = 'A_WIN_MONY'
    end
    object CDS_LINEA_REM: TStringField
      FieldName = 'A_REM'
    end
    object CDS_LINEA_BUD_AGRE_NO: TStringField
      FieldName = 'A_BUD_AGRE_NO'
    end
    object CDS_LINEA_BUD_AGRE_MONY: TFloatField
      FieldName = 'A_BUD_AGRE_MONY'
    end
    object CDS_LINEA_CNSLT_NO: TStringField
      FieldName = 'A_CNSLT_NO'
    end
    object CDS_LINEA_CONT_NO: TStringField
      FieldName = 'A_CONT_NO'
    end
    object CDS_LINEA_NOWIN_CNT: TIntegerField
      FieldName = 'A_NOWIN_CNT'
    end
    object CDS_LINEA_MID_MAN_YN: TStringField
      FieldName = 'A_MID_MAN_YN'
    end
    object CDS_LINEA_END_YN: TStringField
      FieldName = 'A_END_YN'
    end
    object CDS_LINEB_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDS_LINEB_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
    end
    object CDS_LINEB_SZ: TStringField
      FieldName = 'B_SZ'
    end
    object CDS_LINEB_UNT: TStringField
      FieldName = 'B_UNT'
    end
  end
  object CDS_GRP: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 168
    Top = 392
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
      DisplayFormat = '###,###,###,##0'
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
      DisplayFormat = '###,###,###,##0'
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
      DisplayFormat = '###,###,###,##0'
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
      DisplayFormat = '###,###,###,##0'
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
    Left = 152
    Top = 456
  end
end
