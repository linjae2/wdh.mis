object GC8100S2: TGC8100S2
  Left = 555
  Top = 254
  Width = 800
  Height = 500
  Caption = 'GC8100S2 > '#51613#48729#50689#49688#51613' '#44288#47532
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 784
    Height = 462
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object pl_DocKinds: TPanel
      Left = 9
      Top = 9
      Width = 766
      Height = 41
      Align = alTop
      Alignment = taLeftJustify
      BorderWidth = 8
      Caption = #51613#48729#50689#49688#51613' '#51333#47448' : '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object cbx_Tax: TCheckBox
        Left = 137
        Top = 10
        Width = 87
        Height = 17
        Caption = #49464#44552#44228#49328#49436
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = TabSheetVisibleChange
      end
      object cbx_Bill: TCheckBox
        Tag = 1
        Left = 257
        Top = 9
        Width = 58
        Height = 17
        Caption = #44228#49328#49436
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = TabSheetVisibleChange
      end
      object cbx_CreditCard: TCheckBox
        Tag = 2
        Left = 355
        Top = 10
        Width = 96
        Height = 17
        Caption = #44060#51064#49888#50857#52852#46300
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Visible = False
        OnClick = TabSheetVisibleChange
      end
    end
    object Panel9: TPanel
      Left = 9
      Top = 405
      Width = 766
      Height = 48
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      object pl_ActionButtons: TPanel
        Left = 364
        Top = 0
        Width = 298
        Height = 35
        AutoSize = True
        BevelOuter = bvNone
        TabOrder = 1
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
        Left = 661
        Top = 0
        Width = 100
        Height = 35
        Caption = #51333#47308
        TabOrder = 0
        OnClick = bbtn_ExitClick
      end
    end
    object Panel10: TPanel
      Left = 9
      Top = 50
      Width = 766
      Height = 355
      Align = alClient
      BevelOuter = bvNone
      BorderWidth = 8
      Caption = #51613#48729#51333#47448#47484' '#49440#53469#54616#50668' '#51452#49901#49884#50724'.'
      TabOrder = 2
      object pc_AttachDocs: TPageControl
        Left = 8
        Top = 8
        Width = 750
        Height = 339
        ActivePage = ts_Bill
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Style = tsFlatButtons
        TabOrder = 0
        OnChanging = pc_AttachDocsChanging
        object ts_Tax: TTabSheet
          Caption = ' '#49464#44552#44228#49328#49436' '
          object pl_Tax: TPanel
            Left = 0
            Top = 0
            Width = 750
            Height = 313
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
              Height = 309
              Align = alLeft
              BorderWidth = 12
              Color = 16577015
              TabOrder = 0
              object Label1: TLabel
                Left = 13
                Top = 13
                Width = 21
                Height = 95
                Align = alClient
                Caption = #49464' '#44552' '#44228' '#49328' '#49436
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
              Width = 700
              Height = 309
              Align = alClient
              TabOrder = 1
              object dbg_Tax: TDBGrid
                Left = 1
                Top = 26
                Width = 698
                Height = 282
                Align = alClient
                BorderStyle = bsNone
                DataSource = ds_Tax
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -12
                TitleFont.Name = #44404#47548#52404
                TitleFont.Style = []
                OnColExit = dbg_ColExitAutoHelper
                OnEditButtonClick = DBGridEditButtonClick
                OnKeyDown = DBGridNextColumn
                OnTitleClick = DBGridSortOfColumn
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'lu_INYN'
                    PickList.Strings = (
                      #47588#52636
                      #47588#51077)
                    Title.Alignment = taCenter
                    Width = 51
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
                    ButtonStyle = cbsEllipsis
                    Expanded = False
                    FieldName = 'MAIN_NO'
                    Title.Alignment = taCenter
                    Title.Caption = #49324#50629#51088#46321#47197#48264#54840'('#44060#51064#51452#48124#48264#54840')'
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
                    FieldName = 'PUB_DTE'
                    Title.Alignment = taCenter
                    Width = 80
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'REMARK'
                    Title.Alignment = taCenter
                    Title.Caption = #51201#50836'('#44060#51064#49457#47749')'
                    Width = 300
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
                    FieldName = 'TAX'
                    Title.Alignment = taCenter
                    Visible = True
                  end
                  item
                    Color = 15395562
                    Expanded = False
                    FieldName = 'SUMMONEY'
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
              object Panel4: TPanel
                Left = 1
                Top = 1
                Width = 698
                Height = 25
                Align = alTop
                BevelInner = bvLowered
                TabOrder = 1
                object Label4: TLabel
                  Left = 4
                  Top = 7
                  Width = 526
                  Height = 12
                  Caption = #9654' '#44060#51064#50640#44172' '#48156#44553#46108' '#49464#44552#44228#49328#49436#47484' '#51077#47141#54624' '#44221#50864' "'#51201#50836'"'#46976#50640' '#44060#51064' '#49457#47749#51012' '#51077#47141#54616#49901#49884#50724'.'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = [fsBold]
                  ParentFont = False
                end
              end
            end
          end
        end
        object ts_Bill: TTabSheet
          Caption = ' '#44228#49328#49436' '
          ImageIndex = 1
          TabVisible = False
          object pl_Bill: TPanel
            Left = 0
            Top = 0
            Width = 742
            Height = 309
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
            object Panel7: TPanel
              Left = 2
              Top = 2
              Width = 46
              Height = 305
              Align = alLeft
              BorderWidth = 12
              Color = 16577015
              TabOrder = 0
              object Label2: TLabel
                Left = 13
                Top = 13
                Width = 20
                Height = 279
                Align = alClient
                Caption = #44228' '#49328' '#49436
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clPurple
                Font.Height = -19
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                WordWrap = True
              end
            end
            object mc_Date: TMonthCalendar
              Left = 180
              Top = 42
              Width = 134
              Height = 127
              Hint = #45908#48660#53364#47533#54616#49901#49884#50724'.'
              AutoSize = True
              BorderWidth = 1
              Date = 38617.438038402780000000
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ParentShowHint = False
              ShowHint = True
              ShowToday = False
              TabOrder = 1
              Visible = False
              OnDblClick = mc_DateDblClick
            end
            object Panel5: TPanel
              Left = 48
              Top = 2
              Width = 692
              Height = 305
              Align = alClient
              Caption = 'Panel5'
              TabOrder = 2
              object dbg_Bill: TDBGrid
                Left = 1
                Top = 26
                Width = 690
                Height = 278
                Align = alClient
                BorderStyle = bsNone
                DataSource = ds_Bill
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -12
                TitleFont.Name = #44404#47548#52404
                TitleFont.Style = []
                OnColExit = dbg_ColExitAutoHelper
                OnEditButtonClick = DBGridEditButtonClick
                OnKeyDown = DBGridNextColumn
                OnTitleClick = DBGridSortOfColumn
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'lu_INYN'
                    PickList.Strings = (
                      #47588#52636
                      #47588#51077)
                    Title.Alignment = taCenter
                    Width = 47
                    Visible = True
                  end
                  item
                    ButtonStyle = cbsEllipsis
                    Expanded = False
                    FieldName = 'ACCT_CD'
                    Title.Alignment = taCenter
                    Title.Caption = #44228#51221#53076#46300
                    Width = 70
                    Visible = True
                  end
                  item
                    ButtonStyle = cbsEllipsis
                    Expanded = False
                    FieldName = 'ACCT_NM'
                    Title.Alignment = taCenter
                    Title.Caption = #44228#51221#47749
                    Width = 119
                    Visible = True
                  end
                  item
                    ButtonStyle = cbsEllipsis
                    Expanded = False
                    FieldName = 'MAIN_NO'
                    Title.Alignment = taCenter
                    Title.Caption = #49324#50629#51088#46321#47197#48264#54840'('#44060#51064#51452#48124#48264#54840')'
                    Width = 171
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
                    FieldName = 'PUB_DTE'
                    Title.Alignment = taCenter
                    Width = 88
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'REMARK'
                    Title.Alignment = taCenter
                    Title.Caption = #51201#50836'('#44060#51064#49457#47749')'
                    Width = 300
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
              object Panel11: TPanel
                Left = 1
                Top = 1
                Width = 690
                Height = 25
                Align = alTop
                BevelInner = bvLowered
                TabOrder = 1
                object Label5: TLabel
                  Left = 4
                  Top = 7
                  Width = 500
                  Height = 12
                  Caption = #9654' '#44060#51064#50640#44172' '#48156#44553#46108' '#44228#49328#49436#47484' '#51077#47141#54624' '#44221#50864' "'#51201#50836'"'#46976#50640' '#44060#51064' '#49457#47749#51012' '#51077#47141#54616#49901#49884#50724'.'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = [fsBold]
                  ParentFont = False
                end
              end
            end
          end
        end
        object ts_CreditCard: TTabSheet
          Caption = ' '#44060#51064#49888#50857#52852#46300' '
          ImageIndex = 2
          TabVisible = False
          object pl_CreditCard: TPanel
            Left = 0
            Top = 0
            Width = 750
            Height = 313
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
              Height = 309
              Align = alLeft
              BorderWidth = 12
              Color = 16577015
              TabOrder = 0
              object Label3: TLabel
                Left = 13
                Top = 13
                Width = 21
                Height = 114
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
              Width = 700
              Height = 309
              Align = alClient
              BorderStyle = bsNone
              DataSource = ds_CreditCard
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnColExit = dbg_ColExitAutoHelper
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
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'ACCT_CD'
                  Title.Alignment = taCenter
                  Title.Caption = #44228#51221#53076#46300
                  Width = 80
                  Visible = True
                end
                item
                  ButtonStyle = cbsEllipsis
                  Expanded = False
                  FieldName = 'ACCT_NM'
                  Title.Alignment = taCenter
                  Title.Caption = #44228#51221#47749
                  Width = 108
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
            object Panel2: TPanel
              Left = 203
              Top = 58
              Width = 230
              Height = 191
              BevelOuter = bvNone
              BorderWidth = 1
              Color = 16753828
              TabOrder = 3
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
                OnExit = dbg_HelpExit
                OnKeyDown = dbg_AcKeyDown
                OnTitleClick = DBGridSortOfColumn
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
          end
        end
      end
    end
  end
  object qry_Tax: TADOQuery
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
      'WHERE HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND REG_NO  = :REG_NO'
      'AND KIND = '#39'0'#39)
    Left = 122
    Top = 177
    object qry_TaxREQ_NO: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object qry_TaxKIND: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Size = 1
    end
    object qry_TaxSEQ: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object qry_TaxSLIP_NO: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
    end
    object qry_TaxMAIN_NO: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'MAIN_NO'
      EditMask = '#############;0;'
      Size = 13
    end
    object qry_TaxMAIN_NM: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldName = 'MAIN_NM'
    end
    object qry_TaxACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object qry_TaxACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object qry_TaxPUB_DTE: TStringField
      DisplayLabel = #48156#54665#51068
      FieldName = 'PUB_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object qry_TaxREMARK: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'REMARK'
      Size = 500
    end
    object qry_TaxAMOUNT: TBCDField
      DisplayLabel = #44277#44553#44032#50529
      FieldName = 'AMOUNT'
      OnSetText = qry_TaxAMOUNTSetText
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object qry_TaxTAX: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      OnSetText = qry_TaxTAXSetText
      DisplayFormat = '#,##0'
      Precision = 13
      Size = 2
    end
    object qry_TaxSUMMONEY: TBCDField
      DisplayLabel = #54633#44228#44552#50529
      FieldName = 'SUMMONEY'
      OnSetText = qry_TaxSUMMONEYSetText
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object qry_TaxFLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object qry_TaxCREDIT_NO: TStringField
      FieldName = 'CREDIT_NO'
    end
    object qry_TaxHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object qry_TaxREG_NO: TStringField
      FieldName = 'REG_NO'
    end
    object qry_TaxIN_YN: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 1
      FieldName = 'IN_YN'
      Size = 1
    end
    object qry_Taxlu_INYN: TStringField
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
  end
  object ds_Tax: TDataSource
    DataSet = qry_Tax
    Left = 168
    Top = 175
  end
  object qry_Bill: TADOQuery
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
      'SELECT '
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
      'AND KIND = '#39'1'#39)
    Left = 125
    Top = 239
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
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'MAIN_NO'
      EditMask = '#############;0;'
      Size = 13
    end
    object StringField5: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldName = 'MAIN_NM'
    end
    object StringField7: TStringField
      DisplayLabel = #48156#54665#51068
      FieldName = 'PUB_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object qry_BillREMARK: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'REMARK'
      Size = 500
    end
    object BCDField1: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object StringField12: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object qry_BillCREDIT_NO: TStringField
      FieldName = 'CREDIT_NO'
    end
    object qry_BillTAX: TBCDField
      FieldName = 'TAX'
      Precision = 13
      Size = 2
    end
    object qry_BillSUMMONEY: TBCDField
      FieldName = 'SUMMONEY'
      Precision = 16
      Size = 2
    end
    object qry_BillHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object qry_BillREG_NO: TStringField
      FieldName = 'REG_NO'
    end
    object qry_BillIN_YN: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'IN_YN'
      Size = 1
    end
    object qry_Billlu_INYN: TStringField
      DisplayLabel = #44396#48516
      FieldKind = fkLookup
      FieldName = 'lu_INYN'
      LookupDataSet = qry_CCD
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'IN_YN'
      Size = 4
      Lookup = True
    end
    object qry_BillACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object qry_BillACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
  end
  object ds_Bill: TDataSource
    DataSet = qry_Bill
    Left = 171
    Top = 237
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
      '    IN_YN,'
      '    '#39' '#39' FLAG,'
      '    ACCT_CD,'
      '    ACCT_NM'
      'FROM GCATCHDC'
      'WHERE  HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND REG_NO  = :REG_NO'
      'AND KIND = '#39'2'#39)
    Left = 127
    Top = 307
    object StringField13: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField14: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Size = 1
    end
    object IntegerField2: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object StringField15: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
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
    object StringField24: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object qry_CreditCardREMARK: TStringField
      FieldName = 'REMARK'
      Size = 500
    end
    object qry_CreditCardTAX: TBCDField
      FieldName = 'TAX'
      Precision = 13
      Size = 2
    end
    object qry_CreditCardSUMMONEY: TBCDField
      FieldName = 'SUMMONEY'
      Precision = 16
      Size = 2
    end
    object qry_CreditCardHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object qry_CreditCardREG_NO: TStringField
      FieldName = 'REG_NO'
    end
    object qry_CreditCardIN_YN: TStringField
      FieldName = 'IN_YN'
      Size = 1
    end
    object qry_CreditCardACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object qry_CreditCardACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
  end
  object ds_CreditCard: TDataSource
    DataSet = qry_CreditCard
    Left = 172
    Top = 302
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
    Left = 357
    Top = 209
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
    Left = 418
    Top = 205
  end
  object ds_CCD: TDataSource
    DataSet = qry_CCD
    Left = 423
    Top = 277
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
      'AND CCD = '#39'2'#39
      'ORDER BY CCD')
    Left = 360
    Top = 279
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
    Left = 534
    Top = 211
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 591
    Top = 211
  end
end
