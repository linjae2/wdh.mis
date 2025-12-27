object GE5104S0: TGE5104S0
  Left = 225
  Top = 226
  BorderStyle = bsSingle
  Caption = 'GE5104S0  '#48152#45225#48520#52636' '#44288#47532'/ '#51076#49345#51333#47308
  ClientHeight = 565
  ClientWidth = 918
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
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 229
    Top = 126
    Height = 375
    Beveled = True
    Color = clBlue
    ParentColor = False
  end
  object Panel4: TPanel
    Left = 232
    Top = 126
    Width = 686
    Height = 375
    Align = alClient
    TabOrder = 5
    object DBNavigator1: TDBNavigator
      Left = 1
      Top = 349
      Width = 684
      Height = 25
      DataSource = ds1
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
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
      ParentShowHint = False
      ConfirmDelete = False
      ShowHint = True
      TabOrder = 0
      BeforeAction = DBNavigator1BeforeAction
    end
    object grdData: TDBGrid
      Left = 1
      Top = 1
      Width = 684
      Height = 348
      Align = alClient
      DataSource = ds1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = grdDataColExit
      OnEnter = grdDataEnter
      OnKeyDown = grdDataKeyDown
      Columns = <
        item
          Expanded = False
          FieldName = 'MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 62
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_SUBCD'
          Title.Caption = 'SUB'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 18
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'MTR_NM_KOR'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932' '#54408' '#47749
          Width = 293
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508' '#44201
          Width = 141
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 37
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QTY'
          Title.Alignment = taCenter
          Title.Caption = #48152#52636#49688#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 83
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AVE_PRC'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#44032
          Width = 83
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'MONY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 120
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'StateFlg'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49345#53468
          Width = 35
          Visible = True
        end>
    end
    object lstBack: TListBox
      Left = 448
      Top = 212
      Width = 89
      Height = 93
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 2
      Visible = False
    end
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 918
    Height = 93
    Align = alTop
    BevelInner = bvLowered
    Caption = ' '
    TabOrder = 0
    object Label1: TLabel
      Left = 368
      Top = 62
      Width = 68
      Height = 15
      Caption = #47932#54408#44148#49688
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 68
      Top = 36
      Width = 68
      Height = 15
      Caption = #49688#49888#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 68
      Top = 62
      Width = 68
      Height = 15
      Caption = #48152#52636#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 34
      Top = 12
      Width = 102
      Height = 15
      Caption = #48152#54408#48520#52636#48264#54840
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 220
      Top = 11
      Width = 9
      Height = 16
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 157
      Top = 11
      Width = 9
      Height = 16
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 274
      Top = 11
      Width = 9
      Height = 16
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 516
      Top = 12
      Width = 68
      Height = 15
      Caption = #48152#52636#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 516
      Top = 36
      Width = 68
      Height = 15
      Caption = #48152#45225#49324#50976
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 516
      Top = 62
      Width = 68
      Height = 15
      Caption = #54633#44228#44552#50529
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtpDay: TDateTimePicker
      Left = 142
      Top = 59
      Width = 95
      Height = 21
      Date = 36647.425363541700000000
      Time = 36647.425363541700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = 2.000000000000000000
      TabOrder = 8
      OnChange = dtpDayChange
    end
    object stxCnt: TStaticText
      Left = 440
      Top = 59
      Width = 65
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
    object cboBack: TComboBox
      Left = 588
      Top = 33
      Width = 149
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 7
    end
    object edtSeq: TEdit
      Left = 286
      Top = 9
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 3
      Text = '0'
      OnExit = edtSeqExit
    end
    object stxType: TStaticText
      Left = 142
      Top = 9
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
    object stxDept: TStaticText
      Left = 588
      Top = 9
      Width = 193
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
      TabOrder = 4
    end
    object edtDept: TEdit
      Left = 169
      Top = 8
      Width = 49
      Height = 21
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      OnChange = edtDeptChange
      OnExit = edtDeptExit
      OnKeyPress = edtDeptKeyPress
    end
    object edtRece: TEdit
      Left = 142
      Top = 33
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 6
      OnExit = edtReceExit
    end
    object stxYear: TStaticText
      Left = 232
      Top = 9
      Width = 41
      Height = 20
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = '2000'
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
    object btnSearch: TBitBtn
      Left = 798
      Top = 16
      Width = 96
      Height = 61
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnClick = btnSearchClick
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
    object stxMony: TStaticText
      Left = 604
      Top = 67
      Width = 149
      Height = 20
      Alignment = taRightJustify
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
    object edtSub: TEdit
      Left = 428
      Top = 6
      Width = 77
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
      Visible = False
    end
    object combx_ReceDept: TComboBox
      Left = 357
      Top = 6
      Width = 68
      Height = 21
      Style = csSimple
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 13
      Visible = False
      OnChange = combx_ReceDeptChange
      OnClick = combx_ReceDeptClick
      OnExit = combx_ReceDeptExit
      OnKeyPress = combx_ReceDeptKeyPress
    end
    object combx_ReceDeptnm: TComboBox
      Left = 194
      Top = 33
      Width = 200
      Height = 21
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 14
      OnClick = combx_ReceDeptnmClick
    end
    object stxRece: TStaticText
      Left = 195
      Top = 33
      Width = 181
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 5
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 501
    Width = 918
    Height = 64
    Align = alBottom
    TabOrder = 2
    object btn8204: TBitBtn
      Left = 22
      Top = 12
      Width = 119
      Height = 41
      Caption = #47932#54408#53076#46300#51312#54924
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = btn8204Click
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
    object btnClose: TBitBtn
      Left = 801
      Top = 12
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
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
      Left = 607
      Top = 12
      Width = 96
      Height = 41
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 2
      OnClick = btnSaveClick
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
    object btnInsert: TBitBtn
      Left = 415
      Top = 12
      Width = 96
      Height = 41
      Caption = #52628#44032'(&A)'
      TabOrder = 3
      OnClick = btnInsertClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object btnDelete: TBitBtn
      Left = 512
      Top = 12
      Width = 95
      Height = 41
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 4
      OnClick = btnSaveClick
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
    object btnPreview1: TBitBtn
      Left = 182
      Top = 12
      Width = 156
      Height = 41
      Caption = #48520#52636#51613'('#48337#46041#51064#49688#51613')'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = btnPreview1Click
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 93
    Width = 918
    Height = 33
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 3
    Visible = False
    object Label11: TLabel
      Left = 128
      Top = 8
      Width = 102
      Height = 15
      Caption = #48337#46041#48152#45225#44592#44036
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 329
      Top = 7
      Width = 9
      Height = 16
      Caption = '~'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object spdMarge: TSpeedButton
      Left = 12
      Top = 6
      Width = 81
      Height = 22
      AllowAllUp = True
      GroupIndex = 1
      Caption = #48337#46041
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        0000377777777777777703030303030303037F7F7F7F7F7F7F7F000000000000
        00007777777777777777933393303933337073F37F37F73F3377393393303393
        379037FF7F37F37FF777379793303379793037777337F3777737339933303339
        93303377F3F7F3F77F3733993930393993303377F737F7377FF7399993303399
        999037777337F377777793993330333393307377FF37F3337FF7333993303333
        993033377F37F33377F7333993303333993033377337F3337737333333303333
        33303FFFFFF7FFFFFFF700000000000000007777777777777777030303030303
        03037F7F7F7F7F7F7F7F00000000000000007777777777777777}
      NumGlyphs = 2
      ParentFont = False
      OnClick = spdMargeClick
    end
    object LabMessage: TLabel
      Left = 455
      Top = 11
      Width = 7
      Height = 13
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dtpFrom: TDateTimePicker
      Left = 234
      Top = 5
      Width = 95
      Height = 21
      Date = 36373.425363541700000000
      Time = 36373.425363541700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = 2.000000000000000000
      TabOrder = 0
    end
    object dtpTo: TDateTimePicker
      Left = 340
      Top = 5
      Width = 95
      Height = 21
      Date = 36373.425363541700000000
      Time = 36373.425363541700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = 2.000000000000000000
      TabOrder = 1
    end
    object btnEM: TBitBtn
      Left = 796
      Top = 6
      Width = 98
      Height = 22
      Caption = #48337#46041#51665#44228
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = btnEMClick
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 126
    Width = 229
    Height = 375
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 4
    Visible = False
    object DBGrid1: TDBGrid
      Left = 0
      Top = 0
      Width = 229
      Height = 375
      Align = alClient
      DataSource = ds6
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_DEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #48337#46041
          Width = 50
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_DEPT_NM'
          Title.Alignment = taCenter
          Title.Caption = #48337#46041#47749
          Width = 105
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_MTR_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 39
          Visible = True
        end>
    end
  end
  object lstQty: TListBox
    Left = 780
    Top = 336
    Width = 121
    Height = 97
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 1
    Visible = False
  end
  object ds1: TDataSource
    DataSet = CDSet1
    OnStateChange = ds1StateChange
    OnDataChange = ds1DataChange
    Left = 320
    Top = 172
  end
  object ds6: TDataSource
    DataSet = CDSet6
    OnDataChange = ds6DataChange
    Left = 132
    Top = 182
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    AfterClose = CDSet1AfterClose
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterPost = CDSet1AfterPost
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT  A.TOUT_CLS          TOUT_CLS     ,'
      '        A.DEPT_CD           DEPT_CD      ,'
      '        A.YR                YR           ,'
      '        A.SEQ               SEQ          ,'
      '        A.RECE_DEPT_CD      RECE_DEPT_CD ,'
      '        A.SUB_DOC_NO        SUB_DOC_NO   ,'
      '        A.TOUT_DTE          TOUT_DTE     ,'
      '        A.BACK_RSN          BACK_RSN     ,'
      '        A.BACK_YN           BACK_YN      ,'
      '        A.MTR_CNT           MTR_CNT      ,'
      '        B.LINE_NO           LINE_NO      ,'
      '        B.ASSET_CLS         ASSET_CLS    ,'
      '        B.MTR_CD            MTR_CD       ,'
      '        B.MTR_SUBCD         MTR_SUBCD    ,'
      '        B.QTY               QTY          ,'
      '        C.MTR_NM_KOR        MTR_NM_KOR   ,'
      '        C.SZ                SZ           ,'
      '        C.MGT_DEPT          MGT_DEPT     ,'
      '        D.UNT               UNT          ,'
      '        convert(float, 0)   AVE_PRC      ,'
      '        convert(float, 0)   MONY         ,'
      '        convert(varchar,'#39#39') StateFlg'
      'FROM    GEUSDSTT D'
      '       ,GEMTCDIT C'
      '       ,GEUSDODT B'
      '       ,GEUSDOCT A'
      'WHERE   A.TOUT_CLS      = '#39'C'#39
      'AND     A.DEPT_CD    LIKE '#39'054'#39
      'AND     A.YR            = '#39'2004'#39
      'AND     A.SEQ           = 2'
      'AND     B.TOUT_CLS      = A.TOUT_CLS'
      'AND     B.DEPT_CD       = A.DEPT_CD'
      'AND     B.YR            = A.YR'
      'AND     B.SEQ           = A.SEQ'
      'AND     C.ASSET_CLS     = B.ASSET_CLS'
      'AND     C.MTR_CD        = B.MTR_CD'
      'AND     C.MTR_SUBCD     = B.MTR_SUBCD'
      'AND     D.USE_DEPT_CD   = A.RECE_DEPT_CD'
      'AND     D.MANA_DEPT_CD  = C.MGT_DEPT'
      'AND     D.ASSET_CLS     = B.ASSET_CLS'
      'AND     D.MTR_CD        = B.MTR_CD'
      'AND     D.MTR_SUBCD     = B.MTR_SUBCD ')
    Left = 288
    Top = 174
    object CDSet1TOUT_CLS: TStringField
      FieldName = 'TOUT_CLS'
      Size = 1
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1YR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet1RECE_DEPT_CD: TStringField
      FieldName = 'RECE_DEPT_CD'
      Size = 5
    end
    object CDSet1SUB_DOC_NO: TStringField
      FieldName = 'SUB_DOC_NO'
      Size = 15
    end
    object CDSet1TOUT_DTE: TStringField
      FieldName = 'TOUT_DTE'
      Size = 10
    end
    object CDSet1BACK_RSN: TStringField
      FieldName = 'BACK_RSN'
      Size = 1
    end
    object CDSet1BACK_YN: TStringField
      FieldName = 'BACK_YN'
      Size = 1
    end
    object CDSet1MTR_CNT: TIntegerField
      FieldName = 'MTR_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1LINE_NO: TIntegerField
      FieldName = 'LINE_NO'
    end
    object CDSet1ASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet1MTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet1MTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet1QTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet1MTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet1SZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet1MGT_DEPT: TStringField
      FieldName = 'MGT_DEPT'
      Size = 5
    end
    object CDSet1UNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet1AVE_PRC: TFloatField
      FieldName = 'AVE_PRC'
      DisplayFormat = '#,##0.##'
    end
    object CDSet1MONY: TFloatField
      FieldName = 'MONY'
      DisplayFormat = '#,##0.##'
    end
    object CDSet1StateFlg: TStringField
      FieldName = 'StateFlg'
      Size = 30
    end
  end
  object CDSet4: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_SUBCD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select  round(A.AVE_PRC / isnull(B.USE_CONV_QTY,1),0)  AVE_PRC'
      'from    GEMDPSRT B, GEMAVPRT A'
      'where   A.ASSET_CLS  = :I_ASSET_CLS'
      '  and   A.MTR_CD     = :I_MTR_CD'
      '  and   A.MTR_SUBCD  = :I_MTR_SUBCD'
      '  and   A.ASSET_CLS *= B.ASSET_CLS'
      '  and   A.MTR_CD    *= B.MTR_CD'
      '  and   A.MTR_SUBCD *= B.MTR_SUBCD'
      '  and   A.OCC_DTE   =  (select max(EE.OCC_DTE)'
      '                          from GEMAVPRT EE'
      '                         where EE.ASSET_CLS    = A.ASSET_CLS'
      '                           and EE.MTR_CD       = A.MTR_CD'
      '                           and EE.MTR_SUBCD    = A.MTR_SUBCD'
      '                           and EE.OCC_DTE      <= :I_DTE      )')
    Left = 448
    Top = 310
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 448
    Top = 254
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 448
    Top = 198
  end
  object CDSet6: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = ADOQuery5AfterOpen
    AfterClose = ADOQuery5AfterClose
    Parameters = <>
    Left = 96
    Top = 182
  end
  object CDCloned: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 456
    Top = 150
  end
end
