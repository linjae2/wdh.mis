object GC8100S2N: TGC8100S2N
  Left = 491
  Top = 258
  Width = 977
  Height = 560
  Caption = 'GC8100S2N '#51077#44552#44228#51340
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 961
    Height = 522
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object pl_DocKinds: TPanel
      Left = 9
      Top = 9
      Width = 943
      Height = 41
      Align = alTop
      Alignment = taLeftJustify
      BorderWidth = 8
      Caption = #51077#44552#44228#51340' : '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object cbx_BNK_VEN: TCheckBox
        Tag = 4
        Left = 97
        Top = 10
        Width = 116
        Height = 17
        Caption = #44144#47000#52376' '#51077#44552#44228#51340
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = TabSheetVisibleChange
      end
      object cbx_BNK_ID: TCheckBox
        Tag = 5
        Left = 216
        Top = 10
        Width = 102
        Height = 17
        Caption = #51649#50896' '#51077#44552#44228#51340
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = TabSheetVisibleChange
      end
      object cbx_BNK_IDO: TCheckBox
        Tag = 6
        Left = 328
        Top = 10
        Width = 153
        Height = 17
        Caption = #51649#50896#50808' '#44060#51064' '#51077#44552#44228#51340
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = TabSheetVisibleChange
      end
    end
    object Panel9: TPanel
      Left = 9
      Top = 449
      Width = 943
      Height = 64
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      object lbl_count: TLabel
        Left = 16
        Top = 7
        Width = 52
        Height = 12
        Caption = #49324#50857#44148#49688
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl_amount: TLabel
        Left = 208
        Top = 7
        Width = 52
        Height = 12
        Caption = #49324#50857#44552#50529
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pl_ActionButtons: TPanel
        Left = 520
        Top = 23
        Width = 400
        Height = 35
        AutoSize = True
        BevelOuter = bvNone
        TabOrder = 0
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
          Left = 100
          Top = 0
          Width = 100
          Height = 35
          Hint = 'CDSET'#51200#51109
          Caption = #51200#51109
          TabOrder = 1
          OnClick = bbtn_SaveClick
        end
        object bbtn_Delete: TBitBtn
          Left = 200
          Top = 0
          Width = 100
          Height = 35
          Caption = #49325#51228
          TabOrder = 2
          OnClick = bbtn_DeleteClick
        end
        object bbtn_Exit: TBitBtn
          Left = 300
          Top = 0
          Width = 100
          Height = 35
          Caption = #51333#47308
          TabOrder = 3
          OnClick = bbtn_ExitClick
        end
        object btn_save: TBitBtn
          Left = 100
          Top = 0
          Width = 100
          Height = 35
          Hint = #50641#49472' '#51200#51109
          Caption = #51200#51109
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          Visible = False
          OnClick = btn_saveClick
          NumGlyphs = 2
          Spacing = 6
        end
      end
      object bbt_print1: TBitBtn
        Left = 10
        Top = 26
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
      object btn_sample: TBitBtn
        Left = 147
        Top = 26
        Width = 140
        Height = 35
        Caption = #45824#47049#51077#44552#44228#51340' sample'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = btn_sampleClick
        NumGlyphs = 2
        Spacing = 6
      end
      object btn_open: TBitBtn
        Left = 288
        Top = 26
        Width = 117
        Height = 35
        Caption = #50641#49472' '#48520#47084#50724#44592
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = btn_openClick
        Glyph.Data = {
          26020000424D2602000000000000760000002800000030000000120000000100
          040000000000B001000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
          000000000000000000000000000000FFFFFF0000000000000000666666600FFF
          FFFFFFFFFF00888888800888888888888806EEEEEF000888888888888808F000
          080000E666666666606EEEEEF000008F00000000808F00008000000E66666666
          06EEEEEF00000008F000000808F0000800000000E66666606EEEEEF060000000
          8F0000808F000080800000000E666606EEEEEF066600000008F00808F0000808
          8800000000E6606EEEEEF00000000000008F808F0000800000000000000E06EE
          EEEF000000000000000808F0000800000000000000006EEEEEF0000000000000
          00008F00008F0000000000000006EEEEEF080000000000000008F0000808F000
          00000000006EEEEEF066800000000000008F000080008F000000000006EEEEEF
          066668000000000008F00008F00008F0000000006EEEEEF0E666668000000000
          8F0000808F00008F00000006EEEEEF000E66666800000008F000080008F00008
          F000006EEEEEF00000E666668000008FFFFF8000008FFFFF8F000FFFFFFF0000
          000EEEEEE8000888888800000008888888000000000000000000000000000000
          00000000000000000000}
        NumGlyphs = 2
        Spacing = 6
      end
    end
    object Panel10: TPanel
      Left = 9
      Top = 50
      Width = 943
      Height = 399
      Align = alClient
      BevelOuter = bvNone
      BorderWidth = 8
      Caption = #51613#48729#51333#47448#47484' '#49440#53469#54616#50668' '#51452#49901#49884#50724'.'
      TabOrder = 2
      object pc_AttachDocs: TPageControl
        Left = 8
        Top = 8
        Width = 927
        Height = 383
        ActivePage = ts_BNK_VEN
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Style = tsFlatButtons
        TabOrder = 0
        OnChange = pc_AttachDocsChange
        object ts_BNK_VEN: TTabSheet
          Caption = #44144#47000#52376' '#51077#44552#44228#51340
          object pl_BNK_VEN: TPanel
            Left = 0
            Top = 0
            Width = 919
            Height = 353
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
            object Panel6: TPanel
              Left = 2
              Top = 2
              Width = 46
              Height = 349
              Align = alLeft
              BorderWidth = 12
              Color = 16577015
              TabOrder = 0
              object Label1: TLabel
                Left = 13
                Top = 13
                Width = 20
                Height = 323
                Align = alClient
                Caption = #44144' '#47000' '#52376' '#51077' '#44552' '#44228' '#51340
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clPurple
                Font.Height = -19
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                WordWrap = True
              end
            end
            object Panel3: TPanel
              Left = 48
              Top = 2
              Width = 869
              Height = 349
              Align = alClient
              TabOrder = 1
              object dbg_BNK_VEN: TDBGrid
                Left = 1
                Top = 1
                Width = 867
                Height = 347
                Align = alClient
                BorderStyle = bsNone
                DataSource = ds_BNK_VEN
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -12
                TitleFont.Name = #44404#47548#52404
                TitleFont.Style = []
                OnColExit = dbg_BNK_VENColExit
                OnEditButtonClick = dbg_BNK_VENEditButtonClick
                OnKeyDown = dbg_BNK_VENKeyDown
                OnTitleClick = dbg_BNK_VENTitleClick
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
                    Title.Caption = #51008#54665#47749
                    Width = 118
                    Visible = True
                  end
                  item
                    Alignment = taCenter
                    Expanded = False
                    FieldName = 'CREDIT_NO'
                    Title.Alignment = taCenter
                    Title.Caption = #44228#51340#48264#54840
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'AMOUNT'
                    Title.Alignment = taCenter
                    Title.Caption = #44552#50529
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'SVG_OWNR'
                    Title.Alignment = taCenter
                    Title.Caption = #50696#44552#51452
                    Width = 80
                    Visible = True
                  end
                  item
                    ButtonStyle = cbsEllipsis
                    Expanded = False
                    FieldName = 'ACCT_CD'
                    Title.Alignment = taCenter
                    Title.Caption = #44228#51221#53076#46300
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
                    Title.Caption = #54408#47749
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
            object pl_AC: TPanel
              Left = 203
              Top = 58
              Width = 230
              Height = 191
              BevelOuter = bvNone
              BorderWidth = 1
              Color = 16753828
              TabOrder = 2
              Visible = False
              object dbg_Ac: TDBGrid
                Left = 1
                Top = 1
                Width = 228
                Height = 189
                Align = alClient
                BorderStyle = bsNone
                Color = 16250879
                Ctl3D = False
                DataSource = DSAC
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
                OnDblClick = dbg_AcDblClick
                OnKeyDown = dbg_AcKeyDown
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'CODE'
                    Title.Alignment = taCenter
                    Title.Caption = #53076#46300
                    Title.Color = 13294591
                    Title.Font.Charset = DEFAULT_CHARSET
                    Title.Font.Color = 18653
                    Title.Font.Height = -12
                    Title.Font.Name = #44404#47548#52404
                    Title.Font.Style = []
                    Width = 85
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'NAME'
                    Title.Alignment = taCenter
                    Title.Caption = #47749#52845
                    Title.Color = 13294591
                    Title.Font.Charset = DEFAULT_CHARSET
                    Title.Font.Color = 18653
                    Title.Font.Height = -12
                    Title.Font.Name = #44404#47548#52404
                    Title.Font.Style = []
                    Width = 119
                    Visible = True
                  end>
              end
            end
            object pl_BNK: TPanel
              Left = 459
              Top = 54
              Width = 190
              Height = 191
              BevelOuter = bvNone
              BorderWidth = 1
              Color = 16753828
              TabOrder = 3
              Visible = False
              object dbg_BANK: TDBGrid
                Left = 1
                Top = 1
                Width = 188
                Height = 189
                Align = alClient
                BorderStyle = bsNone
                Color = 16250879
                Ctl3D = False
                DataSource = DSBANK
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
                OnDblClick = dbg_BANKDblClick
                OnExit = dbg_BANKExit
                OnKeyDown = dbg_BANKKeyDown
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'CCD'
                    Title.Alignment = taCenter
                    Title.Caption = #53076#46300
                    Title.Color = 13294591
                    Title.Font.Charset = DEFAULT_CHARSET
                    Title.Font.Color = 18653
                    Title.Font.Height = -12
                    Title.Font.Name = #44404#47548#52404
                    Title.Font.Style = []
                    Width = 40
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'CODNAME'
                    Title.Alignment = taCenter
                    Title.Caption = #47749#52845
                    Title.Color = 13294591
                    Title.Font.Charset = DEFAULT_CHARSET
                    Title.Font.Color = 18653
                    Title.Font.Height = -12
                    Title.Font.Name = #44404#47548#52404
                    Title.Font.Style = []
                    Width = 119
                    Visible = True
                  end>
              end
            end
          end
        end
        object ts_BNK_ID: TTabSheet
          Caption = #51649#50896' '#51077#44552#44228#51340
          ImageIndex = 3
          object pl_BNK_ID: TPanel
            Left = 0
            Top = 0
            Width = 919
            Height = 369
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
            object Panel14: TPanel
              Left = 2
              Top = 2
              Width = 46
              Height = 365
              Align = alLeft
              BorderWidth = 12
              Color = 16577015
              TabOrder = 0
              object Label7: TLabel
                Left = 13
                Top = 13
                Width = 21
                Height = 114
                Align = alClient
                Caption = #49324' '#50896' '#44228' '#51340' '#48264' '#54840
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clPurple
                Font.Height = -19
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                WordWrap = True
              end
            end
            object dbg_BNK_ID: TDBGrid
              Left = 48
              Top = 2
              Width = 869
              Height = 365
              Align = alClient
              BorderStyle = bsNone
              DataSource = ds_BNK_ID
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnColExit = dbg_BNK_VENColExit
              OnEditButtonClick = dbg_BNK_VENEditButtonClick
              OnKeyDown = dbg_BNK_VENKeyDown
              OnTitleClick = dbg_BNK_VENTitleClick
              Columns = <
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'MAIN_NO'
                  Title.Alignment = taCenter
                  Width = 80
                  Visible = True
                end
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'MAIN_NM'
                  Title.Alignment = taCenter
                  Width = 140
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
                  Title.Caption = #51008#54665#47749
                  Width = 118
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'CREDIT_NO'
                  Title.Alignment = taCenter
                  Title.Caption = #44228#51340#48264#54840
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
                  Title.Caption = #50696#44552#51452
                  Width = 80
                  Visible = True
                end
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'ACCT_CD'
                  Title.Alignment = taCenter
                  Title.Caption = #44228#51221#53076#46300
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
                  Title.Caption = #54408#47749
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
            object pl_CodeHelp: TPanel
              Left = 59
              Top = 18
              Width = 230
              Height = 191
              BevelOuter = bvNone
              BorderWidth = 1
              Color = 16753828
              TabOrder = 2
              Visible = False
              object dbg_Help: TDBGrid
                Left = 1
                Top = 1
                Width = 228
                Height = 189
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
                OnTitleClick = dbg_BNK_VENTitleClick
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
          end
        end
        object ts_BNK_IDO: TTabSheet
          Caption = #51649#50896#50808' '#44060#51064' '#51077#44552#44228#51340
          ImageIndex = 2
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 919
            Height = 353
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
            object Panel4: TPanel
              Left = 2
              Top = 2
              Width = 46
              Height = 349
              Align = alLeft
              BorderWidth = 12
              Color = 16577015
              TabOrder = 0
              object Label2: TLabel
                Left = 13
                Top = 13
                Width = 20
                Height = 323
                Align = alClient
                Caption = #51649' '#50896' '#50808'  '#44228' '#51340' '#48264' '#54840
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clPurple
                Font.Height = -19
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                WordWrap = True
              end
            end
            object dbg_BNK_IDO: TDBGrid
              Left = 48
              Top = 2
              Width = 869
              Height = 349
              Align = alClient
              BorderStyle = bsNone
              DataSource = ds_BNK_IDO
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnColExit = dbg_BNK_VENColExit
              OnEditButtonClick = dbg_BNK_VENEditButtonClick
              OnKeyDown = dbg_BNK_VENKeyDown
              OnTitleClick = dbg_BNK_VENTitleClick
              Columns = <
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'MAIN_NO'
                  Title.Alignment = taCenter
                  Title.Caption = #44396#48516
                  Width = 0
                  Visible = True
                end
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'MAIN_NM'
                  Title.Alignment = taCenter
                  Title.Caption = #44396#48516#47749
                  Width = 0
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'SVG_OWNR'
                  Title.Alignment = taCenter
                  Title.Caption = #50696#44552#51452
                  Width = 138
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
                  Title.Caption = #51008#54665#47749
                  Width = 118
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'CREDIT_NO'
                  Title.Alignment = taCenter
                  Title.Caption = #44228#51340#48264#54840
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'AMOUNT'
                  Title.Alignment = taCenter
                  Visible = True
                end
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'ACCT_CD'
                  Title.Alignment = taCenter
                  Title.Caption = #44228#51221#53076#46300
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
                  Title.Caption = #54408#47749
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
        object ts_excel: TTabSheet
          Caption = #45824#47049#51077#44552#44228#51340' '#50641#49472#47196#46300
          ImageIndex = 3
          TabVisible = False
          object StringGrid1: TAdvColumnGrid
            Left = 0
            Top = 0
            Width = 919
            Height = 369
            Cursor = crDefault
            Align = alClient
            ColCount = 11
            DefaultRowHeight = 21
            FixedColor = 15132390
            FixedCols = 0
            RowCount = 2
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 0
            ActiveCellFont.Charset = DEFAULT_CHARSET
            ActiveCellFont.Color = clWindowText
            ActiveCellFont.Height = -11
            ActiveCellFont.Name = 'MS Sans Serif'
            ActiveCellFont.Style = [fsBold]
            ColumnHeaders.Strings = (
              #49692#48264
              #49324#50629#51088#46321#47197#48264#54840'/'#49324#50896#48264#54840
              #44144#47000#52376'/'#49324#50896#47749
              #51008#54665#53076#46300
              #51008#54665#47749
              #44228#51340#48264#54840
              #44552#50529
              #50696#44552#51452
              #44228#51221#53076#46300
              #44228#51221#47749
              #54408#47749)
            ControlLook.FixedGradientHoverFrom = clGray
            ControlLook.FixedGradientHoverTo = clWhite
            ControlLook.FixedGradientDownFrom = clGray
            ControlLook.FixedGradientDownTo = clSilver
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
            Filter = <>
            FilterDropDown.Font.Charset = DEFAULT_CHARSET
            FilterDropDown.Font.Color = clWindowText
            FilterDropDown.Font.Height = -11
            FilterDropDown.Font.Name = 'MS Sans Serif'
            FilterDropDown.Font.Style = []
            FilterDropDown.Height = 200
            FilterDropDown.Width = 200
            FilterDropDownClear = '(All)'
            FixedColWidth = 60
            FixedRowAlways = True
            FixedFont.Charset = DEFAULT_CHARSET
            FixedFont.Color = clWindowText
            FixedFont.Height = -11
            FixedFont.Name = 'Tahoma'
            FixedFont.Style = [fsBold]
            FloatFormat = '%.2f'
            Look = glSoft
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
            SelectionColor = 12937281
            SelectionTextColor = clWhite
            SortSettings.AutoColumnMerge = True
            SortSettings.Show = True
            Version = '3.1.2.2'
            Columns = <
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taLeftJustify
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #49692#48264
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -13
                PrintFont.Name = #44404#47548#52404
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 60
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taCenter
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #49324#50629#51088#46321#47197#48264#54840'/'#49324#50896#48264#54840
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = DEFAULT_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -11
                PrintFont.Name = 'Tahoma'
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 135
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taLeftJustify
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #44144#47000#52376'/'#49324#50896#47749
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -13
                PrintFont.Name = #44404#47548#52404
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 132
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taCenter
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #51008#54665#53076#46300
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = DEFAULT_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -11
                PrintFont.Name = 'Tahoma'
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 91
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taLeftJustify
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #51008#54665#47749
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -13
                PrintFont.Name = #44404#47548#52404
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 156
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taCenter
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #44228#51340#48264#54840
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -13
                PrintFont.Name = #44404#47548#52404
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 167
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taCenter
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNone
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #44552#50529
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = DEFAULT_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -11
                PrintFont.Name = 'Tahoma'
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 65
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taCenter
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edUpperCase
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #50696#44552#51452
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = DEFAULT_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -11
                PrintFont.Name = 'Tahoma'
                PrintFont.Style = []
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 65
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taLeftJustify
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #44228#51221#53076#46300
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -13
                PrintFont.Name = #44404#47548#52404
                PrintFont.Style = []
                ReadOnly = False
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 70
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taCenter
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #44228#51221#47749
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -13
                PrintFont.Name = #44404#47548#52404
                PrintFont.Style = []
                ReadOnly = False
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 121
              end
              item
                AutoMinSize = 0
                AutoMaxSize = 0
                Alignment = taLeftJustify
                Borders = []
                BorderPen.Color = clSilver
                CheckFalse = 'N'
                CheckTrue = 'Y'
                Color = clWindow
                ColumnPopupType = cpFixedCellsRClick
                DropDownCount = 8
                EditLength = 0
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #54408#47749
                HeaderAlignment = taCenter
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -12
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = [fsBold]
                MinSize = 0
                MaxSize = 0
                Password = False
                PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
                PrintColor = clWhite
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -13
                PrintFont.Name = #44404#47548#52404
                PrintFont.Style = []
                ReadOnly = False
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 173
              end>
            ColWidths = (
              60
              135
              132
              91
              156
              167
              65
              65
              70
              121
              173)
          end
        end
      end
    end
  end
  object qry_BNK_VEN: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterEdit = qry_BNK_VENAfterEdit
    OnNewRecord = qry_BNK_VENNewRecord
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
      'AND KIND = '#39'4'#39
      '')
    Left = 74
    Top = 199
    object qry_BNK_VENREQ_NO: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object qry_BNK_VENKIND: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Size = 1
    end
    object qry_BNK_VENSEQ: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object qry_BNK_VENSLIP_NO: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
    end
    object qry_BNK_VENMAIN_NO: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'MAIN_NO'
      EditMask = '#############;0;'
      Size = 13
    end
    object qry_BNK_VENMAIN_NM: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldName = 'MAIN_NM'
      Size = 40
    end
    object qry_BNK_VENACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object qry_BNK_VENACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object qry_BNK_VENPUB_DTE: TStringField
      DisplayLabel = #48156#54665#51068
      FieldName = 'PUB_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object qry_BNK_VENREMARK: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'REMARK'
      Size = 500
    end
    object qry_BNK_VENAMOUNT: TBCDField
      DisplayLabel = #44277#44553#44032#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object qry_BNK_VENTAX: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      DisplayFormat = '#,##0'
      Precision = 13
      Size = 2
    end
    object qry_BNK_VENSUMMONEY: TBCDField
      DisplayLabel = #54633#44228#44552#50529
      FieldName = 'SUMMONEY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object qry_BNK_VENFLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object qry_BNK_VENCREDIT_NO: TStringField
      FieldName = 'CREDIT_NO'
    end
    object qry_BNK_VENHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object qry_BNK_VENREG_NO: TStringField
      FieldName = 'REG_NO'
    end
    object qry_BNK_VENIN_YN: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 1
      FieldName = 'IN_YN'
      Size = 1
    end
    object qry_BNK_VENlu_INYN: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'lu_INYN'
      LookupDataSet = qry_CCD
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'IN_YN'
      Size = 4
      Lookup = True
    end
    object qry_BNK_VENELECTTAX_DIV: TStringField
      DisplayLabel = #51204#51088#49464#44552#44228#49328#49436#44396#48516
      FieldName = 'ELECTTAX_DIV'
      Size = 1
    end
    object qry_BNK_VENlu_ELECTTAX_DIV: TStringField
      DisplayLabel = #51204#51088#49464#44552#44228#49328#49436#44396#48516
      DisplayWidth = 6
      FieldKind = fkLookup
      FieldName = 'lu_ELECTTAX_DIV'
      LookupDataSet = qry_124
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ELECTTAX_DIV'
      Size = 14
      Lookup = True
    end
    object qry_BNK_VENBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 4
    end
    object qry_BNK_VENBNK_NM: TStringField
      FieldName = 'BNK_NM'
      Size = 50
    end
    object qry_BNK_VENSVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
  end
  object ds_BNK_VEN: TDataSource
    DataSet = qry_BNK_VEN
    Left = 120
    Top = 199
  end
  object qryHelp: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME , a.BNK_CD,b.CODNAME BNKN' +
        'M ,a.SVG_OWNR,a.ACCNO '
      'FROM GEVNDIFT a , CCCODEST b'
      
        '//WHERE (a.BIZSNO LIKE '#39'1048137225%'#39' OR a.VENDOR_NM LIKE '#39'104813' +
        '7225%'#39') '
      
        'WHERE (a.BIZSNO LIKE '#39'1048137225%'#39' OR a.VENDOR_NM LIKE '#39'10481372' +
        '25%'#39') '
      'AND   ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      'and   b.CODEGUBN = '#39'107'#39
      'and   a.BNK_CD  *=b.CCD')
    Left = 162
    Top = 199
    object qryHelpCODE: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'CODE'
      Size = 13
    end
    object qryHelpNAME: TStringField
      DisplayLabel = #47749#52845
      FieldName = 'NAME'
      Size = 40
    end
    object qryHelpBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 4
    end
    object qryHelpBNKNM: TStringField
      FieldName = 'BNKNM'
      Size = 100
    end
    object qryHelpSVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
    object qryHelpACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 17
    end
  end
  object dsHelp: TDataSource
    DataSet = qryHelp
    Left = 208
    Top = 199
  end
  object ds_CCD: TDataSource
    DataSet = qry_CCD
    Left = 208
    Top = 230
  end
  object qry_CCD: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'105'#39
      'ORDER BY CCD')
    Left = 162
    Top = 230
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 162
    Top = 294
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 208
    Top = 294
  end
  object qry_124: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'124'#39
      'ORDER BY CCD')
    Left = 162
    Top = 262
  end
  object ds_124: TDataSource
    DataSet = qry_124
    Left = 208
    Top = 262
  end
  object qry_BNK_ID: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterEdit = qry_BNK_VENAfterEdit
    OnNewRecord = qry_BNK_VENNewRecord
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
      'AND KIND = '#39'5'#39
      '')
    Left = 74
    Top = 230
    object StringField6: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField8: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Size = 1
    end
    object IntegerField3: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object StringField9: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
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
    object StringField22: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object StringField23: TStringField
      FieldName = 'REMARK'
      Size = 500
    end
    object BCDField3: TBCDField
      FieldName = 'TAX'
      Precision = 13
      Size = 2
    end
    object BCDField5: TBCDField
      FieldName = 'SUMMONEY'
      Precision = 16
      Size = 2
    end
    object StringField25: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object StringField26: TStringField
      FieldName = 'REG_NO'
    end
    object StringField27: TStringField
      FieldName = 'IN_YN'
      Size = 1
    end
    object StringField28: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField29: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object qry_BNK_IDBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 4
    end
    object qry_BNK_IDBNK_NM: TStringField
      FieldName = 'BNK_NM'
      Size = 50
    end
    object qry_BNK_IDSVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
  end
  object ds_BNK_ID: TDataSource
    DataSet = qry_BNK_ID
    Left = 120
    Top = 230
  end
  object CDSetBANK: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CCD,CODNAME '
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'107'#39
      '//WHERE CODEGUBN = '#39'910'#39)
    Left = 162
    Top = 334
  end
  object DSBANK: TDataSource
    DataSet = CDSetBANK
    Left = 208
    Top = 334
  end
  object qry_BNK_IDO: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterEdit = qry_BNK_VENAfterEdit
    OnNewRecord = qry_BNK_VENNewRecord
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
      'AND KIND = '#39'6'#39
      '')
    Left = 74
    Top = 262
    object StringField1: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField2: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Size = 1
    end
    object IntegerField1: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object StringField3: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
    end
    object StringField4: TStringField
      DisplayLabel = #49324#50896#48264#54840
      FieldName = 'MAIN_NO'
      Size = 13
    end
    object StringField5: TStringField
      DisplayLabel = #49324#50896#49457#47749
      FieldName = 'MAIN_NM'
      Size = 40
    end
    object StringField7: TStringField
      DisplayLabel = #49888#50857#52852#46300#48264#54840
      FieldName = 'CREDIT_NO'
    end
    object StringField12: TStringField
      DisplayLabel = #49324#50857#51068
      FieldName = 'PUB_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object BCDField1: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object StringField13: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object StringField14: TStringField
      FieldName = 'REMARK'
      Size = 500
    end
    object BCDField4: TBCDField
      FieldName = 'TAX'
      Precision = 13
      Size = 2
    end
    object BCDField6: TBCDField
      FieldName = 'SUMMONEY'
      Precision = 16
      Size = 2
    end
    object StringField15: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object StringField16: TStringField
      FieldName = 'REG_NO'
    end
    object StringField17: TStringField
      FieldName = 'IN_YN'
      Size = 1
    end
    object StringField18: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField19: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object StringField24: TStringField
      FieldName = 'BNK_CD'
      Size = 4
    end
    object StringField30: TStringField
      FieldName = 'BNK_NM'
      Size = 50
    end
    object StringField31: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
  end
  object ds_BNK_IDO: TDataSource
    DataSet = qry_BNK_IDO
    Left = 120
    Top = 262
  end
  object qry_BNK_ALL: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    AfterOpen = qry_BNK_ALLAfterOpen
    AfterEdit = qry_BNK_VENAfterEdit
    OnNewRecord = qry_BNK_VENNewRecord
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
      'AND KIND in  ('#39'4'#39','#39'5'#39','#39'6'#39')'
      '')
    Left = 74
    Top = 295
    object StringField32: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField33: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Size = 1
    end
    object IntegerField2: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object StringField34: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
    end
    object StringField35: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'MAIN_NO'
      EditMask = '#############;0;'
      Size = 13
    end
    object StringField36: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldName = 'MAIN_NM'
      Size = 40
    end
    object StringField37: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField38: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object StringField39: TStringField
      DisplayLabel = #48156#54665#51068
      FieldName = 'PUB_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object StringField40: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'REMARK'
      Size = 500
    end
    object BCDField7: TBCDField
      DisplayLabel = #44277#44553#44032#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object BCDField8: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      DisplayFormat = '#,##0'
      Precision = 13
      Size = 2
    end
    object BCDField9: TBCDField
      DisplayLabel = #54633#44228#44552#50529
      FieldName = 'SUMMONEY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object StringField41: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object StringField42: TStringField
      FieldName = 'CREDIT_NO'
    end
    object StringField43: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object StringField44: TStringField
      FieldName = 'REG_NO'
    end
    object StringField45: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 1
      FieldName = 'IN_YN'
      Size = 1
    end
    object StringField46: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'lu_INYN'
      LookupDataSet = qry_CCD
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'IN_YN'
      Size = 4
      Lookup = True
    end
    object StringField47: TStringField
      DisplayLabel = #51204#51088#49464#44552#44228#49328#49436#44396#48516
      FieldName = 'ELECTTAX_DIV'
      Size = 1
    end
    object StringField48: TStringField
      DisplayLabel = #51204#51088#49464#44552#44228#49328#49436#44396#48516
      DisplayWidth = 6
      FieldKind = fkLookup
      FieldName = 'lu_ELECTTAX_DIV'
      LookupDataSet = qry_124
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ELECTTAX_DIV'
      Size = 14
      Lookup = True
    end
    object StringField49: TStringField
      FieldName = 'BNK_CD'
      Size = 4
    end
    object StringField50: TStringField
      FieldName = 'BNK_NM'
      Size = 50
    end
    object StringField51: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
  end
  object ds_BNK_ALL: TDataSource
    DataSet = qry_BNK_ALL
    Left = 120
    Top = 295
  end
  object OpenDialog1: TOpenDialog
    Filter = #50641#49472#54868#51068'|*.xlsx|CSV'#54868#51068'|*.csv'
    Left = 74
    Top = 388
  end
  object aQuery: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 106
    Top = 388
  end
  object cQuery: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 138
    Top = 388
  end
end
