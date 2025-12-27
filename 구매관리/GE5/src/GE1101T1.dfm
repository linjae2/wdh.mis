object GE1101S1: TGE1101S1
  Left = 240
  Top = 170
  BorderStyle = bsSingle
  Caption = #47932#54408#52397#44396' '#46321#47197' (GE1101S1)'
  ClientHeight = 773
  ClientWidth = 979
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object lstQty: TListBox
    Left = 744
    Top = 312
    Width = 133
    Height = 153
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 0
    Visible = False
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 979
    Height = 90
    Align = alTop
    BevelInner = bvLowered
    Caption = '   '
    TabOrder = 1
    object Label2: TLabel
      Left = 378
      Top = 66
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
    object Label9: TLabel
      Left = 378
      Top = 40
      Width = 60
      Height = 13
      Caption = #52397#44396#48264#54840
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 28
      Top = 16
      Width = 60
      Height = 13
      Caption = #52397#44396#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 542
      Top = 37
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
      Left = 479
      Top = 37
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
    object Label8: TLabel
      Left = 604
      Top = 37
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
    object Label11: TLabel
      Left = 12
      Top = 64
      Width = 75
      Height = 13
      Caption = #47932#54408#49688#47161#51068
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_Msg: TLabel
      Left = 388
      Top = 3
      Width = 16
      Height = 13
      Caption = '  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 28
      Top = 39
      Width = 60
      Height = 13
      Caption = #49688#49888#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object spbDept: TSpeedButton
      Left = 329
      Top = 36
      Width = 23
      Height = 23
      Hint = #48512#49436#53076#46300' '#51312#54924' '#49884' '#49324#50857#54633#45768#45796'.'
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333CCCCC33
        33333FFFF77777FFFFFFCCCCCC808CCCCCC3777777F7F777777F008888070888
        8003777777777777777F0F0770F7F0770F0373F33337F333337370FFFFF7FFFF
        F07337F33337F33337F370FFFB99FBFFF07337F33377F33337F330FFBF99BFBF
        F033373F337733333733370BFBF7FBFB0733337F333FF3337F33370FBF98BFBF
        0733337F3377FF337F333B0BFB990BFB03333373FF777FFF73333FB000B99000
        B33333377737777733333BFBFBFB99FBF33333333FF377F333333FBF99BF99BF
        B333333377F377F3333333FB99FB99FB3333333377FF77333333333FB9999FB3
        333333333777733333333333FBFBFB3333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = spbDeptClick
    end
    object Label1: TLabel
      Left = 378
      Top = 17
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
    object Label5: TLabel
      Left = 676
      Top = 66
      Width = 90
      Height = 13
      Caption = #52397#44396#49436#51089#49457#51068
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object stx_MtrCnt: TStaticText
      Left = 444
      Top = 61
      Width = 49
      Height = 22
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = ' '
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
    object curr_dte: TDateTimePicker
      Left = 554
      Top = 62
      Width = 97
      Height = 21
      Date = 36484.651327893500000000
      Time = 36484.651327893500000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
      Visible = False
    end
    object cbb_DEPT: TComboBox
      Left = 145
      Top = 34
      Width = 180
      Height = 21
      Hint = #51088#49328#44288#47532#48512#49436#47532#49828#53944
      Style = csDropDownList
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentCtl3D = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      TabStop = False
      OnClick = cbb_DEPTClick
    end
    object bbtFind: TBitBtn
      Tag = 10
      Left = 880
      Top = 48
      Width = 90
      Height = 35
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnClick = bbtFindClick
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
    object edtOut: TEdit
      Left = 93
      Top = 12
      Width = 51
      Height = 21
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      Text = ' '
      OnExit = edtOutExit
    end
    object stxOut: TStaticText
      Left = 145
      Top = 12
      Width = 179
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = ' '
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 12
    end
    object cbEM_CLS_CD: TComboBox
      Left = 443
      Top = 12
      Width = 145
      Height = 21
      BevelInner = bvSpace
      BevelKind = bkFlat
      Style = csDropDownList
      Ctl3D = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ItemHeight = 13
      ParentCtl3D = False
      TabOrder = 6
      OnClick = cbEM_CLS_CDClick
    end
    object edtRec: TEdit
      Left = 93
      Top = 35
      Width = 51
      Height = 21
      AutoSize = False
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      OnChange = edtRecChange
      OnEnter = edtRecEnter
      OnExit = edtRecExit
      OnKeyPress = edtRecKeyPress
    end
    object St_Mgt_nm: TStaticText
      Left = 145
      Top = 35
      Width = 161
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = ' '
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 13
    end
    object dtpDate: TDateTimePicker
      Left = 93
      Top = 60
      Width = 97
      Height = 21
      Hint = #49688#49888#48512#49436' '#48520#52636#50696#51221#51068#51012' '#46308#47197' '#54616#49464#50836'!'
      Date = 219512.612454167000000000
      Time = 219512.612454167000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = -36522.000000000000000000
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnChange = dtpDateChange
      OnEnter = dtpDateEnter
      OnExit = dtpDateExit
    end
    object cbPREORDER_YN: TCheckBox
      Left = 215
      Top = 62
      Width = 113
      Height = 17
      Caption = #49440#45225#47932#54408#52397#44396
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      Visible = False
    end
    object St_Dept_cd: TStaticText
      Left = 492
      Top = 36
      Width = 50
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = ' '
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 14
    end
    object Se_Yr: TSpinEdit
      Left = 554
      Top = 36
      Width = 51
      Height = 22
      MaxValue = 2500
      MinValue = 1800
      TabOrder = 8
      Value = 1999
    end
    object ed_seq: TEdit
      Left = 617
      Top = 36
      Width = 49
      Height = 21
      Hint = #52397#44396#48264#54840#47196' '#51088#47308#47484' '#51312#54924' '#49884' '#49440#53469#54633#45768#45796'.'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      OnChange = ed_seqChange
      OnExit = ed_seqExit
      OnKeyPress = ed_seqKeyPress
    end
    object cbDMD_CLS: TComboBox
      Left = 444
      Top = 36
      Width = 35
      Height = 21
      BevelInner = bvSpace
      BevelKind = bkFlat
      Style = csDropDownList
      Ctl3D = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ItemHeight = 13
      ParentCtl3D = False
      TabOrder = 7
      OnClick = cbDMD_CLSClick
      Items.Strings = (
        'A'
        'B'
        'C'
        'D'
        'E')
    end
    object DateTimePicker1: TDateTimePicker
      Left = 772
      Top = 62
      Width = 97
      Height = 21
      Hint = #49688#49888#48512#49436' '#48520#52636#50696#51221#51068#51012' '#46308#47197' '#54616#49464#50836'!'
      Date = 219512.612454167000000000
      Time = 219512.612454167000000000
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = -36522.000000000000000000
      ParentShowHint = False
      ShowHint = True
      TabOrder = 15
      Visible = False
      OnChange = dtpDateChange
      OnEnter = dtpDateEnter
      OnExit = dtpDateExit
    end
  end
  object pl_DataView: TPanel
    Left = 0
    Top = 90
    Width = 979
    Height = 637
    Align = alClient
    BevelOuter = bvNone
    Caption = 'pl_DataView'
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 2
    object Panel3: TPanel
      Left = 0
      Top = 0
      Width = 208
      Height = 637
      Align = alLeft
      BevelOuter = bvNone
      Caption = 'Panel3'
      TabOrder = 0
      object dbgd0: TDBGrid
        Left = 0
        Top = 0
        Width = 208
        Height = 612
        TabStop = False
        Align = alClient
        DataSource = DS0
        FixedColor = clMenuBar
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        ParentShowHint = False
        ReadOnly = True
        ShowHint = False
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDblClick = dbgd0DblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'DMD_SET_CD'
            Title.Alignment = taCenter
            Title.Caption = 'SET'
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 25
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SET_NM'
            Title.Alignment = taCenter
            Title.Caption = 'SET '#45236#50857
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 145
            Visible = True
          end>
      end
      object Panel6: TPanel
        Left = 0
        Top = 612
        Width = 208
        Height = 25
        Align = alBottom
        BevelOuter = bvNone
        Caption = 'Panel6'
        TabOrder = 1
        object bbtSelect: TBitBtn
          Tag = 1
          Left = 0
          Top = 1
          Width = 207
          Height = 24
          Hint = #47932#54408#52397#44396#47196' '#51088#47308#47484' '#48373#49324' '#49884' '#49440#53469#54616#49464#50836'!!'
          Caption = #52397#44396' SET '#49440#53469
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clFuchsia
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ModalResult = 1
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = bbtSelectClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            555555555555555555555555555555555555555555FF55555555555559055555
            55555555577FF5555555555599905555555555557777F5555555555599905555
            555555557777FF5555555559999905555555555777777F555555559999990555
            5555557777777FF5555557990599905555555777757777F55555790555599055
            55557775555777FF5555555555599905555555555557777F5555555555559905
            555555555555777FF5555555555559905555555555555777FF55555555555579
            05555555555555777FF5555555555557905555555555555777FF555555555555
            5990555555555555577755555555555555555555555555555555}
          NumGlyphs = 2
        end
      end
    end
    object Panel5: TPanel
      Left = 208
      Top = 0
      Width = 771
      Height = 637
      Align = alClient
      BevelOuter = bvNone
      Caption = 'Panel5'
      TabOrder = 1
      object dbgd1: TDBGrid
        Left = 0
        Top = 0
        Width = 771
        Height = 612
        Align = alClient
        DataSource = DS1
        FixedColor = clMenuBar
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWhite
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnColExit = dbgd1ColExit
        OnDrawColumnCell = dbgd1DrawColumnCell
        OnEnter = dbgd1Enter
        OnKeyDown = dbgd1KeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'MTR_CD'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'MTR_SUBCD'
            Title.Caption = 'SUB'
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 26
            Visible = True
          end
          item
            Color = 14013909
            Expanded = False
            FieldName = 'MTR_NM_KOR'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 211
            Visible = True
          end
          item
            Color = 14013909
            Expanded = False
            FieldName = 'SZ'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44508#44201
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 108
            Visible = True
          end
          item
            Color = 14013909
            Expanded = False
            FieldName = 'UNT'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #54252#51109#45800#50948
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 71
            Visible = True
          end
          item
            Color = 14013909
            Expanded = False
            FieldName = 'ConvUnt'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #48512#49436#45800#50948
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 67
            Visible = True
          end
          item
            Color = 14013909
            Expanded = False
            FieldName = 'StckQty'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #54788#51116#44256#47049
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 66
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DMD_QTY'
            Title.Alignment = taCenter
            Title.Caption = #52397#44396#49688#47049
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 69
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'StateFlag'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49345#53468
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 33
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LINE_NO'
            ReadOnly = True
            Title.Color = 12176070
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Visible = False
          end>
      end
      object DBNavigator1: TDBNavigator
        Left = 0
        Top = 612
        Width = 771
        Height = 25
        DataSource = DS1
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
        Align = alBottom
        Flat = True
        Ctl3D = False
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
        ParentCtl3D = False
        ParentShowHint = False
        ConfirmDelete = False
        ShowHint = True
        TabOrder = 1
        BeforeAction = DBNavigator1BeforeAction
      end
      object LB1: TListBox
        Left = 112
        Top = 296
        Width = 331
        Height = 105
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 13
        TabOrder = 2
        Visible = False
      end
      object Memo1: TMemo
        Left = 24
        Top = 96
        Width = 649
        Height = 169
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Lines.Strings = (
          'Memo1')
        TabOrder = 3
        Visible = False
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 727
    Width = 979
    Height = 46
    Align = alBottom
    Caption = '   '
    TabOrder = 3
    object bbtDmd_Find1: TSpeedButton
      Left = 248
      Top = 9
      Width = 94
      Height = 30
      Hint = 'SET'#44288#47532#47196' '#48512#53552' '#51088#47308#47484' '#48373#49324#49884' '#49324#50857#54616#47728' '#45236#50857#47484' '#49688#51221#54616#49892#49688#45716' '#50630#49845#45768#45796'.'
      AllowAllUp = True
      Caption = 'bbtDmd_Find1'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      Margin = 0
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
      Visible = False
      OnClick = bbtDmd_FindClick
    end
    object bbtDmd_Find: TSpeedButton
      Left = 384
      Top = 9
      Width = 115
      Height = 31
      Hint = 'SET'#44288#47532#47196' '#48512#53552' '#51088#47308#47484' '#48373#49324#49884' '#49324#50857#54616#47728' '#45236#50857#51012' '#49688#51221#54616#49892#49688#45716' '#50630#49845#45768#45796'.'
      Caption = 'bbtDmd_Find'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = bbtDmd_FindClick
    end
    object bbtExit: TBitBtn
      Tag = 10
      Left = 880
      Top = 5
      Width = 90
      Height = 35
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = False
      TabOrder = 4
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
      Left = 789
      Top = 5
      Width = 90
      Height = 35
      Caption = #51200#51109'(&S)'
      Enabled = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 3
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
    object bbtDelete: TBitBtn
      Left = 698
      Top = 5
      Width = 90
      Height = 35
      Caption = #49325#51228'(&D)'
      Enabled = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 2
      OnClick = bbtSaveClick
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
    object bbtMtr_find: TBitBtn
      Left = 7
      Top = 5
      Width = 147
      Height = 35
      Caption = #47932#54408#44592#48376#51221#48372#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      OnClick = bbtMtr_findClick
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
    object bbtPreview1107r0: TBitBtn
      Left = 155
      Top = 5
      Width = 90
      Height = 35
      Caption = #52397#44396#51613
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbtPreview1107r0Click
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
    object btnInsert: TBitBtn
      Tag = 1
      Left = 607
      Top = 5
      Width = 90
      Height = 35
      Hint = #52397#44396#51089#50629#51012' '#49352#47196' '#46321#47197' '#54616#44256#51088' '#54624' '#46412' '#49440#53469#54616#49464#50836
      Caption = #49888#44508'(&A)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = btnInsertClick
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
    object BitBtn1: TBitBtn
      Left = 343
      Top = 5
      Width = 36
      Height = 35
      Caption = #49440#53469
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 6
      Visible = False
      OnClick = BitBtn1Click
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 60
    Top = 213
  end
  object PopupMenu1: TPopupMenu
    Left = 60
    Top = 333
    object N1: TMenuItem
      Caption = #47932#54408#52397#44396' '#51312#54924
      OnClick = N1Click
    end
  end
  object DS0: TDataSource
    DataSet = CDSet0
    Left = 60
    Top = 141
  end
  object DS0_1: TDataSource
    DataSet = CDSet0_1
    Left = 60
    Top = 173
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    AfterClose = CDSet1AfterClose
    AfterInsert = CDSet1AfterInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterPost = CDSet1AfterPost
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    Left = 24
    Top = 213
  end
  object CDSet0: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 24
    Top = 141
  end
  object CDSet0_1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSet0_1_backupAfterOpen
    Parameters = <>
    Left = 24
    Top = 173
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 24
    Top = 333
  end
  object CDSet_Cloned: TADOQuery
    Parameters = <>
    Left = 24
    Top = 285
  end
  object CDSet0_8: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSet0_1_backupAfterOpen
    Parameters = <>
    Left = 24
    Top = 245
  end
  object DS0_8: TDataSource
    DataSet = CDSet0_8
    Left = 60
    Top = 245
  end
end
