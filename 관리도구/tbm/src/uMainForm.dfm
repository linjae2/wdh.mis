object frmMainForm: TfrmMainForm
  Left = 547
  Top = 144
  Width = 1017
  Height = 729
  Caption = #53580#51060#48660' '#44288#47532
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1001
    Height = 691
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 257
      Top = 5
      Width = 4
      Height = 681
      Beveled = True
    end
    object Panel2: TPanel
      Left = 5
      Top = 5
      Width = 252
      Height = 681
      Align = alLeft
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 0
      OnResize = Panel2Resize
      object dbg_Table: TDBGrid
        Left = 6
        Top = 133
        Width = 240
        Height = 381
        Align = alClient
        BorderStyle = bsNone
        DataSource = dsTables
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnKeyDown = dbg_TableKeyDown
        OnTitleClick = dbg_TableTitleClick
        Columns = <
          item
            Color = 15198183
            Expanded = False
            FieldName = 'name'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 59
            Visible = True
          end
          item
            Color = 15198183
            Expanded = False
            FieldName = 'comment'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 96
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'rowcnt'
            Title.Alignment = taCenter
            Width = 62
            Visible = True
          end
          item
            Color = 15198183
            Expanded = False
            FieldName = 'remarks'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 0
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 6
        Top = 47
        Width = 240
        Height = 86
        Align = alTop
        Alignment = taLeftJustify
        BorderWidth = 8
        TabOrder = 1
        object Label5: TLabel
          Left = 10
          Top = 40
          Width = 64
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #44160#49353
        end
        object DBLookupComboBox1: TDBLookupComboBox
          Left = 85
          Top = 10
          Width = 145
          Height = 20
          DropDownRows = 30
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          KeyField = 'TableGroup'
          ListField = 'TableGroup'
          ListSource = dsTableGroup
          TabOrder = 0
          OnKeyDown = DBLookupComboBox1KeyDown
        end
        object edKeyWord: TEdit
          Left = 84
          Top = 37
          Width = 144
          Height = 20
          Hint = #51060#44275#50640' '#52286#44256#51088#54616#45716' '#53580#51060#48660'ID'#45208' '#47749#52845#51012' '#51077#47141#54616#49901#49884#50724'.'
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnChange = edKeyWordChange
        end
        object cbx_group: TCheckBox
          Left = 21
          Top = 11
          Width = 61
          Height = 17
          Caption = #44536#47353#48324
          Checked = True
          State = cbChecked
          TabOrder = 2
          OnClick = cbx_groupClick
        end
        object cbxisReporting: TCheckBox
          Left = 21
          Top = 64
          Width = 195
          Height = 17
          Caption = #48372#44256#49436' '#51089#49457#44148
          TabOrder = 3
          OnClick = cbx_groupClick
        end
      end
      object Panel7: TPanel
        Left = 6
        Top = 6
        Width = 240
        Height = 41
        Align = alTop
        Caption = #53580#51060#48660' '#47785#47197
        TabOrder = 2
      end
      object Panel11: TPanel
        Left = 6
        Top = 542
        Width = 240
        Height = 133
        Align = alBottom
        BorderWidth = 8
        TabOrder = 3
        object rg_prtkind: TRadioGroup
          Left = 9
          Top = 9
          Width = 116
          Height = 59
          Align = alLeft
          Caption = ' '#51089#50629#45824#49345' '
          ItemIndex = 0
          Items.Strings = (
            #54788#51116' '#53580#51060#48660
            #51204#52404' '#53580#51060#48660)
          TabOrder = 0
        end
        object rg_rptkind: TRadioGroup
          Left = 125
          Top = 9
          Width = 106
          Height = 59
          Align = alClient
          Caption = ' '#52636#47141' '#50577#49885' '
          ItemIndex = 0
          Items.Strings = (
            #49464#47196'('#51333')'
            #44032#47196'('#54945')')
          TabOrder = 1
        end
        object rgExcel: TRadioGroup
          Left = 9
          Top = 68
          Width = 222
          Height = 56
          Align = alBottom
          Caption = ' Excel '#51204#49569' '#54805#53468
          Columns = 2
          ItemIndex = 0
          Items.Strings = (
            'Sheet '#52628#44032
            'Book '#52628#44032
            #45800#51068' Sheet')
          TabOrder = 2
        end
      end
      object Panel12: TPanel
        Left = 6
        Top = 514
        Width = 240
        Height = 28
        Align = alBottom
        Caption = #52636#47141#48143' '#51089#50629' '#50741#49496
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
    end
    object Panel3: TPanel
      Left = 261
      Top = 5
      Width = 735
      Height = 681
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 1
      object Splitter2: TSplitter
        Left = 6
        Top = 384
        Width = 723
        Height = 4
        Cursor = crVSplit
        Align = alBottom
        Beveled = True
      end
      object PageControl1: TPageControl
        Left = 6
        Top = 168
        Width = 723
        Height = 216
        ActivePage = TabSheet1
        Align = alClient
        Style = tsFlatButtons
        TabOrder = 5
        OnChange = PageControl1Change
        object TabSheet1: TTabSheet
          Caption = 'Column Info'
          object dbgColumns: TDBGrid
            Left = 0
            Top = 0
            Width = 715
            Height = 186
            Align = alClient
            DataSource = dsColumns
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
            PopupMenu = PopupMenu1
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnKeyDown = dbgColumnsKeyDown
            OnTitleClick = dbgColumnsTitleClick
            Columns = <
              item
                Color = 15532012
                Expanded = False
                FieldName = 'COLUMNID'
                Title.Alignment = taCenter
                Width = 27
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'CNAME'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 123
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'COMMENT'
                Title.Alignment = taCenter
                Width = 159
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'DATATYPE'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 62
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'LENGTH'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 41
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'PREC'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 40
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'SCALE'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 38
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'STATUS'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 33
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'NULLYN'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 44
                Visible = True
              end
              item
                Color = 15198183
                Expanded = False
                FieldName = 'PK'
                ReadOnly = True
                Title.Alignment = taCenter
                Width = 43
                Visible = True
              end>
          end
        end
        object TabSheet2: TTabSheet
          Caption = 'Index Info'
          ImageIndex = 1
          object pl_Script: TPanel
            Left = 0
            Top = 43
            Width = 715
            Height = 143
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            Visible = False
            object RichEdit1: TRichEdit
              Left = 6
              Top = 37
              Width = 711
              Height = 104
              Align = alClient
              BorderStyle = bsNone
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ParentFont = False
              ScrollBars = ssVertical
              TabOrder = 0
            end
            object Panel20: TPanel
              Left = 6
              Top = 6
              Width = 703
              Height = 31
              Align = alTop
              Caption = 'Script Text'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object Panel21: TPanel
                Left = 673
                Top = 1
                Width = 37
                Height = 29
                Align = alRight
                BevelOuter = bvNone
                TabOrder = 0
                object BitBtn2: TBitBtn
                  Left = 4
                  Top = 4
                  Width = 30
                  Height = 22
                  Caption = 'X'
                  TabOrder = 0
                  OnClick = BitBtn2Click
                end
              end
              object BitBtn1: TBitBtn
                Left = 7
                Top = 3
                Width = 75
                Height = 25
                Caption = 'Save'
                TabOrder = 1
                OnClick = BitBtn1Click
              end
            end
          end
          object Panel19: TPanel
            Left = 0
            Top = 43
            Width = 715
            Height = 143
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 2
            object dbgInfo: TDBGrid
              Left = 6
              Top = 37
              Width = 711
              Height = 84
              Align = alClient
              BorderStyle = bsNone
              DataSource = dsInfo
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
              ReadOnly = True
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
            end
            object Panel18: TPanel
              Left = 6
              Top = 6
              Width = 711
              Height = 31
              Align = alTop
              Caption = 'Result'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object BitBtn4: TBitBtn
                Tag = 1
                Left = 77
                Top = 3
                Width = 75
                Height = 25
                Caption = 'Next'
                TabOrder = 0
                OnClick = BitBtn3Click
              end
            end
          end
          object TabControl1: TTabControl
            Left = 0
            Top = 0
            Width = 715
            Height = 43
            Align = alTop
            MultiLine = True
            Style = tsFlatButtons
            TabOrder = 0
            Tabs.Strings = (
              'Foreignkey Script'
              'sp_helpindex'
              'sp_helpconstraint'
              'sp_help'
              'sp_depend'
              'sysindexes'
              'sysconstraints'
              'sysreferences(tableid)'
              'sysreferences(reftabid)')
            TabIndex = 0
            OnChange = TabControl1Change
          end
        end
        object TabSheet3: TTabSheet
          Caption = 'Create Script'
          ImageIndex = 2
          object memo_Script: TMemo
            Left = 0
            Top = 0
            Width = 723
            Height = 170
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
      end
      object Panel5: TPanel
        Left = 6
        Top = 6
        Width = 723
        Height = 45
        Align = alTop
        Alignment = taLeftJustify
        BorderWidth = 8
        Caption = 'DB'
        TabOrder = 0
        object SpeedButton3: TSpeedButton
          Left = 526
          Top = 6
          Width = 37
          Height = 34
          Caption = '(...)'
          Flat = True
          OnClick = SpeedButton3Click
        end
        object bbtnRefresh: TBitBtn
          Left = 609
          Top = 5
          Width = 100
          Height = 35
          Hint = #53580#51060#48660' '#47785#47197#48143' '#52972#47100#51221#48372#47484' '#49352#47196' '#51069#49845#45768#45796'.'
          Caption = #49352#47196#44256#52840
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = bbtnRefreshClick
        end
        object bbtnConnect: TBitBtn
          Left = 565
          Top = 5
          Width = 41
          Height = 35
          Hint = #53580#51060#48660' '#47785#47197#48143' '#52972#47100#51221#48372#47484' '#49352#47196' '#51069#49845#45768#45796'.'
          Caption = #50672#44208
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = bbtnConnectClick
        end
        object ComboBox1: TComboBox
          Left = 28
          Top = 11
          Width = 114
          Height = 20
          Style = csDropDownList
          DropDownCount = 25
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          ItemIndex = 1
          TabOrder = 2
          Text = 'DEV_ocs'
          OnClick = ComboBox1Click
          OnKeyDown = ComboBox1KeyDown
          Items.Strings = (
            'ocs'
            'DEV_ocs'
            'mis'
            'DEV_mis')
        end
        object edCon: TEdit
          Left = 145
          Top = 11
          Width = 377
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 3
          OnEnter = edConEnter
          OnKeyDown = edConKeyDown
        end
      end
      object Panel6: TPanel
        Left = 6
        Top = 631
        Width = 723
        Height = 44
        Align = alBottom
        BorderWidth = 8
        TabOrder = 1
        object Gauge: TGauge
          Left = 9
          Top = 9
          Width = 197
          Height = 26
          Align = alLeft
          BackColor = clBtnFace
          Color = 10485760
          ForeColor = clBlue
          ParentColor = False
          Progress = 0
        end
        object bbtnPrint: TBitBtn
          Left = 228
          Top = 4
          Width = 100
          Height = 35
          Hint = #53580#51060#48660' '#49324#50577#49436#47484' '#52636#47141#54633#45768#45796'.'
          Caption = #48372#44256#49436' '#52636#47141
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = bbtnPrintClick
        end
        object bbtnExcelTrans: TBitBtn
          Left = 327
          Top = 4
          Width = 100
          Height = 35
          Hint = #50641#49472' '#54028#51068' '#54805#49885#51004#47196' '#51088#47308#47484' '#51200#51109#54633#45768#45796'.'
          Caption = #50641#49472' '#51204#49569
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = bbtnExcelTransClick
        end
        object bbtnXMLExport: TBitBtn
          Left = 426
          Top = 4
          Width = 100
          Height = 35
          Hint = 'xml'#54028#51068' '#54805#49885#51004#47196' '#51088#47308#47484' '#51200#51109#54633#45768#45796'.'
          Caption = 'XML '#45236#48372#45236#44592
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          OnClick = bbtnXMLExportClick
        end
        object bbtnSave: TBitBtn
          Left = 525
          Top = 4
          Width = 100
          Height = 35
          Hint = #48320#44221#49324#54637#51012' '#51200#51109#54633#45768#45796'.'
          Caption = #51200#51109
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          OnClick = bbtnSaveClick
        end
        object bbtnClose: TBitBtn
          Left = 624
          Top = 4
          Width = 100
          Height = 35
          Hint = #53580#51060#48660#44288#47532' '#52285#51012' '#45803#49845#45768#45796'.'
          Caption = #51333#47308
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = bbtnCloseClick
        end
      end
      object Panel8: TPanel
        Left = 6
        Top = 51
        Width = 723
        Height = 117
        Align = alTop
        Alignment = taLeftJustify
        BevelOuter = bvNone
        TabOrder = 2
        object Label1: TLabel
          Left = -7
          Top = 15
          Width = 77
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #53580#51060#48660' ID'
        end
        object Label2: TLabel
          Left = 245
          Top = 15
          Width = 66
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = #53580#51060#48660' '#47749
        end
        object Label3: TLabel
          Left = -7
          Top = 39
          Width = 77
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = ' '#53580#51060#48660' '#49444#47749
        end
        object dbeTableName: TDBEdit
          Left = 73
          Top = 11
          Width = 179
          Height = 20
          Color = 15198183
          DataField = 'name'
          DataSource = dsTables
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ReadOnly = True
          TabOrder = 0
        end
        object dbeTableComments: TDBEdit
          Left = 314
          Top = 11
          Width = 209
          Height = 20
          DataField = 'comment'
          DataSource = dsTables
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 1
        end
        object ebeTableRemarks: TDBEdit
          Left = 73
          Top = 35
          Width = 451
          Height = 20
          DataField = 'remarks'
          DataSource = dsTables
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 2
        end
        object GroupBox1: TGroupBox
          Left = 590
          Top = 0
          Width = 99
          Height = 62
          Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
          Caption = 'Column '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4227327
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          object Label4: TLabel
            Left = 3
            Top = 17
            Width = 31
            Height = 13
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'ID'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
          end
          object Label6: TLabel
            Left = 3
            Top = 42
            Width = 31
            Height = 13
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Alignment = taRightJustify
            AutoSize = False
            Caption = #47749#52845
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
          end
          object cbID: TComboBox
            Left = 41
            Top = 14
            Width = 53
            Height = 20
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Style = csDropDownList
            Color = 15532012
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            ItemIndex = 0
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            Text = '1 Col'
            Items.Strings = (
              '1 Col'
              '2 Col'
              '3 Col'
              '4 Col'
              '5 Col')
          end
          object cbName: TComboBox
            Left = 41
            Top = 36
            Width = 53
            Height = 20
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Style = csDropDownList
            Color = 15532012
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            ItemIndex = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            Text = '3 Col'
            Items.Strings = (
              '1 Col'
              '2 Col'
              '3 Col'
              '4 Col'
              '5 Col')
          end
        end
        object rg_isValid: TRadioGroup
          Left = 528
          Top = 1
          Width = 59
          Height = 61
          Caption = #48372#44256#49436'?'
          TabOrder = 4
        end
        object dbcbx_isReport: TDBCheckBox
          Left = 537
          Top = 21
          Width = 47
          Height = 27
          Hint = #48372#44256#49436' '#52636#47141#49884' '#52636#47141#50668#48512' '#51648#51221
          Caption = #52636#47141' '#45824#49345
          DataField = 'isrepoting'
          DataSource = dsTables
          ParentShowHint = False
          ShowHint = True
          TabOrder = 5
          ValueChecked = 'Y'
          ValueUnchecked = 'N'
          WordWrap = True
        end
        object Panel9: TPanel
          Left = 0
          Top = 68
          Width = 723
          Height = 49
          Align = alBottom
          BevelInner = bvLowered
          BorderWidth = 2
          TabOrder = 6
          object dbeColumnRemarks: TDBMemo
            Left = 232
            Top = 4
            Width = 385
            Height = 41
            Hint = #54644#45817#52972#47100#51032' '#50857#46020#45208' '#52972#47100#50640' '#51648#51221#46104#45716' '#53076#46300#44050#51032' '#51032#48120#46321#51012' '#51077#47141#54616#49901#49884#50724'.'
            Align = alClient
            BorderStyle = bsNone
            DataField = 'REMARKS'
            DataSource = dsColumns
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ParentShowHint = False
            ScrollBars = ssVertical
            ShowHint = True
            TabOrder = 0
          end
          object Panel10: TPanel
            Left = 4
            Top = 4
            Width = 228
            Height = 41
            Align = alLeft
            BorderWidth = 8
            TabOrder = 1
            object DBText1: TDBText
              Left = 9
              Top = 9
              Width = 88
              Height = 23
              Align = alLeft
              Alignment = taCenter
              DataField = 'CNAME'
              DataSource = dsColumns
              WordWrap = True
            end
            object DBText2: TDBText
              Left = 115
              Top = 9
              Width = 104
              Height = 23
              Align = alClient
              DataField = 'COMMENT'
              DataSource = dsColumns
              WordWrap = True
            end
            object Label7: TLabel
              Left = 97
              Top = 9
              Width = 18
              Height = 23
              Align = alLeft
              Caption = ' : '
            end
          end
          object Panel15: TPanel
            Left = 617
            Top = 4
            Width = 102
            Height = 41
            Align = alRight
            TabOrder = 2
            object SpeedButton1: TSpeedButton
              Left = 2
              Top = 2
              Width = 98
              Height = 37
              Hint = #54788#51116' '#49440#53469#46108' '#53580#51060#48660' /  '#54596#46300#50640' '#51200#51109#46108' '#54596#46300#44050#46308#51012' '#51333#47448#48324#47196' '#53244#47532' '#54633#45768#45796'.(SELECT DISTINCT...)'
              Caption = 'Value List?'
              Flat = True
              ParentShowHint = False
              ShowHint = True
              OnClick = SpeedButton1Click
            end
          end
        end
      end
      object Panel13: TPanel
        Left = 6
        Top = 388
        Width = 723
        Height = 243
        Align = alBottom
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 3
        object dbgExcel: TDBGrid
          Left = 6
          Top = 71
          Width = 711
          Height = 166
          Align = alClient
          BorderStyle = bsNone
          DataSource = dsExcel
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnTitleClick = dbgExcelTitleClick
        end
        object Panel14: TPanel
          Left = 6
          Top = 6
          Width = 711
          Height = 65
          Align = alTop
          TabOrder = 1
          object Label9: TLabel
            Left = 244
            Top = 13
            Width = 57
            Height = 13
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Alignment = taRightJustify
            AutoSize = False
            Caption = #53580#51060#48660' ID'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
          end
          object Label10: TLabel
            Left = 244
            Top = 35
            Width = 57
            Height = 13
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Alignment = taRightJustify
            AutoSize = False
            Caption = #53580#51060#48660' '#47749
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
          end
          object Label11: TLabel
            Left = 417
            Top = 13
            Width = 50
            Height = 13
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Alignment = taRightJustify
            AutoSize = False
            Caption = #52972#47100' ID'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
          end
          object Label12: TLabel
            Left = 417
            Top = 34
            Width = 50
            Height = 13
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Alignment = taRightJustify
            AutoSize = False
            Caption = #52972#47100#47749
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
          end
          object Label13: TLabel
            Left = 51
            Top = 11
            Width = 65
            Height = 13
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Alignment = taRightJustify
            AutoSize = False
            Caption = #45824#49345' Sheet'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
          end
          object cbTableID: TComboBox
            Left = 305
            Top = 8
            Width = 116
            Height = 20
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Style = csDropDownList
            Color = 14280447
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnChange = BindingColumnChange
          end
          object cbTableName: TComboBox
            Left = 305
            Top = 30
            Width = 116
            Height = 20
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Style = csDropDownList
            Color = 16768511
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnChange = BindingColumnChange
          end
          object cbColumnID: TComboBox
            Left = 472
            Top = 7
            Width = 116
            Height = 20
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Style = csDropDownList
            Color = 13828050
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnChange = BindingColumnChange
          end
          object cbColumnName: TComboBox
            Left = 472
            Top = 29
            Width = 116
            Height = 20
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Style = csDropDownList
            Color = 16777170
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
            OnChange = BindingColumnChange
          end
          object bbtnExcelOpen: TBitBtn
            Left = 4
            Top = 4
            Width = 48
            Height = 35
            Hint = #50641#49472#47196' '#51089#50629#46108' '#53580#51060#48660' '#49324#50577#49436' '#45936#51060#53552#47484' '#51069#50612' '#50741#45768#45796'.'
            Caption = #50641#49472
            ParentShowHint = False
            ShowHint = True
            TabOrder = 4
            OnClick = bbtnExcelOpenClick
          end
          object cbWorkSheet: TComboBox
            Left = 121
            Top = 8
            Width = 116
            Height = 20
            Hint = #50641#49472#50640#49436' '#48373#49324#54620' '#45236#50857#51473' ID'#50752' '#47749#52845#51032' '#52972#47100#49692#49436#47484' '#51648#51221#54633#45768#45796'.'
            Style = csDropDownList
            Color = 16771304
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 5
            OnChange = cbWorkSheetChange
          end
          object bbtnDBApply: TBitBtn
            Left = 601
            Top = 23
            Width = 100
            Height = 35
            Hint = #48152#50689#54980' '#48320#44221#45236#50669#51008' '#51200#51109#48260#53948#51012' '#53364#47533#54616#49492#49436' '#51200#51109#54616#49901#49884#50724'.'
            Caption = 'DB '#48152#50689
            ParentShowHint = False
            ShowHint = True
            TabOrder = 6
            OnClick = bbtnDBApplyClick
          end
          object cbx_AutoSave: TCheckBox
            Left = 592
            Top = 5
            Width = 121
            Height = 17
            Hint = #50641#49472#51221#48372#50640#49436' '#53580#51060#48660#48143' '#52972#47100#47749#51012' '#49444#51221#54980' '#51088#46041#51004#47196' '#51200#51109#54620#45796'.'
            Caption = #48152#50689#54980' '#51088#46041' '#51200#51109
            Checked = True
            ParentShowHint = False
            ShowHint = True
            State = cbChecked
            TabOrder = 7
          end
        end
      end
      object plRowData: TPanel
        Left = 446
        Top = 171
        Width = 287
        Height = 243
        BevelInner = bvLowered
        BorderWidth = 8
        Color = 16770790
        TabOrder = 4
        Visible = False
        object DBGrid1: TDBGrid
          Left = 10
          Top = 38
          Width = 267
          Height = 195
          Align = alClient
          BorderStyle = bsNone
          DataSource = dsRowData
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnTitleClick = DBGrid1TitleClick
        end
        object Panel17: TPanel
          Left = 10
          Top = 10
          Width = 267
          Height = 28
          Align = alTop
          Alignment = taLeftJustify
          BorderWidth = 8
          Caption = 'Field'#50640' '#54252#54632#54616#44256' '#51080#45716' Value List...'
          TabOrder = 1
          object SpeedButton2: TSpeedButton
            Left = 240
            Top = 4
            Width = 23
            Height = 22
            Caption = 'X'
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = SpeedButton2Click
          end
        end
      end
    end
  end
  object qryTables: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterScroll = qryTablesAfterScroll
    CommandTimeout = 60
    Parameters = <>
    SQL.Strings = (
      
        'select a.id as tableid, a.name, b.comment, s.rowcnt, b.remarks, ' +
        'b.isrepoting'
      
        '  from sysobjects a, tabcomments b, (select id, sum(rowcnt) rowc' +
        'nt'
      '                                       from systabstats'
      '                                      group by id ) s'
      ' where a.type = '#39'U'#39
      '   and a.id *= b.tableid'
      '   and a.id = s.id'
      ' order by a.name')
    Left = 304
    Top = 262
    object qryTablesname: TStringField
      DisplayLabel = #53580#51060#48660' ID'
      FieldName = 'name'
      Size = 30
    end
    object qryTablescomment: TStringField
      DisplayLabel = #53580#51060#48660#47749
      FieldName = 'comment'
      Size = 500
    end
    object qryTablesremarks: TStringField
      DisplayLabel = #53580#51060#48660' '#49444#47749
      FieldName = 'remarks'
      Size = 500
    end
    object qryTablestableid: TIntegerField
      FieldName = 'tableid'
      Visible = False
    end
    object qryTablesisrepoting: TStringField
      FieldName = 'isrepoting'
      Size = 1
    end
    object qryTablesrowcnt: TFloatField
      DisplayLabel = #44148#49688
      FieldName = 'rowcnt'
      DisplayFormat = '#,##0'
    end
  end
  object dsTables: TDataSource
    DataSet = qryTables
    Left = 377
    Top = 256
  end
  object qryTableGroup: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryTableGroupAfterOpen
    CommandTimeout = 60
    Parameters = <>
    SQL.Strings = (
      'select distinct TableGroup'
      'from ('
      'select substring(a.name,1,2) as TableGroup'
      'from sysobjects a'
      'where a.type = '#39'U'#39
      ') aa'
      'where (TableGroup in ('#39'CC'#39','#39'GC'#39','#39'GA'#39','#39'GE'#39','#39'GB'#39')'
      'or TableGroup between '#39'aa'#39' and '#39'zz'#39')'
      'order by 1')
    Left = 302
    Top = 314
    object qryTableGroupTableGroup: TStringField
      FieldName = 'TableGroup'
      Size = 2
    end
  end
  object dsTableGroup: TDataSource
    DataSet = qryTableGroup
    OnDataChange = dsTableGroupDataChange
    Left = 381
    Top = 315
  end
  object qryColumns: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = qryColumnsAfterEdit
    CommandTimeout = 60
    Parameters = <>
    SQL.Strings = (
      
        'select a.id as TABLEID, b.colid as COLUMNID, a.name as TNAME, b.' +
        'name AS CNAME,'
      'e.comment as COMMENT,'
      'e.remarks as REMARKS,'
      'f.comment as TCOMMENT,'
      'f.remarks as TREMARKS,'
      'd.name AS DATATYPE,'
      
        'b.length AS LENGTH, b.prec AS PREC, b.scale AS SCALE, b.status A' +
        'S STATUS,'
      'case when b.status = 8 then '#39#39' else '#39'Y'#39' end AS NULLYN,'
      'case when b.name = c.cname1 or'
      '                                 b.name = c.cname2 or'
      '                                 b.name = c.cname3 or'
      '                                 b.name = c.cname4 or'
      '                                 b.name = c.cname5 or'
      '                                 b.name = c.cname6 or'
      '                                 b.name = c.cname7 or'
      '                                 b.name = c.cname8 or'
      '                                 b.name = c.cname9 or'
      
        '                                 b.name = c.cname10 then '#39'pk'#39' el' +
        'se '#39#39' end as PK,'
      #39'S'#39' as FLAG'
      'from sysobjects a, syscolumns b, systypes d,('
      'select      aa.name as tname,'
      
        '            isnull(index_col(aa.name, indid, 1),'#39#39') + case when ' +
        'keycnt > 1 then '#39#39' else '#39#39' end cname1,'
      
        '            isnull(index_col(aa.name, indid, 2),'#39#39') + case when ' +
        'keycnt > 2 then '#39#39' else '#39#39' end cname2,'
      
        '            isnull(index_col(aa.name, indid, 3),'#39#39') + case when ' +
        'keycnt > 3 then '#39#39' else '#39#39' end cname3,'
      
        '            isnull(index_col(aa.name, indid, 4),'#39#39') + case when ' +
        'keycnt > 4 then '#39#39' else '#39#39' end cname4,'
      
        '            isnull(index_col(aa.name, indid, 5),'#39#39') + case when ' +
        'keycnt > 5 then '#39#39' else '#39#39' end cname5,'
      
        '            isnull(index_col(aa.name, indid, 6),'#39#39') + case when ' +
        'keycnt > 6 then '#39#39' else '#39#39' end cname6,'
      
        '            isnull(index_col(aa.name, indid, 7),'#39#39') + case when ' +
        'keycnt > 7 then '#39#39' else '#39#39' end cname7,'
      
        '            isnull(index_col(aa.name, indid, 8),'#39#39') + case when ' +
        'keycnt > 8 then '#39#39' else '#39#39' end cname8,'
      
        '            isnull(index_col(aa.name, indid, 9),'#39#39') + case when ' +
        'keycnt > 9 then '#39#39' else '#39#39' end cname9,'
      '            isnull(index_col(aa.name, indid, 10),'#39#39') cname10'
      'from sysindexes bb, sysobjects aa'
      'where bb.id = object_id(aa.name)'
      'and bb.indid > 0'
      'and bb.status & 2048 = 2048'
      'and bb.status2 & 2 = 2'
      'and aa.name = '#39'GCACCTT'#39
      'and aa.type = '#39'U'#39
      ') c, colcomments e, tabcomments f'
      'where a.id = b.id'
      'and b.usertype = d.usertype'
      'and a.name *= c.tname'
      'and b.id *= f.tableid'
      'and b.id *= e.tableid'
      'and b.colid *= e.columnid'
      'AND a.name ='#39'GCCACCTT'#39
      'and a.type = '#39'U'#39
      'order by a.name, b.colid')
    Left = 522
    Top = 278
    object qryColumnsTNAME: TStringField
      DisplayLabel = #53580#51060#48660' ID'
      FieldName = 'TNAME'
      Size = 30
    end
    object qryColumnsTCOMMENT: TStringField
      DisplayLabel = #53580#51060#48660#47749
      FieldName = 'TCOMMENT'
      Size = 500
    end
    object qryColumnsTREMARKS: TStringField
      DisplayLabel = #53580#51060#48660' '#49444#47749
      FieldName = 'TREMARKS'
      Size = 500
    end
    object qryColumnsCOLUMNID: TSmallintField
      DisplayLabel = #49692#48264
      FieldName = 'COLUMNID'
    end
    object qryColumnsCNAME: TStringField
      DisplayLabel = #52972#47100' ID'
      FieldName = 'CNAME'
      Size = 30
    end
    object qryColumnsCOMMENT: TStringField
      DisplayLabel = #52972#47100#47749
      FieldName = 'COMMENT'
      Size = 500
    end
    object qryColumnsREMARKS: TStringField
      DisplayLabel = #52972#47100' '#49444#47749
      FieldName = 'REMARKS'
      Size = 500
    end
    object qryColumnsDATATYPE: TStringField
      DisplayLabel = #51088#47308#54805
      FieldName = 'DATATYPE'
      Size = 30
    end
    object qryColumnsLENGTH: TIntegerField
      DisplayLabel = #44600#51060
      FieldName = 'LENGTH'
    end
    object qryColumnsPREC: TWordField
      DisplayLabel = #51221#48128#46020
      FieldName = 'PREC'
    end
    object qryColumnsSCALE: TWordField
      DisplayLabel = #48708#50984
      FieldName = 'SCALE'
    end
    object qryColumnsSTATUS: TWordField
      DisplayLabel = #49345#53468
      FieldName = 'STATUS'
    end
    object qryColumnsNULLYN: TStringField
      DisplayLabel = #45328#54728#50857
      FieldName = 'NULLYN'
      Size = 1
    end
    object qryColumnsPK: TStringField
      DisplayLabel = #51064#45937#49828
      FieldName = 'PK'
      Size = 2
    end
    object qryColumnsTABLEID: TIntegerField
      FieldName = 'TABLEID'
      Visible = False
    end
    object qryColumnsFLAG: TStringField
      FieldName = 'FLAG'
      Visible = False
      Size = 1
    end
  end
  object dsColumns: TDataSource
    DataSet = qryColumns
    Left = 586
    Top = 281
  end
  object qry: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CommandTimeout = 60
    Parameters = <>
    Left = 524
    Top = 338
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '.xml'
    Filter = 'XML File|.xml'
    Title = 'XML'#47196' '#45236#48372#45236#44592
    Left = 595
    Top = 345
  end
  object qryExcel: TADOQuery
    Connection = conExcel
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from [Table_Column$]')
    Left = 520
    Top = 442
  end
  object dsExcel: TDataSource
    DataSet = qryExcel
    Left = 591
    Top = 436
  end
  object OpenDialog1: TOpenDialog
    Left = 663
    Top = 338
  end
  object conExcel: TADOConnection
    ConnectionString = 
      'Provider=MSDASQL.1;Persist Security Info=False;Extended Properti' +
      'es="DSN=Excel Files;DBQ=D:\SNUDH_mis\'#49328#52636#47932'\'#54924#44228'\'#53580#51060#48660#49324#50577#49436'\'#53580#51060#48660#51221#51032#49436'('#51116#47924#54924#44228').' +
      'xls;DefaultDir=D:\SNUDH_mis\'#49328#52636#47932'\'#54924#44228'\'#53580#51060#48660#49324#50577#49436';DriverId=790;MaxBuffer' +
      'Size=2048;PageTimeout=5;"'
    LoginPrompt = False
    Provider = 'MSDASQL.1'
    Left = 450
    Top = 438
  end
  object DataSetExcel: TADODataSet
    Connection = conExcel
    Parameters = <>
    Left = 517
    Top = 388
  end
  object PopupMenu1: TPopupMenu
    Left = 678
    Top = 496
    object GenerateSelectScriptuseParameters1: TMenuItem
      Tag = 1
      Caption = 'SELECT Script use Parameters'
      OnClick = AutoScripting
    end
    object GenerateSelectScriptuseQuotedStr1: TMenuItem
      Tag = 2
      Caption = 'SELECT Script use String'
      OnClick = AutoScripting
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object INSERT1: TMenuItem
      Tag = 3
      Caption = 'INSERT Script use Parameters'
      OnClick = AutoScripting
    end
    object INSERT2: TMenuItem
      Tag = 4
      Caption = 'INSERT Script use String'
      OnClick = AutoScripting
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object INSERTScriptuseParameters1: TMenuItem
      Tag = 5
      Caption = 'UPDATE Script use Parameters'
      OnClick = AutoScripting
    end
    object INSERTScriptuseString1: TMenuItem
      Tag = 6
      Caption = 'UPDATE Script use String'
      OnClick = AutoScripting
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object INSERTScriptuseParameters2: TMenuItem
      Tag = 7
      Caption = 'DELETE Script use Parameters'
      OnClick = AutoScripting
    end
    object INSERTScriptuseString2: TMenuItem
      Tag = 8
      Caption = 'DELETE Script use String'
      OnClick = AutoScripting
    end
  end
  object qryRowData: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    AfterOpen = qryRowDataAfterOpen
    CommandTimeout = 60
    Parameters = <>
    Left = 650
    Top = 281
  end
  object dsRowData: TDataSource
    DataSet = qryRowData
    Left = 718
    Top = 286
  end
  object qryinfo: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    AfterOpen = qryinfoAfterOpen
    Parameters = <>
    SQL.Strings = (
      'sp_depends '#39'GCCACCTT'#39)
    Left = 804
    Top = 240
  end
  object dsInfo: TDataSource
    DataSet = qryinfo
    Left = 863
    Top = 241
  end
  object PopupMenu2: TPopupMenu
    Left = 755
    Top = 494
    object ShowHelpText1: TMenuItem
      Caption = 'Show Help Text'
      OnClick = ShowHelpText1Click
    end
  end
  object qryHelp: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'sp_depends '#39'GCCACCTT'#39)
    Left = 753
    Top = 558
  end
end
