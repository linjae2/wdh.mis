object frmBoard: TfrmBoard
  Left = 294
  Top = 83
  Width = 920
  Height = 600
  Caption = #44277#51648#49324#54637
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 912
    Height = 573
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 4
      Top = 180
      Width = 904
      Height = 6
      Cursor = crVSplit
      Align = alTop
      Beveled = True
    end
    object Panel2: TPanel
      Left = 4
      Top = 524
      Width = 904
      Height = 45
      Align = alBottom
      BorderWidth = 8
      TabOrder = 0
      object bbtnClose: TBitBtn
        Left = 797
        Top = 5
        Width = 100
        Height = 35
        Caption = #45803#44592
        TabOrder = 0
        OnClick = bbtnCloseClick
      end
      object bbtnAdd: TBitBtn
        Left = 7
        Top = 5
        Width = 100
        Height = 35
        Caption = #49888#44508#50836#52397
        TabOrder = 1
        OnClick = bbtnAddClick
      end
      object bbtnSave: TBitBtn
        Left = 106
        Top = 5
        Width = 100
        Height = 35
        Caption = #51200#51109
        TabOrder = 2
        OnClick = bbtnSaveClick
      end
      object bbtnCheck: TBitBtn
        Left = 340
        Top = 5
        Width = 100
        Height = 35
        Caption = #50756#47308#54869#51064
        TabOrder = 3
        Visible = False
        OnClick = bbtnCheckClick
      end
      object bbtnPrint: TBitBtn
        Left = 566
        Top = 5
        Width = 100
        Height = 35
        Caption = #52636#47141
        TabOrder = 4
        OnClick = bbtnPrintClick
      end
    end
    object Panel3: TPanel
      Left = 4
      Top = 4
      Width = 904
      Height = 45
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 6
        Top = 16
        Width = 48
        Height = 12
        Alignment = taRightJustify
        Caption = #50836#52397#51068#51088
      end
      object Label2: TLabel
        Left = 163
        Top = 16
        Width = 6
        Height = 12
        Caption = '~'
      end
      object Label11: TLabel
        Left = 283
        Top = 16
        Width = 48
        Height = 12
        Caption = #51652#54665#49345#53468
      end
      object Label15: TLabel
        Left = 429
        Top = 16
        Width = 36
        Height = 12
        Caption = #50836#52397#51088
      end
      object bbtnRefresh: TBitBtn
        Left = 797
        Top = 5
        Width = 100
        Height = 35
        Caption = #51312#54924
        TabOrder = 0
        OnClick = bbtnRefreshClick
      end
      object DateTimePicker1: TDateTimePicker
        Left = 59
        Top = 12
        Width = 100
        Height = 20
        Date = 38530.718714131940000000
        Time = 38530.718714131940000000
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 1
        OnChange = DateRangeCheck
      end
      object DateTimePicker2: TDateTimePicker
        Left = 175
        Top = 12
        Width = 100
        Height = 20
        Date = 38530.783779791670000000
        Time = 38530.783779791670000000
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 2
        OnChange = DateRangeCheck
      end
      object ComboBox1: TComboBox
        Left = 336
        Top = 11
        Width = 88
        Height = 20
        Style = csDropDownList
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 12
        ItemIndex = 3
        TabOrder = 3
        Text = #54869#51064#50836#52397
        OnChange = ComboBox1Change
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #49888#44508#50836#52397
          #50836#52397#51217#49688
          #51089#50629#51473
          #54869#51064#50836#52397
          #50756#47308
          #52376#47532#48520#44032)
      end
      object BitBtn2: TBitBtn
        Left = 696
        Top = 5
        Width = 100
        Height = 35
        Caption = #49324#50857#50504#45236
        TabOrder = 4
        OnClick = BitBtn2Click
      end
      object CheckBox1: TCheckBox
        Left = 618
        Top = 12
        Width = 70
        Height = 17
        Caption = #51204#52404#51312#54924
        TabOrder = 5
        OnClick = CheckBox1Click
      end
      object searchID: TEdit
        Left = 473
        Top = 12
        Width = 48
        Height = 20
        TabStop = False
        CharCase = ecUpperCase
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        MaxLength = 10
        TabOrder = 6
        OnExit = UserSearch
      end
      object searchName: TEdit
        Left = 522
        Top = 12
        Width = 90
        Height = 20
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        MaxLength = 10
        TabOrder = 7
        OnExit = UserSearch
      end
    end
    object pl_view: TPanel
      Left = 4
      Top = 186
      Width = 904
      Height = 338
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 2
      object pl_request: TPanel
        Left = 0
        Top = 0
        Width = 904
        Height = 200
        Align = alClient
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 0
        object Panel7: TPanel
          Left = 36
          Top = 6
          Width = 862
          Height = 188
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object BD_REQUEST: TMemo
            Left = 0
            Top = 60
            Width = 862
            Height = 128
            Align = alClient
            BorderStyle = bsNone
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
          object Panel6: TPanel
            Left = 0
            Top = 0
            Width = 862
            Height = 60
            Align = alTop
            TabOrder = 1
            object Label4: TLabel
              Left = 86
              Top = 13
              Width = 36
              Height = 12
              Caption = #51089#49457#51088
            end
            object Label5: TLabel
              Left = 320
              Top = 13
              Width = 48
              Height = 12
              Caption = #51204#54868#48264#54840
            end
            object Label6: TLabel
              Left = 5
              Top = 36
              Width = 24
              Height = 12
              Caption = #51228#47785
            end
            object Label7: TLabel
              Left = 5
              Top = 13
              Width = 24
              Height = 12
              Caption = #49692#48264
            end
            object Label12: TLabel
              Left = 498
              Top = 10
              Width = 48
              Height = 12
              Caption = #51652#54665#49345#53468
            end
            object Label9: TLabel
              Left = 498
              Top = 35
              Width = 48
              Height = 12
              Caption = #54869#51064#51068#51088
            end
            object DateTimePicker3: TDateTimePicker
              Left = 551
              Top = 32
              Width = 99
              Height = 20
              Date = 38530.718714131940000000
              Time = 38530.718714131940000000
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              TabOrder = 7
              OnChange = DateTimePicker3Change
            end
            object BD_NAME: TEdit
              Left = 186
              Top = 9
              Width = 121
              Height = 20
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              MaxLength = 10
              TabOrder = 1
              OnExit = UserSearch
            end
            object BD_PHONE: TEdit
              Left = 372
              Top = 9
              Width = 121
              Height = 20
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              MaxLength = 10
              TabOrder = 2
            end
            object BD_SUBJECT: TEdit
              Left = 34
              Top = 32
              Width = 459
              Height = 20
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              MaxLength = 100
              TabOrder = 3
            end
            object BD_SEQ: TEdit
              Left = 34
              Top = 9
              Width = 44
              Height = 20
              TabStop = False
              Color = 14737632
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ReadOnly = True
              TabOrder = 4
              Text = '0'
            end
            object BD_STATE: TComboBox
              Left = 551
              Top = 7
              Width = 99
              Height = 20
              Style = csDropDownList
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              TabOrder = 5
              OnChange = BD_STATEChange
              Items.Strings = (
                #49888#44508#50836#52397
                #50836#52397#51217#49688
                #51089#50629#51473
                #54869#51064#50836#52397
                #50756#47308
                #52376#47532#48520#44032)
            end
            object BD_ID: TEdit
              Left = 128
              Top = 9
              Width = 57
              Height = 20
              TabStop = False
              CharCase = ecUpperCase
              Color = clInfoBk
              ImeMode = imSAlpha
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              MaxLength = 10
              TabOrder = 0
              OnExit = UserSearch
            end
            object BD_CHECKDATE: TMaskEdit
              Left = 551
              Top = 32
              Width = 81
              Height = 20
              EditMask = '####-##-##;0;'
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              MaxLength = 10
              TabOrder = 6
            end
            object bbtnDelete: TBitBtn
              Left = 711
              Top = 12
              Width = 100
              Height = 35
              Caption = #50836#52397#49325#51228
              TabOrder = 8
              OnClick = bbtnDeleteClick
            end
          end
        end
        object Panel10: TPanel
          Left = 6
          Top = 6
          Width = 30
          Height = 188
          Align = alLeft
          BorderWidth = 8
          TabOrder = 1
          object Label3: TLabel
            Left = 9
            Top = 9
            Width = 12
            Height = 170
            Align = alClient
            Caption = #50836'  '#52397'  '#45236'  '#50669
            WordWrap = True
          end
        end
        object lbUser: TListBox
          Left = 164
          Top = 37
          Width = 245
          Height = 145
          Color = 16120801
          Ctl3D = False
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          ParentCtl3D = False
          TabOrder = 2
          Visible = False
          OnDblClick = lbUserDblClick
          OnKeyDown = lbUserKeyDown
        end
      end
      object pl_response: TPanel
        Left = 0
        Top = 200
        Width = 904
        Height = 138
        Align = alBottom
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 1
        Visible = False
        object Panel12: TPanel
          Left = 36
          Top = 6
          Width = 862
          Height = 126
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Panel13: TPanel
            Left = 0
            Top = 0
            Width = 862
            Height = 40
            Align = alTop
            TabOrder = 0
            object Label8: TLabel
              Left = 6
              Top = 10
              Width = 36
              Height = 12
              Caption = #51312#52824#51088
            end
            object Label10: TLabel
              Left = 185
              Top = 10
              Width = 48
              Height = 12
              Caption = #51312#52824#51068#51088
            end
            object Label13: TLabel
              Left = 519
              Top = 10
              Width = 193
              Height = 12
              Caption = #44060#48156#49892' '#50672#46973#52376' : '#45236#49440#48264#54840' 3360'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DateTimePicker4: TDateTimePicker
              Left = 255
              Top = 6
              Width = 138
              Height = 20
              Date = 38530.718714131940000000
              Time = 38530.718714131940000000
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              TabOrder = 2
              OnChange = DateTimePicker4Change
            end
            object BD_DEVELOPER: TEdit
              Left = 50
              Top = 6
              Width = 121
              Height = 20
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              MaxLength = 10
              TabOrder = 0
              OnChange = BD_DEVELOPERChange
            end
            object BD_DEVDATE: TMaskEdit
              Left = 255
              Top = 6
              Width = 120
              Height = 20
              EditMask = '####-##-##;0;'
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              MaxLength = 10
              TabOrder = 1
            end
          end
          object BD_RESPONSE: TMemo
            Left = 0
            Top = 40
            Width = 862
            Height = 86
            Align = alClient
            BorderStyle = bsNone
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 1
          end
        end
        object Panel14: TPanel
          Left = 6
          Top = 6
          Width = 30
          Height = 126
          Align = alLeft
          BorderWidth = 8
          TabOrder = 1
          object Label14: TLabel
            Left = 9
            Top = 9
            Width = 12
            Height = 108
            Align = alClient
            Caption = #51312'  '#52824'  '#45236'  '#50669
            WordWrap = True
          end
        end
      end
    end
    object Panel5: TPanel
      Left = 4
      Top = 49
      Width = 904
      Height = 131
      Align = alTop
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 3
      object dbglist: TDBGrid
        Left = 6
        Top = 6
        Width = 892
        Height = 119
        Align = alClient
        BorderStyle = bsNone
        DataSource = dslist
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'BD_STATENAME'
            Title.Alignment = taCenter
            Width = 59
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'BD_INPUTDATE'
            Title.Alignment = taCenter
            Width = 80
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'BD_DEVDATE'
            Title.Alignment = taCenter
            Width = 78
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'BD_DEVELOPER'
            Title.Alignment = taCenter
            Width = 70
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'BD_CHECKDATE'
            Title.Alignment = taCenter
            Width = 91
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'BD_SUBJECT'
            Title.Alignment = taCenter
            Width = 347
            Visible = True
          end>
      end
    end
    object lbSearchUser: TListBox
      Left = 477
      Top = 37
      Width = 245
      Height = 145
      Color = 16120801
      Ctl3D = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ItemHeight = 12
      ParentCtl3D = False
      TabOrder = 4
      Visible = False
      OnDblClick = lbUserDblClick
      OnKeyDown = lbUserKeyDown
    end
  end
  object Panel4: TPanel
    Left = 53
    Top = 217
    Width = 828
    Height = 226
    TabOrder = 1
    Visible = False
    object QuickRep1: TQuickRep
      Left = 17
      Top = 15
      Width = 794
      Height = 1123
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      DataSet = qrylist
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      Functions.Strings = (
        'PAGENUMBER'
        'COLUMNNUMBER'
        'REPORTTITLE')
      Functions.DATA = (
        '0'
        '0'
        #39#39)
      Options = [FirstPageHeader, LastPageFooter]
      Page.Columns = 1
      Page.Orientation = poPortrait
      Page.PaperSize = A4
      Page.Values = (
        100.000000000000000000
        2970.000000000000000000
        100.000000000000000000
        2100.000000000000000000
        100.000000000000000000
        100.000000000000000000
        0.000000000000000000)
      PrinterSettings.Copies = 1
      PrinterSettings.OutputBin = Auto
      PrinterSettings.Duplex = False
      PrinterSettings.FirstPage = 0
      PrinterSettings.LastPage = 0
      PrinterSettings.ExtendedDuplex = 0
      PrinterSettings.UseStandardprinter = False
      PrinterSettings.UseCustomBinCode = False
      PrinterSettings.CustomBinCode = 0
      PrinterSettings.UseCustomPaperCode = False
      PrinterSettings.CustomPaperCode = 0
      PrinterSettings.PrintMetaFile = False
      PrintIfEmpty = True
      SnapToGrid = True
      Units = MM
      Zoom = 100
      PrevFormStyle = fsNormal
      PreviewInitialState = wsNormal
      object QRBand1: TQRBand
        Left = 38
        Top = 38
        Width = 718
        Height = 42
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        AlignToBottom = False
        Color = 14013909
        ForceNewColumn = False
        ForceNewPage = False
        Size.Values = (
          111.125000000000000000
          1899.708333333333000000)
        BandType = rbDetail
        object QRDBText1: TQRDBText
          Left = 3
          Top = 4
          Width = 75
          Height = 17
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            44.979166666666670000
            7.937500000000000000
            10.583333333333330000
            198.437500000000000000)
          Alignment = taRightJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_ID'
          Transparent = True
          WordWrap = True
          FontSize = 9
        end
        object QRDBText3: TQRDBText
          Left = 85
          Top = 4
          Width = 75
          Height = 17
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            44.979166666666670000
            224.895833333333300000
            10.583333333333330000
            198.437500000000000000)
          Alignment = taRightJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_NAME'
          Transparent = True
          WordWrap = True
          FontSize = 9
        end
        object QRDBText4: TQRDBText
          Left = 167
          Top = 4
          Width = 75
          Height = 17
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            44.979166666666670000
            441.854166666666700000
            10.583333333333330000
            198.437500000000000000)
          Alignment = taRightJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_INPUTDATE'
          Transparent = True
          WordWrap = True
          FontSize = 9
        end
        object QRDBText5: TQRDBText
          Left = 3
          Top = 24
          Width = 709
          Height = 13
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            34.395833333333340000
            7.937500000000000000
            63.500000000000000000
            1875.895833333333000000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_SUBJECT'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
          WordWrap = True
          FontSize = 9
        end
        object QRDBText7: TQRDBText
          Left = 551
          Top = 4
          Width = 75
          Height = 17
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            44.979166666666670000
            1457.854166666667000000
            10.583333333333330000
            198.437500000000000000)
          Alignment = taRightJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_DEVDATE'
          Transparent = True
          WordWrap = True
          FontSize = 9
        end
        object QRDBText8: TQRDBText
          Left = 635
          Top = 4
          Width = 75
          Height = 17
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            44.979166666666670000
            1680.104166666667000000
            10.583333333333330000
            198.437500000000000000)
          Alignment = taRightJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_CHECKDATE'
          Transparent = True
          WordWrap = True
          FontSize = 9
        end
      end
      object ChildBand1: TQRChildBand
        Left = 38
        Top = 80
        Width = 718
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        AlignToBottom = False
        Color = clWhite
        ForceNewColumn = False
        ForceNewPage = False
        Size.Values = (
          105.833333333333300000
          1899.708333333333000000)
        ParentBand = QRBand1
        object QRDBText2: TQRDBText
          Left = 20
          Top = 3
          Width = 690
          Height = 30
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            79.375000000000000000
            52.916666666666660000
            7.937500000000000000
            1825.625000000000000000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = True
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_REQUEST'
          Transparent = False
          WordWrap = True
          FontSize = 9
        end
        object QRLabel1: TQRLabel
          Left = 8
          Top = 2
          Width = 8
          Height = 13
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            34.395833333333340000
            21.166666666666670000
            5.291666666666667000
            21.166666666666670000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = True
          AutoStretch = False
          Caption = 'Q'
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
          WordWrap = True
          FontSize = 9
        end
      end
      object ChildBand2: TQRChildBand
        Left = 38
        Top = 120
        Width = 718
        Height = 18
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        AlignToBottom = False
        BeforePrint = ChildBand2BeforePrint
        Color = clWhite
        ForceNewColumn = False
        ForceNewPage = False
        Size.Values = (
          47.625000000000000000
          1899.708333333333000000)
        ParentBand = ChildBand1
        object QRDBText6: TQRDBText
          Left = 20
          Top = 3
          Width = 690
          Height = 13
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            34.395833333333340000
            52.916666666666660000
            7.937500000000000000
            1825.625000000000000000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = True
          Color = clWhite
          DataSet = qrylist
          DataField = 'BD_RESPONSE'
          Transparent = False
          WordWrap = True
          FontSize = 9
        end
        object QRLabel2: TQRLabel
          Left = 8
          Top = 2
          Width = 8
          Height = 13
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            34.395833333333340000
            21.166666666666670000
            5.291666666666667000
            21.166666666666670000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = True
          AutoStretch = False
          Caption = 'A'
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
          WordWrap = True
          FontSize = 9
        end
      end
    end
  end
  object qrylist: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorLocation = clUseServer
    CursorType = ctStatic
    AfterScroll = qrylistAfterScroll
    Parameters = <
      item
        Name = 'BD_INPUTDATE1'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'BD_INPUTDATE2'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'BD_ID'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'BD_STATE'
        DataType = ftString
        Size = 1
        Value = ' '
      end>
    SQL.Strings = (
      'SELECT '
      'BD_SEQ,'
      'BD_ID,'
      'BD_NAME,'
      'BD_DEVELOPER,'
      'BD_PHONE,'
      'BD_SUBJECT,'
      'BD_REQUEST,'
      'BD_RESPONSE,'
      'BD_INPUTDATE,'
      'BD_DEVDATE,'
      'BD_CHECKDATE,'
      'BD_STATE,'
      '(CASE'
      'WHEN BD_STATE = 0 THEN '#39#49888#44508#50836#52397#39
      'WHEN BD_STATE = 1 THEN '#39#50836#52397#51217#49688#39
      'WHEN BD_STATE = 2 THEN '#39#51089#50629#51473#39
      'WHEN BD_STATE = 3 THEN '#39#54869#51064#50836#52397#39
      'WHEN BD_STATE = 4 THEN '#39#50756#47308#39
      'WHEN BD_STATE = 5 THEN '#39#52376#47532#48520#44032#39
      'ELSE '#39#39' END) AS BD_STATENAME     '
      'FROM DEVBOARD'
      'WHERE BD_INPUTDATE BETWEEN :BD_INPUTDATE1 AND :BD_INPUTDATE2'
      'AND BD_ID LIKE :BD_ID'
      'AND CONVERT(VARCHAR,BD_STATE) LIKE :BD_STATE'
      'ORDER BY BD_SEQ DESC')
    Left = 104
    Top = 108
    object qrylistBD_SEQ: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'BD_SEQ'
    end
    object qrylistBD_ID: TStringField
      DisplayLabel = #49324#48264
      FieldName = 'BD_ID'
    end
    object qrylistBD_NAME: TStringField
      DisplayLabel = #50836#52397#51088
      FieldName = 'BD_NAME'
    end
    object qrylistBD_DEVELOPER: TStringField
      DisplayLabel = #51312#52824#51088
      FieldName = 'BD_DEVELOPER'
    end
    object qrylistBD_PHONE: TStringField
      DisplayLabel = #51204#54868#48264#54840
      FieldName = 'BD_PHONE'
      Size = 30
    end
    object qrylistBD_REQUEST: TMemoField
      DisplayLabel = #50836#52397#45236#50669
      FieldName = 'BD_REQUEST'
      BlobType = ftMemo
    end
    object qrylistBD_RESPONSE: TMemoField
      DisplayLabel = #51312#52824#45236#50669
      FieldName = 'BD_RESPONSE'
      BlobType = ftMemo
    end
    object qrylistBD_INPUTDATE: TStringField
      DisplayLabel = #50836#52397#51068#51088
      FieldName = 'BD_INPUTDATE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object qrylistBD_DEVDATE: TStringField
      DisplayLabel = #51312#52824#51068#51088
      FieldName = 'BD_DEVDATE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object qrylistBD_CHECKDATE: TStringField
      DisplayLabel = #54869#51064#51068#51088
      FieldName = 'BD_CHECKDATE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object qrylistBD_STATE: TIntegerField
      DisplayLabel = #49345#53468
      FieldName = 'BD_STATE'
    end
    object qrylistBD_STATENAME: TStringField
      DisplayLabel = #49345#53468
      FieldName = 'BD_STATENAME'
      Size = 8
    end
    object qrylistBD_SUBJECT: TStringField
      DisplayLabel = #51228#47785
      FieldName = 'BD_SUBJECT'
      Size = 255
    end
  end
  object dslist: TDataSource
    DataSet = qrylist
    Left = 153
    Top = 109
  end
  object cmd: TADOCommand
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 193
    Top = 113
  end
  object qry: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorLocation = clUseServer
    CursorType = ctStatic
    AfterScroll = qrylistAfterScroll
    Parameters = <>
    Left = 246
    Top = 112
  end
end
