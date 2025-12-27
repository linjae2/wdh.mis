object GB11101S: TGB11101S
  Left = 695
  Top = 199
  BorderStyle = bsSingle
  Caption = 'GB11101S-'#44553#50668#44592#48376#51221#48372#44288#47532
  ClientHeight = 720
  ClientWidth = 991
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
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
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object StatusBar1: TStatusBar
    Left = 0
    Top = 701
    Width = 991
    Height = 19
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    Panels = <
      item
        Text = #49457#47749#46976#50640' '#52286#44256#51088' '#54616#45716' '#51649#50896#51032' '#51060#47492#51012' '#51077#47141#54616#44256' Enter'#47484' '#45572#47476#49884#47732' '#51312#54924#44032#45733#54633#45768#45796'.'
        Width = 600
      end
      item
        Alignment = taRightJustify
        Width = 50
      end>
    SimpleText = 'F4 : '#54868#47732' Clear  F5 : '#52964#49436#47484' '#44060#51064#48264#54840#47196'  F12 : '#51200#51109
    SizeGrip = False
    UseSystemFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 178
    Width = 760
    Height = 523
    Align = alClient
    BevelInner = bvLowered
    Color = clActiveBorder
    TabOrder = 2
    object Panel2: TPanel
      Left = 2
      Top = 282
      Width = 756
      Height = 239
      Align = alBottom
      BorderWidth = 5
      TabOrder = 0
      object Panel3: TPanel
        Left = 385
        Top = 6
        Width = 365
        Height = 227
        Align = alClient
        BevelOuter = bvNone
        BorderWidth = 7
        TabOrder = 0
        object Panel6: TPanel
          Left = 7
          Top = 98
          Width = 351
          Height = 122
          Align = alClient
          BevelOuter = bvNone
          BorderWidth = 1
          TabOrder = 0
          object RzGroupBox4: TRzGroupBox
            Left = 1
            Top = 1
            Width = 350
            Height = 120
            Align = alLeft
            BorderColor = clGreen
            BorderWidth = 7
            Caption = ' '
            FlatColor = clNavy
            FlatColorAdjustment = 130
            TabOrder = 0
            object Label6: TLabel
              Left = 32
              Top = 41
              Width = 72
              Height = 12
              Alignment = taRightJustify
              Caption = #55092#51068#44540#47924#49884#44036
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ParentFont = False
            end
            object Label17: TLabel
              Left = 20
              Top = 63
              Width = 84
              Height = 12
              Alignment = taRightJustify
              Caption = #49884#44036#50808#44540#47924#49884#44036
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ParentFont = False
            end
            object Label36: TLabel
              Left = 177
              Top = 41
              Width = 100
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #49884#44036#51228' '#44540#47924#49884#44036
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ParentFont = False
            end
            object Label37: TLabel
              Left = 177
              Top = 63
              Width = 100
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #49884#44036#51228' '#49884#44036#50808
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ParentFont = False
            end
            object Label38: TLabel
              Left = 177
              Top = 86
              Width = 100
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #49884#44036#51228#51452#55092#51068#49884#44036
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ParentFont = False
            end
            object dbed_Ot_Hol_Wk: TDBEdit
              Left = 106
              Top = 37
              Width = 47
              Height = 21
              Cursor = crIBeam
              TabStop = False
              AutoSize = False
              Color = clMenu
              DataField = 'OT_HOL_TM'
              DataSource = DS1
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
            end
            object dbed_Ot_Ovr_Tm: TDBEdit
              Left = 106
              Top = 59
              Width = 47
              Height = 21
              Cursor = crIBeam
              TabStop = False
              AutoSize = False
              Color = clMenu
              DataField = 'OT_OVR_TM'
              DataSource = DS1
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              ReadOnly = True
              TabOrder = 1
            end
            object dbed_Ot_Ptm_Wtm: TDBEdit
              Left = 279
              Top = 37
              Width = 47
              Height = 20
              Cursor = crIBeam
              DataField = 'OT_PTM_WTM'
              DataSource = DS1
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 2
            end
            object dbed_Ot_Ptm_Otm: TDBEdit
              Left = 279
              Top = 59
              Width = 47
              Height = 20
              Cursor = crIBeam
              DataField = 'OT_PTM_OTM'
              DataSource = DS1
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 3
            end
            object dbed_Ot_Tm2: TDBEdit
              Left = 279
              Top = 82
              Width = 47
              Height = 20
              Cursor = crIBeam
              DataField = 'OT_TM2'
              DataSource = DS1
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 4
            end
          end
          object RzPanel4: TRzPanel
            Left = -1
            Top = 0
            Width = 104
            Height = 22
            Caption = #53945#44540#49324#54637' '
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
        end
        object Panel7: TPanel
          Left = 7
          Top = 7
          Width = 351
          Height = 91
          Align = alTop
          BevelOuter = bvNone
          BorderWidth = 1
          TabOrder = 1
          object RzGroupBox5: TRzGroupBox
            Left = 1
            Top = 1
            Width = 350
            Height = 89
            Align = alLeft
            BorderColor = clGreen
            BorderWidth = 7
            Caption = ' '
            FlatColor = clNavy
            FlatColorAdjustment = 130
            TabOrder = 0
            object Label66: TLabel
              Left = 64
              Top = 35
              Width = 100
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #51473#44256#44368#54617#51088#44552#50529
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ParentFont = False
            end
            object Label67: TLabel
              Left = 64
              Top = 57
              Width = 100
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #45824#54617#44368#54617#51088#44552#50529
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ParentFont = False
            end
            object dbed_Univ_Fee: TDBEdit
              Left = 166
              Top = 53
              Width = 127
              Height = 20
              Cursor = crIBeam
              DataField = 'UNIV_FEE'
              DataSource = DS1
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 12
              ParentFont = False
              TabOrder = 0
            end
            object DBEdit1: TDBEdit
              Left = 166
              Top = 31
              Width = 127
              Height = 20
              Cursor = crIBeam
              DataField = 'TEEN_FEE'
              DataSource = DS1
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 12
              ParentFont = False
              TabOrder = 1
            end
          end
          object RzPanel5: TRzPanel
            Left = -1
            Top = 0
            Width = 104
            Height = 22
            Caption = #54617#51088#44552
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
        end
      end
      object RzGroupBox3: TRzGroupBox
        Left = 6
        Top = 6
        Width = 379
        Height = 227
        Align = alLeft
        BorderColor = clGreen
        BorderWidth = 7
        Caption = ' '
        FlatColor = clNavy
        FlatColorAdjustment = 130
        TabOrder = 1
        object Label55: TLabel
          Left = 13
          Top = 25
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44208#44540#51068#49688
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label70: TLabel
          Left = 13
          Top = 157
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #54028#44204#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label72: TLabel
          Left = 115
          Top = 25
          Width = 30
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44592#53440'2'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object Label44: TLabel
          Left = 13
          Top = 47
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44048#48393#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label45: TLabel
          Left = 192
          Top = 46
          Width = 7
          Height = 13
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label46: TLabel
          Left = 13
          Top = 69
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #48337#44032#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label47: TLabel
          Left = 192
          Top = 68
          Width = 7
          Height = 13
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label48: TLabel
          Left = 13
          Top = 91
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #55092#51649#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label75: TLabel
          Left = 192
          Top = 90
          Width = 7
          Height = 13
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label76: TLabel
          Left = 13
          Top = 113
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #51221#51649#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label77: TLabel
          Left = 192
          Top = 112
          Width = 7
          Height = 13
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label79: TLabel
          Left = 192
          Top = 157
          Width = 7
          Height = 13
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label32: TLabel
          Left = 137
          Top = 179
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #54028#44204#51648#44396#48516
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label24: TLabel
          Left = 13
          Top = 179
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #54028#44204'/'#53748
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label41: TLabel
          Left = 13
          Top = 200
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #49328#51204#54980#55092#44032
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label42: TLabel
          Left = 190
          Top = 200
          Width = 7
          Height = 13
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label43: TLabel
          Left = 184
          Top = 25
          Width = 36
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44592#53440'3'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object Label54: TLabel
          Left = 13
          Top = 135
          Width = 69
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #50672#49688#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label56: TLabel
          Left = 192
          Top = 134
          Width = 7
          Height = 13
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label60: TLabel
          Left = 256
          Top = 25
          Width = 70
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44540#53468#52264#44048#51068#49688
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object dbed_Cut_F: TDBEdit
          Left = 85
          Top = 43
          Width = 100
          Height = 20
          DataField = 'WK_CUT_FDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 0
        end
        object dbed_Pa_T: TDBEdit
          Left = 209
          Top = 153
          Width = 95
          Height = 20
          DataField = 'WK_PA_TDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 1
        end
        object dblcbx_Pa_Pl_Cls: TDBLookupComboBox
          Left = 235
          Top = 175
          Width = 108
          Height = 20
          DataField = 'PA_PL_CLS'
          DataSource = DS1
          DropDownRows = 10
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'SMAGRP_CD'
          ListField = 'KOR_NM'
          ListSource = GBDMS.DS_Pw_Pla
          ParentFont = False
          TabOrder = 2
          TabStop = False
        end
        object dbed_Abs_Days: TDBEdit
          Left = 85
          Top = 21
          Width = 30
          Height = 20
          DataField = 'ABS_DAYS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 3
        end
        object dbed_Pa_Cls: TDBEdit
          Left = 85
          Top = 175
          Width = 33
          Height = 20
          DataField = 'WK_PA_CLS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 4
        end
        object dbed_Wk_Oth2: TDBEdit
          Left = 148
          Top = 21
          Width = 30
          Height = 20
          DataField = 'WK_OTH2'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 5
          Visible = False
        end
        object dbed_Cut_T: TDBEdit
          Left = 209
          Top = 43
          Width = 95
          Height = 20
          DataField = 'WK_CUT_TDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 6
        end
        object dbed_Sic_F: TDBEdit
          Left = 85
          Top = 65
          Width = 100
          Height = 20
          DataField = 'WK_SIC_FDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 7
        end
        object dbed_Sic_T: TDBEdit
          Left = 209
          Top = 65
          Width = 95
          Height = 20
          DataField = 'WK_SIC_TDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 8
        end
        object dbed_Sus_F: TDBEdit
          Left = 85
          Top = 87
          Width = 100
          Height = 20
          DataField = 'WK_SUS_FDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 9
        end
        object dbed_Ssp_F: TDBEdit
          Left = 85
          Top = 109
          Width = 100
          Height = 20
          DataField = 'WK_SSP_FDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 10
        end
        object dbed_Sus_T: TDBEdit
          Left = 209
          Top = 87
          Width = 95
          Height = 20
          DataField = 'WK_SUS_TDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 11
        end
        object dbed_Ssp_T: TDBEdit
          Left = 209
          Top = 109
          Width = 95
          Height = 20
          DataField = 'WK_SSP_TDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 12
        end
        object dbed_Pa_F: TDBEdit
          Left = 85
          Top = 153
          Width = 100
          Height = 20
          DataField = 'WK_PA_FDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 13
        end
        object dbed_Cut_Cls: TDBEdit
          Left = 307
          Top = 43
          Width = 52
          Height = 20
          DataField = 'WK_CUT_CLS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 14
        end
        object dbed_Sic_Cls: TDBEdit
          Left = 307
          Top = 65
          Width = 52
          Height = 20
          DataField = 'WK_SIC_CLS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 15
        end
        object dbed_Sus_Cls: TDBEdit
          Left = 307
          Top = 87
          Width = 52
          Height = 20
          DataField = 'WK_SUS_CLS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 16
        end
        object dbed_Ssp_Cls: TDBEdit
          Left = 307
          Top = 109
          Width = 52
          Height = 20
          DataField = 'WK_SSP_CLS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 17
        end
        object dbed_Oth1_F: TDBEdit
          Left = 85
          Top = 197
          Width = 100
          Height = 20
          DataField = 'WK_OTH1_FDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 18
        end
        object dbed_Oth1_T: TDBEdit
          Left = 209
          Top = 197
          Width = 95
          Height = 20
          DataField = 'WK_OTH1_TDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 19
        end
        object dbed_Wk_Oth3: TDBEdit
          Left = 223
          Top = 21
          Width = 30
          Height = 20
          DataField = 'WK_OTH3'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 20
          Visible = False
        end
        object dbed_Edu_F: TDBEdit
          Left = 85
          Top = 131
          Width = 100
          Height = 20
          DataField = 'WK_EDU_FDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 21
        end
        object dbed_Edu_T: TDBEdit
          Left = 209
          Top = 131
          Width = 95
          Height = 20
          DataField = 'WK_EDU_TDT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 22
        end
        object dbed_Edu_Cls: TDBEdit
          Left = 307
          Top = 131
          Width = 52
          Height = 20
          DataField = 'WK_EDU_CLS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 23
        end
        object dbEditpa_pl_cls: TDBEdit
          Left = 209
          Top = 175
          Width = 24
          Height = 20
          DataField = 'PA_PL_CLS'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 24
        end
        object MaskEdit1: TMaskEdit
          Left = 307
          Top = 197
          Width = 68
          Height = 20
          Color = clMenu
          Enabled = False
          EditMask = '!0000/00/00;0;_'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          MaxLength = 10
          ParentFont = False
          ReadOnly = True
          TabOrder = 25
        end
        object DBEdit3: TDBEdit
          Left = 329
          Top = 21
          Width = 30
          Height = 20
          Color = clMenu
          DataField = 'D_LAZY_DAYS'
          DataSource = DS1
          Enabled = False
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 26
          Visible = False
        end
      end
      object RzPanel3: TRzPanel
        Left = 0
        Top = 0
        Width = 104
        Height = 22
        Caption = #44540#53468
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
    object Panel4: TPanel
      Left = 2
      Top = 2
      Width = 756
      Height = 280
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object RzGroupBox1: TRzGroupBox
        Left = 399
        Top = 0
        Width = 357
        Height = 280
        Align = alClient
        BorderColor = clGreen
        BorderWidth = 7
        Caption = ' '
        FlatColor = clNavy
        FlatColorAdjustment = 130
        GroupStyle = gsUnderline
        TabOrder = 0
        object AdvStringGrid2: TAdvStringGrid
          Left = 7
          Top = 23
          Width = 343
          Height = 250
          Cursor = crDefault
          Align = alClient
          ColCount = 8
          Ctl3D = True
          DefaultRowHeight = 21
          FixedColor = 15461336
          FixedCols = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goDrawFocusSelected, goRowSelect]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssVertical
          TabOrder = 0
          GridLineColor = 13487591
          OnCanEditCell = AdvStringGrid2CanEditCell
          OnCheckBoxClick = AdvStringGrid2CheckBoxClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          AutoNumAlign = True
          CellNode.ShowTree = False
          ColumnHeaders.Strings = (
            'No'
            'CD'
            '  '#47749'  '#52845
            ' '#49688#45817' / '#44277#51228#54637#47785
            ' '#44552' '#50529
            'G'
            #49440#53469)
          ControlLook.FixedGradientHoverFrom = clGray
          ControlLook.FixedGradientHoverTo = clWhite
          ControlLook.FixedGradientDownFrom = clGray
          ControlLook.FixedGradientDownTo = clSilver
          ControlLook.ControlStyle = csClassic
          ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
          ControlLook.DropDownHeader.Font.Color = clWindowText
          ControlLook.DropDownHeader.Font.Height = -11
          ControlLook.DropDownHeader.Font.Name = 'Tahoma'
          ControlLook.DropDownHeader.Font.Style = []
          ControlLook.DropDownHeader.Visible = True
          ControlLook.DropDownHeader.Buttons = <>
          ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
          ControlLook.DropDownFooter.Font.Color = clWindowText
          ControlLook.DropDownFooter.Font.Height = -11
          ControlLook.DropDownFooter.Font.Name = 'MS Sans Serif'
          ControlLook.DropDownFooter.Font.Style = []
          ControlLook.DropDownFooter.Visible = True
          ControlLook.DropDownFooter.Buttons = <>
          EnhRowColMove = False
          Filter = <>
          FilterDropDown.Font.Charset = DEFAULT_CHARSET
          FilterDropDown.Font.Color = clWindowText
          FilterDropDown.Font.Height = -11
          FilterDropDown.Font.Name = 'MS Sans Serif'
          FilterDropDown.Font.Style = []
          FilterDropDownClear = '(All)'
          FixedColWidth = 18
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -12
          FixedFont.Name = #44404#47548#52404
          FixedFont.Style = []
          FloatFormat = '%.2f'
          PrintSettings.DateFormat = 'dd/mm/yyyy'
          PrintSettings.Font.Charset = DEFAULT_CHARSET
          PrintSettings.Font.Color = clWindowText
          PrintSettings.Font.Height = -11
          PrintSettings.Font.Name = 'MS Sans Serif'
          PrintSettings.Font.Style = []
          PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
          PrintSettings.FixedFont.Color = clWindowText
          PrintSettings.FixedFont.Height = -11
          PrintSettings.FixedFont.Name = 'MS Sans Serif'
          PrintSettings.FixedFont.Style = []
          PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
          PrintSettings.HeaderFont.Color = clWindowText
          PrintSettings.HeaderFont.Height = -11
          PrintSettings.HeaderFont.Name = 'MS Sans Serif'
          PrintSettings.HeaderFont.Style = []
          PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
          PrintSettings.FooterFont.Color = clWindowText
          PrintSettings.FooterFont.Height = -11
          PrintSettings.FooterFont.Name = 'MS Sans Serif'
          PrintSettings.FooterFont.Style = []
          PrintSettings.Borders = pbNoborder
          PrintSettings.Centered = False
          PrintSettings.PageNumSep = '/'
          ScrollWidth = 16
          SearchFooter.FindNextCaption = 'Find &next'
          SearchFooter.FindPrevCaption = 'Find &previous'
          SearchFooter.Font.Charset = DEFAULT_CHARSET
          SearchFooter.Font.Color = clWindowText
          SearchFooter.Font.Height = -11
          SearchFooter.Font.Name = 'MS Sans Serif'
          SearchFooter.Font.Style = []
          SearchFooter.HighLightCaption = 'Highlight'
          SearchFooter.HintClose = 'Close'
          SearchFooter.HintFindNext = 'Find next occurence'
          SearchFooter.HintFindPrev = 'Find previous occurence'
          SearchFooter.HintHighlight = 'Highlight occurences'
          SearchFooter.MatchCaseCaption = 'Match case'
          SelectionTextColor = clWhite
          Version = '5.8.7.0'
          WordWrap = False
          ColWidths = (
            18
            18
            60
            106
            74
            19
            31
            64)
          RowHeights = (
            21
            21
            21
            21
            21
            21
            21
            21
            21
            21)
        end
        object RzPanel2: TRzPanel
          Left = 0
          Top = 0
          Width = 138
          Height = 22
          Caption = #49440#53469#49688#45817'/'#44277#51228' '#54637#47785
          Color = clHotLight
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
      end
      object Panel5: TPanel
        Left = 357
        Top = 0
        Width = 42
        Height = 280
        Align = alLeft
        TabOrder = 1
        object Label21: TLabel
          Left = 3
          Top = 8
          Width = 36
          Height = 12
          Caption = '['#44396#48516']'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 3
          Top = 28
          Width = 36
          Height = 12
          Caption = 'S:'#49688#45817
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label35: TLabel
          Left = 3
          Top = 44
          Width = 36
          Height = 12
          Caption = 'T:'#44277#51228
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object bbt_Insert: TGradRoundBtn
          left = 8
          top = 96
          width = 26
          height = 27
          Cursor = crHandPoint
          BeginColor = clWhite
          Bitmap.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5F8E61FAFB
            FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFD0E0D12C6E30427A45FFFFFFFFFFFFFFFFFFFFFFFF61BE6D
            5DB86858B16253A95C4DA15647994F4191493B884235803B3F884559A15E448B
            494B804DFFFFFFFFFFFFFFFFFF65C371A0D7A99CD5A598D3A194D09D90CE988B
            CB9387C98E82C6897EC3847AC18076BE7C458C4A548757FFFFFFFFFFFF68C774
            A5DAAEA2D8AB9ED6A79AD4A396D29F93CF9A8ECC9589CA9085C78B81C5877DC2
            824A9150538956FFFFFFFFFFFF68C77468C77465C37161BE6D5DB86858B16253
            A95C4DA15647994F4191495AA362559D5C559059FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF47944F5799
            5DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFF78B47EFBFCFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = bbt_InsertClick
        end
        object BitBtn1: TGradRoundBtn
          left = 8
          top = 128
          width = 26
          height = 27
          Cursor = crHandPoint
          BeginColor = clWhite
          Bitmap.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFDFB7AB580FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6DB67453A45BD7E9D8FFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            7BC58471BE7B7AC1835BAA6447994F4191493B884235803B2F78352A702F2569
            292163241D5E20FFFFFFFFFFFF89D1927BC8869CD5A598D3A194D09D90CE988B
            CB9387C98E82C6897EC3847AC18076BE7C72BD78216324FFFFFFFFFFFF88D391
            7FCC8AA2D8AB9ED6A79AD4A396D29F93CF9A8ECC9589CA9085C78B81C5877DC2
            8278C07E256929FFFFFFFFFFFFFFFFFF83D18D80CD8B7CC9875DB86858B16253
            A95C4DA15647994F4191493B884235803B2F78352A702FFFFFFFFFFFFFFFFFFF
            FFFFFF7DCF886AC575FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFEFC90D699FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = BitBtn1Click
        end
      end
      object RzGroupBox2: TRzGroupBox
        Left = 0
        Top = 0
        Width = 357
        Height = 280
        Align = alLeft
        BorderColor = clGreen
        BorderWidth = 7
        Caption = ' '
        FlatColor = clNavy
        FlatColorAdjustment = 130
        GroupStyle = gsUnderline
        TabOrder = 2
        object AdvStringGrid1: TAdvStringGrid
          Left = 7
          Top = 23
          Width = 343
          Height = 250
          Cursor = crDefault
          Align = alClient
          ColCount = 8
          Ctl3D = True
          DefaultRowHeight = 21
          FixedColor = 15461336
          FixedCols = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goDrawFocusSelected, goRowSelect]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssVertical
          TabOrder = 0
          GridLineColor = 13487591
          OnClickCell = AdvStringGrid1ClickCell
          OnCanEditCell = AdvStringGrid1CanEditCell
          OnCheckBoxClick = AdvStringGrid1CheckBoxClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          AutoNumAlign = True
          CellNode.ShowTree = False
          ColumnHeaders.Strings = (
            'No'
            'CD'
            '  '#47749'  '#52845
            ' '#49688#45817' / '#44277#51228#54637#47785
            ' '#44552' '#50529
            'G'
            #49440#53469)
          ControlLook.FixedGradientHoverFrom = clGray
          ControlLook.FixedGradientHoverTo = clWhite
          ControlLook.FixedGradientDownFrom = clGray
          ControlLook.FixedGradientDownTo = clSilver
          ControlLook.ControlStyle = csClassic
          ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
          ControlLook.DropDownHeader.Font.Color = clWindowText
          ControlLook.DropDownHeader.Font.Height = -11
          ControlLook.DropDownHeader.Font.Name = 'Tahoma'
          ControlLook.DropDownHeader.Font.Style = []
          ControlLook.DropDownHeader.Visible = True
          ControlLook.DropDownHeader.Buttons = <>
          ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
          ControlLook.DropDownFooter.Font.Color = clWindowText
          ControlLook.DropDownFooter.Font.Height = -11
          ControlLook.DropDownFooter.Font.Name = 'MS Sans Serif'
          ControlLook.DropDownFooter.Font.Style = []
          ControlLook.DropDownFooter.Visible = True
          ControlLook.DropDownFooter.Buttons = <>
          EnhRowColMove = False
          Filter = <>
          FilterDropDown.Font.Charset = DEFAULT_CHARSET
          FilterDropDown.Font.Color = clWindowText
          FilterDropDown.Font.Height = -11
          FilterDropDown.Font.Name = 'MS Sans Serif'
          FilterDropDown.Font.Style = []
          FilterDropDownClear = '(All)'
          FixedColWidth = 16
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -12
          FixedFont.Name = #44404#47548#52404
          FixedFont.Style = []
          FloatFormat = '%.2f'
          PrintSettings.DateFormat = 'dd/mm/yyyy'
          PrintSettings.Font.Charset = DEFAULT_CHARSET
          PrintSettings.Font.Color = clWindowText
          PrintSettings.Font.Height = -11
          PrintSettings.Font.Name = 'MS Sans Serif'
          PrintSettings.Font.Style = []
          PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
          PrintSettings.FixedFont.Color = clWindowText
          PrintSettings.FixedFont.Height = -11
          PrintSettings.FixedFont.Name = 'MS Sans Serif'
          PrintSettings.FixedFont.Style = []
          PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
          PrintSettings.HeaderFont.Color = clWindowText
          PrintSettings.HeaderFont.Height = -11
          PrintSettings.HeaderFont.Name = 'MS Sans Serif'
          PrintSettings.HeaderFont.Style = []
          PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
          PrintSettings.FooterFont.Color = clWindowText
          PrintSettings.FooterFont.Height = -11
          PrintSettings.FooterFont.Name = 'MS Sans Serif'
          PrintSettings.FooterFont.Style = []
          PrintSettings.Borders = pbNoborder
          PrintSettings.Centered = False
          PrintSettings.PageNumSep = '/'
          ScrollWidth = 16
          SearchFooter.FindNextCaption = 'Find &next'
          SearchFooter.FindPrevCaption = 'Find &previous'
          SearchFooter.Font.Charset = DEFAULT_CHARSET
          SearchFooter.Font.Color = clWindowText
          SearchFooter.Font.Height = -11
          SearchFooter.Font.Name = 'MS Sans Serif'
          SearchFooter.Font.Style = []
          SearchFooter.HighLightCaption = 'Highlight'
          SearchFooter.HintClose = 'Close'
          SearchFooter.HintFindNext = 'Find next occurence'
          SearchFooter.HintFindPrev = 'Find previous occurence'
          SearchFooter.HintHighlight = 'Highlight occurences'
          SearchFooter.MatchCaseCaption = 'Match case'
          SelectionTextColor = clWhite
          Version = '5.8.7.0'
          WordWrap = False
          ColWidths = (
            16
            18
            66
            115
            78
            13
            28
            64)
          RowHeights = (
            21
            21
            21
            21
            21
            21
            21
            21
            21
            21)
        end
      end
      object RzPanel1: TRzPanel
        Left = 0
        Top = 0
        Width = 104
        Height = 22
        Caption = ' '#49688#45817'/'#44277#51228#54637#47785' '
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
    end
  end
  object RzPanel6: TRzPanel
    Left = 760
    Top = 178
    Width = 231
    Height = 523
    Align = alRight
    BorderWidth = 7
    TabOrder = 3
    object RzGroupBox6: TRzGroupBox
      Left = 9
      Top = 9
      Width = 214
      Height = 505
      Align = alLeft
      BorderColor = clGreen
      BorderWidth = 7
      Caption = ' '
      FlatColor = clNavy
      FlatColorAdjustment = 130
      TabOrder = 0
      object Label64: TLabel
        Left = 2
        Top = 152
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51221#49328#50696#52824#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label8: TLabel
        Left = 2
        Top = 181
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44148#44053#48372#54744#51613#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label26: TLabel
        Left = 2
        Top = 311
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44553#50668#51648#44553#53685#51109'1'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label31: TLabel
        Left = 2
        Top = 288
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44553#50668#51648#44553#51008#54665'1'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 2
        Top = 356
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #53748#51649#50672#44552#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 2
        Top = 402
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #45800#53748#48372#54744#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 2
        Top = 203
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44397#48124#50672#44552#44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label33: TLabel
        Left = 2
        Top = 380
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #45800#53748#48372#54744#54924#49324
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label51: TLabel
        Left = 2
        Top = 107
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44592#53440#44277#51228#44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label52: TLabel
        Left = 2
        Top = 130
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #49373#55092#44277#51228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label23: TLabel
        Left = 2
        Top = 85
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44592#53440#51648#44553
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label30: TLabel
        Left = 2
        Top = 334
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #53748#51649#50672#44552#44032#51077
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label40: TLabel
        Left = 2
        Top = 41
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #49345#50668#49688#45817
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label39: TLabel
        Left = 2
        Top = 226
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44148#44053#48372#54744#44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object bbt_CareCal: TGradRoundBtn
        left = 2
        top = 429
        width = 152
        height = 25
        BeginColor = clWhite
        Bitmap.Data = {
          AA040000424DAA04000000000000360000002800000014000000130000000100
          1800000000007404000000000000000000000000000000000000DFDFDFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFDFDFDFBFBFBFBFBFBF00
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000BFBFBFBFBFBFBFBFBFBFBFBFDFDFDFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBF7F7F7F0000000000000000000000000000000000007F7F7FBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFDFDFDFBFBFBF000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00BFBFBFBFBFBFBFBFBFDFDFDFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000
          BFBFBFBFBFBFDFDFDFBFBFBFBFBFBFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFF000000BFBFBFBF
          BFBFDFDFDFBFBFBFBFBFBFFFFFFF7F0000FF0000FF0000FF00007F007FFF0000
          FF0000FF0000FF0000FF0000FF0000BFBFBFFFFFFF000000BFBFBFBFBFBFDFDF
          DFBFBFBFBFBFBFFFFFFF7F0000FF0000FF00007F007F00FFFF7F007FFF0000FF
          0000FF0000FF0000FF0000BFBFBFFFFFFF000000BFBFBFBFBFBFDFDFDFBFBFBF
          BFBFBFFFFFFF7F00007F7F007F7F0000FFFF7F007F7F7F0000FFFF7F7F007F7F
          007F7F007F7F00BFBFBFFFFFFF000000BFBFBFBFBFBFDFDFDFBFBFBFBFBFBFFF
          FFFF7F00007F7F007F7F007F7F007F7F007F7F0000FFFF00FFFF7F7F007F7F00
          7F7F00BFBFBFFFFFFF000000BFBFBFBFBFBFDFDFDFBFBFBFBFBFBFFFFFFF7F00
          007F7F007F7F007F7F007F7F007F007F00FFFF7F7F007F7F007F7F007F007FBF
          BFBFFFFFFF000000BFBFBFBFBFBFDFDFDFBFBFBFBFBFBFFFFFFF7F00007F7F00
          7F7F007F7F007F7F0000FFFF00FFFF7F7F007F7F0000FFFF00FFFF7F007FFFFF
          FF000000BFBFBFBFBFBFDFDFDFBFBFBFBFBFBFFFFFFF7F00007F7F007F7F007F
          7F007F7F007F7F0000FFFF7F7F007F7F0000FFFF00FFFF00FFFF7F007F000000
          BFBFBFBFBFBFDFDFDFBFBFBFBFBFBFFFFFFF7F00007F7F007F7F007F7F007F7F
          007F7F007F7F0000FFFF7F007F00FFFF7F007F00FFFF00FFFF000000BFBFBFBF
          BFBFDFDFDFBFBFBFBFBFBFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F00FFFF00FFFF00FFFF7F007FBFBFBF00FFFF000000BFBFBFBFBFBFDFDF
          DFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF00FFFF00FFFF7F007FFFFFFFFFFFFF000000BFBFBFBFBFBFDFDFDFBFBFBF
          0000000000000000000000000000000000000000000000000000000000000000
          0000FFFF7F007F000000000000BFBFBFBFBFBFBFBFBFDFDFDFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
          DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
          DFDFDFDFDFDFDFDFDFDFDFDFDFDF}
        Caption = '   '#44148#44053#48372#54744#44552#50529#44228#49328
        HighLightLineColor = clWhite
        ShadowLineColor = clBlack
        EndColor = 12961221
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        GradType = gtVert
        ImageIndex = 0
        RoundDegree = 3
        TextOffSetX = 0
        MouseInBeginColor = clWhite
        MouseInEndColor = 9803157
        Visible = False
      end
      object Label3: TLabel
        Left = 2
        Top = 249
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51109#44592#50836#50577#48372#54744
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label61: TLabel
        Left = 3
        Top = 63
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48372#44148#49688#45817
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label63: TLabel
        Left = 2
        Top = 476
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44553#50668' '#47749#49464#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label65: TLabel
        Left = 2
        Top = 20
        Width = 86
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48708#44284#49464
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dbed_Deposit: TDBEdit
        Left = 93
        Top = 148
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'DEPOSIT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 0
        Visible = False
      end
      object dbed_Careins_No: TDBEdit
        Left = 93
        Top = 177
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'CAREINS_NO'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 1
      end
      object dbed_Py_Book_1: TDBEdit
        Left = 93
        Top = 307
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'PY_BOOK_1'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 17
        ParentFont = False
        TabOrder = 7
      end
      object dblcbx_Bank1: TDBLookupComboBox
        Left = 128
        Top = 284
        Width = 79
        Height = 20
        DataField = 'PY_BNK_CD1'
        DataSource = DS1
        DropDownRows = 10
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ListSource = GBDMS.DS_Bank1
        ParentFont = False
        TabOrder = 6
        TabStop = False
      end
      object dbed_RinSuNo: TDBEdit
        Left = 93
        Top = 398
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'RINSU_NO'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 8
      end
      object dblcbx_Rinsu_Cp: TDBLookupComboBox
        Left = 128
        Top = 375
        Width = 79
        Height = 20
        DataField = 'RINSU_CP'
        DataSource = DS1
        DropDownRows = 10
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ListSource = GBDMS.DS_Bank1
        ParentFont = False
        TabOrder = 9
        TabStop = False
      end
      object dbed_Npen_Mony: TDBEdit
        Left = 93
        Top = 199
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'NPEN_MONY'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 2
      end
      object dbed_Oth_D_Mn_1: TDBEdit
        Left = 93
        Top = 103
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'OTH_D_MN1'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 10
      end
      object dbed_Oth_D_Mn_2: TDBEdit
        Left = 93
        Top = 126
        Width = 114
        Height = 20
        Cursor = crIBeam
        Color = clMenu
        DataField = 'OTH_D_MN2'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        ReadOnly = True
        TabOrder = 11
      end
      object dbed_Oth_Py1: TDBEdit
        Left = 93
        Top = 81
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'OTH_PY2'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 12
      end
      object dbed_Ret_Pno: TDBEdit
        Left = 93
        Top = 352
        Width = 114
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'RET_PNO'
        DataSource = DS_Retn
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 13
      end
      object dbed_Lu_Bnk_Nm: TDBEdit
        Left = 93
        Top = 330
        Width = 114
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'Lu_Bnk_Nm'
        DataSource = DS_Retn
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 14
      end
      object dbEditBnk_cd1: TDBEdit
        Left = 93
        Top = 284
        Width = 35
        Height = 20
        Cursor = crIBeam
        DataField = 'PY_BNK_CD1'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 5
      end
      object dbEditrisu_cp: TDBEdit
        Left = 93
        Top = 376
        Width = 35
        Height = 20
        Cursor = crIBeam
        DataField = 'RINSU_CP'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 15
      end
      object DBEdit2: TDBEdit
        Left = 93
        Top = 37
        Width = 114
        Height = 20
        Cursor = crIBeam
        Color = clMenu
        DataField = 'BBNS_ALW'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        ReadOnly = True
        TabOrder = 16
      end
      object DBEdit5: TDBEdit
        Left = 93
        Top = 222
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'SPARE_2'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 3
      end
      object Edit_Care: TEdit
        Left = 125
        Top = 433
        Width = 71
        Height = 21
        Cursor = crIBeam
        CharCase = ecUpperCase
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 17
        Visible = False
      end
      object DBEdit4: TDBEdit
        Left = 93
        Top = 245
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'SPARE_1'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 4
      end
      object DBEdit6: TDBEdit
        Left = 93
        Top = 59
        Width = 114
        Height = 20
        Cursor = crIBeam
        Color = clMenu
        DataField = 'WOBO_MN'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        ReadOnly = True
        TabOrder = 18
      end
      object et_email: TEdit
        Left = 91
        Top = 471
        Width = 113
        Height = 20
        ImeName = 'Microsoft Office IME 2007'
        TabOrder = 19
      end
      object dbed_EXEMPT: TDBEdit
        Left = 93
        Top = 14
        Width = 114
        Height = 20
        Cursor = crIBeam
        DataField = 'EXEMPT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 12
        ParentFont = False
        TabOrder = 20
      end
    end
    object RzPanel7: TRzPanel
      Left = -1
      Top = 0
      Width = 104
      Height = 22
      Caption = #44592#53440
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel8: TPanel
    Left = 0
    Top = 0
    Width = 991
    Height = 178
    Align = alTop
    BevelOuter = bvNone
    BorderWidth = 3
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 3
      Top = 142
      Width = 985
      Height = 32
      Align = alTop
      Color = clBtnFace
      ParentColor = False
      TabOrder = 2
      object Label57: TLabel
        Left = 350
        Top = 12
        Width = 163
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #45796#51088#45376' '#49688'(20'#49464#51060#54616' '#51088#45376#49688')'
      end
      object Label59: TLabel
        Left = 124
        Top = 12
        Width = 173
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44277#51228#45824#49345' '#44032#51313' '#49688'('#48376#51064#54252#54632') '
      end
      object Label62: TLabel
        Left = 803
        Top = 12
        Width = 126
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48176#50864#51088'('#49464#44552#50857')'
        Visible = False
      end
      object Label4: TLabel
        Left = 665
        Top = 12
        Width = 117
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44032#51313#49688#45817#51201#50857
        Visible = False
      end
      object Label5: TLabel
        Left = 961
        Top = 12
        Width = 14
        Height = 12
        AutoSize = False
        Caption = #47749
        Visible = False
      end
      object Label22: TLabel
        Left = 336
        Top = 12
        Width = 14
        Height = 12
        AutoSize = False
        Caption = #47749
      end
      object Label49: TLabel
        Left = 545
        Top = 12
        Width = 14
        Height = 12
        AutoSize = False
        Caption = #47749
      end
      object Label50: TLabel
        Left = 814
        Top = 12
        Width = 14
        Height = 12
        AutoSize = False
        Caption = #47749
        Visible = False
      end
      object Label90: TLabel
        Left = 9
        Top = 12
        Width = 112
        Height = 12
        Caption = #44036#51060#49464#50529' '#51201#50857' '#54980' '
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBEdit9: TDBEdit
        Left = 515
        Top = 8
        Width = 28
        Height = 20
        Cursor = crIBeam
        DataField = 'ROLD_SPRT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        ParentFont = False
        TabOrder = 2
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object DBEdit10: TDBEdit
        Left = 306
        Top = 8
        Width = 28
        Height = 20
        Cursor = crIBeam
        DataField = 'SPRT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object DBEdit14: TDBEdit
        Left = 931
        Top = 8
        Width = 28
        Height = 20
        Cursor = crIBeam
        DataField = 'SPSE'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 1
        ParentFont = False
        TabOrder = 0
        Visible = False
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object nedtFamilyCnt: TNumEdit
        Left = 784
        Top = 8
        Width = 28
        Height = 20
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clSilver
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
        Text = '  0'
        Visible = False
        DisplayFormat = '#,##0'
        ErrorMessage = '[No Text]'
      end
    end
    object gbx_Main: TGroupBox
      Left = 3
      Top = 64
      Width = 985
      Height = 78
      Align = alTop
      Color = clBtnFace
      ParentColor = False
      TabOrder = 1
      object Label10: TLabel
        Left = 3
        Top = 14
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51649#51333
      end
      object Label11: TLabel
        Left = 3
        Top = 35
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51649#44553
      end
      object Label12: TLabel
        Left = 3
        Top = 56
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48376#48393
      end
      object Label13: TLabel
        Left = 250
        Top = 35
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #54788#51116#51649#52293
      end
      object Label16: TLabel
        Left = 483
        Top = 14
        Width = 85
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #52293#51076#54924#44228#45800#50948
      end
      object Label14: TLabel
        Left = 466
        Top = 56
        Width = 77
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44032#51313'('#49688#45817#50857')'
        Visible = False
      end
      object Label25: TLabel
        Left = 357
        Top = 56
        Width = 73
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44032#51313'('#49464#44552#50857')'
        Visible = False
      end
      object Label29: TLabel
        Left = 733
        Top = 56
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51204#44060#51064#48264#54840
      end
      object Label18: TLabel
        Left = 183
        Top = 56
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #50672#48393#44592#51456#50900
        Visible = False
      end
      object Label2: TLabel
        Left = 275
        Top = 56
        Width = 46
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48176#50864#51088
        Visible = False
      end
      object Label34: TLabel
        Left = 250
        Top = 14
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #54028#53944#44396#48516
      end
      object Label20: TLabel
        Left = 756
        Top = 14
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #53748#51649#51068#51088
      end
      object Label80: TLabel
        Left = 632
        Top = 56
        Width = 60
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #52292#47924#44148#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
      end
      object Label28: TLabel
        Left = 508
        Top = 35
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51649#47924
      end
      object lb_JobNm: TLabel
        Left = 336
        Top = 10
        Width = 83
        Height = 20
        AutoSize = False
        Caption = 'lb_JobNm'
        Color = clMenu
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Transparent = True
        Layout = tlCenter
      end
      object Label58: TLabel
        Left = 756
        Top = 35
        Width = 60
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51473#44036#51221#49328
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label53: TLabel
        Left = 857
        Top = 55
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44228#50557#49884#44036
      end
      object dblcbx_Posrk_Cd: TDBLookupComboBox
        Left = 116
        Top = 31
        Width = 128
        Height = 20
        Color = clMenu
        DataField = 'POSRK_CD'
        DataSource = DS1
        DropDownRows = 25
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource007
        ParentFont = False
        ReadOnly = True
        TabOrder = 8
        TabStop = False
        OnClick = DBLcbxClick
        OnEnter = DBLcbxEnter
      end
      object cbx_DutyNm: TComboBox
        Left = 363
        Top = 31
        Width = 128
        Height = 20
        DropDownCount = 15
        Enabled = False
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 15
        TabStop = False
        OnCloseUp = cbx_DutyNmCloseUp
        OnKeyPress = cbx_DutyNmKeyPress
      end
      object dblcbx_Jobtype_Cd: TDBLookupComboBox
        Left = 116
        Top = 10
        Width = 128
        Height = 20
        Color = clMenu
        DataField = 'JOBTYPE_CD'
        DataSource = DS1
        DropDownRows = 25
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource005
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TabStop = False
        OnClick = dblcbx_Jobtype_CdClick
        OnEnter = DBLcbxEnter
        OnKeyDown = dblcbx_Jobtype_CdKeyDown
      end
      object dblcbx_Cu_Duty_Cd: TDBLookupComboBox
        Left = 363
        Top = 31
        Width = 128
        Height = 20
        Color = clMenu
        DataField = 'CU_DUTY_CD'
        DataSource = DS1
        DropDownRows = 25
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource008
        ParentFont = False
        ReadOnly = True
        TabOrder = 17
        OnClick = DBLcbxClick
        OnEnter = DBLcbxEnter
        OnKeyDown = DBLcbxKeyDown
      end
      object dbEdit_Cu_Duty_Cd: TDBEdit
        Left = 312
        Top = 31
        Width = 50
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'CU_DUTY_CD'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
        OnChange = dbEdit_Cu_Duty_CdChange
        OnEnter = dbEdit_Cu_Duty_CdEnter
        OnExit = DBEditExit
      end
      object dbed_Ret_Dt: TDBEdit
        Left = 818
        Top = 10
        Width = 80
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'RET_DT'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ParentShowHint = False
        ReadOnly = True
        ShowHint = True
        TabOrder = 9
        OnEnter = dbed_Ret_DtEnter
        OnExit = DBEditExit
      end
      object dbed_Sprt: TDBEdit
        Left = 545
        Top = 52
        Width = 28
        Height = 20
        Cursor = crIBeam
        DataField = 'SPRT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        ParentFont = False
        TabOrder = 7
        Visible = False
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbed_Dtax_Sprt: TDBEdit
        Left = 432
        Top = 52
        Width = 28
        Height = 20
        Cursor = crIBeam
        DataField = 'DTAX_SPRT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 6
        Visible = False
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbed_Oldid: TDBEdit
        Left = 795
        Top = 52
        Width = 49
        Height = 20
        TabStop = False
        DataField = 'OLD_ID'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 10
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbed_Pystep_Dt: TDBEdit
        Left = 245
        Top = 52
        Width = 71
        Height = 20
        DataField = 'PYSTEP_DT'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 4
        Visible = False
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbed_Jobtype1_Cd: TDBEdit
        Left = 312
        Top = 10
        Width = 23
        Height = 20
        Hint = #49688#51221#48520#44032'!'
        TabStop = False
        Color = clMenu
        DataField = 'JOBTYPE1_CD'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 11
        OnChange = dbed_Jobtype1_CdChange
      end
      object dbed_Spse: TDBEdit
        Left = 323
        Top = 52
        Width = 28
        Height = 20
        Cursor = crIBeam
        DataField = 'SPSE'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        ParentFont = False
        TabOrder = 5
        Visible = False
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbed_Debt_Cnt: TDBEdit
        Left = 694
        Top = 52
        Width = 27
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'CNT'
        DataSource = DS_Debt
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 12
      end
      object dbed_Job_Cd: TDBEdit
        Left = 570
        Top = 31
        Width = 50
        Height = 20
        Cursor = crIBeam
        TabStop = False
        Color = clMenu
        DataField = 'JOB_CD'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 13
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbed_Mid_Ret_Dt: TDBEdit
        Left = 818
        Top = 31
        Width = 80
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'RET_M_NY'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ParentShowHint = False
        ReadOnly = True
        ShowHint = True
        TabOrder = 14
        OnEnter = dbed_Ret_DtEnter
        OnExit = DBEditExit
      end
      object dbEditJobType: TDBEdit
        Left = 65
        Top = 10
        Width = 50
        Height = 20
        Color = clMenu
        DataField = 'JOBTYPE_CD'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbeditPoskcd: TDBEdit
        Left = 65
        Top = 31
        Width = 50
        Height = 20
        Color = clMenu
        DataField = 'POSRK_CD'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object dbeditcost_unt_cd: TDBEdit
        Left = 570
        Top = 10
        Width = 50
        Height = 20
        Cursor = crIBeam
        TabStop = False
        Color = clMenu
        DataField = 'COST_UNT_CD'
        DataSource = DS1
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        ParentFont = False
        ReadOnly = True
        TabOrder = 16
        OnExit = DBEditExit
      end
      object DBLookupComboBox1: TDBLookupComboBox
        Left = 621
        Top = 10
        Width = 128
        Height = 20
        Color = clMenu
        DataField = 'COST_UNT_CD'
        DataSource = DS1
        DropDownRows = 25
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource098
        ParentFont = False
        ReadOnly = True
        TabOrder = 18
        TabStop = False
        OnClick = DBLookupComboBox1Click
        OnEnter = DBLcbxEnter
        OnKeyDown = DBLookupComboBox1KeyDown
      end
      object DBLookupComboBox2: TDBLookupComboBox
        Left = 621
        Top = 31
        Width = 128
        Height = 20
        Color = clMenu
        DataField = 'JOB_CD'
        DataSource = DS1
        DropDownRows = 25
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource009
        ParentFont = False
        ReadOnly = True
        TabOrder = 19
        TabStop = False
        OnClick = DBLcbxClick
        OnEnter = DBLcbxEnter
      end
      object DBEdit7: TDBEdit
        Left = 919
        Top = 52
        Width = 49
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'PTM_WKTM'
        DataSource = DS_Insa
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 20
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object DBEdit8: TDBEdit
        Left = 900
        Top = 31
        Width = 68
        Height = 20
        TabStop = False
        Color = clMenu
        DataField = 'RET_M_NY2'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ParentShowHint = False
        ReadOnly = True
        ShowHint = True
        TabOrder = 21
        OnEnter = dbed_Ret_DtEnter
        OnExit = DBEditExit
      end
      object nedtAnSal: TNumEdit
        Left = 65
        Top = 52
        Width = 112
        Height = 20
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clSilver
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        TabOrder = 22
        Text = '                0'
        DisplayFormat = '#,##0'
        ErrorMessage = '[No Text]'
      end
    end
    object gbx_Condition: TGroupBox
      Left = 3
      Top = 3
      Width = 985
      Height = 61
      Align = alTop
      Color = clBtnFace
      ParentColor = False
      TabOrder = 0
      object Label85: TLabel
        Left = 3
        Top = 17
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44060#51064#48264#54840
      end
      object Label84: TLabel
        Left = 191
        Top = 27
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51452#48124#48264#54840
      end
      object Label19: TLabel
        Left = 388
        Top = 27
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51077#49324#51068#51088
      end
      object sbt_1111: TSpeedButton
        Left = 562
        Top = 17
        Width = 36
        Height = 35
        Flat = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Glyph.Data = {
          76020000424D7602000000000000760000002800000020000000200000000100
          0400000000000002000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
          000000000000000000000FFFFFFFFFF0FFF11FFF0FFFFFFFFFF00FFFFFFFFFF0
          FFF11FFF00FFFFFFFF060FF8F8FFFF0FFF1111FFF0FFFFFFF066600FFFFFFF0F
          FF33333FF0FFFFFF066666600FFFF0FF33BFB7B3FF0FFF0066666666600FF0F3
          3BFBFB7B3B0F0066666666666660F03FBFB333B7B3006666666666666666003B
          FB13131B7B36666666666666666663BFBFBFBFBFB736666666666666666603FB
          FBF8037BFB7366666666666666607FBFB7BFFF3FB7B7666666666666666FFBFF
          FB7BF77BFB7B36666666666666B0BFBFBFBFF3BFBFB7366666666666660B7BFB
          FBFBFB7BFB7B76666666666666BFBFB340BFF3B40FB730666666666666B07B0B
          833BFB33337B7066666666666600B7B0808FBF8000B730666666666666000BFB
          FFFBFBFBFB7B006666666666660000BFFFBFBFBFB7B0006666666666660000BB
          FBFBFBFBFB000066666666666600000FFFBF000000080066666666666600000B
          FB00000000800066666666666660000000000000080006666666666666600000
          0F00000000000666666666666666000070000000000066666666666666666000
          0000000000066666666666666666660000000000006666666666666666666666
          0000000066666666666666666666666666666666666666666666666666666666
          6666666666666666666666666666666666666666666666666666}
        Layout = blGlyphTop
        ParentFont = False
        Spacing = 1
        OnClick = sbt_1111Click
      end
      object Label9: TLabel
        Left = 3
        Top = 38
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #49457'    '#47749
      end
      object bbt_Query: TGradRoundBtn
        left = 627
        top = 22
        width = 85
        height = 27
        BeginColor = clWhite
        Bitmap.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F4F994A9
          CBF9FAFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFB6C7E0335CA54880B94B73B3EFF2F8FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8C9E15184BC7DB5D77FB5
          D65691C34572B1F5F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFB9CBE2588EC18FC5DFA0D3E793C7E0619BC9466197F7F9FCFFFFFFFFFFFF
          D8E5F183ABD15A8FC14D87BE4C85BD5286BB4C81BB87BFDBA3D5E8A5D7E980BB
          DA3F65ACEDF1F7FFFFFFFFFFFFB9D1E6609AC86FA0CAA6C3DEE2EBF4E2EBF4A4
          BEDC538DC179B4D699CCE38DC4DE4F83BCEDF1F8FFFFFFFFFFFFD9E7F2659FCA
          A3C4DEFEFBF9FCF8F3FBF5EFFBF5EFFCF8F4FEFCFA5894C46FABD24073BEBBCD
          E3FFFFFFFFFFFFFFFFFF8BB9D876AAD1FDFBF9FBF5EFFAF4ECFAF4ECFAF4EDFA
          F4EDFBF6F0FEFCFA4F85BB6B95C5FFFFFFFFFFFFFFFFFFFFFFFF68A7CDACCCE4
          FCF7F1FAF3EBFAF3EBFAF3EBFAF4ECFAF4ECFAF4EDFCF8F3A5BFDC5589BEFFFF
          FFFFFFFFFFFFFFFFFFFF62A6CDE4EFF6FAF3ECFAF2EAFAF2EAFAF3EBFAF3EBFA
          F3ECFAF4ECFBF5EFE2EBF44D87BEFFFFFFFFFFFFFFFFFFFFFFFF63A8CFE5EFF7
          FAF3EBFAF2E9FAF2EAFAF2EAFAF3EBFAF3EBFAF3ECFBF5EEE2EBF4508BBFFFFF
          FFFFFFFFFFFFFFFFFFFF6CADD2AED1E6FBF6F0F9F1E8F9F2E9FAF2E9FAF2EAFA
          F3EBFAF3EBFCF7F2A7C4DF5B92C3FFFFFFFFFFFFFFFFFFFFFFFF91C2DD7DB6D7
          FDFAF7FAF3EBF9F1E8F9F2E9FAF2E9FAF2EAFBF5EEFDFBF971A4CD84AED2FFFF
          FFFFFFFFFFFFFFFFFFFFDCECF470B0D4A9CFE5FDFAF7FBF5EFFAF2EAFAF3EBFB
          F6F1FDFBF9A3C5DF639BC9D8E6F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFDCEC
          70B0D47DB7D7AFD1E6E5F0F7E4EFF6ACCEE477ADD267A1CCBAD3E7FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCECF491C3DD6DAED265A9CF63A7CE6A
          A8D08CBBD9DAE8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        Caption = ' '#51312#54924
        HighLightLineColor = clWhite
        ShadowLineColor = clBlack
        EndColor = 12961221
        GradType = gtVert
        ImageIndex = 0
        RoundDegree = 3
        TextOffSetX = 0
        MouseInBeginColor = clWhite
        MouseInEndColor = 9803157
        OnClick = bbt_QueryClick
      end
      object bbt_Save: TGradRoundBtn
        left = 711
        top = 22
        width = 85
        height = 27
        BeginColor = clWhite
        Bitmap.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFCA8A61C38458D38B68E18F70DC8D6CDA8B6DD78A
          6ECD8B6CAB6D44A65F2EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC68355EF
          CEBADDFFFF87EEC7A2F4D7A2F6D78CEEC7E0FFFFDDA285AB6A3EDFB493D59D74
          D19668CE9263CB8E5EC98A5BC37F51EFB69AEAF3E851BF846FC99871C99954BF
          84E4F4E9DD9C7BAA693AD7A175F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEC48154EA
          B697F3F3EAEDF1E6EFF1E6EFF0E6EDF1E5F3F5EDD59C79B07044D9A47AF9F3EE
          EBD2BEFFFFFFEBD3BFFFFFFFC98B61E6B592E2A781E1A781DEA37DDCA17BDB9F
          79D99E77D49A73BB7E57DDA87EF9F3EFEBD0BAEBD0BBEBD0BBEBD0BBCA8D65EA
          B899DDA57EDDA680DBA37CD9A07AD9A079D89F78D89E78BF845DDFAA82F9F3EF
          EACEB7FFFFFFEBD0BBFFFFFFC8885DEFBFA1FDFCFAFEFCFBFEFDFDFEFDFCFDFB
          FAFDFCFBDDA885C17F53E1AE87FAF4F0EACBB2EACCB3EACCB3EACCB3C7865BEF
          C09EFFFFFFCC936EFFFFFFFFFFFFFFFBF7FFF8F1E4AF8CC78A61E3B18CFAF6F1
          EAC9AEFFFFFFEAC9B0FFFFFFCC8D65F3CDB0FFFFFFE3C7B3FFFFFFFFFFFFFFFF
          FFFFFFFFEABFA1C98960E5B48FFAF6F2E9C6AAE9C6ACEAC7ACE9C7ADD4976ED4
          9E7BD09871D6A482CD8E68CD9069D09A75D19973C88B62EEDCD0E7B794FBF7F4
          E9C3A6FFFFFFE8C4A9FFFFFFFFFFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1
          EBCB8F5FFFFFFFFFFFFFE9BA98FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9
          C3A6E9C3A6E9C3A6E9C3A6E9C3A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7
          F4D1976AFFFFFFFFFFFFECBF9EFBF7F49CD5A598D3A194D09D90CE988BCB9387
          C98E82C6897EC3847AC18076BE7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4
          FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7
          F4D8A378FFFFFFFFFFFFF7E1D2F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6
          B590E4B28CE2AF88E0AC84DDA980DCA57DE2B696FFFFFFFFFFFF}
        Caption = ' '#51200#51109
        HighLightLineColor = clWhite
        ShadowLineColor = clBlack
        EndColor = 12961221
        GradType = gtVert
        ImageIndex = 0
        RoundDegree = 3
        TextOffSetX = 0
        MouseInBeginColor = clWhite
        MouseInEndColor = 9803157
        OnClick = bbt_SaveClick
      end
      object bbt_Delete: TGradRoundBtn
        left = 796
        top = 22
        width = 85
        height = 27
        BeginColor = clWhite
        Bitmap.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF95B0E3235CC20543
          BC1F59C186A6DDFFFFFFFFFFFFDFB493D59D74D19668CE9263CB8E5EC98A5BC7
          8756C384526E6D8B2765C72177E60579EA0164DD064EBC86A6DDFFFFFFD7A175
          F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEF1E4DBF0E2D81D56BC639DF4187FFF0076
          F80076EE0368E11E59C0FFFFFFD9A47AF9F3EEEBD2BEFFFFFFEBD3BFFFFFFFFF
          FFFFFFFFFF0543BCAECDFEFFFFFFFFFFFFFFFFFF187FEF0543BCFFFFFFDDA87E
          F9F3EFEBD0BAEBD0BBEBD0BBEBD0BBEBD0BBEBD1BD2256B88DB5F64D92FF1177
          FF2186FF408AEB245CC2FFFFFFDFAA82F9F3EFEACEB7FFFFFFEBD0BBFFFFFFFF
          FFFFFFFFFF8B97BF3D76D28DB5F7B8D6FE72A8F52F6BCA94AFE2FFFFFFE1AE87
          FAF4F0EACBB2EACCB3EACCB3EACCB3EACCB3EACEB7E8C7AC8993B7285BBE0543
          BC1E57BD696784FFFFFFFFFFFFE3B18CFAF6F1EAC9AEFFFFFFEAC9B0FFFFFFFF
          FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF1E5DBC68655FFFFFFFFFFFFE5B48F
          FAF6F2E9C6AAE9C6ACEAC7ACE9C7ADE9C9AEE9C9B0E8C7ACE9C9B0E8C8B0E8CC
          B5F2E7DEC88A59FFFFFFFFFFFFE7B794FBF7F4E9C3A6FFFFFFE8C4A9FFFFFFFF
          FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1EBCB8F5FFFFFFFFFFFFFE9BA98
          FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3
          A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7F4D1976AFFFFFFFFFFFFECBF9E
          FBF7F49CD5A598D3A194D09D90CE988BCB9387C98E82C6897EC3847AC18076BE
          7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FB
          F7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4D8A378FFFFFFFFFFFFF7E1D2
          F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6B590E4B28CE2AF88E0AC84DDA9
          80DCA57DE2B696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        Caption = ' '#49325#51228
        HighLightLineColor = clWhite
        ShadowLineColor = clBlack
        EndColor = 12961221
        GradType = gtVert
        ImageIndex = 0
        RoundDegree = 3
        TextOffSetX = 0
        MouseInBeginColor = clWhite
        MouseInEndColor = 9803157
        OnClick = bbt_DeleteClick
      end
      object bbt_Exit: TGradRoundBtn
        left = 881
        top = 22
        width = 85
        height = 27
        BeginColor = clWhite
        Bitmap.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
          C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
          474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
          585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
          D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
          A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
          606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
          C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
          A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
          84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
          D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
          904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
          91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
          D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
          9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
          7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
          DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
          9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
          7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
          E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
          7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
          D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
        Caption = ' '#45803#44592
        HighLightLineColor = clWhite
        ShadowLineColor = clBlack
        EndColor = 12961221
        GradType = gtVert
        ImageIndex = 0
        RoundDegree = 3
        TextOffSetX = 0
        MouseInBeginColor = clWhite
        MouseInEndColor = 9803157
        OnClick = bbt_ExitClick
      end
      object dbed_Nm: TDBEdit
        Left = 65
        Top = 34
        Width = 72
        Height = 20
        Cursor = crIBeam
        Hint = 'DATA '#49457#47749
        TabStop = False
        DataField = 'NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        Visible = False
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object ed_Nm: TEdit
        Left = 65
        Top = 34
        Width = 72
        Height = 20
        Cursor = crIBeam
        Hint = #51312#54924#50857' '#49457#47749
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
        OnEnter = ed_NmEnter
        OnKeyPress = ed_NmKeyPress
      end
      object ed_Id: TEdit
        Left = 65
        Top = 13
        Width = 72
        Height = 20
        Cursor = crIBeam
        CharCase = ecUpperCase
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        ParentFont = False
        TabOrder = 0
        OnChange = ed_IdChange
        OnExit = ed_IdExit
        OnKeyDown = ed_IdKeyDown
      end
      object dbed_Inhospid: TDBEdit
        Left = 450
        Top = 23
        Width = 79
        Height = 20
        Cursor = crIBeam
        TabStop = False
        DataField = 'IN_HOSPI_DT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 4
        OnEnter = dbed_InhospidEnter
        OnExit = DBEditExit
      end
      object dbed_Ssn: TDBEdit
        Left = 253
        Top = 23
        Width = 120
        Height = 20
        Cursor = crIBeam
        TabStop = False
        DataField = 'SSN'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 3
        OnEnter = DBEditEnter
        OnExit = DBEditExit
      end
      object BitBtn2: TBitBtn
        Left = 460
        Top = 35
        Width = 173
        Height = 23
        Caption = #48176#48512#51109#44032#51256#50724#51088
        TabOrder = 5
        Visible = False
        OnClick = BitBtn2Click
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
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 56
    Top = 232
  end
  object DS_Sudang: TDataSource
    DataSet = CDSet_Sudang
    Left = 272
    Top = 232
  end
  object DS_Debt: TDataSource
    DataSet = CDSet_Debt
    Left = 232
    Top = 232
  end
  object DS_Insa: TDataSource
    DataSet = CDSet_Insa
    Left = 136
    Top = 232
  end
  object DS_NPEN: TDataSource
    DataSet = CDSet_NPEN
    Left = 547
    Top = 232
  end
  object Timer1: TTimer
    Interval = 3000
    OnTimer = Timer1Timer
    Left = 465
    Top = 266
  end
  object Timer2: TTimer
    OnTimer = Timer2Timer
    Left = 430
    Top = 266
  end
  object DS_Retn: TDataSource
    DataSet = CDSet_Retn
    Left = 464
    Top = 232
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GBSALBCT'
      'WHERE ID = '#39'2017147'#39)
    Left = 16
    Top = 232
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 7
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
      Size = 13
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet1OLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
      Size = 2
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1PYSTEP_DT: TStringField
      FieldName = 'PYSTEP_DT'
      Size = 8
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000/00/00;0;_'
      Size = 8
    end
    object CDSet1ENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
      Size = 2
    end
    object CDSet1OLD_ID: TStringField
      FieldName = 'OLD_ID'
      Size = 5
    end
    object CDSet1RINSU_CP: TStringField
      FieldName = 'RINSU_CP'
      Size = 2
    end
    object CDSet1RINSU_NO: TStringField
      FieldName = 'RINSU_NO'
      Size = 5
    end
    object CDSet1RET_PEN_CP: TStringField
      FieldName = 'RET_PEN_CP'
      Size = 2
    end
    object CDSet1RET_PEN_NO: TStringField
      FieldName = 'RET_PEN_NO'
      Size = 5
    end
    object CDSet1PYBON_CLS: TStringField
      FieldName = 'PYBON_CLS'
      Size = 1
    end
    object CDSet1OTH_CLS: TStringField
      FieldName = 'OTH_CLS'
      Size = 1
    end
    object CDSet1SPSE: TStringField
      FieldName = 'SPSE'
      Size = 3
    end
    object CDSet1DTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet1SPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet1ROLD_SPRT: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object CDSet1CRIPPLE: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object CDSet1F_HUSEH: TStringField
      FieldName = 'F_HUSEH'
      Size = 1
    end
    object CDSet1NO_HOUSE: TStringField
      FieldName = 'NO_HOUSE'
    end
    object CDSet1DINCME_D: TStringField
      FieldName = 'DINCME_D'
      Size = 1
    end
    object CDSet1SPARE_1: TBCDField
      FieldName = 'SPARE_1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SPARE_2: TBCDField
      FieldName = 'SPARE_2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1DUTY_ALWCD: TStringField
      FieldName = 'DUTY_ALWCD'
      Size = 4
    end
    object CDSet1TECH_ALWCD: TStringField
      FieldName = 'TECH_ALWCD'
      Size = 4
    end
    object CDSet1MNTR_ALWCD: TStringField
      FieldName = 'MNTR_ALWCD'
      Size = 4
    end
    object CDSet1SPEC_ALWCD: TStringField
      FieldName = 'SPEC_ALWCD'
      Size = 4
    end
    object CDSet1SP_C_ALWCD: TStringField
      FieldName = 'SP_C_ALWCD'
      Size = 4
    end
    object CDSet1SP_P_ALWCD: TStringField
      FieldName = 'SP_P_ALWCD'
      Size = 4
    end
    object CDSet1SP_E_ALWCD: TStringField
      FieldName = 'SP_E_ALWCD'
      Size = 4
    end
    object CDSet1AUDT_ALWCD: TStringField
      FieldName = 'AUDT_ALWCD'
      Size = 4
    end
    object CDSet1SEC_ALWCD: TStringField
      FieldName = 'SEC_ALWCD'
      Size = 4
    end
    object CDSet1LDR_ALWCD: TStringField
      FieldName = 'LDR_ALWCD'
      Size = 4
    end
    object CDSet1FXMN_ALWCD: TStringField
      FieldName = 'FXMN_ALWCD'
      Size = 4
    end
    object CDSet1DNGR_ALWCD: TStringField
      FieldName = 'DNGR_ALWCD'
      Size = 4
    end
    object CDSet1DWOO_ALWCD: TStringField
      FieldName = 'DWOO_ALWCD'
      Size = 4
    end
    object CDSet1PRMT_ALWCD: TStringField
      FieldName = 'PRMT_ALWCD'
      Size = 4
    end
    object CDSet1OTH1_ALWCD: TStringField
      FieldName = 'OTH1_ALWCD'
      Size = 4
    end
    object CDSet1OTH2_ALWCD: TStringField
      FieldName = 'OTH2_ALWCD'
      Size = 4
    end
    object CDSet1OTH3_ALWCD: TStringField
      FieldName = 'OTH3_ALWCD'
      Size = 4
    end
    object CDSet1OTH4_ALWCD: TStringField
      FieldName = 'OTH4_ALWCD'
      Size = 4
    end
    object CDSet1OTH5_ALWCD: TStringField
      FieldName = 'OTH5_ALWCD'
      Size = 4
    end
    object CDSet1UNFEE_DEDCD: TStringField
      FieldName = 'UNFEE_DEDCD'
      Size = 4
    end
    object CDSet1DON_DEDCD: TStringField
      FieldName = 'DON_DEDCD'
      Size = 4
    end
    object CDSet1LFUND_DEDCD: TStringField
      FieldName = 'LFUND_DEDCD'
      Size = 4
    end
    object CDSet1ASCN_DEDCD: TStringField
      FieldName = 'ASCN_DEDCD'
      Size = 4
    end
    object CDSet1HAMSU_DEDCD: TStringField
      FieldName = 'HAMSU_DEDCD'
      Size = 4
    end
    object CDSet1PARKI_DEDCD: TStringField
      FieldName = 'PARKI_DEDCD'
      Size = 4
    end
    object CDSet1BNKLN_DEDCD: TStringField
      FieldName = 'BNKLN_DEDCD'
      Size = 4
    end
    object CDSet1TENI_DEDCD: TStringField
      FieldName = 'TENI_DEDCD'
      Size = 4
    end
    object CDSet1DOCT_DEDCD: TStringField
      FieldName = 'DOCT_DEDCD'
      Size = 4
    end
    object CDSet1IMMI_DEDCD: TStringField
      FieldName = 'IMMI_DEDCD'
      Size = 4
    end
    object CDSet1OTH1_DEDCD: TStringField
      FieldName = 'OTH1_DEDCD'
      Size = 4
    end
    object CDSet1OTH2_DEDCD: TStringField
      FieldName = 'OTH2_DEDCD'
      Size = 4
    end
    object CDSet1OTH3_DEDCD: TStringField
      FieldName = 'OTH3_DEDCD'
      Size = 4
    end
    object CDSet1OTH4_DEDCD: TStringField
      FieldName = 'OTH4_DEDCD'
      Size = 4
    end
    object CDSet1OTH5_DEDCD: TStringField
      FieldName = 'OTH5_DEDCD'
      Size = 4
    end
    object CDSet1MIDDLE_CLS: TStringField
      FieldName = 'MIDDLE_CLS'
      Size = 4
    end
    object CDSet1HIGH_CLS: TStringField
      FieldName = 'HIGH_CLS'
      Size = 4
    end
    object CDSet1UNIV_FEE: TBCDField
      FieldName = 'UNIV_FEE'
      Precision = 16
      Size = 2
    end
    object CDSet1WK_ABS_CLS: TStringField
      FieldName = 'WK_ABS_CLS'
      Size = 4
    end
    object CDSet1WK_CUT_CLS: TStringField
      FieldName = 'WK_CUT_CLS'
      Size = 4
    end
    object CDSet1WK_CUT_FDT: TStringField
      FieldName = 'WK_CUT_FDT'
      EditMask = '####-##-##;0;_'
      Size = 8
    end
    object CDSet1WK_CUT_TDT: TStringField
      FieldName = 'WK_CUT_TDT'
      EditMask = '####-##-##;0;_'
      Size = 8
    end
    object CDSet1WK_SIC_CLS: TStringField
      FieldName = 'WK_SIC_CLS'
      Size = 4
    end
    object CDSet1WK_SIC_FDT: TStringField
      FieldName = 'WK_SIC_FDT'
      EditMask = '####-##-##;0;_'
      Size = 8
    end
    object CDSet1WK_SIC_TDT: TStringField
      FieldName = 'WK_SIC_TDT'
      EditMask = '####-##-##;0;_'
      Size = 8
    end
    object CDSet1WK_SUS_CLS: TStringField
      FieldName = 'WK_SUS_CLS'
      Size = 4
    end
    object CDSet1WK_SUS_FDT: TStringField
      FieldName = 'WK_SUS_FDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1WK_SUS_TDT: TStringField
      FieldName = 'WK_SUS_TDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1WK_EDU_CLS: TStringField
      FieldName = 'WK_EDU_CLS'
      Size = 4
    end
    object CDSet1WK_EDU_FDT: TStringField
      FieldName = 'WK_EDU_FDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1WK_EDU_TDT: TStringField
      FieldName = 'WK_EDU_TDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1WK_PA_CLS: TStringField
      FieldName = 'WK_PA_CLS'
      Size = 4
    end
    object CDSet1WK_PA_FDT: TStringField
      FieldName = 'WK_PA_FDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1WK_PA_TDT: TStringField
      FieldName = 'WK_PA_TDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1PA_PL_CLS: TStringField
      FieldName = 'PA_PL_CLS'
      Size = 4
    end
    object CDSet1WK_SSP_CLS: TStringField
      FieldName = 'WK_SSP_CLS'
      Size = 4
    end
    object CDSet1WK_SSP_FDT: TStringField
      FieldName = 'WK_SSP_FDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1WK_SSP_TDT: TStringField
      FieldName = 'WK_SSP_TDT'
      EditMask = '####-##-##;0;_'
      Size = 10
    end
    object CDSet1WK_OTH1: TStringField
      FieldName = 'WK_OTH1'
      Size = 4
    end
    object CDSet1WK_OTH1_FDT: TStringField
      FieldName = 'WK_OTH1_FDT'
      EditMask = '####-##-##;0;_'
      Size = 8
    end
    object CDSet1WK_OTH1_TDT: TStringField
      FieldName = 'WK_OTH1_TDT'
      EditMask = '####-##-##;0;_'
      Size = 8
    end
    object CDSet1WK_OTH2: TStringField
      FieldName = 'WK_OTH2'
      Size = 4
    end
    object CDSet1WK_OTH3: TStringField
      FieldName = 'WK_OTH3'
      Size = 4
    end
    object CDSet1OT_HOL_WK: TIntegerField
      FieldName = 'OT_HOL_WK'
    end
    object CDSet1OT_OVR_TM: TIntegerField
      FieldName = 'OT_OVR_TM'
    end
    object CDSet1OT_NGT_TM: TIntegerField
      FieldName = 'OT_NGT_TM'
    end
    object CDSet1OT_NORMAL: TIntegerField
      FieldName = 'OT_NORMAL'
    end
    object CDSet1OT_PTM_OTM: TIntegerField
      FieldName = 'OT_PTM_OTM'
    end
    object CDSet1OT_TM1: TIntegerField
      FieldName = 'OT_TM1'
    end
    object CDSet1OT_TM2: TIntegerField
      FieldName = 'OT_TM2'
    end
    object CDSet1OT_TM3: TIntegerField
      FieldName = 'OT_TM3'
    end
    object CDSet1OT_TM4: TIntegerField
      FieldName = 'OT_TM4'
    end
    object CDSet1ABS_DAYS: TIntegerField
      FieldName = 'ABS_DAYS'
    end
    object CDSet1OTH_PY1: TBCDField
      FieldName = 'OTH_PY1'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_PY2: TBCDField
      FieldName = 'OTH_PY2'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1TEEN_FEE: TBCDField
      FieldName = 'TEEN_FEE'
      Precision = 16
      Size = 2
    end
    object CDSet1TEACH_NO: TStringField
      FieldName = 'TEACH_NO'
      Size = 10
    end
    object CDSet1TEACH_NUM: TIntegerField
      FieldName = 'TEACH_NUM'
    end
    object CDSet1TEACH_MN: TBCDField
      FieldName = 'TEACH_MN'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1TEACH_LND: TBCDField
      FieldName = 'TEACH_LND'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_MONY: TBCDField
      FieldName = 'NPEN_MONY'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_GRCD: TStringField
      FieldName = 'NPEN_GRCD'
      Size = 4
    end
    object CDSet1NPEN_DCSN: TBCDField
      FieldName = 'NPEN_DCSN'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_D_MN1: TBCDField
      FieldName = 'OTH_D_MN1'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_D_MN2: TBCDField
      FieldName = 'OTH_D_MN2'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1DEPOSIT: TBCDField
      FieldName = 'DEPOSIT'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1CAREINS_NO: TStringField
      FieldName = 'CAREINS_NO'
      Size = 15
    end
    object CDSet1PY_BNK_CD1: TStringField
      FieldName = 'PY_BNK_CD1'
      Size = 5
    end
    object CDSet1PY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object CDSet1PY_BNK_CD2: TStringField
      FieldName = 'PY_BNK_CD2'
      Size = 5
    end
    object CDSet1PY_BOOK_2: TStringField
      FieldName = 'PY_BOOK_2'
    end
    object CDSet1B_RATE: TBCDField
      FieldName = 'B_RATE'
      Precision = 5
      Size = 2
    end
    object CDSet1RET_M_NY: TStringField
      FieldName = 'RET_M_NY'
      EditMask = '!0000/00/00;0;_'
      Size = 8
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      EditMask = '!0000/00/00;0;_'
      Size = 8
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1POWER_CLS: TStringField
      FieldName = 'POWER_CLS'
    end
    object CDSet1PWD: TStringField
      FieldName = 'PWD'
    end
    object CDSet1JOB_CD: TStringField
      FieldName = 'JOB_CD'
      Size = 2
    end
    object CDSet1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet1GO_GAIN_DT: TStringField
      FieldName = 'GO_GAIN_DT'
      Size = 10
    end
    object CDSet1GO_LOSE_DT: TStringField
      FieldName = 'GO_LOSE_DT'
      Size = 10
    end
    object CDSet1DLV_DTE: TStringField
      FieldName = 'DLV_DTE'
    end
    object CDSet1YRPAY_YN: TStringField
      FieldName = 'YRPAY_YN'
      Size = 1
    end
    object CDSet1MAIL_YN: TStringField
      FieldName = 'MAIL_YN'
      Size = 1
    end
    object CDSet1WOBO_MN: TBCDField
      FieldName = 'WOBO_MN'
      DisplayFormat = '##,###'
      Precision = 12
      Size = 0
    end
    object CDSet1HAMSU_DED: TBCDField
      FieldName = 'HAMSU_DED'
      Precision = 16
      Size = 0
    end
    object CDSet1RET_M_NY2: TStringField
      FieldName = 'RET_M_NY2'
      EditMask = '####-##-##;0;_'
      Size = 8
    end
    object CDSet1OLDID: TStringField
      FieldName = 'OLDID'
      Size = 10
    end
    object CDSet1JD_ALWCD: TStringField
      FieldName = 'JD_ALWCD'
      Size = 4
    end
    object CDSet1OT_HOL_TM: TIntegerField
      FieldName = 'OT_HOL_TM'
    end
    object CDSet1RET_M_NY_B: TStringField
      FieldName = 'RET_M_NY_B'
      Size = 8
    end
    object CDSet1UNPAY_DAYS: TIntegerField
      FieldName = 'UNPAY_DAYS'
    end
    object CDSet1RETRO_DAYS: TIntegerField
      FieldName = 'RETRO_DAYS'
    end
    object CDSet1OT_PTM_WTM: TBCDField
      FieldName = 'OT_PTM_WTM'
      Precision = 4
      Size = 1
    end
    object CDSet1SDAY_ALWCD: TStringField
      FieldName = 'SDAY_ALWCD'
      Size = 4
    end
    object CDSet1D_LAZY_DAYS: TIntegerField
      FieldName = 'D_LAZY_DAYS'
    end
    object CDSet1BBNS_ALW: TBCDField
      FieldName = 'BBNS_ALW'
      DisplayFormat = '##,###'
      Precision = 16
      Size = 2
    end
    object CDSet1EXEMPT: TFloatField
      FieldName = 'EXEMPT'
      DisplayFormat = '##,###'
    end
    object CDSet1SELF_DEVELOP: TFloatField
      FieldName = 'SELF_DEVELOP'
    end
  end
  object CDSet_Insa: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT A.ID, A.NM, A.SSN, A.JOBTYPE_CD, A.POSRK_CD, A.PYSTEP, A.' +
        'DUTY_CD1, A.DEPT_CD, A.PYSTEP_DTE, A.IN_DTE,'
      
        'A.PTM_WKTM,A.JOB_CD, A.ADDR_ZIP, A.ADDR ,A.ADDR2,B.MID_RET_DT,B.' +
        'ADJMT_DT ,A.PREV_ID'
      '               FROM  GAINSAMT A ,GBRETMIT B'
      '               WHERE A.ID *= B.ID')
    Left = 104
    Top = 232
    object CDSet_InsaID: TStringField
      FieldName = 'ID'
    end
    object CDSet_InsaNM: TStringField
      FieldName = 'NM'
    end
    object CDSet_InsaSSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet_InsaJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_InsaPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_InsaPYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSet_InsaDUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSet_InsaDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet_InsaPYSTEP_DTE: TStringField
      FieldName = 'PYSTEP_DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_InsaIN_DTE: TStringField
      FieldName = 'IN_DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_InsaJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet_InsaADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet_InsaADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet_InsaADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet_InsaMID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      Size = 10
    end
    object CDSet_InsaADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      Size = 10
    end
    object CDSet_InsaPREV_ID: TStringField
      FieldName = 'PREV_ID'
    end
    object CDSet_InsaPTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
  end
  object CDSet_Debt: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 168
    Top = 232
    object CDSet_DebtCNT: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'CNT'
      ReadOnly = True
    end
  end
  object CDSet_Sudang: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 198
    Top = 232
    object CDSet_SudangITM_LAR_CD: TStringField
      FieldName = 'ITM_LAR_CD'
    end
    object CDSet_SudangITM_SMA_CD: TStringField
      FieldName = 'ITM_SMA_CD'
    end
    object CDSet_SudangKOR_NM: TStringField
      FieldName = 'KOR_NM'
    end
    object CDSet_SudangITM_MN: TFloatField
      FieldName = 'ITM_MN'
    end
    object CDSet_SudangITM_OLDMN: TFloatField
      FieldName = 'ITM_OLDMN'
    end
    object CDSet_SudangITM_NM: TStringField
      FieldName = 'ITM_NM'
    end
    object CDSet_SudangEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet_SudangEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object CDSet_NPEN: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 511
    Top = 232
    object CDSet_NPENNPEN_GRCD: TStringField
      FieldName = 'NPEN_GRCD'
    end
    object CDSet_NPENFR_MONY: TFloatField
      FieldName = 'FR_MONY'
    end
    object CDSet_NPENTO_MONY: TFloatField
      FieldName = 'TO_MONY'
    end
    object CDSet_NPENSTD_MONY: TFloatField
      FieldName = 'STD_MONY'
    end
    object CDSet_NPENNPEN_MONY: TFloatField
      FieldName = 'NPEN_MONY'
    end
  end
  object CDSet_Retn: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 430
    Top = 232
    object CDSet_RetnLu_Bnk_Nm: TStringField
      DisplayLabel = #53748#51649#50672#44552#44032#51077#54924#49324
      FieldKind = fkLookup
      FieldName = 'Lu_Bnk_Nm'
      LookupDataSet = GBDMS.CDSet_Bank1
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'RET_CP'
      Lookup = True
    end
    object CDSet_RetnRET_PNO: TStringField
      FieldName = 'RET_PNO'
    end
    object CDSet_RetnRET_CP: TStringField
      FieldName = 'RET_CP'
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 657
    Top = 232
  end
  object CDSet_CARE: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      '')
    Left = 583
    Top = 232
    object CDSet_CAREADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
    end
    object CDSet_CAREWK_P_SUM: TFloatField
      FieldName = 'WK_P_SUM'
    end
    object CDSet_CARECARE_MONY: TFloatField
      FieldName = 'CARE_MONY'
    end
  end
  object DS_CARE: TDataSource
    DataSet = CDSet_CARE
    Left = 619
    Top = 232
  end
  object Query: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 304
    Top = 232
  end
  object ADOQuery2: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 689
    Top = 232
  end
  object BQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 512
    Top = 264
  end
  object AQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 544
    Top = 264
  end
end
