object GE5102S1: TGE5102S1
  Left = 46
  Top = 144
  BorderStyle = bsSingle
  Caption = 'GE5102S1  '#48152#45225' '#49849#51064' '#44288#47532
  ClientHeight = 565
  ClientWidth = 970
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pgeCtrl: TPageControl
    Left = 0
    Top = 0
    Width = 970
    Height = 508
    ActivePage = tabOut
    Align = alClient
    TabOrder = 0
    OnChange = pgeCtrlChange
    object tabDmd: TTabSheet
      Caption = #48152#45225#49849#51064'(1)'
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 962
        Height = 73
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label5: TLabel
          Left = 482
          Top = 43
          Width = 68
          Height = 13
          Caption = #48520#52636' '#48512#49436
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 661
          Top = 12
          Width = 8
          Height = 13
          Caption = '~'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label1: TLabel
          Left = 482
          Top = 12
          Width = 68
          Height = 13
          Caption = #52397#44396' '#51068#51088
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dtpDmdF: TDateTimePicker
          Left = 555
          Top = 8
          Width = 103
          Height = 21
          Date = 36290.425363541700000000
          Time = 36290.425363541700000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxDate = 219512.000000000000000000
          MinDate = -36522.000000000000000000
          TabOrder = 0
          OnChange = dtpDmdFChange
        end
        object dtpDmdT: TDateTimePicker
          Left = 674
          Top = 8
          Width = 103
          Height = 21
          Date = 36290.425363541700000000
          Time = 36290.425363541700000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxDate = 219512.000000000000000000
          MinDate = -36522.000000000000000000
          TabOrder = 1
        end
        object stxOName: TStaticText
          Left = 609
          Top = 39
          Width = 166
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object edtOutDept: TEdit
          Left = 556
          Top = 39
          Width = 52
          Height = 19
          Color = clInfoBk
          Ctl3D = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 2
          OnChange = edtOutDeptChange
          OnExit = edtOutDeptExit
        end
        object Panel8: TPanel
          Left = 40
          Top = 6
          Width = 425
          Height = 62
          BevelOuter = bvNone
          Caption = '    '
          TabOrder = 4
          object Label12: TLabel
            Left = 190
            Top = 15
            Width = 7
            Height = 13
            Caption = '-'
          end
          object Label13: TLabel
            Left = 244
            Top = 15
            Width = 7
            Height = 13
            Caption = '-'
          end
          object Label14: TLabel
            Left = 119
            Top = 15
            Width = 7
            Height = 13
            Caption = '-'
          end
          object Label28: TLabel
            Left = 300
            Top = 15
            Width = 8
            Height = 13
            Caption = '~'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object rbt_ReqNo: TRadioButton
            Left = 13
            Top = 13
            Width = 82
            Height = 17
            Caption = #52397#44396' '#48264#54840
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            TabStop = True
          end
          object rbt_ReqDept: TRadioButton
            Left = 12
            Top = 40
            Width = 82
            Height = 17
            Caption = #52397#44396' '#48512#49436
            Checked = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            TabStop = True
          end
          object stxTypeDmd: TStaticText
            Left = 102
            Top = 11
            Width = 15
            Height = 20
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'C'
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object ed_ReqYr: TEdit
            Left = 200
            Top = 11
            Width = 41
            Height = 21
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 3
            Text = '1999'
          end
          object combx_MgtDept: TComboBox
            Left = 129
            Top = 11
            Width = 60
            Height = 21
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 0
            TabOrder = 4
          end
          object combx_ReceDept: TComboBox
            Left = 101
            Top = 38
            Width = 68
            Height = 21
            Style = csSimple
            ImeMode = imSAlpha
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 0
            TabOrder = 6
            OnChange = combx_ReceDeptChange
            OnClick = combx_ReceDeptClick
            OnExit = combx_ReceDeptExit
            OnKeyPress = combx_ReceDeptKeyPress
          end
          object ned_ReqSeq: TNumEdit
            Left = 257
            Top = 12
            Width = 41
            Height = 21
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 7
            Text = '0'
            ErrorMessage = '[No Text]'
          end
          object combx_ReceDeptnm: TComboBox
            Left = 170
            Top = 38
            Width = 177
            Height = 21
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 0
            ParentFont = False
            TabOrder = 8
            OnClick = combx_ReceDeptnmClick
          end
          object stx_ReceDeptNm: TStaticText
            Left = 170
            Top = 38
            Width = 158
            Height = 21
            AutoSize = False
            BorderStyle = sbsSingle
            Caption = ' '
            Color = 15663103
            ParentColor = False
            TabOrder = 5
          end
        end
      end
      object dbgrdData: TDBGrid
        Left = 0
        Top = 73
        Width = 962
        Height = 407
        Align = alClient
        DataSource = dsrDmd
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDrawColumnCell = dbgrdDataDrawColumnCell
        Columns = <
          item
            Color = 13744781
            Expanded = False
            FieldName = 'DmdNo'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #52397#44396#48264#54840
            Width = 160
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'E_DEPT_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #52397#44396#48512#49436#47749
            Width = 192
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'C_MTR_NM_KOR'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #45824#54364' '#47932#54408#47749
            Width = 326
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'A_MTR_CNT'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44148#49688
            Width = 87
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'A_EM_CLS_NM'
            Title.Alignment = taCenter
            Title.Caption = #52397#44396#44396#48516
            Width = 81
            Visible = True
          end
          item
            Alignment = taCenter
            Color = 13744781
            Expanded = False
            FieldName = 'A_TOUT_END_CD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #50756#47308
            Width = 40
            Visible = True
          end>
      end
      object Memo1: TMemo
        Left = 194
        Top = 151
        Width = 732
        Height = 280
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Lines.Strings = (
          'Memo1')
        TabOrder = 2
        Visible = False
      end
    end
    object tabOut: TTabSheet
      Caption = #48152#45225#49849#51064'(2)'
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 962
        Height = 102
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label47: TLabel
          Left = 77
          Top = 44
          Width = 60
          Height = 13
          Caption = #49849#51064#51068#51088
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label22: TLabel
          Left = 77
          Top = 14
          Width = 60
          Height = 13
          Caption = #49849#51064#48264#54840
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label27: TLabel
          Left = 523
          Top = 69
          Width = 60
          Height = 13
          Caption = #47932#54408#44148#49688
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label30: TLabel
          Left = 521
          Top = 14
          Width = 60
          Height = 13
          Caption = #52397#44396#48264#54840
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 666
          Top = 14
          Width = 8
          Height = 13
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 721
          Top = 14
          Width = 8
          Height = 13
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 603
          Top = 14
          Width = 8
          Height = 13
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label15: TLabel
          Left = 222
          Top = 14
          Width = 8
          Height = 13
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label16: TLabel
          Left = 158
          Top = 14
          Width = 8
          Height = 13
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label21: TLabel
          Left = 277
          Top = 14
          Width = 8
          Height = 13
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Bevel1: TBevel
          Left = 352
          Top = 64
          Width = 117
          Height = 25
          Shape = bsFrame
        end
        object Label4: TLabel
          Left = 524
          Top = 42
          Width = 60
          Height = 13
          Caption = #52397#44396#44396#48516
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object stxType: TStaticText
          Left = 588
          Top = 10
          Width = 13
          Height = 20
          BorderStyle = sbsSingle
          Caption = 'C'
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 7
        end
        object stxSeq: TStaticText
          Left = 733
          Top = 10
          Width = 51
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 10
        end
        object stxYear: TStaticText
          Left = 677
          Top = 10
          Width = 42
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 9
        end
        object stxDept: TStaticText
          Left = 614
          Top = 10
          Width = 51
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 8
        end
        object dtpDateOut: TDateTimePicker
          Left = 143
          Top = 40
          Width = 100
          Height = 21
          Date = 36290.425363541700000000
          Time = 36290.425363541700000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxDate = 219512.000000000000000000
          MinDate = -36522.000000000000000000
          TabOrder = 4
          OnChange = dtpDateOutChange
        end
        object stxCnt: TStaticText
          Left = 588
          Top = 65
          Width = 68
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 11
        end
        object stxTypeOut: TStaticText
          Left = 143
          Top = 10
          Width = 13
          Height = 20
          BorderStyle = sbsSingle
          Caption = 'C'
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object stxYearOut: TStaticText
          Left = 233
          Top = 10
          Width = 42
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object chkAll: TCheckBox
          Left = 362
          Top = 70
          Width = 80
          Height = 14
          Caption = #51204#52404#49440#53469
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
          OnClick = chkAllClick
        end
        object stxDeptOut: TStaticText
          Left = 169
          Top = 10
          Width = 51
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object edtSeqOut: TNumEdit
          Left = 288
          Top = 10
          Width = 59
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 3
          Text = '0'
          OnChange = edtSeqOutChange
          OnKeyDown = edtSeqOutKeyDown
          ErrorMessage = '[No Text]'
        end
        object rdoType: TRadioGroup
          Left = 352
          Top = 4
          Width = 117
          Height = 61
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ItemIndex = 0
          Items.Strings = (
            #49849#51064#51312#54924
            #52397#44396#51312#54924)
          ParentFont = False
          TabOrder = 6
          OnClick = rdoTypeClick
        end
        object pn_DmdDte: TPanel
          Left = 74
          Top = 63
          Width = 192
          Height = 25
          BevelOuter = bvNone
          Caption = '  '
          TabOrder = 12
          object Label2: TLabel
            Left = 4
            Top = 4
            Width = 60
            Height = 13
            Caption = #52397#44396#51068#51088
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object edDmdDte: TEdit
            Left = 68
            Top = 1
            Width = 88
            Height = 21
            Color = 14342874
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 0
            Text = '0000-00-00'
          end
        end
        object cbEM_CLS_CD: TComboBox
          Left = 589
          Top = 36
          Width = 145
          Height = 21
          BevelInner = bvNone
          BevelKind = bkFlat
          BevelOuter = bvRaised
          Style = csSimple
          Ctl3D = False
          Enabled = False
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 13
          ParentCtl3D = False
          TabOrder = 13
        end
      end
      object dbnavBtn: TDBNavigator
        Left = 0
        Top = 455
        Width = 962
        Height = 25
        DataSource = dsrMtr
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbPost, nbCancel]
        Align = alBottom
        Flat = True
        Hints.Strings = (
          #47592#50526
          #50526#51004#47196
          #46244#47196
          #47592#46244
          #52628#44032
          #49325#51228
          #49688#51221
          #51200#51109
          #52712#49548
          #49325#51228#52712#49548)
        ConfirmDelete = False
        TabOrder = 1
        BeforeAction = dbnavBtnBeforeAction
      end
      object dbgrdMtr: TDBGrid
        Left = 0
        Top = 102
        Width = 962
        Height = 353
        Align = alClient
        DataSource = dsrMtr
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 2
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnEditButtonClick = dbgrdMtrEditButtonClick
        OnKeyDown = dbgrdMtrKeyDown
        Columns = <
          item
            ButtonStyle = cbsEllipsis
            Expanded = False
            FieldName = 'SelectFlg'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49440#53469
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlue
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 32
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'MtrCd'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 58
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'MtrSubcd'
            ReadOnly = True
            Title.Caption = 'SUB'
            Width = 18
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'MtrNMKor'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932' '#54408' '#47749
            Width = 282
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'Sz'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44508' '#44201
            Width = 79
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'Unt'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Width = 37
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'CurrStckQty'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #54788' '#51116#44256#47049
            Width = 103
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'DmdQty'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #48152#45225' '#52397#44396#49688#47049
            Width = 95
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'OutQty'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Caption = #51064#49688#49688#47049
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlue
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 94
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ToutAccuQty'
            Title.Caption = #44592' '#51064#49688#49688#47049
            Width = 82
            Visible = True
          end
          item
            Color = 13744781
            Expanded = False
            FieldName = 'ToutEndCd'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49345#53468
            Width = 36
            Visible = True
          end>
      end
      object lstQty: TListBox
        Left = 836
        Top = 319
        Width = 121
        Height = 137
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 3
        Visible = False
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 508
    Width = 970
    Height = 57
    Align = alBottom
    TabOrder = 1
    object btnClose: TBitBtn
      Left = 834
      Top = 8
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnCloseClick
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
    object btnSave: TBitBtn
      Left = 735
      Top = 8
      Width = 96
      Height = 41
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 2
      OnClick = btnDeleteClick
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
    object btnDelete: TBitBtn
      Left = 639
      Top = 8
      Width = 96
      Height = 41
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 1
      OnClick = btnDeleteClick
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
    object btnPreview: TBitBtn
      Left = 83
      Top = 8
      Width = 148
      Height = 41
      Caption = #48520#52636#51613'('#48152#45225')'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = btnPreviewClick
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
    object bbt_ReqSelect: TBitBtn
      Left = 528
      Top = 9
      Width = 107
      Height = 40
      Caption = #46321#47197#51204#49569
      ModalResult = 6
      TabOrder = 4
      TabStop = False
      OnClick = bbt_ReqSelectClick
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
  end
  object btnSearch: TBitBtn
    Left = 832
    Top = 33
    Width = 92
    Height = 56
    Caption = #51312#54924'(&F)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = btnSearchClick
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
  object dsrDmd: TDataSource
    DataSet = CDSetDmd
    OnDataChange = dsrDmdDataChange
    Left = 109
    Top = 262
  end
  object dsrMtr: TDataSource
    DataSet = CDSetMtr
    OnStateChange = dsrMtrStateChange
    Left = 547
    Top = 261
  end
  object CDSetDmd: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    BeforeInsert = CDSetDmdBeforeInsert
    Parameters = <>
    Left = 148
    Top = 264
  end
  object CDSetMtr: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSetMtrAfterOpen
    BeforeClose = CDSetMtrBeforeClose
    AfterEdit = CDSetMtrAfterEdit
    BeforePost = CDSetMtrBeforePost
    AfterPost = CDSetMtrAfterPost
    Parameters = <>
    Left = 500
    Top = 256
  end
  object CDTmp: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 500
    Top = 336
  end
end
