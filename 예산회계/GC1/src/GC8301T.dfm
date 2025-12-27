object GC8301S: TGC8301S
  Left = 350
  Top = 265
  BorderStyle = bsSingle
  Caption = 'GC8301S > '#49888#50857#52852#46300' '#48143' '#54788#44552#50689#49688#51613' '#49324#50857#45236#50669' '#51312#54924' '#48143' '#52636#47141
  ClientHeight = 574
  ClientWidth = 1048
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poOwnerFormCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1048
    Height = 574
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object Panel2: TPanel
      Left = 9
      Top = 9
      Width = 1030
      Height = 556
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object pl_DocKinds: TPanel
        Left = 0
        Top = 0
        Width = 1030
        Height = 67
        Align = alTop
        Alignment = taRightJustify
        BorderWidth = 8
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label1: TLabel
          Left = 20
          Top = 44
          Width = 165
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #49324#50896#48264#54840'/'#49324#50629#51088#46321#47197#48264#54840
        end
        object lb_credit: TLabel
          Left = 502
          Top = 44
          Width = 53
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #52852#46300#48264#54840
        end
        object Label8: TLabel
          Left = 655
          Top = 13
          Width = 48
          Height = 12
          Caption = #49324' '#50629' '#51109
        end
        object BitBtnSel: TBitBtn
          Left = 891
          Top = 11
          Width = 120
          Height = 35
          Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
          Caption = #51312#54924
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = BitBtnSelClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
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
        object searchID: TEdit
          Left = 189
          Top = 40
          Width = 111
          Height = 20
          TabStop = False
          CharCase = ecUpperCase
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          MaxLength = 10
          TabOrder = 1
          OnExit = UserSearch
        end
        object searchName: TEdit
          Left = 300
          Top = 40
          Width = 115
          Height = 20
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          MaxLength = 10
          TabOrder = 2
          OnExit = UserSearch
        end
        object ed_CardNumber: TEdit
          Left = 560
          Top = 40
          Width = 199
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 3
        end
        object DBLCBox07: TDBLookupComboBox
          Left = 710
          Top = 10
          Width = 139
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GCCmnDMS.DS07
          TabOrder = 4
          OnKeyDown = DBLCBox07KeyDown
        end
        object gb_gubun: TGroupBox
          Left = 12
          Top = 0
          Width = 333
          Height = 35
          TabOrder = 5
          object rb_CreditCard: TRadioButton
            Left = 21
            Top = 12
            Width = 77
            Height = 17
            Caption = #49888#50857#52852#46300
            Checked = True
            TabOrder = 0
            TabStop = True
            OnClick = rb_CreditCardClick
          end
          object rb_CashCard: TRadioButton
            Left = 109
            Top = 12
            Width = 77
            Height = 17
            Caption = #54788#44552#50689#49688#51613
            TabOrder = 1
            OnClick = rb_CreditCardClick
          end
          object rb_ACCOUNT: TRadioButton
            Left = 211
            Top = 12
            Width = 77
            Height = 17
            Caption = #51077#44552#44228#51340
            TabOrder = 2
            OnClick = rb_CreditCardClick
          end
        end
        object gb_date: TGroupBox
          Left = 349
          Top = 0
          Width = 300
          Height = 35
          TabOrder = 6
          object Label30: TLabel
            Left = 163
            Top = 11
            Width = 6
            Height = 12
            Caption = '~'
          end
          object Label4: TLabel
            Left = 10
            Top = 13
            Width = 53
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #49324#50857#44592#44036
          end
          object dtp_From: TDateTimePicker
            Left = 71
            Top = 10
            Width = 86
            Height = 20
            Date = 36311.398309606500000000
            Time = 36311.398309606500000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 0
          end
          object dtp_To: TDateTimePicker
            Left = 175
            Top = 10
            Width = 88
            Height = 20
            Date = 36311.400886805600000000
            Time = 36311.400886805600000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 1
          end
          object bbtnDateSelector: TBitBtn
            Left = 268
            Top = 9
            Width = 22
            Height = 21
            Hint = 'getSearchDateRange(DTPR1, DTPR2);'
            Caption = #9679#9679#9679
            Font.Charset = HANGEUL_CHARSET
            Font.Color = 4227327
            Font.Height = -4
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnClick = bbtnDateSelectorClick
          end
        end
      end
      object Panel10: TPanel
        Left = 0
        Top = 67
        Width = 1030
        Height = 441
        Align = alClient
        BorderWidth = 4
        Caption = #51613#48729#51333#47448#47484' '#49440#53469#54616#50668' '#51452#49901#49884#50724'.'
        TabOrder = 1
        object pl_CreditCard: TPanel
          Left = 5
          Top = 5
          Width = 1020
          Height = 431
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object Panel8: TPanel
            Left = 2
            Top = 2
            Width = 46
            Height = 393
            Align = alLeft
            BorderWidth = 12
            Color = 16577015
            TabOrder = 0
            object lb_HEAD: TLabel
              Left = 13
              Top = 13
              Width = 20
              Height = 367
              Align = alClient
              Caption = #44060' '#51064' '#49888' '#50857' '#52852' '#46300
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clPurple
              Font.Height = -19
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              WordWrap = True
            end
          end
          object dbg_CreditCard: TDBGrid
            Left = 48
            Top = 2
            Width = 970
            Height = 393
            Align = alClient
            BorderStyle = bsNone
            DataSource = ds_CreditCard
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ReadOnly = True
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnKeyDown = DBGridNextColumn
            Columns = <
              item
                Expanded = False
                FieldName = 'Ca_NO'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAIN_NO'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAIN_NM'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CREDIT_NO'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PUB_DTE'
                Title.Alignment = taCenter
                Width = 79
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'AMOUNT'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Color = 15790587
                Expanded = False
                FieldName = 'REQ_NO'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Color = 15790587
                Expanded = False
                FieldName = 'SLIP_NO'
                Title.Alignment = taCenter
                Visible = True
              end>
          end
          object Panel3: TPanel
            Left = 2
            Top = 395
            Width = 1016
            Height = 34
            Align = alBottom
            TabOrder = 2
            object lbl_count: TLabel
              Left = 211
              Top = 10
              Width = 270
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #49324#50857#44148#49688
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl_amount: TLabel
              Left = 512
              Top = 11
              Width = 253
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #49324#50857#44552#50529
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object dbg_CashCard: TDBGrid
            Left = 48
            Top = 2
            Width = 970
            Height = 393
            Align = alClient
            BorderStyle = bsNone
            DataSource = ds_CashCard
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 3
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            Visible = False
            OnKeyDown = DBGridNextColumn
            Columns = <
              item
                Expanded = False
                FieldName = 'Ca_NO'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'MAIN_NO'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'MAIN_NM'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CREDIT_NO'
                Title.Alignment = taCenter
                Title.Caption = #54788#44552#50689#49688#51613#48264#54840
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'PUB_DTE'
                Title.Alignment = taCenter
                Width = 79
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'AMOUNT'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Color = 15790587
                Expanded = False
                FieldName = 'REQ_NO'
                ReadOnly = True
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Color = 15790587
                Expanded = False
                FieldName = 'SLIP_NO'
                ReadOnly = True
                Title.Alignment = taCenter
                Visible = True
              end>
          end
          object dbg_BNK_ID: TDBGrid
            Left = 48
            Top = 2
            Width = 970
            Height = 393
            Align = alClient
            BorderStyle = bsNone
            DataSource = ds_BNK_ID
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 4
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            Visible = False
            Columns = <
              item
                Expanded = False
                FieldName = 'Ca_NO'
                Title.Alignment = taCenter
                Width = 40
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'MAIN_NO'
                Title.Alignment = taCenter
                Width = 204
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'MAIN_NM'
                Title.Alignment = taCenter
                Width = 102
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'BNK_CD'
                Title.Alignment = taCenter
                Title.Caption = #51008#54665
                Width = 32
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'BNK_NM'
                Title.Alignment = taCenter
                Width = 118
                Visible = True
              end
              item
                Alignment = taCenter
                Expanded = False
                FieldName = 'CREDIT_NO'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'AMOUNT'
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'SVG_OWNR'
                Title.Alignment = taCenter
                Width = 80
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'ACCT_CD'
                Title.Alignment = taCenter
                Width = 68
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Expanded = False
                FieldName = 'ACCT_NM'
                Title.Alignment = taCenter
                Title.Caption = #44228#51221#47749
                Width = 127
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'REMARK'
                Title.Alignment = taCenter
                Width = 300
                Visible = True
              end
              item
                Color = 15790587
                Expanded = False
                FieldName = 'REQ_NO'
                ReadOnly = True
                Title.Alignment = taCenter
                Visible = True
              end
              item
                Color = 15790587
                Expanded = False
                FieldName = 'SLIP_NO'
                ReadOnly = True
                Title.Alignment = taCenter
                Visible = True
              end>
          end
        end
      end
      object Panel9: TPanel
        Left = 0
        Top = 508
        Width = 1030
        Height = 48
        Align = alBottom
        TabOrder = 2
        object bbtn_Exit: TBitBtn
          Left = 781
          Top = 6
          Width = 120
          Height = 35
          Caption = #51333#47308
          TabOrder = 0
          OnClick = bbtn_ExitClick
        end
        object bbt_print1: TBitBtn
          Left = 10
          Top = 6
          Width = 136
          Height = 35
          Hint = #51312#54924#46108' '#51032#47308#49688#51061#54788#54889#51012' '#52636#47141#54633#45768#45796'.'
          Caption = #48120#47532#48372#44592'/'#52636#47141
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = bbt_print1Click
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
          Width = 120
          Height = 35
          Caption = #50641#49472#51200#51109
          TabOrder = 2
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
    end
    object lbSearchUser: TListBox
      Left = 199
      Top = 70
      Width = 141
      Height = 24
      Color = 16120801
      Ctl3D = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ItemHeight = 12
      ParentCtl3D = False
      TabOrder = 1
      Visible = False
      OnDblClick = lbSearchUserDblClick
      OnExit = lbSearchUserExit
      OnKeyDown = lbSearchUserKeyDown
    end
  end
  object qry_CreditCard: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltReadOnly
    AfterOpen = qry_CreditCardAfterOpen
    AfterEdit = qry_TaxAfterEdit
    OnCalcFields = qry_CreditCardCalcFields
    Parameters = <
      item
        Name = 'HOSPI'
        Size = -1
        Value = Null
      end
      item
        Name = 'MAIN_NO'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'CREDIT_NO'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'PUB_DTE_FROM'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'PUB_DTE_TO'
        DataType = ftString
        Size = 1
        Value = ' '
      end>
    SQL.Strings = (
      'SELECT'
      '    HOSPI,'
      '    REG_NO,'
      '    REQ_NO,'
      '    KIND,'
      '    SEQ,'
      '    SLIP_NO,'
      '    MAIN_NO,'
      '    MAIN_NM,'
      '    CREDIT_NO,'
      '    PUB_DTE,'
      '    REMARK,'
      '    AMOUNT,'
      '    TAX ,'
      '    ISNULL(AMOUNT,0) + ISNULL(TAX,0) SUMMONEY,'
      '    '#39' '#39' FLAG'
      'FROM GCATCHDC'
      'WHERE HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND MAIN_NO LIKE :MAIN_NO'
      'AND ISNULL(RTRIM(CREDIT_NO),'#39'0'#39') LIKE :CREDIT_NO'
      
        'AND ISNULL(RTRIM(PUB_DTE),CONVERT(VARCHAR(8),GETDATE(),112)) BET' +
        'WEEN :PUB_DTE_FROM AND :PUB_DTE_TO'
      'AND RTRIM(SLIP_NO) IS NOT NULL'
      'AND SLP_ACT_CD >= '#39'7'#39
      'AND KIND = '#39'2'#39)
    Left = 65
    Top = 358
    object qry_CreditCardCa_NO: TIntegerField
      DisplayLabel = #49692#48264
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object StringField16: TStringField
      DisplayLabel = #49324#50896#48264#54840
      FieldName = 'MAIN_NO'
      Size = 13
    end
    object StringField17: TStringField
      DisplayLabel = #49324#50896#49457#47749
      FieldName = 'MAIN_NM'
    end
    object StringField18: TStringField
      DisplayLabel = #49888#50857#52852#46300#48264#54840
      FieldName = 'CREDIT_NO'
    end
    object StringField19: TStringField
      DisplayLabel = #49324#50857#51068
      FieldName = 'PUB_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object BCDField4: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object StringField13: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField15: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
    end
    object StringField14: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Visible = False
      Size = 1
    end
    object IntegerField2: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
      Visible = False
    end
    object StringField24: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'FLAG'
      Visible = False
      Size = 1
    end
    object qry_CreditCardREMARK: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'REMARK'
      Visible = False
      Size = 500
    end
    object qry_CreditCardTAX: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      Visible = False
      Precision = 13
      Size = 2
    end
    object qry_CreditCardSUMMONEY: TBCDField
      DisplayLabel = #54633#44228
      FieldName = 'SUMMONEY'
      Visible = False
      Precision = 16
      Size = 2
    end
    object qry_CreditCardHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      FieldName = 'HOSPI'
      Visible = False
      Size = 1
    end
  end
  object ds_CreditCard: TDataSource
    DataSet = qry_CreditCard
    Left = 96
    Top = 358
  end
  object qry: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorLocation = clUseServer
    CursorType = ctStatic
    Parameters = <>
    Left = 128
    Top = 358
  end
  object qry_CashCard: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterOpen = qry_CashCardAfterOpen
    AfterEdit = qry_TaxAfterEdit
    OnCalcFields = qry_CashCardCalcFields
    Parameters = <
      item
        Name = 'HOSPI'
        DataType = ftString
        Size = 1
        Value = Null
      end
      item
        Name = 'MAIN_NO'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'CREDIT_NO'
        DataType = ftString
        Size = 1
        Value = ''
      end
      item
        Name = 'PUB_DTE_FROM'
        DataType = ftString
        Size = 1
        Value = ''
      end
      item
        Name = 'PUB_DTE_TO'
        DataType = ftString
        Size = 1
        Value = ''
      end>
    SQL.Strings = (
      'SELECT'
      '    HOSPI,'
      '    REG_NO,'
      '    REQ_NO,'
      '    KIND,'
      '    SEQ,'
      '    SLIP_NO,'
      '    MAIN_NO,'
      '    MAIN_NM,'
      '    CREDIT_NO,'
      '    PUB_DTE,'
      '    REMARK,'
      '    AMOUNT,'
      '    TAX ,'
      '    ISNULL(AMOUNT,0) + ISNULL(TAX,0) SUMMONEY,'
      '    '#39' '#39' FLAG'
      'FROM GCATCHDC'
      'WHERE HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND MAIN_NO LIKE :MAIN_NO'
      'AND ISNULL(RTRIM(CREDIT_NO),'#39'0'#39') LIKE :CREDIT_NO'
      
        'AND ISNULL(RTRIM(PUB_DTE),CONVERT(VARCHAR(8),GETDATE(),112)) BET' +
        'WEEN :PUB_DTE_FROM AND :PUB_DTE_TO'
      'AND RTRIM(SLIP_NO) IS NOT NULL'
      'AND SLP_ACT_CD >= '#39'7'#39
      'AND KIND = '#39'3'#39)
    Left = 65
    Top = 386
    object qry_CashCardCa_NO: TIntegerField
      DisplayLabel = #49692#48264
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object StringField10: TStringField
      DisplayLabel = #49324#50896#48264#54840
      FieldName = 'MAIN_NO'
      Size = 13
    end
    object StringField11: TStringField
      DisplayLabel = #49324#50896#49457#47749
      FieldName = 'MAIN_NM'
      Size = 40
    end
    object StringField20: TStringField
      DisplayLabel = #49888#50857#52852#46300#48264#54840
      FieldName = 'CREDIT_NO'
    end
    object StringField21: TStringField
      DisplayLabel = #49324#50857#51068
      FieldName = 'PUB_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object BCDField2: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object StringField6: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField9: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
    end
    object StringField8: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Visible = False
      Size = 1
    end
    object IntegerField3: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
      Visible = False
    end
    object StringField22: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'FLAG'
      Visible = False
      Size = 1
    end
    object StringField23: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'REMARK'
      Visible = False
      Size = 500
    end
    object BCDField3: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      Visible = False
      Precision = 13
      Size = 2
    end
    object BCDField5: TBCDField
      DisplayLabel = #54633#44228
      FieldName = 'SUMMONEY'
      Visible = False
      Precision = 16
      Size = 2
    end
    object StringField25: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      FieldName = 'HOSPI'
      Visible = False
      Size = 1
    end
  end
  object ds_CashCard: TDataSource
    DataSet = qry_CashCard
    Left = 96
    Top = 386
  end
  object qry_BNK_ID: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterOpen = qry_BNK_IDAfterOpen
    AfterEdit = qry_TaxAfterEdit
    OnCalcFields = qry_BNK_IDCalcFields
    Parameters = <
      item
        Name = 'HOSPI'
        DataType = ftString
        Size = 1
        Value = Null
      end
      item
        Name = 'MAIN_NO'
        DataType = ftString
        Size = 1
        Value = ''
      end
      item
        Name = 'CREDIT_NO'
        DataType = ftString
        Size = 1
        Value = ''
      end
      item
        Name = 'PUB_DTE_FROM'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'PUB_DTE_TO'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '    HOSPI,'
      '    REG_NO,'
      '    REQ_NO,'
      '    KIND,'
      '    SEQ,'
      '    SLIP_NO,'
      '    MAIN_NO,'
      '    MAIN_NM,'
      '    CREDIT_NO,'
      '    PUB_DTE,'
      '    REMARK,'
      '    AMOUNT,'
      '    TAX ,'
      '    ISNULL(AMOUNT,0) + ISNULL(TAX,0) SUMMONEY,'
      '    IN_YN,'
      '    '#39' '#39' FLAG,'
      '    ACCT_CD,'
      '    ACCT_NM,'
      '    ELECTTAX_DIV,'
      '    BNK_CD,'
      '    BNK_NM,'
      '   SVG_OWNR'
      'FROM GCATCHDC'
      'WHERE HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND MAIN_NO LIKE :MAIN_NO'
      'AND ISNULL(RTRIM(CREDIT_NO),'#39'0'#39') LIKE :CREDIT_NO'
      'AND substring(SLIP_NO,1,8) BETWEEN :PUB_DTE_FROM AND :PUB_DTE_TO'
      'AND RTRIM(SLIP_NO) IS NOT NULL'
      'AND SLP_ACT_CD >= '#39'7'#39
      'AND KIND in ('#39'4'#39','#39'5'#39','#39'6'#39')')
    Left = 65
    Top = 411
    object qry_BNK_IDNO: TIntegerField
      DisplayLabel = #49692#48264
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object StringField3: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField37: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField38: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object StringField33: TStringField
      DisplayLabel = #54408#47749
      FieldName = 'REMARK'
      Size = 500
    end
    object StringField41: TStringField
      DisplayLabel = #51008#54665#47749
      FieldName = 'BNK_NM'
      Size = 50
    end
    object StringField30: TStringField
      DisplayLabel = #44228#51340#48264#54840
      FieldName = 'CREDIT_NO'
    end
    object BCDField1: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object StringField40: TStringField
      DisplayLabel = #50696#44552#51452
      FieldName = 'SVG_OWNR'
      Size = 30
    end
    object StringField7: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840'/'#49324#50896#48264#54840
      FieldName = 'MAIN_NO'
      Visible = False
      Size = 13
    end
    object StringField12: TStringField
      DisplayLabel = #44144#47000#52376'/'#49324#50896#47749
      FieldName = 'MAIN_NM'
      Visible = False
      Size = 40
    end
    object StringField5: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
      Visible = False
    end
    object StringField4: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Visible = False
      Size = 1
    end
    object IntegerField1: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
      Visible = False
    end
    object StringField31: TStringField
      DisplayLabel = #49324#50857#51068
      FieldName = 'PUB_DTE'
      Visible = False
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object StringField32: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'FLAG'
      Visible = False
      Size = 1
    end
    object BCDField6: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      Visible = False
      Precision = 13
      Size = 2
    end
    object BCDField7: TBCDField
      DisplayLabel = #54633#44228
      FieldName = 'SUMMONEY'
      Visible = False
      Precision = 16
      Size = 2
    end
    object StringField34: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      FieldName = 'HOSPI'
      Visible = False
      Size = 1
    end
    object StringField35: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436#46321#47197#48264#54840
      FieldName = 'REG_NO'
      Visible = False
    end
    object StringField36: TStringField
      DisplayLabel = #47588#52636#51077
      FieldName = 'IN_YN'
      Visible = False
      Size = 1
    end
    object StringField39: TStringField
      DisplayLabel = #51008#54665#53076#46300
      FieldName = 'BNK_CD'
      Visible = False
      Size = 4
    end
  end
  object ds_BNK_ID: TDataSource
    DataSet = qry_BNK_ID
    Left = 96
    Top = 411
  end
end
