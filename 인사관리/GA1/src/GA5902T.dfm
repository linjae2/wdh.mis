object GA5902S: TGA5902S
  Left = 2435
  Top = 270
  BorderStyle = bsSingle
  Caption = 'GA5902S '#45380#50900#52264#51089#50629'_n'
  ClientHeight = 599
  ClientWidth = 779
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poOwnerFormCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object StatusBar1: TStatusBar
    Left = 0
    Top = 580
    Width = 779
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 779
    Height = 580
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 5
    TabOrder = 1
    object RzPageControl1: TRzPageControl
      Left = 5
      Top = 5
      Width = 769
      Height = 570
      ActivePage = TabSheet2
      Align = alClient
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabIndex = 1
      TabOrder = 0
      FixedDimension = 21
      object TabSheet1: TRzTabSheet
        Caption = ' '#50672#52264#51068#49688' '#49328#51221#44592#51456' '
        object AdvColumnGrid1: TAdvColumnGrid
          Left = 0
          Top = 65
          Width = 765
          Height = 480
          Cursor = crDefault
          Align = alClient
          ColCount = 7
          DefaultRowHeight = 21
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            ''
            #44540#47924#45380#49688
            #51077#49324#51068#51088
            #51077#49324#51068#51088
            #50672#52264#51068#49688
            #48708#44256)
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
          FixedColWidth = 30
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
              Font.Name = 'Arial'
              Font.Style = []
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              Width = 30
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taRightJustify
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
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44540#47924#45380#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 95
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
              Editor = edDateEdit
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #51077#49324#51068#51088
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              Width = 109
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
              Editor = edDateEdit
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #51077#49324#51068#51088
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              Width = 137
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNumeric
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #50672#52264#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              Width = 102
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
              Font.Name = 'Arial'
              Font.Style = []
              Header = #48708#44256
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = 'Tahoma'
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 216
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
              Font.Name = 'Arial'
              Font.Style = []
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = 'Tahoma'
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end>
          ColWidths = (
            30
            95
            109
            137
            102
            216
            0)
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 765
          Height = 65
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Label2: TLabel
            Left = 164
            Top = 27
            Width = 12
            Height = 15
            Caption = #45380
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object GradRoundBtn3: TGradRoundBtn
            left = 199
            top = 32
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F4F994A9
              CBF9FAFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFB6C7E0335CA54880B94B73B3EFF2F8FFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8C9E15184BC7DB5D77FB5
              D65691C34572B1F5F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFB9CBE2588EC18FC5DFA0D3E793C7E0619BC9466197F7F9FCFFFFFFFFFFFF
              D8E5F183ABD15A8FC14D87BE4C85BD5286BB4C81BB87BFDBA3D5E8A5D7E980BB
              DA3F65ACEDF1F7FFFFFFFFFFFFB9D1E6609AC86FA0CAA6C3DEE2EBF4E2EBF4A4
              BEDC538DC179B4D699CCE38DC4DE4F83BCEDF1F8FFFFFFFFFFFFD9E7F2659FCA
              A3C4DEFEFBF9FCF8F3FBF5EFFBF5EFFCF8F4FEFCFA5894C46FABD24073BEBBCD
              E3FFFFFFFFFFFFFFFFFF8BB9D876AAD1FDFBF9FBF5EFFAF4ECFAF4ECFAF4EDFA
              F4EDFBF6F0FEFCFA4F85BB6B95C5FFFFFFFFFFFFFFFFFFFFFFFF68A7CDACCCE4
              FCF7F1FAF3EBFAF3EBFAF3EBFAF4ECFAF4ECFAF4EDFCF8F3A5BFDC5589BEFFFF
              FFFFFFFFFFFFFFFFFFFF62A6CDE4EFF6FAF3ECFAF2EAFAF2EAFAF3EBFAF3EBFA
              F3ECFAF4ECFBF5EFE2EBF44D87BEFFFFFFFFFFFFFFFFFFFFFFFF63A8CFE5EFF7
              FAF3EBFAF2E9FAF2EAFAF2EAFAF3EBFAF3EBFAF3ECFBF5EEE2EBF4508BBFFFFF
              FFFFFFFFFFFFFFFFFFFF6CADD2AED1E6FBF6F0F9F1E8F9F2E9FAF2E9FAF2EAFA
              F3EBFAF3EBFCF7F2A7C4DF5B92C3FFFFFFFFFFFFFFFFFFFFFFFF91C2DD7DB6D7
              FDFAF7FAF3EBF9F1E8F9F2E9FAF2E9FAF2EAFBF5EEFDFBF971A4CD84AED2FFFF
              FFFFFFFFFFFFFFFFFFFFDCECF470B0D4A9CFE5FDFAF7FBF5EFFAF2EAFAF3EBFB
              F6F1FDFBF9A3C5DF639BC9D8E6F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFDCEC
              70B0D47DB7D7AFD1E6E5F0F7E4EFF6ACCEE477ADD267A1CCBAD3E7FFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCECF491C3DD6DAED265A9CF63A7CE6A
              A8D08CBBD9DAE8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = ' '#51312#54924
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
          object GradRoundBtn4: TGradRoundBtn
            left = 298
            top = 5
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFCA8A61C38458D38B68E18F70DC8D6CDA8B6DD78A
              6ECD8B6CAB6D44A65F2EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC68355EF
              CEBADDFFFF87EEC7A2F4D7A2F6D78CEEC7E0FFFFDDA285AB6A3EDFB493D59D74
              D19668CE9263CB8E5EC98A5BC37F51EFB69AEAF3E851BF846FC99871C99954BF
              84E4F4E9DD9C7BAA693AD7A175F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEC48154EA
              B697F3F3EAEDF1E6EFF1E6EFF0E6EDF1E5F3F5EDD59C79B07044D9A47AF9F3EE
              EBD2BEFFFFFFEBD3BFFFFFFFC98B61E6B592E2A781E1A781DEA37DDCA17BDB9F
              79D99E77D49A73BB7E57DDA87EF9F3EFEBD0BAEBD0BBEBD0BBEBD0BBCA8D65EA
              B899DDA57EDDA680DBA37CD9A07AD9A079D89F78D89E78BF845DDFAA82F9F3EF
              EACEB7FFFFFFEBD0BBFFFFFFC8885DEFBFA1FDFCFAFEFCFBFEFDFDFEFDFCFDFB
              FAFDFCFBDDA885C17F53E1AE87FAF4F0EACBB2EACCB3EACCB3EACCB3C7865BEF
              C09EFFFFFFCC936EFFFFFFFFFFFFFFFBF7FFF8F1E4AF8CC78A61E3B18CFAF6F1
              EAC9AEFFFFFFEAC9B0FFFFFFCC8D65F3CDB0FFFFFFE3C7B3FFFFFFFFFFFFFFFF
              FFFFFFFFEABFA1C98960E5B48FFAF6F2E9C6AAE9C6ACEAC7ACE9C7ADD4976ED4
              9E7BD09871D6A482CD8E68CD9069D09A75D19973C88B62EEDCD0E7B794FBF7F4
              E9C3A6FFFFFFE8C4A9FFFFFFFFFFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1
              EBCB8F5FFFFFFFFFFFFFE9BA98FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9
              C3A6E9C3A6E9C3A6E9C3A6E9C3A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7
              F4D1976AFFFFFFFFFFFFECBF9EFBF7F49CD5A598D3A194D09D90CE988BCB9387
              C98E82C6897EC3847AC18076BE7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4
              FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7
              F4D8A378FFFFFFFFFFFFF7E1D2F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6
              B590E4B28CE2AF88E0AC84DDA980DCA57DE2B696FFFFFFFFFFFF}
            Caption = ' '#51200#51109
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
          object GradRoundBtn5: TGradRoundBtn
            left = 298
            top = 32
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF95B0E3235CC20543
              BC1F59C186A6DDFFFFFFFFFFFFDFB493D59D74D19668CE9263CB8E5EC98A5BC7
              8756C384526E6D8B2765C72177E60579EA0164DD064EBC86A6DDFFFFFFD7A175
              F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEF1E4DBF0E2D81D56BC639DF4187FFF0076
              F80076EE0368E11E59C0FFFFFFD9A47AF9F3EEEBD2BEFFFFFFEBD3BFFFFFFFFF
              FFFFFFFFFF0543BCAECDFEFFFFFFFFFFFFFFFFFF187FEF0543BCFFFFFFDDA87E
              F9F3EFEBD0BAEBD0BBEBD0BBEBD0BBEBD0BBEBD1BD2256B88DB5F64D92FF1177
              FF2186FF408AEB245CC2FFFFFFDFAA82F9F3EFEACEB7FFFFFFEBD0BBFFFFFFFF
              FFFFFFFFFF8B97BF3D76D28DB5F7B8D6FE72A8F52F6BCA94AFE2FFFFFFE1AE87
              FAF4F0EACBB2EACCB3EACCB3EACCB3EACCB3EACEB7E8C7AC8993B7285BBE0543
              BC1E57BD696784FFFFFFFFFFFFE3B18CFAF6F1EAC9AEFFFFFFEAC9B0FFFFFFFF
              FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF1E5DBC68655FFFFFFFFFFFFE5B48F
              FAF6F2E9C6AAE9C6ACEAC7ACE9C7ADE9C9AEE9C9B0E8C7ACE9C9B0E8C8B0E8CC
              B5F2E7DEC88A59FFFFFFFFFFFFE7B794FBF7F4E9C3A6FFFFFFE8C4A9FFFFFFFF
              FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1EBCB8F5FFFFFFFFFFFFFE9BA98
              FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3
              A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7F4D1976AFFFFFFFFFFFFECBF9E
              FBF7F49CD5A598D3A194D09D90CE988BCB9387C98E82C6897EC3847AC18076BE
              7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FB
              F7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4D8A378FFFFFFFFFFFFF7E1D2
              F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6B590E4B28CE2AF88E0AC84DDA9
              80DCA57DE2B696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = ' '#49325#51228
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
          object GradRoundBtn6: TGradRoundBtn
            left = 397
            top = 32
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
              C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
              474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
              585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
              D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
              A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
              606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
              C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
              A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
              84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
              D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
              904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
              91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
              D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
              9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
              7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
              DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
              9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
              7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
              E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
              7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
              D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
            Caption = ' '#45803#44592
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = bbt_ExitClick
          end
          object GradRoundBtn7: TGradRoundBtn
            left = 397
            top = 5
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFB5B5B6
              6969696969696969696969696969696969696969696969696B977B134D28134D
              28134D2877A286FFFFFFFFFFFF696969F9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
              FCFCFCFCFC86B196288C5334A26734A26734A267288C5381AE91FEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC134D2834A2673F7557FFFF
              FF3F755734A267134D28FEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
              FBFBFBFBFB134D2834A267FFFFFFFFFFFFFFFFFF34A267134D28FEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFBFBFBFAFAFA18522D34A2673F7557FFFF
              FF3F755734A267134D28FEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFB
              FBFBFBFBFBA5C4B161AB8134A26734A26734A2672D8F5781AE91FEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBABC8B6134D28134D
              28134D287EA18BFEFEFEFEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC
              FCFCFCFCFCFAFAFAF9F9F9F6F6F6F6F6F6FCFCFC696969FEFEFEFEFEFE696969
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBF8F8F8F6F6F6F3F3F3F2F2
              F2FCFCFC696969FEFEFEFEFEFE696969FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
              FBFBF8F8F8B5B5B6B5B5B6B5B5B6B5B5B6FCFCFC696969FEFEFEFEFEFE696969
              FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F58686878686878686878686
              87FCFCFC696969FEFEFEFEFEFE696969FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
              F6F6B5B5B6868687FCFCFCFCFCFCFCFCFCFCFCFC696969FEFEFEFEFEFE696969
              FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3B5B5B6868687FCFCFCF6F6F6B5B5
              B6696969B5B5B6FFFFFFFFFFFF696969FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
              F1F1B5B5B6868687FCFCFCB5B5B6696969B5B5B6FDFDFDFFFFFFFFFFFF696969
              F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8696969B5B5
              B6FDFDFDFFFFFFFFFFFFFFFFFFB5B5B669696969696969696969696969696969
              6969696969696969696969B5B5B6FDFDFDFFFFFFFFFFFFFFFFFF}
            Caption = ' '#52628#44032
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn7Click
          end
          object GradRoundBtn8: TGradRoundBtn
            left = 199
            top = 5
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEBEBEBEBEBFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8EFF9D9EFF9FFFFFFF3F3F3C5C5C5A5
              A5A5A1A1A1ABABABA7A7A7959595989898BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF
              C2E7F642B4E0A9D1E2A9A9A9CECECEEDEDEDF4F4F4F5F5F5F4F4F4EFEFEFE2E2
              E2BABABA959595E6E6E6FFFFFFFFFFFFFFFFFF61C2E744B6E463B8DCE6EEF1DB
              DBDBD2D2D2DBDBDBD6D6D6C0C0C0C9C9C9E6E6E6C4C4C4959595FFFFFFFFFFFF
              FFFFFFFFFFFF30ADDC52BCE739ACDB92C1D6D2D2D2DBDBDBD6D6D6BFBFBFB0B0
              B0B3B3B3DEDEDE999999A4E2F390DAF092D9F08DD6EF39B2DC7DD0F06DC7ED45
              B3E367B5D8C3D3DBD8D8D8C0C0C0B3B3B3B7B7B7E0E0E09F9F9F61CFEC6DD7F0
              67D2EF66CFED84D9F388D7F47DCFF158BDE852B8E625A4DA93C3D9BDC2C5B8B8
              B8BBBBBBE1E1E1A3A3A3D5F3FA48C8E98FE6F88DE3F760D2F284D7F43AB6E17B
              C4E07DC2DD79C1DF83C1DCB6C4CBBDBDBDBFBFBFE2E2E2A6A6A6FFFFFF99E1F3
              6AD8F196E7F847CFF289DCF437B8E298D0E3E2E2E2E6E6E6E1E1E1CDCDCDC2C2
              C2C2C2C2E3E3E3A8A8A8FFFFFFE7F8FC45C9E993E7F85FD8F490E0F67CD5F252
              C3E989BDCFCCCCCCC9C9C9B5B5B5B7B7B7C1C1C1E5E5E5ABABABFFFFFFFFFFFF
              8DDFF373DCF389E2F684DEF481D9F378D3F14FC1E8AFDFF0F6F7F8E7E7E7D8D8
              D8C7C7C7E6E6E6ACACACFFFFFFFFFFFFCCF2FA5CD2ED4EC6E255CCEA55CAEA53
              C7E94EC3E759C5E8E8F7FCFFFFFFFFFFFFFBFBFBEAEAEAAEAEAEFFFFFFFFFFFF
              FFFFFFFFFFFFCBCBCBE1E1E1FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFBFBFBCFCFCFC9C9C9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC7C7C7D0D0D0E8
              E8E8F3F3F3FDFDFDFCFCFCEDEDEDE0E0E0C2C2C2C0C0C0FFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFE8E8E8D0D0D0C3C3C3B8B8B8B8B8B8C3C3C3CDCD
              CDEAEAEAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = ' '#51088#46041#49373#49457
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn8Click
          end
          object RzPanel1: TRzPanel
            Left = 13
            Top = 23
            Width = 90
            Height = 22
            Caption = #44592#51456#45380#46020
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object spYear1: TSpinEdit
            Left = 106
            Top = 24
            Width = 54
            Height = 24
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            MaxValue = 2090
            MinValue = 1990
            ParentFont = False
            TabOrder = 1
            Value = 2004
          end
        end
      end
      object TabSheet2: TRzTabSheet
        Caption = ' '#51221#49328#51089#50629' '#48143' '#51312#54924'/'#52636#47141' '
        object AdvColumnGrid2: TAdvColumnGrid
          Left = 0
          Top = 113
          Width = 765
          Height = 432
          Cursor = crDefault
          Align = alClient
          ColCount = 12
          DefaultRowHeight = 21
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          OnKeyPress = AdvColumnGrid2KeyPress
          OnCanEditCell = AdvColumnGrid2CanEditCell
          OnEditCellDone = AdvColumnGrid2EditCellDone
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            ''
            #44060#51064#48264#54840
            #49457#47749
            #51077#49324#51068
            #44540#47924#48512#49436
            #48372#51316#51068#49688
            #45572#51652#51068#49688
            #50672#52264#51068#49688
            #50672#52264#54633#44228
            #49324#50857#51068#49688
            #51648#44553#51068#49688
            #51109#44592#51116#51649#55092#44032#51068#49688)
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
          FixedColWidth = 40
          FixedRowAlways = True
          FixedColAlways = True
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
              Font.Name = 'Arial'
              Font.Style = []
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 40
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
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44060#51064#48264#54840
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              ReadOnly = True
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
              Font.Name = 'Arial'
              Font.Style = []
              Header = #49457#47749
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              ReadOnly = True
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
              Font.Name = 'Arial'
              Font.Style = []
              Header = #51077#49324#51068
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 78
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
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44540#47924#48512#49436
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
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
              ReadOnly = True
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
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edFloat
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #48372#51316#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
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
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edFloat
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #45572#51652#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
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
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edFloat
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #50672#52264#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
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
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edFloat
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #50672#52264#54633#44228
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
              PrintFont.Style = []
              ReadOnly = True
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
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edFloat
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #49324#50857#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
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
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edFloat
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #51648#44553#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = #44404#47548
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
              Alignment = taRightJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edFloat
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #51109#44592#51116#51649#55092#44032#51068#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -12
              PrintFont.Name = 'Arial'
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
            40
            64
            64
            78
            64
            64
            64
            64
            64
            64
            64
            64)
          object Memo1: TMemo
            Left = 232
            Top = 136
            Width = 337
            Height = 326
            ImeName = 'Microsoft IME 2003'
            Lines.Strings = (
              'Memo1')
            TabOrder = 1
            Visible = False
          end
        end
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 765
          Height = 113
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Label1: TLabel
            Left = 156
            Top = 62
            Width = 12
            Height = 15
            Caption = #45380
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object GradRoundBtn11: TGradRoundBtn
            left = 358
            top = 59
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F4F994A9
              CBF9FAFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFB6C7E0335CA54880B94B73B3EFF2F8FFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8C9E15184BC7DB5D77FB5
              D65691C34572B1F5F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFB9CBE2588EC18FC5DFA0D3E793C7E0619BC9466197F7F9FCFFFFFFFFFFFF
              D8E5F183ABD15A8FC14D87BE4C85BD5286BB4C81BB87BFDBA3D5E8A5D7E980BB
              DA3F65ACEDF1F7FFFFFFFFFFFFB9D1E6609AC86FA0CAA6C3DEE2EBF4E2EBF4A4
              BEDC538DC179B4D699CCE38DC4DE4F83BCEDF1F8FFFFFFFFFFFFD9E7F2659FCA
              A3C4DEFEFBF9FCF8F3FBF5EFFBF5EFFCF8F4FEFCFA5894C46FABD24073BEBBCD
              E3FFFFFFFFFFFFFFFFFF8BB9D876AAD1FDFBF9FBF5EFFAF4ECFAF4ECFAF4EDFA
              F4EDFBF6F0FEFCFA4F85BB6B95C5FFFFFFFFFFFFFFFFFFFFFFFF68A7CDACCCE4
              FCF7F1FAF3EBFAF3EBFAF3EBFAF4ECFAF4ECFAF4EDFCF8F3A5BFDC5589BEFFFF
              FFFFFFFFFFFFFFFFFFFF62A6CDE4EFF6FAF3ECFAF2EAFAF2EAFAF3EBFAF3EBFA
              F3ECFAF4ECFBF5EFE2EBF44D87BEFFFFFFFFFFFFFFFFFFFFFFFF63A8CFE5EFF7
              FAF3EBFAF2E9FAF2EAFAF2EAFAF3EBFAF3EBFAF3ECFBF5EEE2EBF4508BBFFFFF
              FFFFFFFFFFFFFFFFFFFF6CADD2AED1E6FBF6F0F9F1E8F9F2E9FAF2E9FAF2EAFA
              F3EBFAF3EBFCF7F2A7C4DF5B92C3FFFFFFFFFFFFFFFFFFFFFFFF91C2DD7DB6D7
              FDFAF7FAF3EBF9F1E8F9F2E9FAF2E9FAF2EAFBF5EEFDFBF971A4CD84AED2FFFF
              FFFFFFFFFFFFFFFFFFFFDCECF470B0D4A9CFE5FDFAF7FBF5EFFAF2EAFAF3EBFB
              F6F1FDFBF9A3C5DF639BC9D8E6F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFDCEC
              70B0D47DB7D7AFD1E6E5F0F7E4EFF6ACCEE477ADD267A1CCBAD3E7FFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCECF491C3DD6DAED265A9CF63A7CE6A
              A8D08CBBD9DAE8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = ' '#44208#44284#51312#54924
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn11Click
          end
          object GradRoundBtn12: TGradRoundBtn
            left = 556
            top = 33
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFCA8A61C38458D38B68E18F70DC8D6CDA8B6DD78A
              6ECD8B6CAB6D44A65F2EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC68355EF
              CEBADDFFFF87EEC7A2F4D7A2F6D78CEEC7E0FFFFDDA285AB6A3EDFB493D59D74
              D19668CE9263CB8E5EC98A5BC37F51EFB69AEAF3E851BF846FC99871C99954BF
              84E4F4E9DD9C7BAA693AD7A175F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEC48154EA
              B697F3F3EAEDF1E6EFF1E6EFF0E6EDF1E5F3F5EDD59C79B07044D9A47AF9F3EE
              EBD2BEFFFFFFEBD3BFFFFFFFC98B61E6B592E2A781E1A781DEA37DDCA17BDB9F
              79D99E77D49A73BB7E57DDA87EF9F3EFEBD0BAEBD0BBEBD0BBEBD0BBCA8D65EA
              B899DDA57EDDA680DBA37CD9A07AD9A079D89F78D89E78BF845DDFAA82F9F3EF
              EACEB7FFFFFFEBD0BBFFFFFFC8885DEFBFA1FDFCFAFEFCFBFEFDFDFEFDFCFDFB
              FAFDFCFBDDA885C17F53E1AE87FAF4F0EACBB2EACCB3EACCB3EACCB3C7865BEF
              C09EFFFFFFCC936EFFFFFFFFFFFFFFFBF7FFF8F1E4AF8CC78A61E3B18CFAF6F1
              EAC9AEFFFFFFEAC9B0FFFFFFCC8D65F3CDB0FFFFFFE3C7B3FFFFFFFFFFFFFFFF
              FFFFFFFFEABFA1C98960E5B48FFAF6F2E9C6AAE9C6ACEAC7ACE9C7ADD4976ED4
              9E7BD09871D6A482CD8E68CD9069D09A75D19973C88B62EEDCD0E7B794FBF7F4
              E9C3A6FFFFFFE8C4A9FFFFFFFFFFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1
              EBCB8F5FFFFFFFFFFFFFE9BA98FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9
              C3A6E9C3A6E9C3A6E9C3A6E9C3A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7
              F4D1976AFFFFFFFFFFFFECBF9EFBF7F49CD5A598D3A194D09D90CE988BCB9387
              C98E82C6897EC3847AC18076BE7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4
              FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7
              F4D8A378FFFFFFFFFFFFF7E1D2F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6
              B590E4B28CE2AF88E0AC84DDA980DCA57DE2B696FFFFFFFFFFFF}
            Caption = ' '#51200#51109
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn12Click
          end
          object GradRoundBtn13: TGradRoundBtn
            left = 656
            top = 33
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF95B0E3235CC20543
              BC1F59C186A6DDFFFFFFFFFFFFDFB493D59D74D19668CE9263CB8E5EC98A5BC7
              8756C384526E6D8B2765C72177E60579EA0164DD064EBC86A6DDFFFFFFD7A175
              F8F2EDF7F0EAF6EDE6F4EAE2F3E7DEF1E4DBF0E2D81D56BC639DF4187FFF0076
              F80076EE0368E11E59C0FFFFFFD9A47AF9F3EEEBD2BEFFFFFFEBD3BFFFFFFFFF
              FFFFFFFFFF0543BCAECDFEFFFFFFFFFFFFFFFFFF187FEF0543BCFFFFFFDDA87E
              F9F3EFEBD0BAEBD0BBEBD0BBEBD0BBEBD0BBEBD1BD2256B88DB5F64D92FF1177
              FF2186FF408AEB245CC2FFFFFFDFAA82F9F3EFEACEB7FFFFFFEBD0BBFFFFFFFF
              FFFFFFFFFF8B97BF3D76D28DB5F7B8D6FE72A8F52F6BCA94AFE2FFFFFFE1AE87
              FAF4F0EACBB2EACCB3EACCB3EACCB3EACCB3EACEB7E8C7AC8993B7285BBE0543
              BC1E57BD696784FFFFFFFFFFFFE3B18CFAF6F1EAC9AEFFFFFFEAC9B0FFFFFFFF
              FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF1E5DBC68655FFFFFFFFFFFFE5B48F
              FAF6F2E9C6AAE9C6ACEAC7ACE9C7ADE9C9AEE9C9B0E8C7ACE9C9B0E8C8B0E8CC
              B5F2E7DEC88A59FFFFFFFFFFFFE7B794FBF7F4E9C3A6FFFFFFE8C4A9FFFFFFFF
              FFFFFFFFFFE8C7ACFFFFFFFFFFFFFFFFFFF7F1EBCB8F5FFFFFFFFFFFFFE9BA98
              FBF7F4E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3A6E9C3
              A6FBF7F4CE9364FFFFFFFFFFFFEBBD9BFBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7F4D1976AFFFFFFFFFFFFECBF9E
              FBF7F49CD5A598D3A194D09D90CE988BCB9387C98E82C6897EC3847AC18076BE
              7CFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FB
              F7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4D8A378FFFFFFFFFFFFF7E1D2
              F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6B590E4B28CE2AF88E0AC84DDA9
              80DCA57DE2B696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = ' '#49325#51228
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn13Click
          end
          object GradRoundBtn14: TGradRoundBtn
            left = 556
            top = 59
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
              C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
              474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
              585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
              D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
              A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
              606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
              C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
              A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
              84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
              D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
              904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
              91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
              D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
              9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
              7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
              DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
              9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
              7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
              E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
              7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
              D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
            Caption = ' '#45803#44592
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = bbt_ExitClick
          end
          object GradRoundBtn15: TGradRoundBtn
            left = 358
            top = 33
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0EEE08FC0913B8D3F25
              7A292577293B853F8FB991E0EBE0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFB5D9B7318F3542A05287CA9A9BD3AB9BD2AB83C7963D974C307C34B5D0
              B6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB5DBBA258F2A6DBE83A8DBB587CC9866
              BC7D64BA7C86CB98A5D9B466B77D247227B5D1B6FFFFFFFFFFFFFFFFFFE1F2E4
              33A14472C287A8DBB260BC775CBA7359B87059B56F58B56F5BB774A5D9B369B8
              7F317F35E1ECE1FFFFFFFFFFFF90D29F4CB064AADDB464C1795FBE7175C585D4
              ECD98ACD9956B66C58B56E5CB774A6DAB4419B4E8EBC90FFFFFFFFFFFF3FB55D
              91D29F8DD49A64C37479C987F2FAF4FFFFFFFDFEFD86CB9657B76D5BB97285CC
              9787C79A3B8B3FFFFFFFFFFFFF27B049A6DCAF70CA7F73CA80F0F9F1FFFFFFEB
              F7EDFFFFFFFBFDFC88CD965BB97167BE7DA0D7AF237F26FFFFFFFFFFFF2EB751
              A7DDB172CC8066C773B0E1B7D2EED663C170B8E3BFFFFFFFFBFDFC8CD09969C1
              7EA1D7AE238426FFFFFFFFFFFF4BC56C95D7A191D79B69C97664C66F61C46E61
              C36F61C26FB9E4C0FFFFFFE3F4E68BD1998BCE9D3C993FFFFFFFFFFFFF9BDFAD
              57BF70AFE1B76DCC7A68C87265C77063C56E62C46E63C471B6E3BE6FC77EACDF
              B548A95E8FC894FFFFFFFFFFFFE5F7E949C5667FCE90AEE1B56DCC7A6ACA7668
              C87268C87468C8756BC979ACDFB476C48933A142E1F1E3FFFFFFFFFFFFFFFFFF
              BFECCB3DC35C7FCE90AFE1B792D89D77CE8377CE8392D89DAEE1B578C88B27A1
              3BB5DFBEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC0EDCB4AC86959C27496D7A3A5
              DCAEA5DCAE95D6A150B96A35B355B6E3C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFE5F8E99FE3B055CB723BC05C37BE5A49C36A97DCAAE1F5E7FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = '   '#45824#49345#51088#49440#51221
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn15Click
          end
          object GradRoundBtn16: TGradRoundBtn
            left = 457
            top = 33
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFF18435A2B62894C8ABE70A9CCE3EDF5FFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFDFB493D59D74D196682E668294C7F991C9F941
              85C92466A6A88265C38452C38452C38452C38452D0A17DFFFFFFFFFFFFD7A175
              F8F2EDF7F0EA4389AAE0F2FF549AD81A7ABE4998C5478BC2D2D5DAFAF4F1F9F3
              F0FAF5F2C58B5EFFFFFFFFFFFFD9A47AF9F3EEEBD2BEA7C5D97AB6D590B7D155
              C9E45BDFF578D0ED509AD9D8D8DBF9F3F0F9F2EFC68C5FFFFFFFFFFFFFDDA87E
              F9F3EFEBD0BAEBD0BB57A58E73B8D4C2F6FD63DFF75DE2F879D3F04997DADAD9
              DBFAF4F1C68A5CFFFFFFFFFFFFDFAA82F9F3EFEACEB7FFFFFF75B57A6AB9A477
              CBE7C7F7FD5EDCF55AE1F77BD4F14B98DBCCD4DCC88D5FFFFFFFFFFFFFE1AE87
              FAF4F0EACBB2EACCB375B57A74B5795CB39579D3EEC7F7FD5FDCF55BE2F77AD6
              F24F9FDDAC876BFFFFFFFFFFFFE3B18CFAF6F1EAC9AEFFFFFFEAC9B0FFFFFFE9
              CBB3C1EBF77CD4EDC4F6FD6CDDF66DCAED63A3D76599C9E5EFF7FFFFFFE5B48F
              FAF6F2E9C6AAE9C6ACEAC7ACE9C7ADE9C9AEE9C9B053B2977ED4EBB2E3F98BC0
              E7AED3F6C4E0FC6BA2D4FFFFFFE7B794FBF7F4E9C3A6FFFFFFE8C4A9FFFFFFE9
              C6AAFFFFFFE8C7ACB1E6F577BEE7B4D2F0E5F3FFACD2EF5996CCFFFFFFE9BA98
              FBF7F465A4FF64A3FF62A2FF61A1FF5F9FFF5C9DFF5A9AFF5798FF499EF458A5
              D885B1DB469DD0B1D8EEFFFFFFEBBD9BFBF7F464A4FF79BDFF75BBFF71B9FF6D
              B8FF68B3FF61B0FF5AABFF54A7FF3B7DFFFBF7F4D1976AFFFFFFFFFFFFECBF9E
              FBF7F465A4FF64A3FF60A0FF5D9EFF5899FF5496FF4D90FF478BFF4284FF3D7F
              FFFBF7F4D49B6FFFFFFFFFFFFFEFC6A8FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FB
              F7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4FBF7F4D8A378FFFFFFFFFFFFF7E1D2
              F1C8ACEDC09FEBBE9DEBBC9AE9BA96E7B793E6B590E4B28CE2AF88E0AC84DDA9
              80DCA57DE2B696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Caption = ' '#51221#49328
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn16Click
          end
          object GradRoundBtn17: TGradRoundBtn
            left = 457
            top = 59
            width = 100
            height = 27
            BeginColor = clWhite
            Bitmap.Data = {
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
            Caption = ' '#50641#49472#48320#54872
            HighLightLineColor = clWhite
            ShadowLineColor = clBlack
            EndColor = 12961221
            GradType = gtVert
            ImageIndex = 0
            RoundDegree = 3
            TextOffSetX = 0
            MouseInBeginColor = clWhite
            MouseInEndColor = 9803157
            OnClick = GradRoundBtn17Click
          end
          object RzPanel5: TRzPanel
            Left = 8
            Top = 34
            Width = 90
            Height = 22
            Caption = #51649#51333#49440#53469
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object spYear2: TSpinEdit
            Left = 100
            Top = 59
            Width = 54
            Height = 24
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            MaxValue = 2090
            MinValue = 1990
            ParentFont = False
            TabOrder = 1
            Value = 2004
          end
          object ccbDeptCd: TColumnComboBox
            Left = 100
            Top = 10
            Width = 130
            Height = 21
            Color = clWindow
            Version = '1.4.0.2'
            Visible = True
            Ctl3D = True
            Columns = <
              item
                Color = clWindow
                ColumnType = ctText
                Width = 125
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
                Width = 0
                Alignment = taLeftJustify
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
              end>
            ComboItems = <>
            EditColumn = -1
            EditHeight = 15
            DropWidth = 125
            DropHeight = 200
            Enabled = True
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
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
          object RzPanel6: TRzPanel
            Left = 8
            Top = 9
            Width = 90
            Height = 22
            Caption = #49548#49549#48512#49436
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object RzPanel7: TRzPanel
            Left = 8
            Top = 58
            Width = 90
            Height = 22
            Caption = #51089#50629#45380#46020
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
          end
          object ccbJobTypeCd: TColumnComboBox
            Left = 100
            Top = 35
            Width = 130
            Height = 21
            Color = clWindow
            Version = '1.4.0.2'
            Visible = True
            Ctl3D = True
            Columns = <
              item
                Color = clWindow
                ColumnType = ctText
                Width = 125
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
                Width = 0
                Alignment = taLeftJustify
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
              end>
            ComboItems = <>
            EditColumn = -1
            EditHeight = 15
            DropWidth = 125
            DropHeight = 200
            Enabled = True
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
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
            TabOrder = 5
          end
          object AllDelete: TCheckBox
            Left = 187
            Top = 63
            Width = 162
            Height = 17
            Caption = #51204#52404#51088#47308#49325#51228#54980' '#51116#49373#49457
            Font.Charset = ANSI_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
          end
          object RzPanel2: TRzPanel
            Left = 8
            Top = 82
            Width = 90
            Height = 22
            Caption = #44060#51064#48264#54840
            Color = clHotLight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 7
          end
          object ed_ID: TEdit
            Left = 100
            Top = 83
            Width = 96
            Height = 23
            ImeMode = imSHanguel
            ImeName = 'Microsoft Office IME 2007'
            TabOrder = 8
          end
        end
      end
    end
  end
  object Panel2: TPanel
    Left = 168
    Top = 200
    Width = 553
    Height = 146
    Color = 15724527
    TabOrder = 2
    Visible = False
    object Gauge1: TGauge
      Left = 1
      Top = 125
      Width = 551
      Height = 20
      Align = alBottom
      ForeColor = clLime
      Progress = 0
    end
    object Panel5: TPanel
      Left = 5
      Top = 5
      Width = 544
      Height = 120
      BevelInner = bvLowered
      BorderStyle = bsSingle
      Color = clSilver
      TabOrder = 0
      object Label10: TLabel
        Left = 2
        Top = 2
        Width = 536
        Height = 22
        Align = alTop
        Alignment = taCenter
        Caption = #51104#49884#47564' '#44592#45796#47140' '#51452#49901#49884#50836
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Layout = tlCenter
      end
      object Label12: TLabel
        Left = 2
        Top = 92
        Width = 536
        Height = 22
        Align = alBottom
        Alignment = taCenter
        Caption = #50672#50900#52264' '#44228#49328' '#51473#51077#45768#45796'.!!!'
        Font.Charset = ANSI_CHARSET
        Font.Color = clRed
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Layout = tlCenter
      end
      object Animate1: TAnimate
        Left = 2
        Top = 24
        Width = 536
        Height = 50
        Align = alTop
        AutoSize = False
        CommonAVI = aviCopyFiles
        ParentShowHint = False
        ShowHint = False
        StopFrame = 31
      end
    end
  end
  object Temp_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 20
    Top = 533
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE,'
      '       B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD,'
      '       B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD,'
      '       C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE,'
      '       C.EDTE APPEDTE, C.CLS_CD APPCLS_CD,'
      '       E.SERIALNO  SERIALNO,'
      '       ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR,'
      '       ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR,'
      '       ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR,'
      
        '       ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CN' +
        'T1,'
      '       ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR,'
      '       ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR,'
      '       ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR,'
      
        '       ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) CTOTAL_C' +
        'NT,'
      '       ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR,'
      '       ISNULL(B.YMVAC_USE,0)  YMVAC_USE,'
      '       ISNULL(B.YRVAC_USE,0)  YRVAC_USE,'
      '       ISNULL(B.A_YRV_USE,0)  A_YRV_USE,'
      '       ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2,'
      '       ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY,'
      '       ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY,'
      '       ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY,'
      
        '       ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CN' +
        'T3,'
      '       0 TOTAL_CNT5,'
      
        '       ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE' +
        '+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,' +
        '0) TOTAL_CNT4,'
      '       ISNULL(B.TIME,0) TIME'
      'FROM  GAINSAMT A,'
      '( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD,'
      '         B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD,'
      '         B.COST_UNT_CD   COST_UNT_CD,'
      '         ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR,'
      '         ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR,'
      '         ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR,'
      '         ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR,'
      '         ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR,'
      '         ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR,'
      '         ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR,'
      '         ISNULL(B.YMVAC_USE,0)   YMVAC_USE,'
      '         ISNULL(B.YRVAC_USE,0)   YRVAC_USE,'
      '         ISNULL(B.A_YRV_USE,0)   A_YRV_USE,'
      '         ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY,'
      '         ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY,'
      '         ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY,'
      '         ISNULL(B.TIME,0)        TIME'
      '   FROM GAPWKSTT B'
      '   WHERE B.YR =   '#39'2004'#39
      '   AND   B.ID = '#39'02370'#39
      ') B,'
      '( SELECT  C.ID,'
      '          SUBSTRING(C.DTE,5,2)||'#39'/'#39'||SUBSTRING(C.DTE,7,2) DTE,'
      '          C.CLS_CD, A.EDTE,  C.SDTE'
      '   FROM GAWRKSDT C , GAWRKSAT A'
      '   WHERE C.CLS_CD IN ('#39'01'#39','#39'03'#39','#39'04'#39','#39'05'#39','#39'13'#39','#39'14'#39','#39'15'#39')'
      '   AND C.DTE LIKE '#39'2004%'#39
      '   AND C.ID = A.ID'
      '   AND C.CLS_CD = A.CLS_CD'
      '   AND C.SDTE = A.SDTE'
      '   AND A.YN = '#39'Y'#39
      ' ) C, CCDEPART E'
      'WHERE B.ID *= A.ID'
      'AND B.ID   *= C.ID'
      'AND B.DEPT_CD = E.DEPT_CD'
      'AND B.JOBTYPE_CD <> '#39'61'#39
      'ORDER BY A.ID , C.CLS_CD, C.DTE')
    Left = 55
    Top = 533
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File(*.xls)|*.xls'
    Left = 92
    Top = 533
  end
end
