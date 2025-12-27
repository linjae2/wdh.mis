object GC8399S: TGC8399S
  Left = 226
  Top = 218
  BorderStyle = bsSingle
  Caption = 'GC8399S > '#49888#50857#52852#46300' '#48143' '#54788#44552#50689#49688#51613' '#44288#47532
  ClientHeight = 573
  ClientWidth = 1250
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poOwnerFormCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1250
    Height = 573
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 321
      Top = 9
      Width = 4
      Height = 555
      Beveled = True
    end
    object Panel2: TPanel
      Left = 325
      Top = 9
      Width = 916
      Height = 555
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object Panel9: TPanel
        Left = 0
        Top = 507
        Width = 916
        Height = 48
        Align = alBottom
        TabOrder = 0
        object pl_ActionButtons: TPanel
          Left = 276
          Top = 6
          Width = 298
          Height = 35
          AutoSize = True
          BevelOuter = bvNone
          TabOrder = 1
          Visible = False
          object bbtn_Append: TBitBtn
            Left = 0
            Top = 0
            Width = 100
            Height = 35
            Caption = #52628#44032
            TabOrder = 0
            OnClick = bbtn_AppendClick
          end
          object bbtn_Save: TBitBtn
            Left = 99
            Top = 0
            Width = 100
            Height = 35
            Caption = #51200#51109
            TabOrder = 1
            OnClick = bbtn_SaveClick
          end
          object bbtn_Delete: TBitBtn
            Left = 198
            Top = 0
            Width = 100
            Height = 35
            Caption = #49325#51228
            TabOrder = 2
            OnClick = bbtn_DeleteClick
          end
        end
        object bbtn_Exit: TBitBtn
          Left = 573
          Top = 6
          Width = 100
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
          TabOrder = 2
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
          Width = 121
          Height = 35
          Caption = #50641#49472#51200#51109
          TabOrder = 3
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
      object pl_CreditCard: TPanel
        Left = 0
        Top = 46
        Width = 916
        Height = 461
        Align = alClient
        BevelInner = bvLowered
        BorderWidth = 4
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object dbg_CreditCard: TDBGrid
          Left = 6
          Top = 6
          Width = 904
          Height = 449
          Align = alClient
          BorderStyle = bsNone
          DataSource = ds_CreditCard
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = dbg_CreditCardColExit
          OnEditButtonClick = DBGridEditButtonClick
          OnKeyDown = DBGridNextColumn
          OnTitleClick = DBGridSortOfColumn
          Columns = <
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
              Expanded = False
              FieldName = 'SLIP_NO'
              Visible = True
            end>
        end
        object pl_CodeHelp: TPanel
          Left = 59
          Top = 16
          Width = 230
          Height = 222
          BevelOuter = bvNone
          BorderWidth = 1
          Color = 16753828
          TabOrder = 1
          Visible = False
          object dbg_Help: TDBGrid
            Left = 1
            Top = 1
            Width = 228
            Height = 220
            Align = alClient
            BorderStyle = bsNone
            Color = 16250879
            Ctl3D = False
            DataSource = dsHelp
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnDblClick = dbg_HelpDblClick
            OnExit = dbg_HelpExit
            OnKeyDown = dbg_HelpKeyDown
            OnTitleClick = DBGridSortOfColumn
            Columns = <
              item
                Expanded = False
                FieldName = 'CODE'
                Title.Alignment = taCenter
                Title.Color = 13294591
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = 18653
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NAME'
                Title.Alignment = taCenter
                Title.Color = 13294591
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = 18653
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = True
              end>
          end
        end
        object mc_Date: TMonthCalendar
          Left = 180
          Top = 42
          Width = 127
          Height = 127
          Hint = #45908#48660#53364#47533#54616#49901#49884#50724'.'
          AutoSize = True
          BorderWidth = 1
          Date = 38617.652587557870000000
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentShowHint = False
          ShowHint = True
          ShowToday = False
          TabOrder = 2
          Visible = False
          OnDblClick = mc_DateDblClick
        end
        object dbg_CashCard: TDBGrid
          Left = 6
          Top = 6
          Width = 904
          Height = 449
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
          OnColExit = dbg_CashCardColExit
          OnEditButtonClick = dbg_CashCardEditButtonClick
          OnKeyDown = DBGridNextColumn
          OnTitleClick = DBGridSortOfColumn
          Columns = <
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
        object pl_CodeHelp_cash: TPanel
          Left = 67
          Top = 24
          Width = 230
          Height = 222
          BevelOuter = bvNone
          BorderWidth = 1
          Color = 16753828
          TabOrder = 4
          Visible = False
          object dbg_Help_cash: TDBGrid
            Left = 1
            Top = 1
            Width = 228
            Height = 220
            Align = alClient
            BorderStyle = bsNone
            Color = 16250879
            Ctl3D = False
            DataSource = dsHelp_cash
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnDblClick = dbg_Help_cashDblClick
            OnExit = dbg_HelpExit
            OnKeyDown = dbg_Help_cashKeyDown
            OnTitleClick = DBGridSortOfColumn
            Columns = <
              item
                Expanded = False
                FieldName = 'CODE'
                Title.Alignment = taCenter
                Title.Color = 13294591
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = 18653
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NAME'
                Title.Alignment = taCenter
                Title.Color = 13294591
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = 18653
                Title.Font.Height = -12
                Title.Font.Name = #44404#47548#52404
                Title.Font.Style = []
                Visible = True
              end>
          end
        end
        object mc_Date_cash: TMonthCalendar
          Left = 188
          Top = 50
          Width = 134
          Height = 127
          Hint = #45908#48660#53364#47533#54616#49901#49884#50724'.'
          AutoSize = True
          BorderWidth = 1
          Date = 38617.652587557870000000
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentShowHint = False
          ShowHint = True
          ShowToday = False
          TabOrder = 5
          Visible = False
          OnDblClick = mc_Date_cashDblClick
        end
        object dbg_BNK_ID: TDBGrid
          Left = 6
          Top = 6
          Width = 904
          Height = 449
          Align = alClient
          BorderStyle = bsNone
          DataSource = ds_BNK_ID
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 6
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Visible = False
          Columns = <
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
      object Panel8: TPanel
        Left = 0
        Top = 0
        Width = 916
        Height = 46
        Align = alTop
        BorderWidth = 12
        Color = 16577015
        TabOrder = 2
        object lb_HEAD: TLabel
          Left = 13
          Top = 13
          Width = 890
          Height = 20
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
    end
    object Panel3: TPanel
      Left = 9
      Top = 9
      Width = 312
      Height = 555
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 1
      object Panel4: TPanel
        Left = 0
        Top = 216
        Width = 312
        Height = 31
        Align = alTop
        BorderWidth = 8
        Caption = #44208#51032#49436' '#50836#52397#49436' '#47785#47197
        TabOrder = 0
      end
      object Panel5: TPanel
        Left = 0
        Top = 31
        Width = 312
        Height = 185
        Align = alTop
        TabOrder = 1
        object Label5: TLabel
          Left = 33
          Top = 76
          Width = 53
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44208#51032#44396#48516
        end
        object Label6: TLabel
          Left = 33
          Top = 100
          Width = 53
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #51089#49457#48512#49436
        end
        object Label10: TLabel
          Left = 33
          Top = 124
          Width = 53
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #51068#47144#48264#54840
        end
        object Label24: TLabel
          Left = 135
          Top = 123
          Width = 6
          Height = 12
          Caption = '~'
        end
        object Label30: TLabel
          Left = 130
          Top = 50
          Width = 6
          Height = 12
          Caption = '~'
        end
        object Label4: TLabel
          Left = 35
          Top = 32
          Width = 53
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #51089#49457#51068#51088
        end
        object Label8: TLabel
          Left = 39
          Top = 12
          Width = 48
          Height = 12
          Caption = #49324' '#50629' '#51109
        end
        object DBLCBox06: TDBLookupComboBox
          Left = 90
          Top = 72
          Width = 138
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GCCmnDMS.DS06
          TabOrder = 0
        end
        object Edt_Dept: TEdit
          Left = 90
          Top = 96
          Width = 35
          Height = 20
          CharCase = ecUpperCase
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 1
        end
        object DBLCBoxCU: TDBLookupComboBox
          Left = 128
          Top = 96
          Width = 100
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = GCCmnDMS.DSCU
          TabOrder = 2
          OnKeyDown = DBLCBoxCUKeyDown
        end
        object BitBtn1: TBitBtn
          Left = 229
          Top = 95
          Width = 22
          Height = 21
          TabOrder = 3
          OnClick = BitBtn1Click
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
        object Med_SNo: TMaskEdit
          Left = 90
          Top = 120
          Width = 35
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 3
          TabOrder = 4
        end
        object MEd_ENo: TMaskEdit
          Left = 149
          Top = 120
          Width = 35
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 3
          TabOrder = 5
        end
        object DTPR1: TDateTimePicker
          Left = 39
          Top = 47
          Width = 90
          Height = 20
          Date = 36311.398309606500000000
          Time = 36311.398309606500000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 6
        end
        object DTPR2: TDateTimePicker
          Left = 140
          Top = 47
          Width = 88
          Height = 20
          Date = 36311.400886805600000000
          Time = 36311.400886805600000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 7
        end
        object bbtnDateSelector: TBitBtn
          Left = 229
          Top = 47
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
          TabOrder = 8
          OnClick = bbtnDateSelectorClick
        end
        object BitBtnNot: TBitBtn
          Left = 143
          Top = 145
          Width = 110
          Height = 30
          Hint = #49688#51077#51204#54364' '#51473' '#48120#52376#47532#46108' '#45236#50669#51012' '#51312#54924#54633#45768#45796'.'
          Caption = #48120#52376#47532#45236#50669
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 9
          OnClick = BitBtnNotClick
        end
        object BitBtnSel: TBitBtn
          Left = 34
          Top = 145
          Width = 110
          Height = 30
          Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
          Caption = #52376#47532#45236#50669'(&F)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 10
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
        object DBLCBox07: TDBLookupComboBox
          Left = 104
          Top = 9
          Width = 139
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GCCmnDMS.DS07
          TabOrder = 11
          OnKeyDown = DBLCBox07KeyDown
        end
      end
      object Panel11: TPanel
        Left = 0
        Top = 0
        Width = 312
        Height = 31
        Align = alTop
        TabOrder = 2
        object rb_CreditCard: TRadioButton
          Left = 9
          Top = 8
          Width = 77
          Height = 17
          Caption = #49888#50857#52852#46300
          Checked = True
          TabOrder = 0
          TabStop = True
          OnClick = rb_CreditCardClick
        end
        object rb_CashCard: TRadioButton
          Left = 87
          Top = 8
          Width = 77
          Height = 17
          Caption = #54788#44552#50689#49688#51613
          TabOrder = 1
          OnClick = rb_CreditCardClick
        end
        object rb_ACCOUNT: TRadioButton
          Left = 183
          Top = 8
          Width = 77
          Height = 17
          Caption = #51077#44552#44228#51340
          TabOrder = 2
          OnClick = rb_CreditCardClick
        end
      end
      object DBGrid3: TDBGrid
        Left = 0
        Top = 247
        Width = 312
        Height = 308
        Align = alClient
        BorderStyle = bsNone
        DataSource = dsSlipData
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 3
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnCellClick = DBGrid3CellClick
        OnDblClick = DBGrid3DblClick
        OnTitleClick = DBGridSortOfColumn
        Columns = <
          item
            Expanded = False
            FieldName = 'c_SheetNo'
            Title.Alignment = taCenter
            Title.Caption = #44208#51032'('#50836#52397')'#49436#48264#54840
            Width = 104
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuSLP_CD'
            Title.Alignment = taCenter
            Width = 31
            Visible = True
          end
          item
            Alignment = taCenter
            Color = clWhite
            Expanded = False
            FieldName = 'CaSAC'
            Title.Alignment = taCenter
            Width = 60
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'FIS_DTE'
            Title.Alignment = taCenter
            Width = 84
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'BIL_NO'
            Title.Alignment = taCenter
            Title.Caption = #48264#54840
            Width = 30
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuFKC'
            Title.Alignment = taCenter
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuDEPT_CD'
            Title.Alignment = taCenter
            Title.Caption = #51089#49457#48512#49436
            Width = 89
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TITLE'
            Title.Alignment = taCenter
            Width = 202
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'D_SUM'
            Title.Alignment = taCenter
            Width = 147
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CaExeNM'
            Title.Alignment = taCenter
            Visible = False
          end>
      end
    end
  end
  object qry_CreditCard: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterEdit = qry_TaxAfterEdit
    OnNewRecord = qry_TaxNewRecord
    Parameters = <
      item
        Name = 'HOSPI'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'REG_NO'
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
      '    SLP_ACT_CD,'
      '    '#39' '#39' FLAG'
      'FROM GCATCHDC'
      'WHERE   HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND REG_NO  = :REG_NO'
      'AND RTRIM(SLIP_NO) IS NOT NULL'
      'AND SLP_ACT_CD >= '#39'7'#39
      'AND KIND = '#39'2'#39)
    Left = 253
    Top = 384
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
    object qry_CreditCardSLP_ACT_CD: TStringField
      DisplayLabel = #44208#51032#49436' '#52376#47532#45800#44228
      FieldName = 'SLP_ACT_CD'
      Visible = False
      Size = 1
    end
    object qry_CreditCardREG_NO: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436#46321#47197#48264#54840
      FieldName = 'REG_NO'
      Visible = False
    end
  end
  object ds_CreditCard: TDataSource
    DataSet = qry_CreditCard
    Left = 282
    Top = 384
  end
  object qryHelp: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'CODE'
        Size = -1
        Value = Null
      end
      item
        Name = 'NAME'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT a.ID CODE, a.NM NAME '
      '  FROM GAINSAMV a'
      'WHERE (a.ID LIKE :CODE OR a.NM LIKE :NAME)'
      '     AND a.RET_DTE IS NULL'
      '     AND a.GUBUN = '#39'M'#39)
    Left = 253
    Top = 412
    object qryHelpCODE: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'CODE'
      Size = 13
    end
    object qryHelpNAME: TStringField
      DisplayLabel = #47749#52845
      FieldName = 'NAME'
    end
  end
  object dsHelp: TDataSource
    DataSet = qryHelp
    Left = 282
    Top = 412
  end
  object dsSlipData: TDataSource
    DataSet = qrySlipData
    Left = 282
    Top = 355
  end
  object qrySlipData: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = qrySlipDataCalcFields
    Parameters = <>
    SQL.Strings = (
      'select  /*+ index_asc(b PK_GCPSLPFT) */'
      '               c.HOSPI              HOSPI,'
      '                a.DEPT_CD           DEPT_CD,'
      '                a.SLP_ACT_CD    SLP_ACT_CD,'
      '                a.FIS_DTE           FIS_DTE,'
      '                a.REGDTE            REGDTE,'
      '                a.SLP_CD            SLP_CD,'
      '                c.BIL_NO            BIL_NO,'
      '                a.SEQNO             SEQNO,'
      '                b.FUNDS_KND_CD  FUNDS_KND_CD,'
      
        '                ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 ' +
        'THEN b.TITLE else b.TITLE+'#39' '#50808' '#39'+CONVERT(VARCHAR(5), a.COUNTS - 1' +
        ')+'#39' '#44148#39' END, b.COMMENTS) TITLE,'
      '                a.D_SUM             D_SUM,'
      '                a.C_SUM             C_SUM,'
      '                c.VENDOR            VENDOR,'
      '                a.EXENM         EXENM,'
      '                a.BUD_SEQNO     BUD_SEQNO,'
      '                a.GUBUN         GUBUN,'
      '                a.GUBUN1        GUBUN1,'
      
        '                b.FIS_DTE + '#39'-'#39' + b.SLP_CD + '#39'-'#39' + ISNULL(b.BIL_' +
        'NO,b.SEQNO) AS REQ_NO      '
      '   from ('
      '                 select DEPT_CD,'
      '                            MAX(SLP_ACT_CD)     SLP_ACT_CD,'
      '                            REGDTE,'
      '                            SLP_CD,'
      '                            SEQNO,'
      '                            MIN(FIS_DTE)            FIS_DTE,'
      '                            COUNT(DISTINCT TITLE)   COUNTS,'
      '                            SUM(D_MONY)             D_SUM,'
      '                            SUM(C_MONY)             C_SUM,'
      '                            EXENM                   EXENM,'
      '                BUD_SEQNO               BUD_SEQNO,'
      '                GUBUN                   GUBUN,'
      '                GUBUN1                  GUBUN1'
      '                  from GCPSLPFT'
      '                 where FIS_DTE BETWEEN '#39'20040119'#39' AND '#39'20040419'#39
      '                   and SLP_CD LIKE '#39'1'#39' + '#39'%'#39
      '                   and SEQNO BETWEEN '#39'000'#39'  and '#39'999'#39
      '                   and SLP_ACT_CD < '#39'9'#39
      '                   and REGDTE BETWEEN '#39'0'#39' AND '#39'9'#39
      
        '                   and ((COST_UNT IS NULL) OR (COST_UNT LIKE RTR' +
        'IM('#39#39') + '#39'%'#39'))'
      
        '                   and ((DEPT_CD IS NULL) OR (DEPT_CD LIKE RTRIM' +
        '('#39#39') + '#39'%'#39'))'
      '                   and HOSPI LIKE RTRIM('#39'1'#39') + '#39'%'#39
      
        '             group by DEPT_CD, REGDTE, SLP_CD,SEQNO, EXENM, BUD_' +
        'SEQNO, GUBUN, GUBUN1'
      '                ) a, GCPSLPFT b, GCSLIPFT c'
      '  where a.FIS_DTE       = b.FIS_DTE'
      '        and     a.SLP_CD        = b.SLP_CD'
      '        and     a.SEQNO = b.SEQNO'
      '        and     a.REGDTE        = b.REGDTE'
      '        and b.ROWNO = (select MIN(ROWNO) from GCPSLPFT'
      '                      where FIS_DTE = b.FIS_DTE'
      '                        and SLP_CD  = b.SLP_CD'
      '                        and SEQNO   = b.SEQNO'
      '                        and REGDTE  = b.REGDTE )'
      '        and     b.REGDTE        *= c.REGDTE'
      '        and     b.SLP_CD        *= c.SLP_CD'
      '        and     b.SEQNO *= c.SEQNO'
      '        and     b.ROWNO *= c.ROWNO'
      '        and (a.FIS_DTE+a.SLP_CD+a.SEQNO+a.REGDTE) not in'
      
        '                      (select aa.FIS_DTE+aa.SLP_CD+aa.SEQNO+aa.R' +
        'EGDTE'
      '                         from GCPSLPFT aa, GCCACCTT bb'
      
        '                        where aa.FIS_DTE BETWEEN '#39'20040119'#39' AND ' +
        #39'20040419'#39
      
        '                          and ( aa.SLP_CD      = '#39'2'#39' OR aa.GUBUN' +
        ' = '#39'2'#39')'
      '                          and aa.SEQNO BETWEEN '#39'000'#39' and '#39'999'#39
      '                          and aa.REGDTE BETWEEN '#39'0'#39' AND '#39'9'#39
      '                          and aa.SLP_ACT_CD  < '#39'3'#39
      '                          and aa.EXENM       = '#39'GC2'#39
      '                          and aa.ACCT_CD     = bb.ACCT_CD'
      '                          and bb.BUD_AGRE_YN = '#39'Y'#39
      '                        )'
      '  order by a.FIS_DTE, a.SLP_CD, c.BIL_NO'
      '')
    Left = 253
    Top = 355
    object qrySlipDataSLP_ACT_CD: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 20
      FieldName = 'SLP_ACT_CD'
      Visible = False
    end
    object qrySlipDataLuSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'LuSAC'
      LookupDataSet = GCCmnDMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_ACT_CD'
      LookupCache = True
      Lookup = True
    end
    object qrySlipDataCaSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'CaSAC'
      Calculated = True
    end
    object qrySlipDataFIS_DTE: TStringField
      DisplayLabel = #51648#52636#50696#51221#51068#51088
      DisplayWidth = 20
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object qrySlipDataSLP_CD: TStringField
      DisplayLabel = #44208#51032#44396#48516
      DisplayWidth = 20
      FieldName = 'SLP_CD'
      Visible = False
    end
    object qrySlipDataLuSLP_CD: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'LuSLP_CD'
      LookupDataSet = GCCmnDMS.CDSet06
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object qrySlipDataFUNDS_KND_CD: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 20
      FieldName = 'FUNDS_KND_CD'
      Visible = False
    end
    object qrySlipDataLuFKC: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'LuFKC'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_KND_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object qrySlipDataTITLE: TStringField
      DisplayLabel = #54408#47749
      DisplayWidth = 70
      FieldName = 'TITLE'
      ReadOnly = True
      Size = 70
    end
    object qrySlipDataD_SUM: TFloatField
      DisplayLabel = #44552#50529
      DisplayWidth = 25
      FieldName = 'D_SUM'
      ReadOnly = True
      currency = True
    end
    object qrySlipDataC_SUM: TFloatField
      DisplayLabel = #45824#48320#44552#50529
      DisplayWidth = 20
      FieldName = 'C_SUM'
      ReadOnly = True
      currency = True
    end
    object qrySlipDataREGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object qrySlipDataSEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object qrySlipDatac_MONEY: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_MONEY'
      Size = 60
      Calculated = True
    end
    object qrySlipDatac_TITLE: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_TITLE'
      Calculated = True
    end
    object qrySlipDatac_DEPT: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_DEPT'
      Calculated = True
    end
    object qrySlipDataVENDOR_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'VENDOR_NM'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      Lookup = True
    end
    object qrySlipDataPRESI: TStringField
      FieldKind = fkLookup
      FieldName = 'PRESI'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'PRESI'
      KeyFields = 'VENDOR'
      Lookup = True
    end
    object qrySlipDatac_SheetNo: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436#48264#54840
      FieldKind = fkCalculated
      FieldName = 'c_SheetNo'
      Calculated = True
    end
    object qrySlipDataVENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object qrySlipDataDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object qrySlipDataLuDEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object qrySlipDataEXENM: TStringField
      DisplayLabel = #46321#47197
      FieldName = 'EXENM'
    end
    object qrySlipDataCaExeNM: TStringField
      DisplayLabel = 'EXE'
      FieldKind = fkCalculated
      FieldName = 'CaExeNM'
      Size = 30
      Calculated = True
    end
    object qrySlipDataGUBUN: TStringField
      FieldName = 'GUBUN'
    end
    object qrySlipDataGUBUN1: TStringField
      FieldName = 'GUBUN1'
    end
    object qrySlipDataBUD_SEQNO: TIntegerField
      FieldName = 'BUD_SEQNO'
    end
    object qrySlipDataBIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object qrySlipDataHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object qrySlipDataREQ_NO: TStringField
      FieldName = 'REQ_NO'
      Size = 32
    end
  end
  object qry_CashCard: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterEdit = qry_TaxAfterEdit
    OnNewRecord = qry_TaxNewRecord
    Parameters = <
      item
        Name = 'HOSPI'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'REG_NO'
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
      '    IN_YN,'
      '    '#39' '#39' FLAG,'
      '    ACCT_CD,'
      '    ACCT_NM'
      'FROM GCATCHDC'
      'WHERE  HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND REG_NO  = :REG_NO'
      'AND KIND = '#39'3'#39)
    Left = 253
    Top = 446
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
      DisplayLabel = #44208#51032#49436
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
    object StringField26: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436#46321#47197#48264#54840
      FieldName = 'REG_NO'
      Visible = False
    end
    object StringField27: TStringField
      DisplayLabel = #47588#52636#51077
      FieldName = 'IN_YN'
      Visible = False
      Size = 1
    end
    object StringField28: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Visible = False
      Size = 9
    end
    object StringField29: TStringField
      DisplayLabel = #44228#51221#47749
      FieldName = 'ACCT_NM'
      Visible = False
      Size = 100
    end
  end
  object ds_CashCard: TDataSource
    DataSet = qry_CashCard
    Left = 282
    Top = 446
  end
  object qryHelp_cash: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'CODE'
        Size = -1
        Value = Null
      end
      item
        Name = 'NAME'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT a.ID CODE, a.NM NAME '
      '  FROM GAINSAMV a'
      'WHERE (a.ID LIKE :CODE OR a.NM LIKE :NAME)'
      '     AND a.RET_DTE IS NULL'
      '     AND a.GUBUN = '#39'M'#39)
    Left = 255
    Top = 476
    object StringField1: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'CODE'
      Size = 13
    end
    object StringField2: TStringField
      DisplayLabel = #47749#52845
      FieldName = 'NAME'
    end
  end
  object dsHelp_cash: TDataSource
    DataSet = qryHelp_cash
    Left = 284
    Top = 476
  end
  object qry_BNK_ID: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'HOSPI'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'REG_NO'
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
      '    IN_YN,'
      '    '#39' '#39' FLAG,'
      '    ACCT_CD,'
      '    ACCT_NM,'
      '    ELECTTAX_DIV,'
      '    BNK_CD,'
      '    BNK_NM,'
      '   SVG_OWNR'
      'FROM GCATCHDC'
      'WHERE  HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND REG_NO  = :REG_NO'
      'AND KIND in ('#39'4'#39', '#39'5'#39','#39'6'#39')'
      '')
    Left = 255
    Top = 502
    object StringField7: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840'/'#49324#50896#48264#54840
      FieldName = 'MAIN_NO'
      Size = 13
    end
    object StringField12: TStringField
      DisplayLabel = #44144#47000#52376'/'#49324#50896#47749
      FieldName = 'MAIN_NM'
      Size = 40
    end
    object qry_BNK_IDBNK_NM: TStringField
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
    object qry_BNK_IDSVG_OWNR: TStringField
      DisplayLabel = #50696#44552#51452
      FieldName = 'SVG_OWNR'
      Size = 30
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
    object StringField3: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField5: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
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
    object qry_BNK_IDBNK_CD: TStringField
      DisplayLabel = #51008#54665#53076#46300
      FieldName = 'BNK_CD'
      Visible = False
      Size = 4
    end
  end
  object ds_BNK_ID: TDataSource
    DataSet = qry_BNK_ID
    Left = 284
    Top = 502
  end
end
