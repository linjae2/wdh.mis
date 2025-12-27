object GA6200S: TGA6200S
  Left = 162
  Top = 143
  BorderStyle = bsSingle
  Caption = '[GA6200S] '#44221#47141#54217#51221#54364
  ClientHeight = 649
  ClientWidth = 968
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 968
    Height = 630
    ActivePage = TabSheet2
    Align = alClient
    TabOrder = 0
    TabStop = False
    object TabSheet1: TTabSheet
      Caption = #44221#47141#54217#51221#54364' '#51312#54924
      ImageIndex = 1
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 960
        Height = 78
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label3: TLabel
          Left = 8
          Top = 7
          Width = 60
          Height = 13
          AutoSize = False
          Caption = #44592#51456#51068#51088
        end
        object btnsearch1: TGradRoundBtn
          left = 248
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #51312#54924
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnsearch1Click
        end
        object btnInsert1: TGradRoundBtn
          left = 324
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #52628#44032
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
        end
        object btnDelete1: TGradRoundBtn
          left = 400
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #49325#51228
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnDelete1Click
        end
        object GradRoundBtn3: TGradRoundBtn
          left = 476
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #51200#51109
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn3Click
        end
        object GradRoundBtn5: TGradRoundBtn
          left = 553
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #45803#44592
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn5Click
        end
        object Label1: TLabel
          Left = 8
          Top = 31
          Width = 60
          Height = 13
          AutoSize = False
          Caption = #49548#49549#48512#49436
        end
        object Label16: TLabel
          Left = 8
          Top = 55
          Width = 52
          Height = 13
          AutoSize = False
          Caption = #44060#51064#48264#54840
        end
        object GradRoundBtn2: TGradRoundBtn
          left = 248
          top = 40
          width = 153
          height = 29
          BeginColor = clWhite
          Caption = #51204#52404' '#51088#47308' '#49325#51228
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn2Click
        end
        object DTP1: TDateTimePicker
          Left = 63
          Top = 4
          Width = 88
          Height = 21
          Date = 38887.612436516200000000
          Time = 38887.612436516200000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentFont = False
          TabOrder = 1
        end
        object cb_deptcd: TColumnComboBox
          Left = 63
          Top = 27
          Width = 176
          Height = 22
          Color = clWindow
          Version = '1.4.0.2'
          Visible = True
          Ctl3D = True
          Columns = <
            item
              Color = 14679807
              ColumnType = ctText
              Width = 110
              Alignment = taLeftJustify
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
            end
            item
              Color = clWindow
              ColumnType = ctText
              Width = 30
              Alignment = taLeftJustify
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
            end>
          ComboItems = <>
          EditColumn = -1
          EditHeight = 16
          DropWidth = 239
          DropHeight = 200
          Enabled = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          GridLines = True
          ItemIndex = -1
          LookupColumn = 0
          LabelFont.Charset = DEFAULT_CHARSET
          LabelFont.Color = clWindowText
          LabelFont.Height = -11
          LabelFont.Name = 'MS Sans Serif'
          LabelFont.Style = []
          ParentCtl3D = False
          ParentFont = False
          SortColumn = 0
          TabOrder = 2
        end
        object Edit6: TEdit
          Left = 63
          Top = 50
          Width = 63
          Height = 21
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 0
          OnKeyPress = Edit6KeyPress
        end
        object Edit7: TEdit
          Left = 128
          Top = 50
          Width = 109
          Height = 21
          TabStop = False
          Color = clMenuBar
          Enabled = False
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 3
        end
      end
      object sg_Grid1: TAdvStringGrid
        Left = 0
        Top = 78
        Width = 960
        Height = 524
        Cursor = crDefault
        Align = alClient
        ColCount = 13
        DefaultRowHeight = 18
        FixedColor = 15461355
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goEditing]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        OnDrawCell = sg_Grid1DrawCell
        OnDblClickCell = sg_Grid1DblClickCell
        OnCellValidate = sg_Grid1CellValidate
        OnGetEditorType = sg_Grid1GetEditorType
        ActiveCellShow = True
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          ''
          #49548'  '#49549
          #51649'  '#51333
          #51649'  '#44553
          #44060#51064#48264#54840
          #49457'  '#47749
          #44592#48376#44221#47141
          #52488#44284#44221#47141
          #52509' '#51216
          #51649'  '#50948
          #49457'  '#47749
          #51649'  '#50948
          #49457'  '#47749
          '')
        ControlLook.FixedGradientHoverFrom = clGray
        ControlLook.FixedGradientHoverTo = clWhite
        ControlLook.FixedGradientDownFrom = clGray
        ControlLook.FixedGradientDownTo = clSilver
        ControlLook.ControlStyle = csWinXP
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
        FilterActive = True
        FilterDropDown.Font.Charset = DEFAULT_CHARSET
        FilterDropDown.Font.Color = clWindowText
        FilterDropDown.Font.Height = -11
        FilterDropDown.Font.Name = 'MS Sans Serif'
        FilterDropDown.Font.Style = []
        FilterDropDownClear = '(All)'
        FixedColWidth = 35
        FixedRowHeight = 18
        FixedRowAlways = True
        FixedColAlways = True
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
        Look = glClassic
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
        SearchFooter.Font.Charset = DEFAULT_CHARSET
        SearchFooter.Font.Color = clWindowText
        SearchFooter.Font.Height = -11
        SearchFooter.Font.Name = 'MS Sans Serif'
        SearchFooter.Font.Style = []
        SortSettings.Column = 3
        SortSettings.AutoFormat = False
        SortSettings.UpGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6363FF6363FF6363FF6363FF3131C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FF9C00FFFF
          FFFFFFFFFF6363FF6363FF3131C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6FF9C00FFCE63FFFFFFFF6300FF3131FF3131FF3131FF3131FF31310000C6C6
          C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FFCE00FF9C00FF6300C6C6C6C6C6C6C6
          C6C6630000FF63000000C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FF9C00FF
          9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C66300000000C6C6C6C6C6C6C6C6C6FF
          9C00FFFF00FFCE00FF9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          0000C6C6C6C6C6C6C6C6C6FF9C00FFFF00FFFF00FFCE00FF6300C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C60000000000949494949494949494FFFF00FFFF00
          FFFF00949494949494949494000000C6C6C6C6C6C6C6C6C60000C6C6C6000000
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF000000
          00C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6000000FFFF
          00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6000000FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        SortSettings.DownGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF
          00000000C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6000000FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF0000
          0000C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00000000C6C6C60000C6C6C6C6C6C6C6C6C600
          0000848484848484848484FFFF00FFFF00FFFF00FFFF00848484848484000000
          0000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6300FFCE00FFFF00FFFF00
          FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          FF6300FFCE00FF9C00FFCE00FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6FF6300FF9C00FF9C00FF9C00FF6363FF9C00C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6FF3131CE6300FF6300FF9C00FFCE
          00FF6363FF9C00C6C6C6C6C6C6C6C6C60000FF3131FF3131FF3131FF3131FF31
          31FF3131FF6300FFFFFFFF6363FF6363C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6FF3131FF6363FF6363FF6363FFFFFFFFFFFFFF6363FF6363C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6FF3131FF6363FF6363FF6363FF6363C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        Version = '5.8.7.0'
        ColWidths = (
          35
          130
          110
          70
          60
          70
          65
          65
          50
          80
          70
          80
          70)
        RowHeights = (
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18)
        object ListBox1: TListBox
          Left = 632
          Top = 176
          Width = 97
          Height = 201
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 13
          TabOrder = 2
          Visible = False
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #44221#47141#54217#51221#54364' '#49345#49464' '#51312#54924
      ImageIndex = 2
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 960
        Height = 51
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object GradRoundBtn1: TGradRoundBtn
          left = 512
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #51312#54924
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn1Click
        end
        object btnDelete2: TGradRoundBtn
          left = 588
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #49325#51228
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnDelete2Click
        end
        object GradRoundBtn4: TGradRoundBtn
          left = 663
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #51200#51109
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn4Click
        end
        object GradRoundBtn6: TGradRoundBtn
          left = 827
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #45803#44592
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn6Click
        end
        object Label11: TLabel
          Left = 8
          Top = 6
          Width = 56
          Height = 13
          AutoSize = False
          Caption = #44060#51064#48264#54840
        end
        object Label12: TLabel
          Left = 8
          Top = 26
          Width = 48
          Height = 13
          AutoSize = False
          Caption = #49457'        '#47749
        end
        object Label13: TLabel
          Left = 172
          Top = 6
          Width = 48
          Height = 13
          AutoSize = False
          Caption = #51649'        '#51333
        end
        object Label14: TLabel
          Left = 172
          Top = 26
          Width = 48
          Height = 13
          AutoSize = False
          Caption = #51649'        '#44553
        end
        object Label15: TLabel
          Left = 336
          Top = 5
          Width = 55
          Height = 13
          AutoSize = False
          Caption = #51077#49324#51068#51088
        end
        object GradRoundBtn7: TGradRoundBtn
          left = 738
          top = 8
          width = 75
          height = 29
          BeginColor = clWhite
          Caption = #52636#47141
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
        end
        object Edit1: TEdit
          Left = 71
          Top = 3
          Width = 97
          Height = 19
          TabStop = False
          BevelOuter = bvNone
          Color = clSilver
          Ctl3D = False
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 0
        end
        object Edit2: TEdit
          Left = 71
          Top = 24
          Width = 97
          Height = 19
          TabStop = False
          BevelOuter = bvNone
          Color = clSilver
          Ctl3D = False
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 1
        end
        object Edit3: TEdit
          Left = 224
          Top = 3
          Width = 110
          Height = 19
          TabStop = False
          BevelOuter = bvNone
          Color = clSilver
          Ctl3D = False
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 2
        end
        object Edit4: TEdit
          Left = 224
          Top = 24
          Width = 110
          Height = 19
          TabStop = False
          BevelOuter = bvNone
          Color = clSilver
          Ctl3D = False
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 3
        end
        object Edit5: TEdit
          Left = 392
          Top = 3
          Width = 110
          Height = 19
          TabStop = False
          BevelOuter = bvNone
          Color = clSilver
          Ctl3D = False
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 4
        end
      end
      object sg_Grid2: TAdvStringGrid
        Left = 0
        Top = 51
        Width = 960
        Height = 551
        Cursor = crDefault
        Align = alClient
        ColCount = 10
        DefaultRowHeight = 18
        FixedColor = 15461355
        RowCount = 18
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goColSizing, goEditing]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        OnDrawCell = sg_Grid2DrawCell
        OnCellValidate = sg_Grid2CellValidate
        OnGetEditorType = sg_Grid2GetEditorType
        ActiveCellShow = True
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          ''
          #44221#47141#48324
          #51649' '#51333'/'#51649' '#44553
          #48156#47161#49884#51089#51068
          #48156#47161#51333#47308#51068
          #51116#51649#50900#49688
          #51201#50857#48708#50984
          #50900#54217#51221#51216
          #54217' '#51221' '#51216)
        ControlLook.FixedGradientHoverFrom = clGray
        ControlLook.FixedGradientHoverTo = clWhite
        ControlLook.FixedGradientDownFrom = clGray
        ControlLook.FixedGradientDownTo = clSilver
        ControlLook.ControlStyle = csWinXP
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
        FilterDropDownClear = '(All)'
        FixedColWidth = 20
        FixedRowHeight = 18
        FixedRowAlways = True
        FixedColAlways = True
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
        Look = glStandard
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
        SearchFooter.Font.Charset = DEFAULT_CHARSET
        SearchFooter.Font.Color = clWindowText
        SearchFooter.Font.Height = -11
        SearchFooter.Font.Name = 'MS Sans Serif'
        SearchFooter.Font.Style = []
        SortSettings.Column = 3
        SortSettings.Full = False
        SortSettings.UpGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6363FF6363FF6363FF6363FF3131C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FF9C00FFFF
          FFFFFFFFFF6363FF6363FF3131C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6FF9C00FFCE63FFFFFFFF6300FF3131FF3131FF3131FF3131FF31310000C6C6
          C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FFCE00FF9C00FF6300C6C6C6C6C6C6C6
          C6C6630000FF63000000C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FF9C00FF
          9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C66300000000C6C6C6C6C6C6C6C6C6FF
          9C00FFFF00FFCE00FF9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          0000C6C6C6C6C6C6C6C6C6FF9C00FFFF00FFFF00FFCE00FF6300C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C60000000000949494949494949494FFFF00FFFF00
          FFFF00949494949494949494000000C6C6C6C6C6C6C6C6C60000C6C6C6000000
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF000000
          00C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6000000FFFF
          00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6000000FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        SortSettings.DownGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF
          00000000C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6000000FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF0000
          0000C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00000000C6C6C60000C6C6C6C6C6C6C6C6C600
          0000848484848484848484FFFF00FFFF00FFFF00FFFF00848484848484000000
          0000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6300FFCE00FFFF00FFFF00
          FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          FF6300FFCE00FF9C00FFCE00FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6FF6300FF9C00FF9C00FF9C00FF6363FF9C00C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6FF3131CE6300FF6300FF9C00FFCE
          00FF6363FF9C00C6C6C6C6C6C6C6C6C60000FF3131FF3131FF3131FF3131FF31
          31FF3131FF6300FFFFFFFF6363FF6363C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6FF3131FF6363FF6363FF6363FFFFFFFFFFFFFF6363FF6363C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6FF3131FF6363FF6363FF6363FF6363C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        Version = '5.8.7.0'
        ColWidths = (
          20
          60
          110
          133
          93
          103
          71
          89
          75
          82)
        RowHeights = (
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18)
        object Memo3: TMemo
          Left = 232
          Top = 344
          Width = 273
          Height = 113
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Lines.Strings = (
            'Memo1')
          TabOrder = 2
          Visible = False
        end
        object ListBox2: TListBox
          Left = 680
          Top = 296
          Width = 97
          Height = 209
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 13
          TabOrder = 3
          Visible = False
        end
        object Panel1: TPanel
          Left = 21
          Top = 18
          Width = 58
          Height = 198
          Color = clWindow
          TabOrder = 4
          object Label2: TLabel
            Left = 22
            Top = 55
            Width = 11
            Height = 13
            Caption = #44592
          end
          object Label4: TLabel
            Left = 22
            Top = 79
            Width = 11
            Height = 13
            Caption = #48376
          end
          object Label5: TLabel
            Left = 22
            Top = 103
            Width = 11
            Height = 13
            Caption = #44221
          end
          object Label6: TLabel
            Left = 22
            Top = 128
            Width = 11
            Height = 13
            Caption = #47141
          end
        end
        object Panel2: TPanel
          Left = 21
          Top = 217
          Width = 58
          Height = 107
          Color = clWindow
          TabOrder = 5
          object Label7: TLabel
            Left = 22
            Top = 9
            Width = 11
            Height = 13
            Caption = #52488
          end
          object Label8: TLabel
            Left = 22
            Top = 33
            Width = 11
            Height = 13
            Caption = #44284
          end
          object Label9: TLabel
            Left = 22
            Top = 58
            Width = 11
            Height = 13
            Caption = #44221
          end
          object Label10: TLabel
            Left = 22
            Top = 84
            Width = 11
            Height = 13
            Caption = #47141
          end
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 630
    Width = 968
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 40
    Top = 424
    Width = 185
    Height = 113
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 2
    Visible = False
  end
  object Panel3: TPanel
    Left = 280
    Top = 232
    Width = 433
    Height = 81
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
    object Label17: TLabel
      Left = 1
      Top = 1
      Width = 431
      Height = 63
      Align = alClient
      Alignment = taCenter
      Caption = #51088#47308#47484' '#51200#51109#51473#51077#45768#45796'. '#51104#49884#47564' '#44592#45796#47532#49884#44592#48148#46989#45768#45796'.'
      Layout = tlCenter
    end
    object ProgressBar1: TProgressBar
      Left = 1
      Top = 64
      Width = 431
      Height = 16
      Align = alBottom
      TabOrder = 0
    end
  end
  object aQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'exec sp_work_array '#39'D0016'#39','#39'20020731'#39','#39'19980731'#39)
    Left = 764
    Top = 93
  end
  object bQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 708
    Top = 93
  end
end
