object OVERWORK: TOVERWORK
  Left = 1374
  Top = 143
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #49884#44036#50808' '#50629#47924' '#49884#44036' '#46321#47197
  ClientHeight = 720
  ClientWidth = 755
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poOwnerFormCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 755
    Height = 43
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    DesignSize = (
      755
      43)
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 457
      Height = 43
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object RzPanel1: TRzPanel
        Left = 9
        Top = 11
        Width = 86
        Height = 22
        Caption = #51648#44553#45380#50900
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object mskYM: TMaskEdit
        Left = 97
        Top = 13
        Width = 61
        Height = 21
        Cursor = crIBeam
        EditMask = '!9999-!99;0;_'
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        ReadOnly = True
        TabOrder = 1
        Text = '199907'
      end
      object cbxList: TComboBox
        Left = 174
        Top = 11
        Width = 273
        Height = 21
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        Style = csDropDownList
        DropDownCount = 15
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnChange = cbxListChange
        OnDropDown = cbxListDropDown
      end
      object spbt_YM: TSpinButton
        Left = 156
        Top = 13
        Width = 15
        Height = 19
        DownGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0300E03DE03DE03D
          E03D0000E03DE03DE03DE03D0004E03DE03DE03D000000000000E03DE03DE03D
          B602E03DE03D00000000000000000000E03DE03DD400E03D0000000000000000
          000000000000E03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC681}
        TabOrder = 3
        UpGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0500E03D00000000
          00000000000000000000E03DE800E03DE03D00000000000000000000E03DE03D
          6B00E03DE03DE03D000000000000E03DE03DE03D0800E03DE03DE03DE03D0000
          E03DE03DE03DE03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC781}
        OnDownClick = spbt_YMDownClick
        OnUpClick = spbt_YMUpClick
      end
      object RzMenuButton1: TRzMenuButton
        Left = 456
        Top = 24
        Width = 102
        Height = 41
        Caption = 'RzMenuButton1'
        TabOrder = 4
      end
    end
    object bbt_Save: TBitBtn
      Left = 563
      Top = 10
      Width = 85
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_SaveClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
        3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
        0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
        00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
        23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
        FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
        FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
        23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
        3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
    object btn_excel: TRzMenuButton
      Left = 648
      Top = 10
      Width = 87
      Anchors = [akTop, akRight]
      Caption = 'EXCE'
      TabOrder = 2
      OnClick = btn_excelClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF5786585786585786585786585786585786585786
        58578658578658578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658EC
        F4EDEBF3ECE9F2E8E7F0E6E0ECE0D9E8DADAE9DBD8E7D9578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658E1FEE4E3FAE4E2F8E5E0F6E378B27B1E59
        27304E35D0EED5578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658E4
        FFE7768D77354B38354B38326C3556915F3B5940D0EED5578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658F3F9F4F1F7F26296676AB16F75C4812764
        328BAA8DD3F2D5578658FFFFFF52483E52483E52483E52483E52483E578658F8
        FBF9F7FAF8DBFFDC44834B569D5EBDFFBEE3EEE4E0EBE1578658FFFFFF52483E
        D1B8A8D1B8A8D1B8A8D1B8A8578658FAFDFBF9FCFA57865895D49C3C83440E5C
        0FE5F0E6E3EEE4578658FFFFFF52483EFFEBDBFFFAE9A38873FFEBDB578658E7
        FFE97DA37F6BA87066A36BDBFFE0478A4C578257D5FED8578658FFFFFF52483E
        FDEDE0FFFAE9A38873FDEDE0578658FFFEFFFDFCFEFEFEFEFCFCFCF6F9F77646
        2EEEF5EEECF3EC578658FFFFFF52483EFFF2E5C4AB9B98877AFFF2E557865857
        865857865857865857865876462E76462E76462E578658578658FFFFFF52483E
        FFFFF7FFFEFEFFFEFDFFFDFDFFFEFEFFF6E252483EFFFFFF76462EFBAE87FBAE
        87FBAE8776462EFFFFFFFFFFFF52483EFFFFF7FFFEFDFFFCF952483E52483E52
        483E52483E76462E76462E76462EFBAE8776462E76462E76462EFFFFFF52483E
        FFFFF8DDCFC3FFFDF652483EF3DECFE7D5C452483EFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483EFFFFF9FFFFF4FFFDF652483EF3DECF52
        483EFFFFFFFFFFFFFFFFFFFBAE87FBAE8776462EFFFFFFFFFFFFFFFFFF52483E
        FFFFF7FFFFF7FFFEF252483E52483EFFFFFFFFFFFFFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483E52483E52483E52483E52483EFFFFFFFF
        FFFF76462E76462E76462E76462E76462EFFFFFFFFFFFFFFFFFF}
      DropDownMenu = PopupMenu1
    end
  end
  object rg_Jobtype1: TRzRadioGroup
    Left = 215
    Top = 63
    Width = 538
    Height = 40
    Caption = ' '
    Columns = 5
    Ctl3D = True
    FlatColor = clNavy
    FlatColorAdjustment = 130
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = #44404#47548
    Font.Style = []
    GradientColorStyle = gcsMSOffice
    ItemFrameColor = 8409372
    ItemHotTrack = True
    ItemHighlightColor = 2203937
    ItemIndex = 0
    Items.Strings = (
      #51068#48152#51649'     '
      #53945#49688#52489#53441#51649'     '
      #45800#49884#44036' I('#47560#52712#44284')     '
      #45800#49884#44036' II     '
      #55148#47581#44540#47196'   ')
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 1
    Visible = False
  end
  object Panel3: TPanel
    Left = 0
    Top = 43
    Width = 755
    Height = 677
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object AdvColumnGrid1: TAdvColumnGrid
      Left = 128
      Top = 104
      Width = 400
      Height = 250
      Cursor = crDefault
      ColCount = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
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
      FilterDropDownClear = '(All)'
      FixedRowHeight = 22
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = [fsBold]
      FloatFormat = '%.2f'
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
      SearchFooter.FindNextCaption = 'Find &next'
      SearchFooter.FindPrevCaption = 'Find &previous'
      SearchFooter.Font.Charset = DEFAULT_CHARSET
      SearchFooter.Font.Color = clWindowText
      SearchFooter.Font.Height = -11
      SearchFooter.Font.Name = 'MS Sans Serif'
      SearchFooter.Font.Style = []
      SearchFooter.HighLightCaption = 'Highlight'
      SearchFooter.HintClose = 'Close'
      SearchFooter.HintFindNext = 'Find next occurrence'
      SearchFooter.HintFindPrev = 'Find previous occurrence'
      SearchFooter.HintHighlight = 'Highlight occurrences'
      SearchFooter.MatchCaseCaption = 'Match case'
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
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 64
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
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 64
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
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 64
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
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 64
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
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 64
        end>
      ColWidths = (
        64
        64
        64
        64
        64)
    end
  end
  object CDSet_List: TADOQuery
    ParamCheck = False
    Parameters = <>
    Left = 8
    Top = 8
  end
  object PopupMenu1: TPopupMenu
    Left = 552
    Top = 43
    object Import1: TMenuItem
      Caption = '&Import'
      OnClick = Import1Click
    end
    object Export1: TMenuItem
      Caption = '&Export'
      OnClick = Export1Click
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = #50641#49472#54868#51068'|*.xls|CSV'#54868#51068'|*.csv'
    Left = 610
    Top = 44
  end
  object SaveDialog1: TSaveDialog
    Left = 576
    Top = 43
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    Options.ExportOverwriteMessage = 'File %s already exists'#13'Ok to overwrite ?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    Version = '3.4.1'
    Left = 640
    Top = 48
  end
end
