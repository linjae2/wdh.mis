object GAENTERADMT: TGAENTERADMT
  Left = 1318
  Top = 177
  BorderStyle = bsSingle
  Caption = 'GAENTERADMT'
  ClientHeight = 670
  ClientWidth = 1229
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object TBevel
    Left = 122
    Top = 62
    Width = 48
    Height = 25
  end
  object PageControl2: TPageControl
    Left = 0
    Top = 0
    Width = 1229
    Height = 670
    ActivePage = TabSheet1
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object TabSheet3: TTabSheet
      Caption = 'CAPS'#45936#51060#53552' '#50629#47196#46300
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Panel22: TPanel
        Left = 0
        Top = 0
        Width = 1221
        Height = 624
        Align = alClient
        Caption = 'Panel22'
        TabOrder = 0
        object Panel1: TPanel
          Left = 1
          Top = 1
          Width = 1219
          Height = 622
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object GroupBox1: TGroupBox
            Left = 0
            Top = 0
            Width = 1219
            Height = 201
            Align = alTop
            Color = clCream
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 0
            object GroupBox4: TGroupBox
              Left = 8
              Top = 13
              Width = 770
              Height = 100
              Caption = 'Upload'
              Color = clCream
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                770
                100)
              object Label1: TLabel
                Left = 11
                Top = 23
                Width = 429
                Height = 12
                Caption = 'CAPS'#45936#51060#53552' '#50629#47196#46300#49884' '#50500#47000#50752' '#44057#51008' '#49692#49436#47196' '#54637#47785#51060' '#45208#50676#46104#50612#50556' '#54633#45768#45796'. '
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label2: TLabel
                Left = 8
                Top = 80
                Width = 234
                Height = 12
                Caption = '*'#49324#48264#51060' '#44277#46976#51064' '#44221#50864' '#51200#51109#46104#51648#50506#49845#45768#45796'. *'
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clTeal
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ParentFont = False
              end
              object Bevel1: TBevel
                Left = 4
                Top = 45
                Width = 60
                Height = 25
                Anchors = [akLeft, akTop, akRight, akBottom]
              end
              object Bevel7: TBevel
                Left = 365
                Top = 45
                Width = 60
                Height = 25
              end
              object Bevel6: TBevel
                Left = 305
                Top = 45
                Width = 60
                Height = 25
              end
              object Bevel5: TBevel
                Left = 245
                Top = 45
                Width = 60
                Height = 25
              end
              object Bevel4: TBevel
                Left = 185
                Top = 45
                Width = 60
                Height = 25
              end
              object Bevel3: TBevel
                Left = 124
                Top = 45
                Width = 60
                Height = 25
              end
              object Bevel2: TBevel
                Left = 64
                Top = 45
                Width = 60
                Height = 25
              end
              object StaticText1: TStaticText
                Left = 18
                Top = 52
                Width = 37
                Height = 16
                Caption = #51068' '#49884
                TabOrder = 0
              end
              object StaticText7: TStaticText
                Left = 377
                Top = 52
                Width = 37
                Height = 16
                Caption = #44396' '#48516
                TabOrder = 1
              end
              object StaticText6: TStaticText
                Left = 309
                Top = 52
                Width = 56
                Height = 16
                Caption = #44540#47924#51068#51221
                TabOrder = 2
              end
              object StaticText5: TStaticText
                Left = 249
                Top = 52
                Width = 56
                Height = 16
                Caption = #44540#47924#48512#49436
                TabOrder = 3
              end
              object StaticText4: TStaticText
                Left = 187
                Top = 52
                Width = 56
                Height = 16
                Caption = #44540#47924#54924#49324
                TabOrder = 4
              end
              object StaticText3: TStaticText
                Left = 126
                Top = 52
                Width = 56
                Height = 16
                Caption = #49324#50857#51088#47749
                TabOrder = 5
              end
              object StaticText2: TStaticText
                Left = 67
                Top = 52
                Width = 56
                Height = 16
                Caption = #49324#50896#48264#54840
                TabOrder = 6
              end
              object btn_open: TRzBitBtn
                Left = 469
                Top = 39
                Width = 97
                Height = 26
                Caption = #54028#51068#50676#44592
                Color = clCream
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                HotTrack = True
                ParentFont = False
                TabOrder = 7
                OnClick = btn_openClick
                NumGlyphs = 2
              end
              object btn_save: TRzBitBtn
                Left = 565
                Top = 39
                Width = 97
                Height = 26
                Caption = 'DB'#51200#51109
                Color = clCream
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                HotTrack = True
                ParentFont = False
                TabOrder = 8
                OnClick = btn_saveClick
                Glyph.Data = {
                  46050000424D4605000000000000360000002800000012000000120000000100
                  20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
                  A5FF6383A5FF6383A5FF605B65FF605B65FF908587FFB4ADAEFFB6AEB0FFC9C3
                  C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
                  FFFF55BFFFFF55BFFFFF55BFFFFF54687FFF000000FF000000FF000000FF0000
                  00FF91878AFFA09699FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
                  FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF000000FFEFEDEEFFFEFE
                  FEFFFEFEFEFFFEFEFEFF000000FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
                  FFFF55BFFFFFAADFFFFFAADFFFFF000079FF000079FF000079FF000000FFF6F5
                  F5FFFEFEFEFFF2F1F1FFDCD9DAFFF2F1F1FFBDB7B9FF7B6F73FFFFFFFF006383
                  A5FF55BFFFFF55BFFFFFAADFFFFFAADFFFFF000079FF87B2FFFF87B2FFFF87B2
                  FFFF000079FF64565AFF000000FF695C5FFF7B6F73FFDCD9DAFFF2F1F1FF0000
                  00FFFFFFFF006383A5FF55BFFFFFAADFFFFFAADFFFFF000079FF87B2FFFF87B2
                  FFFF87B2FFFF87B2FFFF87B2FFFF64565AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
                  FEFFDCD9DAFF000000FF6383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFF0066
                  CCFF000079FF000079FF000079FF000079FF000079FF64565AFFF2F1F1FFDCD9
                  DAFFBDB7B9FFDCD9DAFFF2F1F1FF000000FF6383A5FFAADFFFFF0099E9FF0099
                  E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF695C
                  5FFF000000FF000000FF695C5FFFDCD9DAFFF2F1F1FF000000FF6383A5FFAADF
                  FFFF0099E9FF0099E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF000000FFBDB7B9FFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFF0000
                  00FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADF
                  FFFFAADFFFFFAADFFFFF64565AFF000000FFE0DFE0FFE0DFE0FFE0DFE0FFDCD9
                  DAFF000000FF64565AFF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF6456
                  5AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FF5D575FFF6456
                  5AFF64565AFF000000FF000000FF6383A5FF6383A5FFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
                  00FFAADFFFFF64565AFFFEFEFEFFFEFEFEFF000000FF6383A5FFFFFFFF006383
                  A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFF64565AFFFEFEFEFFFEFEFEFF64565AFF6176
                  90FFFFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF64565AFFFEFEFEFFFEFE
                  FEFFE5E2E3FF64565AFFFFFFFF00FFFFFF006383A5FF000000FFAADFFFFFAADF
                  FFFF000000FFAADFFFFFAADFFFFFAADFFFFF000000FFAADFFFFFAADFFFFF0000
                  00FF64565AFFFEFEFEFFE5E2E3FF000000FFFFFFFF00FFFFFF00FFFFFF006383
                  A5FF000000FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
                  00FF000000FFAADFFFFF6383A5FF64565AFF82777AFFFFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
                  A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00}
              end
              object btn_Clear: TRzBitBtn
                Left = 662
                Top = 39
                Width = 97
                Height = 26
                Caption = 'Clear'
                Color = clCream
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                HotTrack = True
                ParentFont = False
                TabOrder = 9
                OnClick = btn_ClearClick
                Glyph.Data = {
                  46050000424D4605000000000000360000002800000012000000120000000100
                  20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AA4924FFAA4924FFAA4924FFAA49
                  24FFAA4924FFAA4924FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
                  C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00AA4924FFAA4924FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFAA4924FFAA4924FF605B65FF605B
                  65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF00AA4924FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFAA4924FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF00AA4924FFF6E4
                  C2FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
                  00FF000000FF000000FFF6E4C2FFAA4924FFFFFFFF00FFFFFF00FFFFFF00AA49
                  24FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFAA4924FFFFFF
                  FF00FFFFFF00AA4924FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFAA4924FFFFFFFF00AA4924FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFAA4924FFAA4924FFF6E4C2FFF6E4C2FF6F62
                  68FF6F6268FF6F6268FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FF6F6268FF6F6268FF6F6268FFF6E4C2FFF6E4C2FFAA4924FFAA4924FFF6E4
                  C2FF6F6268FFFEFEFEFFFEFEFEFFFEFEFEFF6F6268FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FF6F6268FFFEFEFEFFFEFEFEFFFEFEFEFF6F6268FFF6E4C2FFAA49
                  24FFAA4924FF6F6268FFFEFEFEFFFEFEFEFFABA4A7FFFEFEFEFFFEFEFEFF6F62
                  68FFF6E4C2FFF6E4C2FF6F6268FFFEFEFEFFFEFEFEFFABA4A7FFFEFEFEFFFEFE
                  FEFF6F6268FFAA4924FFAA4924FF6F6268FFFEFEFEFFABA4A7FF000000FFABA4
                  A7FFFEFEFEFF6F6268FFF6E4C2FFF6E4C2FF6F6268FFFEFEFEFFABA4A7FF0000
                  00FFABA4A7FFFEFEFEFF6F6268FFAA4924FFAA4924FF6F6268FFFEFEFEFFFEFE
                  FEFFABA4A7FFFEFEFEFFFEFEFEFF6F6268FFF6E4C2FFF6E4C2FF6F6268FFFEFE
                  FEFFFEFEFEFFABA4A7FFFEFEFEFFFEFEFEFF6F6268FFAA4924FFFFFFFF00AA49
                  24FF6F6268FFFEFEFEFFFEFEFEFFFEFEFEFF6F6268FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FF6F6268FFFEFEFEFFFEFEFEFFFEFEFEFF6F6268FFAA4924FFFFFF
                  FF00FFFFFF00AA4924FFF6E4C2FF6F6268FF6F6268FF6F6268FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FF6F6268FF6F6268FF6F6268FFF6E4
                  C2FFAA4924FFFFFFFF00FFFFFF00FFFFFF00AA4924FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FFAA4924FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
                  00FF000000FF000000FF000000FF000000FFF6E4C2FFF6E4C2FF000000FF0000
                  00FF000000FF000000FF000000FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00AA4924FFAA4924FFF6E4C2FFF6E4C2FFF6E4C2FFF6E4
                  C2FFF6E4C2FFF6E4C2FFAA4924FFAA4924FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AA4924FFAA49
                  24FFAA4924FFAA4924FFAA4924FFAA4924FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00}
              end
            end
            object GroupBox5: TGroupBox
              Left = 8
              Top = 121
              Width = 770
              Height = 73
              Caption = #51312#54924
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clFuchsia
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              DesignSize = (
                770
                73)
              object Label9: TLabel
                Left = 119
                Top = 24
                Width = 7
                Height = 12
                Caption = '~'
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlack
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label13: TLabel
                Left = 16
                Top = 54
                Width = 719
                Height = 12
                Caption = 
                  'MIS'#50640' '#46321#47197#46108' CAPS '#50896#45936#51060#53552#47564' '#51312#54924#46121#45768#45796'. '#51068#48324#52636#44540#49345#45236#50669#50640#49436' '#51077#47141#46108' '#45936#51060#53552#50752' '#49688#51221' '#54980' '#45936#51060#53552#45716' '#48372#51060#51648' '#50506#49845#45768#45796 +
                  '.'
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clTeal
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Bevel8: TBevel
                Left = 240
                Top = 17
                Width = 80
                Height = 23
                Anchors = [akLeft, akTop, akRight, akBottom]
              end
              object Label14: TLabel
                Left = 248
                Top = 22
                Width = 59
                Height = 12
                Caption = #49324#48264'/'#49457#47749
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlack
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
              end
              object DTP_from: TDateTimePicker
                Left = 12
                Top = 20
                Width = 100
                Height = 21
                Date = 38139.664935995370000000
                Time = 38139.664935995370000000
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlack
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ParentFont = False
                TabOrder = 0
              end
              object DTP_to: TDateTimePicker
                Left = 135
                Top = 19
                Width = 100
                Height = 21
                Date = 38139.664977893520000000
                Time = 38139.664977893520000000
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlack
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ParentFont = False
                TabOrder = 1
              end
              object btn_search: TRzBitBtn
                Left = 470
                Top = 18
                Width = 97
                Height = 26
                Caption = #45236#50669#51312#54924
                Color = clCream
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                HotTrack = True
                ParentFont = False
                TabOrder = 2
                OnClick = btn_searchClick
                Glyph.Data = {
                  46050000424D4605000000000000360000002800000012000000120000000100
                  20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
                  A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
                  C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
                  FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
                  65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
                  FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BF
                  FFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
                  FFFF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BF
                  FFFF55BFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383
                  A5FF55BFFFFF55BFFFFFAADFFFFF000079FF000079FF000079FF000079FF0000
                  79FF000079FF000079FFAADFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FFFFFF
                  FF00FFFFFF006383A5FF55BFFFFF000079FF000079FFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000079FF000079FF55BFFFFF55BF
                  FFFF6383A5FFFFFFFF006383A5FF55BFFFFF000079FFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFF0099E9FF0099
                  E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFF0099E9FF0099E9FF0099E9FF000079FF55BFFFFF6383A5FF6383A5FFAADF
                  FFFF0099E9FF0099E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099E9FF55BFFFFF55BFFFFF6383
                  A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADF
                  FFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF55BF
                  FFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF6456
                  5AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADF
                  FFFFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
                  00FFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
                  A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
                  FF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
                  FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF000000FF64565AFF6456
                  5AFF000000FFAADFFFFFAADFFFFFAADFFFFF000000FF64565AFF64565AFF0000
                  00FF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383
                  A5FF000000FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
                  00FF000000FF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
                  A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00}
              end
              object btn_delete: TRzBitBtn
                Left = 567
                Top = 18
                Width = 97
                Height = 26
                Caption = #45236#50669#49325#51228
                Color = clCream
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                HotTrack = True
                ParentFont = False
                TabOrder = 3
                OnClick = btn_deleteClick
                Glyph.Data = {
                  46050000424D4605000000000000360000002800000012000000120000000100
                  20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
                  A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
                  C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
                  FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
                  65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
                  FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF7B4200FF7B42
                  00FF7B4200FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
                  FFFF55BFFFFF000079FF000079FF000079FF000079FF000079FFAADFFFFF6456
                  5AFFF6B72BFFF6B72BFFF3F2F2FF7B4200FFFFFFFF00FFFFFF00FFFFFF006383
                  A5FF55BFFFFF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF64565AFFF6B72BFFF3F2F2FFF6B72BFF7B4200FF6383A5FFFFFF
                  FF00FFFFFF006383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFF64565AFFF6B72BFFF6B72BFFF6B72BFF7B42
                  00FF6383A5FFFFFFFF006383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF57484FFFF6B7
                  2BFF7B4200FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF7B4200FFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFF7B4200FFAADFFFFF55BFFFFF55BFFFFF6383
                  A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADF
                  FFFFAADFFFFF000000FF64565AFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BF
                  FFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
                  00FFAADFFFFFAADFFFFFAADFFFFF000000FF64565AFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADF
                  FFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF000000FF64565AFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
                  A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
                  FF00FFFFFF006383A5FFAADFFFFF000000FFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFF000000FFAADFFFFFAADFFFFF55BFFFFF55BF
                  FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF000000FF64565AFFAADF
                  FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFF55BF
                  FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383
                  A5FF000000FF000000FFAADFFFFFAADFFFFFAADFFFFF000000FF000000FFAADF
                  FFFF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
                  FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
                  A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00}
              end
              object btn_exit: TRzBitBtn
                Left = 663
                Top = 18
                Width = 97
                Height = 26
                Caption = #51333#47308
                Color = clCream
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                HotTrack = True
                ParentFont = False
                TabOrder = 4
                OnClick = btn_exitClick
                Glyph.Data = {
                  F6030000424DF603000000000000360000002800000014000000100000000100
                  180000000000C0030000120B0000120B00000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3C3DA72225A8D2
                  D2E9FFFFFFFFFFFFD2D2E92225A83C3DA7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2225A81F2CDD2428B1D2D2
                  E9D2D2E92126B01F2CDD161BA13C65993B6497456B9D839CBCE6EBF2FFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2E92025AF1F2CDD1920AC1D23AE
                  1F2CDD1722AF199CE60FC6FF09C4FF0BB6FB2097D3416C9F8CA6C95B7FB2577B
                  AFBFCDE0FFFFFFFFFFFFFFFFFFFFFFFF506FAE1B26B11F2CDD1F2CDD1824B02D
                  A5E4468EAB50788B50788B3997B913C3FF1EADEA648CBC9AEAFD7DDCF9597EB0
                  FFFFFFFFFFFFFFFFFFFFFFFF5374B32028B11F2CDD1F2CDD1925B04378A54DB1
                  D141DAFF3DD2FF4DB1D14F91AB2EBCF3749CC5E4FFFFACFAFF5C87BAFFFFFFFF
                  FFFFFFFFFFD2D2E91F25AF1F2CDD1B23AE1921AE1F2CDD1926B14EBCE957E1FF
                  51DFFF49DCFF39C3FF28A9FF5388C47BA0C76C99C3B0C1DAFFFFFFFFFFFFFFFF
                  FF2225A81F2CDD1C22AE5891CB56A3E91B25B11F2CDD1A23A86BE9FF65E7FF6D
                  D2EDA2E1FF4FC0FF3EB6FF4097D16A86AFF4F7FAFFFFFFFFFFFFFFFFFF3C3DA7
                  2225A86A83BA82EBFF84F1FFCBD2E91A1DA01B1C8685F0FF89F0FF5050508585
                  85DAFEFF4BDDFF37B4ED6B83ABFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF83
                  A1C98CEAFFAEFAFFFFFFFF777777474747ADF9FFC1FCFF474747777777FFFFFF
                  5DE4FF45BDEF6D86ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA1B7D691DB
                  F3AFFAFFFFFFFFF1F1F1E7E7E7C2FDFFCDFFFFE7E7E7FDFDFDFFFFFF6CE9FF56
                  B9E58199BBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCAD7E891C4E3B3FBFF
                  E3FFFFFFFFFFFFFFFFBFF6FFBDEFF8FFFFFFFFFFFFE3FFFF86F0FF68A0CBC0CD
                  DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F4F992ADD2C7EFFDCFEBF0CC
                  D6D8A8A8A8D4FAFFCBEDF3AEB4B5C9D6D8C5F3FCA0DAF17A99C2F6F8FBFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD5E0EE95B1D5D2E5EEDDECEFDDEC
                  EFEBFFFFE9FFFFD5E3E5D5E3E5CAEAF781A1C9D5DFECFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCAD7E99AB3D7C6D9EDEEFBFFFBFFFF
                  FAFFFFEAFAFFBDD4EA84A1CAD0DBEAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE5EBF5B7C9E395AFD592AED490ACD28E
                  AAD1B7C9E1F0F4F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
              end
              object ed_ID1: TEdit
                Left = 323
                Top = 17
                Width = 69
                Height = 20
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlack
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ImeName = 'Microsoft Office IME 2007'
                ParentFont = False
                TabOrder = 5
                OnExit = ed_ID1Exit
                OnKeyPress = ed_ID1KeyPress
              end
              object ed_NM1: TEdit
                Left = 393
                Top = 17
                Width = 68
                Height = 20
                ImeName = 'Microsoft Office IME 2007'
                ReadOnly = True
                TabOrder = 6
              end
            end
          end
          object AdvCGrid: TAdvColumnGrid
            Left = 0
            Top = 201
            Width = 1219
            Height = 421
            Cursor = crDefault
            Align = alClient
            ColCount = 24
            DefaultRowHeight = 21
            FixedCols = 0
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 1
            ActiveCellFont.Charset = DEFAULT_CHARSET
            ActiveCellFont.Color = clWindowText
            ActiveCellFont.Height = -11
            ActiveCellFont.Name = 'Tahoma'
            ActiveCellFont.Style = [fsBold]
            ColumnHeaders.Strings = (
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              ''
              '')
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
            FixedColWidth = 169
            FixedRowAlways = True
            FixedFont.Charset = ANSI_CHARSET
            FixedFont.Color = clWindowText
            FixedFont.Height = -12
            FixedFont.Name = #44404#47548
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
                PrintFont.Charset = ANSI_CHARSET
                PrintFont.Color = clWindowText
                PrintFont.Height = -12
                PrintFont.Name = #44404#47548
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 169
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 104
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 87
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 153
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 128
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 119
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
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
                PrintFont.Style = [fsBold]
                ReadOnly = True
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 0
              end>
            ColWidths = (
              169
              102
              104
              87
              153
              128
              119
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0
              0)
            object pl_Wait1: TPanel
              Left = 331
              Top = 182
              Width = 253
              Height = 56
              BevelInner = bvLowered
              BevelWidth = 2
              Color = 8421631
              TabOrder = 1
              Visible = False
              object Label17: TLabel
                Left = 64
                Top = 20
                Width = 126
                Height = 15
                Caption = #51088#47308#47484' '#51200#51109' '#51473#51077#45768#45796'.'
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlack
                Font.Height = -12
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Animate2: TAnimate
                Left = 17
                Top = 5
                Width = 272
                Height = 60
                Active = True
                CommonAVI = aviFindComputer
                StopFrame = 1
              end
            end
            object pl_Wait11: TPanel
              Left = 331
              Top = 183
              Width = 253
              Height = 56
              BevelInner = bvLowered
              BevelWidth = 2
              Color = 8421631
              TabOrder = 5
              Visible = False
              object Label3: TLabel
                Left = 64
                Top = 20
                Width = 126
                Height = 15
                Caption = #51088#47308#47484' '#51312#54924' '#51473#51077#45768#45796'.'
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlack
                Font.Height = -12
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Animate4: TAnimate
                Left = 17
                Top = 5
                Width = 272
                Height = 60
                Active = True
                CommonAVI = aviFindComputer
                StopFrame = 1
              end
            end
            object pl_Wait3: TPanel
              Left = 336
              Top = 176
              Width = 253
              Height = 56
              BevelInner = bvLowered
              BevelWidth = 2
              Color = 8421631
              TabOrder = 4
              Visible = False
              object Label12: TLabel
                Left = 71
                Top = 20
                Width = 84
                Height = 15
                Caption = #51089#50629' '#51473#51077#45768#45796'.'
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlack
                Font.Height = -12
                Font.Name = 'Arial'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Animate5: TAnimate
                Left = 17
                Top = 5
                Width = 272
                Height = 60
                Active = True
                CommonAVI = aviFindComputer
                StopFrame = 1
              end
            end
          end
        end
      end
      object sbFName: TStatusBar
        Left = 0
        Top = 624
        Width = 1221
        Height = 19
        Panels = <
          item
            Bevel = pbNone
            Width = 50
          end>
      end
    end
    object TabSheet1: TTabSheet
      Caption = #51068#48324#52636#44540#49345#49464#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Panel36: TPanel
        Left = 0
        Top = 289
        Width = 1221
        Height = 354
        Align = alClient
        BevelOuter = bvNone
        Caption = #51068#48324#52636#44540#49345#49464#45236#50669
        TabOrder = 0
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 1221
          Height = 354
          Align = alClient
          Caption = 'Panel5'
          TabOrder = 0
          object StringGrid1: TAdvColumnGrid
            Left = 1
            Top = 1
            Width = 1219
            Height = 352
            Cursor = crDefault
            Align = alClient
            ColCount = 17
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
            OnDblClick = StringGrid1DblClick
            OnGetCellColor = StringGrid1GetCellColor
            ActiveCellFont.Charset = DEFAULT_CHARSET
            ActiveCellFont.Color = clWindowText
            ActiveCellFont.Height = -11
            ActiveCellFont.Name = 'MS Sans Serif'
            ActiveCellFont.Style = [fsBold]
            ColumnHeaders.Strings = (
              #49692#48264
              #48512#49436#47749
              #49324#48264
              #49457#47749
              #50836#51068
              #51068#49884
              #52636#44540#49884#44036
              #49345#53468
              #53748#44540#49884#44036
              #49345#53468
              'ENT'
              'Flag'
              #49688#51221#49884' '#50896#52636#44540#49884#44036
              #49688#51221#49884' '#50896#53748#44540#49884#44036
              #52280#44256)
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
            FixedColWidth = 54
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
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #49692#48264
                HeaderAlignment = taLeftJustify
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -13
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
                ReadOnly = False
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 54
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
                ComboItems.Strings = (
                  'Y'
                  'N')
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
                Header = #48512#49436#47749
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
                PrintFont.Height = -11
                PrintFont.Name = 'Tahoma'
                PrintFont.Style = []
                ReadOnly = False
                ShowBands = False
                SortStyle = ssAutomatic
                SpinMax = 0
                SpinMin = 0
                SpinStep = 1
                Tag = 0
                Width = 146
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
                Header = #49324#48264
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
                Width = 76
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
                Header = #49457#47749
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
                Width = 80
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
                Header = #50836#51068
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
                Width = 86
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
                Header = #51068#49884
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
                Width = 86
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
                Header = #52636#44540#49884#44036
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
                Width = 66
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
                Header = #49345#53468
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
                Width = 89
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
                Header = #53748#44540#49884#44036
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
                Editor = edNormal
                FilterCaseSensitive = False
                Fixed = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = #49345#53468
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
                Width = 81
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
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = 'ENT'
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
                Width = 0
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
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = []
                Header = 'Flag'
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
                Width = 0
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
                Header = #49688#51221#49884' '#50896#52636#44540#49884#44036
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
                Width = 117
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
                Header = #49688#51221#49884' '#50896#53748#44540#49884#44036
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
                Width = 125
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
                Header = #52280#44256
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
                Width = 98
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
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = []
                HeaderAlignment = taLeftJustify
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -13
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = []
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
                Width = 0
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
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = []
                HeaderAlignment = taLeftJustify
                HeaderFont.Charset = ANSI_CHARSET
                HeaderFont.Color = clWindowText
                HeaderFont.Height = -13
                HeaderFont.Name = #44404#47548#52404
                HeaderFont.Style = []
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
                Width = 0
              end>
            ColWidths = (
              54
              146
              76
              80
              86
              86
              66
              89
              65
              81
              0
              0
              117
              125
              98
              0
              0)
            object pl_Wait2: TPanel
              Left = 287
              Top = 139
              Width = 253
              Height = 56
              BevelInner = bvLowered
              BevelWidth = 2
              Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
              Color = 8421631
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              Visible = False
              object Animate1: TAnimate
                Left = 17
                Top = 5
                Width = 272
                Height = 60
                Active = True
                CommonAVI = aviFindComputer
                StopFrame = 1
              end
            end
            object Panel16: TPanel
              Left = 287
              Top = 139
              Width = 253
              Height = 56
              BevelInner = bvLowered
              BevelWidth = 2
              Caption = #51089#50629' '#51473' '#51077#45768#45796'...'
              Color = 8421631
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              Visible = False
              object Animate3: TAnimate
                Left = 17
                Top = 5
                Width = 272
                Height = 60
                Active = True
                CommonAVI = aviFindComputer
                StopFrame = 1
              end
            end
          end
        end
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 1221
        Height = 289
        Align = alTop
        Caption = 'Panel3'
        TabOrder = 1
        object GroupBox2: TGroupBox
          Left = 1
          Top = 1
          Width = 1219
          Height = 145
          Align = alTop
          Color = clCream
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          object GroupBox3: TGroupBox
            Left = 465
            Top = 20
            Width = 234
            Height = 90
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Panel7: TPanel
              Left = 122
              Top = 27
              Width = 101
              Height = 44
              BevelInner = bvSpace
              BevelOuter = bvLowered
              Color = clCream
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label11: TLabel
                Left = 11
                Top = 6
                Width = 73
                Height = 12
                Caption = #51312#54924#44148#49688' : '
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clRed
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lb_count: TLabel
                Left = 5
                Top = 22
                Width = 77
                Height = 12
                Align = alCustom
                Alignment = taRightJustify
                Caption = '           '
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clRed
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
              end
            end
            object btn_exit1: TRzBitBtn
              Left = 9
              Top = 59
              Width = 97
              Height = 26
              Caption = #51333'  '#47308
              Color = clCream
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              HotTrack = True
              ParentFont = False
              TabOrder = 1
              OnClick = btn_exitClick
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E9E9E96EE5E5E56EECEC
                EC6EFFFFFF00FFFFFF00FFFFFF00FFFFFF00E2E2E26ECCCCCC6ECCCCCC6EE2E2
                E26EFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF6E787878FF6666
                66FF7F7F7FFFCCCCCC6EE2E2E26EFFFFFF00FFFFFF00686868FF000000FF0000
                00FF5A5A5AFFCCCCCCFFE9E9E96EFFFFFF00FFFFFF00F5F5F56ED9D9D96E2828
                28FF000000FF000000FF000000FF5A5A5AFFCFCFCF6ED9D9D96E878787FF0000
                00FF505050FF505050FF000000FF727272FFCFCFCF6ED9D9D96E4D3B5CFF4D3B
                5CFF4D3B5CFF000000FF8F8F8FFFFEFEFEFF404040FF0D0D0DFF4D3B5CFF4D3B
                5CFF4D3B5CFF000000FFFEFEFEFFFEFEFEFF303030FF1A161CFF4D3B5CFF4D3B
                5CFF9A76B7FFEBD2FFFF9A76B7FF000000FFAFAFAFFFFEFEFEFF707070FF0000
                00FFCD9DF4FFCD9DF4FF674F7AFF000000FFCFCFCFFFCFCFCFFF101010FF4D3B
                5CFFA780C6FF4D3B5CFF9A76B7FF806299FF806299FF000000FF101010FF7070
                70FF000000FF000000FF806299FF806299FF261D2EFF000000FF000000FF0000
                00FF000000FF806299FF806299FF4D3B5CFF9A76B7FFEBD2FFFFCD9DF4FFCD9D
                F4FF1A141FFF000000FF33273DFFC093E5FFCD9DF4FF806299FFCD9DF4FFB389
                D6FF674F7AFF674F7AFFB389D6FFCD9DF4FFCD9DF4FF4D3B5CFFDFDFDF6E9A76
                B7FFEBD2FFFFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FF8062
                99FFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FFC093E5FF4D3B
                5CFFEFEFEF6E9A76B7FFEBD2FFFFEBD2FFFFCD9DF4FFCD9DF4FFCD9DF4FFCD9D
                F4FFCD9DF4FF806299FFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FFCD9DF4FFCD9D
                F4FF4D3B5CFFABABAB6EFFFFFF00DFDFDF6E9A76B7FFEBD2FFFFEBD2FFFFEBD2
                FFFFEBD2FFFFEBD2FFFFEBD2FFFF806299FFEBD2FFFFEBD2FFFFEBD2FFFFEBD2
                FFFFEBD2FFFFA780C6FF4D3B5CFFFFFFFF00FFFFFF00FFFFFF00DFDFDF6E9A76
                B7FFEBD2FFFF73677DFF808080FF808080FF707070FF806299FF808080FF8080
                80FF707070FF8D6CA8FF806299FF4D3B5CFFABABAB6EFFFFFF00FFFFFF00FFFF
                FF00FFFFFF009A76B7FFEBD2FFFF73677DFFFFFFFFFFFFFFFFFFFFFFFFFF8D6C
                A8FFFFFFFFFFFFFFFFFF73677DFF9A76B7FF4D3B5CFFCCCCCC6EFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF009A76B7FFEBD2FFFF73677DFFFFFFFFFFFFFF
                FFFFFFFFFFFF8D6CA8FFFFFFFFFFFFFFFFFF73677DFF9A76B7FF4D3B5CFFD9D9
                D96EFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A76B7FFEBD2FFFFEBD2
                FFFF73677DFF73677DFF73677DFF8D6CA8FF73677DFF73677DFF63576DFFEBD2
                FFFF4D3B5CFFEFEFEF6EFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
                DF509A76B7FFEBD2FFFFEBD2FFFFEBD2FFFFEBD2FFFFEBD2FFFFEBD2FFFFEBD2
                FFFFEBD2FFFF4D3B5CFFABABAB6EFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00DFDFDF509A76B7FF9A76B7FF9A76B7FF9A76B7FF9A76
                B7FF9A76B7FF9A76B7FF9A76B7FFABABAB6EFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00}
            end
            object btn_excel: TRzBitBtn
              Left = 9
              Top = 34
              Width = 97
              Height = 26
              Caption = 'excel'
              Color = clCream
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              HotTrack = True
              ParentFont = False
              TabOrder = 2
              OnClick = btn_excelClick
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00D6D6D6FF747474FF8C8C8CFFCCCCCCFFDCDC
                DCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDFDFFF4F4F4FFF333333FF6666
                66FFBFBFBFFFFFFFFF00FFFFFF00FFFFFF00B0B0B0FF0D0D0DFF000000FF0000
                00FF404040FFCCCCCCFFD6D6D6FFD9D9D9FFD9D9D9FFD9D9D9FF1B1B1BFF0000
                00FF000000FF4D4D4DFF4D4D4DFFD9D9D9FF315E8CFF315E8CFF315E8CFF0000
                00FFCFCFCFFF808080FF000000FF315E8CFF315E8CFF315E8CFF315E8CFF315E
                8CFF000000FFCFCFCFFF808080FF202020FF565656FF315E8CFF0099CCFF32A7
                FFFF008DF8FF000000FFFEFEFEFFCFCFCFFF000000FF008DF8FF008DF8FF008D
                F8FF008DF8FF008DF8FF000000FFFEFEFEFFCFCFCFFF101010FF808080FF315E
                8CFF0099CCFF87CBFDFF32A7FFFF808080FF303030FF101010FF808080FF008D
                F8FF008DF8FF008DF8FF008DF8FF008DF8FF808080FF000000FF000000FF8080
                80FF008DF8FF315E8CFF0099CCFFB1DDFEFF87CBFDFF32A7FFFF32A7FFFF32A7
                FFFF32A7FFFF32A7FFFF32A7FFFF008DF8FF008DF8FF008DF8FF008DF8FF008D
                F8FF008DF8FF008DF8FF008DF8FF315E8CFF0099CCFFB1DDFEFFADDBFEFF87CB
                FDFF87CBFDFF87CBFDFF87CBFDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2
                FDFF4FB2FDFF008DF8FF008DF8FF008DF8FF008DF8FF315E8CFF0099CCFFB1DD
                FEFFB1DDFEFFA9DAFEFFA2D6FEFF9AD3FEFF92D0FEFF8BCCFDFF83C9FDFF7CC6
                FDFF74C3FDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2FDFF32A7FFFF32A7FFFF315E
                8CFF0099CCFF315E8CFF315E8CFFA2D6FEFFA2D6FEFFA2D6FEFFA2D6FEFFA2D6
                FEFFA2D6FEFFA2D6FEFFA2D6FEFFA2D6FEFFA2D6FEFFA2D6FEFFA2D6FEFFA2D6
                FEFFA2D6FEFF315E8CFFFFFFFF000099CCFFFEFEFEFF315E8CFF315E8CFF315E
                8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E
                8CFF315E8CFF315E8CFF315E8CFF315E8CFFFFFFFF000099CCFFFEFEFEFFF3EB
                C9FF315E8CFFFEFEFEFFF3EBC9FF315E8CFFFEFEFEFFF3EBC9FF315E8CFFFEFE
                FEFFF3EBC9FF315E8CFFFEFEFEFFFEFEFEFF315E8CFF315E8CFFFFFFFF000099
                CCFFFEFEFEFFFEFEFEFF315E8CFFFEFEFEFFFEFEFEFF315E8CFFFEFEFEFFFEFE
                FEFF315E8CFFFEFEFEFFFEFEFEFF315E8CFFFEFEFEFFFEFEFEFF315E8CFF315E
                8CFFFFFFFF00FFFFFF00315E8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E
                8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E8CFF315E
                8CFF315E8CFF315E8CFFFFFFFF00FFFFFF000099CCFF4FB2FDFF4FB2FDFF4FB2
                FDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2FDFF4FB2
                FDFF4FB2FDFF4FB2FDFF4FB2FDFF315E8CFFFFFFFF00FFFFFF00FFFFFF000099
                CCFFCEE9FEFFCEE9FEFFCEE9FEFFCEE9FEFFCEE9FEFFCEE9FEFFCEE9FEFFCEE9
                FEFFCEE9FEFFCEE9FEFFCEE9FEFFCEE9FEFFCEE9FEFF315E8CFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF000099CCFF0099CCFF0099CCFF0099CCFF0099CCFF0099
                CCFF0099CCFF0099CCFF0099CCFF0099CCFF0099CCFF0099CCFF0099CCFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00}
            end
            object btn_search1: TRzBitBtn
              Left = 9
              Top = 9
              Width = 97
              Height = 26
              Caption = #51312'  '#54924
              Color = clCream
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              HotTrack = True
              ParentFont = False
              TabOrder = 3
              OnClick = btn_search1Click
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F2F2F213F2F2F213FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5F545D2D2D245CCCCCC45DCDC
                DC45FFFFFF00FFFFFF00FFFFFF00FFFFFF00ECECEC45A0A0A04599999945BFBF
                BF45CFCFCF13F9F9F913FFFFFF00FFFFFF00FFFFFF00CDCDCDFF1A1A1AFF0000
                00FF404040FFBFBFBFFFD9D9D945FFFFFF00FFFFFF00EFEFEF452B2B2BFF0000
                00FF000000FF0D0D0DFFB2B2B245DFDFDF45FFFFFF00E5E5E545BFBFBFFF0D0D
                0DFF101010FF606060FF000000FF333333FFCCCCCCFFCCCCCCFFCCCCCCFF6666
                66FF000000FF8F8F8FFFAFAFAFFF000000FF4D4D4DFFCCCCCC457F7F7FFF006D
                6DFF006D6DFF000000FFAFAFAFFFFEFEFEFF707070FF000000FF006D6DFF006D
                6DFF006D6DFF153940FF000000FFFEFEFEFFFEFEFEFF303030FF006D6DFF006D
                6DFF0092DBFF3FAABFFF3FAABFFF000000FF707070FFEFEFEFFF404040FF050E
                10FF3FAABFFF3FAABFFF3FAABFFF2F808FFF000000FF505050FF707070FF0000
                00FF2A7280FF3A9CAFFF0092DBFF54E3FFFF54E3FFFF102B30FF000000FF0000
                00FF000000FF2A7280FF54E3FFFF54E3FFFF54E3FFFF54E3FFFF256370FF0000
                00FF000000FF153940FF3FAABFFF006D6DFFCFCFCF450092DBFF54E3FFFF54E3
                FFFF358E9FFF2A7280FF3FAABFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF54E3
                FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF3FAABFFF006D6DFFFFFFFF000092
                DBFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF54E3
                FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF3FAABFFF006D
                6DFFFFFFFF00CFCFCF450092DBFF54E3FFFF54E3FFFF006D6DFF006D6DFF006D
                6DFF006D6DFF54E3FFFF006D6DFF006D6DFF006D6DFF006D6DFF54E3FFFF3FAA
                BFFF006D6DFF44B8CF85FFFFFF00FFFFFF00CFCFCF450092DBFF54E3FFFF006D
                6DFFBFBFBFFFFEFEFEFF006D6DFF54E3FFFF006D6DFFFEFEFEFFFEFEFEFF006D
                6DFF54E3FFFF006D6DFF44B8CF45FFFFFF00FFFFFF00FFFFFF00FFFFFF000092
                DBFF3A9CAFFF54E3FFFF006D6DFFBFBFBFFF006D6DFF54E3FFFF006D6DFFEFEF
                EFFF006D6DFF54E3FFFF3FAABFFF006D6DFFF9F9F90AFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF000092DBFF54E3FFFF54E3FFFF006D6DFF006D6DFF54E3
                FFFF006D6DFF006D6DFF54E3FFFF3FAABFFF006D6DFF44B8CF45FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BFBFBF240092DBFF54E3FFFF54E3
                FFFF54E3FFFF54E3FFFF54E3FFFF54E3FFFF3FAABFFF006D6DFF44B8CF45FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F
                9F240092DBFF0092DBFF0092DBFF0092DBFF0092DBFF0092DBFF0092DBFF7C7C
                7C45FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00EFEFEF45404040FF9F9F9FFFBFBFBFFFBFBFBFFF1010
                10FFC0C0C045FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFF808080FFFEFE
                FEFFBFBFBFFF444444FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00606060FF303030FF404040FFEFEFEF24FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00}
            end
          end
          object Panel4: TPanel
            Left = 9
            Top = 0
            Width = 107
            Height = 19
            BevelOuter = bvNone
            Caption = #51312#54924#51312#44148
            Color = clNavy
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object GroupBox9: TGroupBox
            Left = 10
            Top = 20
            Width = 432
            Height = 79
            TabOrder = 2
            object Label20: TLabel
              Left = 11
              Top = 18
              Width = 54
              Height = 12
              Caption = #44592'    '#44036
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label22: TLabel
              Left = 224
              Top = 18
              Width = 8
              Height = 13
              Caption = '~'
            end
            object Label21: TLabel
              Left = 11
              Top = 45
              Width = 52
              Height = 12
              Caption = #49548#49549#48512#49436
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label26: TLabel
              Left = 198
              Top = 47
              Width = 59
              Height = 12
              Caption = #49324#48264'/'#49457#47749
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object cb_deptcds: TComboBox
              Left = 168
              Top = 43
              Width = 22
              Height = 21
              Style = csDropDownList
              DropDownCount = 15
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 13
              TabOrder = 0
              Visible = False
            end
            object cb_depts: TComboBox
              Left = 76
              Top = 43
              Width = 113
              Height = 21
              DropDownCount = 14
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612'('#54620#44544')'
              ItemHeight = 13
              TabOrder = 1
            end
            object DTP1: TDateTimePicker
              Left = 76
              Top = 15
              Width = 97
              Height = 21
              Date = 38139.492979745400000000
              Time = 38139.492979745400000000
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 2
            end
            object DTP2: TDateTimePicker
              Left = 236
              Top = 15
              Width = 97
              Height = 21
              Date = 38139.493113310200000000
              Time = 38139.493113310200000000
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 3
              OnExit = DTP2Exit
            end
            object MaskEditANF: TMaskEdit
              Left = 174
              Top = 14
              Width = 47
              Height = 21
              Enabled = False
              EditMask = '!90:00;1;_'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 5
              ParentFont = False
              TabOrder = 4
              Text = '  :  '
            end
            object MaskEditANT: TMaskEdit
              Left = 335
              Top = 14
              Width = 47
              Height = 21
              Enabled = False
              EditMask = '!90:00;1;_'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 5
              ParentFont = False
              TabOrder = 5
              Text = '  :  '
            end
            object ed_id: TEdit
              Left = 265
              Top = 42
              Width = 73
              Height = 21
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 6
              OnExit = ed_idExit
              OnKeyPress = ed_idKeyPress
            end
            object ed_NM: TEdit
              Left = 339
              Top = 42
              Width = 78
              Height = 21
              ImeName = 'Microsoft Office IME 2007'
              ReadOnly = True
              TabOrder = 7
            end
          end
          object GroupBox10: TGroupBox
            Left = 10
            Top = 99
            Width = 432
            Height = 39
            TabOrder = 3
            object Label24: TLabel
              Left = 14
              Top = 16
              Width = 52
              Height = 12
              Caption = #44540#53468#44396#48516
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label7: TLabel
              Left = 198
              Top = 16
              Width = 52
              Height = 12
              Caption = #50836#51068#49440#53469
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object cb_late: TComboBox
              Left = 76
              Top = 11
              Width = 95
              Height = 20
              Style = csDropDownList
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              ParentFont = False
              TabOrder = 0
              Items.Strings = (
                '     '
                #51221#49345#52636#44540
                #51648#44033
                #51221#49345#53748#44540
                #51312#44592#53748#44540
                #44208#44540
                #52636#44540#48120#52376#47532
                #53748#44540#48120#52376#47532)
            end
            object cb_day: TComboBox
              Left = 258
              Top = 11
              Width = 95
              Height = 20
              Style = csDropDownList
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              ParentFont = False
              TabOrder = 1
              Items.Strings = (
                '     '
                #50900#50836#51068
                #54868#50836#51068
                #49688#50836#51068
                #47785#50836#51068
                #44552#50836#51068
                #53664#50836#51068
                #51068#50836#51068)
            end
          end
          object DTP_GET: TDateTimePicker
            Left = 805
            Top = 58
            Width = 97
            Height = 21
            Date = 38139.492979745400000000
            Time = 38139.492979745400000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 4
            Visible = False
          end
        end
        object GroupBox6: TGroupBox
          Left = 1
          Top = 146
          Width = 1219
          Height = 138
          Align = alTop
          Color = clCream
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
          object GroupBox7: TGroupBox
            Left = 9
            Top = 21
            Width = 968
            Height = 100
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label10: TLabel
              Left = 16
              Top = 23
              Width = 73
              Height = 12
              Caption = #49324' '#48264'/'#49457' '#47749
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label6: TLabel
              Left = 284
              Top = 23
              Width = 54
              Height = 12
              Caption = #48512'    '#49436
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label8: TLabel
              Left = 558
              Top = 52
              Width = 78
              Height = 12
              Caption = #52636#44540#48320#44221#49324#50976
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clFuchsia
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label4: TLabel
              Left = 16
              Top = 55
              Width = 52
              Height = 12
              Caption = #54644#45817#51068#51088
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label5: TLabel
              Left = 558
              Top = 78
              Width = 78
              Height = 12
              Caption = #53748#44540#48320#44221#49324#50976
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clTeal
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DTP3: TDateTimePicker
              Left = 573
              Top = 18
              Width = 97
              Height = 21
              Date = 38139.492979745400000000
              Time = 38139.492979745400000000
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 0
              Visible = False
            end
            object ed_seid: TEdit
              Left = 101
              Top = 16
              Width = 75
              Height = 21
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 1
              OnExit = ed_seidExit
              OnKeyPress = ed_seidKeyPress
            end
            object MaskEdit4: TMaskEdit
              Left = 506
              Top = 74
              Width = 46
              Height = 21
              EditMask = '!90:00;1;_'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clTeal
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 5
              ParentFont = False
              TabOrder = 2
              Text = '00:00'
            end
            object pl_name: TPanel
              Left = 176
              Top = 16
              Width = 88
              Height = 21
              BevelInner = bvSpace
              BevelOuter = bvLowered
              Color = clCream
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
            end
            object DTP4: TDateTimePicker
              Left = 75
              Top = 51
              Width = 105
              Height = 21
              Date = 38139.493113310200000000
              Time = 38139.493113310200000000
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clFuchsia
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 4
            end
            object MaskEdit5: TMaskEdit
              Left = 506
              Top = 50
              Width = 46
              Height = 21
              EditMask = '!90:00;1;_'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clFuchsia
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 5
              ParentFont = False
              TabOrder = 5
              Text = '00:00'
            end
            object pl_deptname: TPanel
              Left = 347
              Top = 16
              Width = 111
              Height = 21
              BevelInner = bvSpace
              BevelOuter = bvLowered
              Color = clCream
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 6
            end
            object ed_reason: TEdit
              Left = 651
              Top = 49
              Width = 300
              Height = 20
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 7
            end
            object cbx_chul: TCheckBox
              Left = 403
              Top = 52
              Width = 97
              Height = 17
              Caption = #52636#44540#49884#44036#48320#44221
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clFuchsia
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 8
            end
            object cbx_tae: TCheckBox
              Left = 403
              Top = 78
              Width = 97
              Height = 17
              Caption = #53748#44540#49884#44036#48320#44221
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clTeal
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 9
            end
            object ed_reason1: TEdit
              Left = 651
              Top = 74
              Width = 300
              Height = 20
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              ParentFont = False
              TabOrder = 10
            end
            object MaskEdit1: TMaskEdit
              Left = 472
              Top = 18
              Width = 47
              Height = 21
              EditMask = '!90:00;1;_'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 5
              ParentFont = False
              TabOrder = 11
              Text = '  :  '
              Visible = False
            end
            object MaskEdit2: TMaskEdit
              Left = 520
              Top = 17
              Width = 47
              Height = 21
              EditMask = '!90:00;1;_'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 5
              ParentFont = False
              TabOrder = 12
              Text = '  :  '
              Visible = False
            end
            object cbx_chul1: TCheckBox
              Left = 194
              Top = 52
              Width = 97
              Height = 17
              Caption = #52636#44540#49345#53468#48320#44221
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clFuchsia
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 13
            end
            object cbx_tae1: TCheckBox
              Left = 194
              Top = 78
              Width = 97
              Height = 17
              Caption = #53748#44540#49345#53468#48320#44221
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clTeal
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 14
            end
            object cb_chustat: TComboBox
              Left = 294
              Top = 51
              Width = 95
              Height = 20
              Style = csDropDownList
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              ParentFont = False
              TabOrder = 15
              Items.Strings = (
                '     '
                #51221#49345#52636#44540
                #51648#44033
                #44208#44540
                #52636#44540#48120#52376#47532)
            end
            object cb_taestat: TComboBox
              Left = 294
              Top = 75
              Width = 95
              Height = 20
              Style = csDropDownList
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              ParentFont = False
              TabOrder = 16
              Items.Strings = (
                '     '
                #51221#49345#53748#44540
                #51312#44592#53748#44540
                #44208#44540
                #53748#44540#48120#52376#47532)
            end
          end
          object Panel2: TPanel
            Left = 9
            Top = 0
            Width = 107
            Height = 19
            BevelOuter = bvNone
            Caption = #45236#50669#48320#44221
            Color = clNavy
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object GroupBox8: TGroupBox
            Left = 994
            Top = 29
            Width = 113
            Height = 83
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object btn_search2: TRzBitBtn
              Left = 9
              Top = 8
              Width = 97
              Height = 24
              Caption = #51312'  '#54924
              Color = clCream
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              HotTrack = True
              ParentFont = False
              TabOrder = 0
              OnClick = btn_search2Click
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00006699FFCCCCCCE5D6D6D6E5FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00D7D7D7E5006699FFCCCCCCE5FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00006699FF0099CCFF006699FFB2B2B2E5CCCCCCE5CCCC
                CCE5CCCCCCE5CCCCCCE5CCCCCCE5C2C2C2E5006699FF006699FF0099CCFF0066
                99FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00006699FF0FBEDFFF0099CCFF004E
                4EFF004E4EFF004E4EFF004E4EFF004E4EFF004E4EFF006699FF0099CCFF11D9
                FFFF0099CCFF006699FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000066
                99FF015153FF00A8A8FF00B3B3FF00B3B3FF00B3B3FF00B3B3FF008686FF0C95
                AFFF11D9FFFF10CBEFFF006699FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF000E4646FF00A8A8FF105353FF808080FF808080FF808080FF8080
                80FF004E4EFF033F46FF0DA3BFFF135E6CFFA6A6A6E5FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00008686FF009D9DFF305151FFDFDFDFFFDFDFDFFFDFDF
                DFFFDFDFDFFFDFDFDFFFCFCFCFFF103232FF008686FF004E4EFFA6A6A6E5E2E2
                E2E5FFFFFF00FFFFFF00FFFFFF00FFFFFF00008686FF105353FFDFDFDFFFFEFE
                FEFFFEFEFEFFFEFEFEFFDFDFDFFFDFDFDFFFDFDFDFFFBFBFBFFF005A5AFF00A8
                A8FF004E4EFFD9D9D9E5FFFFFF00FFFFFF00FFFFFF00FFFFFF00008686FFDFDF
                DFFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFDFDFDFFFDFDF
                DFFF808080FF00B3B3FF004E4EFFD9D9D9E5FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00008686FFDFDFDFFFFEFEFEFFFEFEFEFFAFAFAFFF505050FFEFEFEFFFFEFE
                FEFFDFDFDFFFDFDFDFFF808080FF00B3B3FF004E4EFFD9D9D9E5FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00008686FFDFDFDFFFFEFEFEFFCFCFCFFF404040FF8F8F
                8FFF404040FFFEFEFEFFFEFEFEFFDFDFDFFF808080FF00B3B3FF004E4EFFCFCF
                CFE5CFCFCFE5FFFFFF00FFFFFF00166A7EFF008686FFDFDFDFFFCFCFCFFF2020
                20FFDFDFDFFFFEFEFEFF8F8F8FFF606060FFFEFEFEFFDFDFDFFF808080FF00A8
                A8FF006699FF006699FFB2B2B2E5DCDCDCE50099CCFF24ACCCFF115B69FFDFDF
                DFFFBFBFBFFFCFCFCFFFFEFEFEFFFEFEFEFFFEFEFEFF606060FF8F8F8FFFEFEF
                EFFF103D3DFF006699FF24ACCCFF24ACCCFF006699FFCCCCCCE50099CCFF2CD4
                FBFF24ACCCFF008686FFDFDFDFFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
                FEFFFEFEFEFF606060FF006699FF24ACCCFF24ACCCFF24ACCCFF006699FFCCCC
                CCE50099CCFF2CD4FBFF3BD6FBFF24ACCCFF008686FFDFDFDFFFDFDFDFFFDFDF
                DFFFDFDFDFFFDFDFDFFF505050FF006699FF24ACCCFF39D6FBFF24ACCCFF24AC
                CCFF006699FFCCCCCCE50099CCFFC1EFFEFF6CDDFDFF98E6FDFF24ACCCFF0086
                86FF008686FF008686FF008686FF008686FF006699FF24ACCCFF91E4FDFF66DC
                FCFF39D6FBFF24ACCCFF006699FFDFDFDFE50099CCFF98E6FDFFC1EFFEFFC1EF
                FEFFEBF9FFFFFDFFFFFFCECFCFFF006699FF7A7A7AFF606060FF24ACCCFFDFF6
                FFFFB7EDFEFF91E4FDFF66DCFCFF36C8ECFF006699FFFFFFFF00FFFFFF000099
                CCFFFDFFFFFFFDFFFFFFFDFFFFFFFDFFFFFFFDFFFFFF0099CCFFFFFFFF000099
                CCFFFBFEFFFFFBFEFFFFDFF6FEFFB7EDFEFF88D6EDFF0099CCFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF000099CCFF0099CCFF0099CCFF0099CCFF0099CCFFFFFF
                FF00FFFFFF00FFFFFF000099CCFF0099CCFF0099CCFF0099CCFF0099CCFFFFFF
                FF00FFFFFF00FFFFFF00}
            end
            object btn_idsave: TRzBitBtn
              Left = 9
              Top = 32
              Width = 97
              Height = 24
              Caption = #51200'  '#51109
              Color = clCream
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              HotTrack = True
              ParentFont = False
              TabOrder = 1
              OnClick = btn_idsaveClick
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0055BFFFFF557FAAFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AADFFFFF55BFFFFF55BF
                FFFF557FAAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AADFFFFFAADF
                FFFFAADFFFFF55BFFFFF55BFFFFF557FAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF557FAAFF557F
                AAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00007FAAFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF557F
                AAFF55BFFFFF55BFFFFF557FAAFF557FAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00007FAAFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFF55BFFFFF55BFFFFF55BFFFFFAADFFFFF55BFFFFF55BFFFFF557FAAFF557F
                AAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00007FAAFFAADF
                FFFF559FD4FFAADFFFFFAADFFFFF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFF3694CDFF55BFFFFF557FAAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00557FAAFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFFAADF
                FFFF44ABE9FF3694CDFF007FAAFF55BFFFFF55BFFFFF557FAAFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00557FAAFFAADFFFFFAADFFFFF55BFFFFF3694
                CDFF007FAAFF007FAAFF007FAAFF3694CDFF55BFFFFF3694CDFFAADFFFFF557F
                AAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00007FAAFFAADFFFFFAADF
                FFFF55BFFFFF007FAAFF55BFFFFF55BFFFFF007FAAFF007FAAFF55BFFFFF55BF
                FFFFAADFFFFF557FAAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00007F
                AAFFAADFFFFFAADFFFFF55BFFFFF55BFFFFFAADFFFFFAADFFFFF007FAAFF55BF
                FFFF3694CDFF55BFFFFF557FAAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00007FAAFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF007F
                AAFF3694CDFF55BFFFFF3694CDFFAADFFFFF557FAAFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00007FAAFFAADFFFFFAADFFFFFAADFFFFF007F
                AAFF007FAAFF55BFFFFF3694CDFFAADFFFFF55BFFFFF007FAAFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00007FAAFF007F
                AAFF007FAAFFAADFFFFFAADFFFFF55BFFFFF55BFFFFFAADFFFFFAADFFFFF007F
                AAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00007FAAFFAADFFFFFAADFFFFFAADFFFFF007FAAFF007F
                AAFF007FAAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00007FAAFF007FAAFF007F
                AAFF559FD4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00}
            end
            object btn_iddel: TRzBitBtn
              Left = 9
              Top = 55
              Width = 97
              Height = 24
              Caption = #49325'  '#51228
              Color = clCream
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              HotTrack = True
              ParentFont = False
              TabOrder = 2
              OnClick = btn_iddelClick
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CCCCCCFFCCCC
                CCFFCCCCCCFFCCCCCCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CCCCCCFFCCCCCCFF557F
                AAFF557FAAFF557FAAFF559FD4FFCCCCCCFFCCCCCCFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CCCCCCFF557FAAFF557F
                AAFF557FAAFF55BFFFFF55BFFFFF55BFFFFF315E8CFF559FD4FFCCCCCCFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CCCCCCFF557FAAFF007F
                AAFF55BFFFFF55BFFFFF55BFFFFF55BFFFFFAADFFFFF315E8CFF55BFFFFF0024
                6DFFCCCCCCFFCCCCCCFFCCCCCCFFCCCCCCFFCCCCCCFFCCCCCCFF007FAAFF007F
                AAFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFFAADFFFFF315E8CFF55BF
                FFFFAADFFFFF00246DFF00246DFF00246DFF00246DFF00246DFF00246DFFCCCC
                CCFF55BFFFFF55BFFFFF55BFFFFF55BFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
                FFFF55BFFFFFAADFFFFF315E8CFFAADFFFFF00246DFF4F1AF2FF4F1AF2FF4F1A
                F2FF00246DFFCCCCCCFF55BFFFFFAADFFFFF55BFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFF55BFFFFFAADFFFFF315E8CFFAADFFFFFAADFFFFF00246DFF315E
                8CFF4F1AF2FF4F1AF2FF00246DFFCCCCCCFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF55BFFFFFAADFFFFF315E
                8CFF55BFFFFF00246DFF4F1AF2FF4F1AF2FF00246DFFCCCCCCFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFFAADF
                FFFF315E8CFF55BFFFFFAADFFFFF00246DFF4F1AF2FF4F1AF2FF00246DFFCCCC
                CCFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF00246DFF4F1AF2FF4F1AF2FF4F1A
                F2FF00246DFFCCCCCCFFAABFD4FF007FAAFF007FAAFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF00246DFF4F1AF2FF4F1A
                F2FF4F1AF2FF4F1AF2FF00246DFFCCCCCCFFFFFFFF00FFFFFF00AABFD4FF007F
                AAFFAADFFFFF55DFFFFF55DFFFFF00246DFF00246DFF00246DFF00246DFF4F1A
                F2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF00246DFFCCCCCCFFFFFFFF00FFFF
                FF00FFFFFF00AABFD4FF007FAAFF007FAAFFAADFFFFF00246DFF556DFFFF4F1A
                F2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF00246DFFCCCC
                CCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00007FAAFF007FAAFF2C06
                A0FF556DFFFF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1A
                F2FF00246DFFCCCCCCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF002C06A0FF556DFFFF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1A
                F2FF4F1AF2FF4F1AF2FF00246DFFCCCCCCFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF002C06A0FF556DFFFF4F1AF2FF4F1AF2FF4F1A
                F2FF4F1AF2FF4F1AF2FF4F1AF2FF4F1AF2FF00246DFFCCCCCCFFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF002C06A0FF556DFFFF556D
                FFFF556DFFFF556DFFFF556DFFFF556DFFFF556DFFFF556DFFFF00246DFFCCCC
                CCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF002C06
                A0FF2C06A0FF2C06A0FF2C06A0FF2C06A0FF2C06A0FF2C06A0FF2C06A0FF2C06
                A0FF00246DFFFFFFFF00}
            end
          end
        end
      end
    end
    object TabSheet4: TTabSheet
      Caption = #52636#44540#51068#49373#49457'('#51204#49328#45812#45817#51088#50640#44172#47564#48372#51068#44163')'
      ImageIndex = 3
      TabVisible = False
      object pl_Input: TPanel
        Left = 0
        Top = 0
        Width = 1221
        Height = 160
        Align = alTop
        TabOrder = 0
        object Label31: TLabel
          Left = 506
          Top = 11
          Width = 24
          Height = 12
          Caption = #51068#44036
        end
        object Label32: TLabel
          Left = 398
          Top = 11
          Width = 54
          Height = 12
          Caption = #49440#53469#51068#49688':'
        end
        object Label33: TLabel
          Left = 367
          Top = 11
          Width = 24
          Height = 12
          Caption = #44620#51648
        end
        object Label34: TLabel
          Left = 195
          Top = 11
          Width = 24
          Height = 12
          Caption = #48512#53552
        end
        object Label35: TLabel
          Left = 13
          Top = 11
          Width = 48
          Height = 12
          Caption = #44592'    '#44036
        end
        object lb_su: TLabel
          Left = 462
          Top = 11
          Width = 36
          Height = 12
          Caption = '      '
        end
        object Label15: TLabel
          Left = 40
          Top = 72
          Width = 360
          Height = 12
          Caption = '   '#52636#44540#51068#51012' '#44396#54616#44592' '#50948#54644' '#54693#54980' 2012'#45380#52824#47484' '#44536#45285' '#49373#49457#49884#53040#51020'     '
        end
        object CListBox1: TCheckListBox
          Left = 549
          Top = 8
          Width = 119
          Height = 98
          TabStop = False
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 12615680
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          ParentFont = False
          Style = lbOwnerDrawFixed
          TabOrder = 1
        end
        object bbt_inserDate: TBitBtn
          Left = 77
          Top = 37
          Width = 138
          Height = 25
          Caption = #44592#44036#49440#53469
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = bbt_inserDateClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333333333333333333333333333333333333333333333333333333333
            3333333333333333333333333333333333333333333FF3333333333333003333
            3333333333773FF3333333333309003333333333337F773FF333333333099900
            33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
            99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
            33333333337F3F77333333333309003333333333337F77333333333333003333
            3333333333773333333333333333333333333333333333333333333333333333
            3333333333333333333333333333333333333333333333333333}
          Layout = blGlyphRight
          NumGlyphs = 2
        end
        object bbt_save: TBitBtn
          Left = 216
          Top = 37
          Width = 138
          Height = 25
          Caption = #51200#51109'(&S)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = bbt_saveClick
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
        object DTPM1: TDateTimePicker
          Left = 81
          Top = 5
          Width = 97
          Height = 21
          Date = 38139.492979745400000000
          Time = 38139.492979745400000000
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 3
        end
        object DTPM2: TDateTimePicker
          Left = 241
          Top = 5
          Width = 97
          Height = 21
          Date = 38139.492979745400000000
          Time = 38139.492979745400000000
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 4
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #51068#48324#53685#44228
      ImageIndex = 3
      object GroupBox11: TGroupBox
        Left = 0
        Top = 0
        Width = 1221
        Height = 122
        Align = alTop
        Color = clCream
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 0
        object Label18: TLabel
          Left = 464
          Top = 74
          Width = 546
          Height = 12
          Caption = '*'#51204#52404#51068#49688'('#52636#44540#44592#51456')='#44208#44540#51068#49688' +'#51221#49345#52636#44540#51068#49688'+'#51648#44033#51068#49688'+'#52636#44540#48120#52376#47532#51068#49688'+'#51452#47568#51068#49688'+'#44592#53440'   '
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clOlive
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label25: TLabel
          Left = 464
          Top = 90
          Width = 546
          Height = 12
          Caption = '*'#51204#52404#51068#49688'('#53748#44540#44592#51456')='#44208#44540#51068#49688' +'#51221#49345#53748#44540#51068#49688'+'#51312#44592#51068#49688'+'#53748#44540#48120#52376#47532#51068#49688'+'#51452#47568#51068#49688'+'#44592#53440'   '
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label27: TLabel
          Left = 464
          Top = 106
          Width = 569
          Height = 12
          Caption = '*'#44592#53440' : '#53945#48324#55092#44032','#45380#52264','#52397#44032','#55092#51649','#51452#47568#51012' '#51228#50808#54620' '#44277#55092#51068'   ('#51228#50808#54637#47785': '#48152#52264','#51312#53748','#52636#51109','#44368#50977')'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object GroupBox12: TGroupBox
          Left = 465
          Top = 20
          Width = 325
          Height = 46
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object btn_exit3: TRzBitBtn
            Left = 201
            Top = 12
            Width = 97
            Height = 26
            Caption = #51333'  '#47308
            Color = clCream
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            HotTrack = True
            ParentFont = False
            TabOrder = 0
            OnClick = btn_exit3Click
            Glyph.Data = {
              46050000424D4605000000000000360000002800000012000000120000000100
              20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
              FF00FFFFFF00444147FF000000FF000000FF000000FF6383A5FF6383A5FF6383
              A5FF000000FF000000FF000000FF000000FF928789FFC9C3C4FFC9C3C4FFC9C3
              C4FFFFFFFF00FFFFFF00444147FFD2D2D2FFD2D2D2FFD2D2D2FFD2D2D2FF0000
              00FFAADFFFFF000000FFFEFEFEFFFEFEFEFFFEFEFEFFD2D2D2FF000000FF605B
              65FF928789FFC9C3C4FFFFFFFF0065616BFFE7E7E7FFFEFEFEFFFEFEFEFFFEFE
              FEFFD2D2D2FF000000FFAADFFFFF000000FFFEFEFEFF444147FFFEFEFEFFFEFE
              FEFFD2D2D2FF000000FFC9C3C4FFC9C3C4FFFFFFFF0065616BFFE7E7E7FFFEFE
              FEFFFEFEFEFFD2D2D2FF000000FFE7E7E7FF000000FF000079FF000000FFFEFE
              FEFFFEFEFEFF444147FFFEFEFEFFD2D2D2FF000000FFFFFFFF00FFFFFF006561
              6BFFE7E7E7FFFEFEFEFFD2D2D2FF000000FFFEFEFEFFE7E7E7FF000000FF87B2
              FFFF65616BFFE7E7E7FF444147FFFEFEFEFFFEFEFEFFFEFEFEFFD2D2D2FF0000
              00FFFFFFFF0065616BFFE7E7E7FFFEFEFEFF000000FF87B2FFFF000000FFE7E7
              E7FF000000FF87B2FFFF87B2FFFF65616BFFE7E7E7FFFEFEFEFF000000FFFEFE
              FEFFD2D2D2FF000000FF6383A5FF65616BFFE7E7E7FFFEFEFEFF000000FFAADF
              FFFF000079FF000000FF000079FF000079FF000079FFAADFFFFF65616BFF0000
              00FFFEFEFEFFE7E7E7FF000000FF6383A5FF6383A5FFAADFFFFF65616BFFE7E7
              E7FFFEFEFEFF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFF0099E9FF65616BFFFEFEFEFFE7E7E7FF000000FF6383A5FF6383A5FFAADF
              FFFF0099E9FF65616BFFE7E7E7FFFEFEFEFF000000FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFF0099E9FF65616BFFFEFEFEFFE7E7E7FF000000FF6383
              A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFF65616BFFE7E7E7FF000000FFAADF
              FFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADFFFFF65616BFF6561
              6BFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF6561
              6BFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADF
              FFFFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
              00FFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
              A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
              FF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
              FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF000000FFAADFFFFFAADF
              FFFF000000FFAADFFFFFAADFFFFFAADFFFFF000000FFAADFFFFFAADFFFFF0000
              00FF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383
              A5FF000000FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
              00FF000000FF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
              A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00}
          end
          object btn_excel3: TRzBitBtn
            Left = 105
            Top = 12
            Width = 97
            Height = 26
            Caption = 'excel'
            Color = clCream
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            HotTrack = True
            ParentFont = False
            TabOrder = 1
            OnClick = btn_excel3Click
            Glyph.Data = {
              46050000424D4605000000000000360000002800000012000000120000000100
              20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
              A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
              C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF003C7CFF003C7CFF003C
              7CFF003C7CFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
              65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF003C7CFF3366
              FFFF3399FFFF3366FFFF3366FFFF003C7CFF55BFFFFF55BFFFFF55BFFFFF55BF
              FFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
              FFFF003C7CFF3399FFFF003C7CFF3399FFFF3399FFFF3366FFFF003C7CFF55BF
              FFFF55BFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383
              A5FF55BFFFFF55BFFFFF003C7CFFCCCCFFFF003C7CFFCCCCFFFF3399FFFF3366
              FFFF003C7CFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FFFFFF
              FF00FFFFFF006383A5FF55BFFFFF000079FF000079FF3399FFFFCCCCFFFF003C
              7CFFCCCCFFFF3399FFFF3366FFFF003C7CFF000079FF000079FF55BFFFFF55BF
              FFFF6383A5FFFFFFFF006383A5FF55BFFFFFAADFFFFFAADFFFFF000079FF0000
              79FF000079FF000079FF000079FF000079FF000079FF000079FF000079FFAADF
              FFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383
              A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF64565AFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFF64565AFF64565AFFAADFFFFFAADFFFFFAADFFFFF55BF
              FFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFF64565AFFFEFEFEFF6456
              5AFF000000FFAADFFFFFAADFFFFF000000FF64565AFFFEFEFEFF64565AFFAADF
              FFFFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFF6456
              5AFFFEFEFEFF000000FF000000FFAADFFFFFAADFFFFF000000FF000000FFFEFE
              FEFF64565AFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
              A5FFAADFFFFF64565AFFFEFEFEFF000000FF000000FFAADFFFFFAADFFFFF0000
              00FF000000FFFEFEFEFF64565AFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
              FF00FFFFFF006383A5FFAADFFFFF64565AFFFEFEFEFF64565AFF000000FFAADF
              FFFFAADFFFFF000000FF64565AFFFEFEFEFF64565AFFAADFFFFF55BFFFFF55BF
              FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF64565AFFFEFEFEFFFEFE
              FEFF64565AFFAADFFFFFAADFFFFF64565AFFFEFEFEFFFEFEFEFF64565AFF55BF
              FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383
              A5FF64565AFF64565AFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF64565AFF6456
              5AFF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
              A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00}
          end
          object btn_search3: TRzBitBtn
            Left = 9
            Top = 12
            Width = 97
            Height = 26
            Caption = #51312'  '#54924
            Color = clCream
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            HotTrack = True
            ParentFont = False
            TabOrder = 2
            OnClick = btn_search3Click
            Glyph.Data = {
              46050000424D4605000000000000360000002800000012000000120000000100
              20000000000010050000130B0000130B00000000000000000000FFFFFFFFFFFF
              FFFF8F8E8CFFE8E8E8FF8F8E8CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00D0D0CEFF53514EFFE1DABEFF858686FFE1DABEFF8F8E8CFFFFFFFF006383
              A5FF605B65FF6383A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3
              C4FFC9C3C4FFC9C3C4FF8F8E8CFFE1DABEFFFEFEFEFFFEFEFEFFE8E8E8FF5351
              4EFF000079FF000079FF55BFFFFF605B65FF0099E9FF55BFFFFF6383A5FF6383
              A5FF605B65FF605B65FF928789FFC9C3C4FFFFFFFF00D0D0CEFF53514EFFD2D4
              D6FF000079FF000079FF003C7CFF6383A5FFAADFFFFFAADFFFFF6383A5FF55BF
              FFFF55BFFFFF55BFFFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFF
              FF00FFFFFF00003C7CFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFF0099E9FF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF006383A5FF003C7CFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF0099E9FFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF55BF
              FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF0099E9FF003C7CFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099
              E9FFAADFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF006383A5FF0099E9FF0099
              E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099
              E9FF0099E9FF0099E9FFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
              A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383
              A5FFFFFFFF006383A5FFAADFFFFF948B8EFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFF948B8EFF948B8EFFAADFFFFFAADFFFFFAADFFFFF55BF
              FFFF55BFFFFF6383A5FFFFFFFF006383A5FFAADFFFFF000000FF000000FF948B
              8EFFAADFFFFFAADFFFFF948B8EFF000000FF000000FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383A5FFAADFFFFFAADF
              FFFFAADFFFFF000000FFAADFFFFFAADFFFFF000000FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFF
              FF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
              FF00FFFFFF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
              FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00000000FF948B8EFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFF948B8EFF000000FFAADFFFFFAADFFFFFAADF
              FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00000000FF000000FFAADFFFFFAADFFFFF000000FF000000FFAADFFFFFAADF
              FFFFAADFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383
              A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00}
          end
        end
        object Panel8: TPanel
          Left = 9
          Top = 0
          Width = 107
          Height = 19
          BevelOuter = bvNone
          Caption = #51312#54924#51312#44148
          Color = clNavy
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
        object GroupBox13: TGroupBox
          Left = 10
          Top = 20
          Width = 432
          Height = 70
          TabOrder = 2
          object Label19: TLabel
            Left = 11
            Top = 18
            Width = 54
            Height = 12
            Caption = #44592'    '#44036
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label23: TLabel
            Left = 224
            Top = 18
            Width = 8
            Height = 13
            Caption = '~'
          end
          object Label16: TLabel
            Left = 11
            Top = 47
            Width = 59
            Height = 12
            Caption = #49324#48264'/'#49457#47749
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DTP13: TDateTimePicker
            Left = 76
            Top = 15
            Width = 97
            Height = 21
            Date = 38139.492979745400000000
            Time = 38139.492979745400000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 0
          end
          object DTP23: TDateTimePicker
            Left = 236
            Top = 15
            Width = 97
            Height = 21
            Date = 38139.493113310200000000
            Time = 38139.493113310200000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 1
            OnExit = DTP2Exit
          end
          object MaskEditANF3: TMaskEdit
            Left = 174
            Top = 14
            Width = 47
            Height = 21
            Enabled = False
            EditMask = '!90:00;1;_'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 2
            Text = '  :  '
          end
          object MaskEditANT3: TMaskEdit
            Left = 335
            Top = 14
            Width = 47
            Height = 21
            Enabled = False
            EditMask = '!90:00;1;_'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 3
            Text = '  :  '
          end
          object ed_id3: TEdit
            Left = 75
            Top = 43
            Width = 73
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 4
            OnExit = ed_id3Exit
            OnKeyPress = ed_id3KeyPress
          end
          object ed_NM3: TEdit
            Left = 149
            Top = 43
            Width = 78
            Height = 21
            ImeName = 'Microsoft Office IME 2007'
            ReadOnly = True
            TabOrder = 5
          end
        end
      end
      object StringGrid3: TAdvColumnGrid
        Left = 0
        Top = 122
        Width = 1221
        Height = 521
        Cursor = crDefault
        Align = alClient
        ColCount = 14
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
        TabOrder = 1
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #49692#48264
          #49324#48264
          #49457#47749
          #44208#44540#51068#49688
          #51221#49345#52636#44540#51068#49688
          #51648#44033#51068#49688
          #52636#44540#48120#52376#47532#51068#49688
          #51221#49345#53748#44540#51068#49688
          #51312#44592#53748#44540#51068#49688
          #53748#44540#48120#52376#47532#51068#49688
          #51452#47568#51068#49688
          #44592#53440
          #51204#52404#51068#49688'('#52636#44540#44592#51456')'
          #51204#52404#51068#49688'('#53748#44540#44592#51456')')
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
            Alignment = taRightJustify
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
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #49692#48264
            HeaderAlignment = taLeftJustify
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -13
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
            ReadOnly = False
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
            ComboItems.Strings = (
              'Y'
              'N')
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
            Header = #49324#48264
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
            PrintFont.Height = -11
            PrintFont.Name = 'Tahoma'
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
            Header = #49457#47749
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
            Width = 70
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #44208#44540#51068#49688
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
            Width = 79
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51221#49345#52636#44540#51068#49688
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
            Width = 90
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51648#44033#51068#49688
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
            Width = 77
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #52636#44540#48120#52376#47532#51068#49688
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
            Width = 115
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51221#49345#53748#44540#51068#49688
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
            Width = 90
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51312#44592#53748#44540#51068#49688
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
            Width = 90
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #53748#44540#48120#52376#47532#51068#49688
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
            Width = 98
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
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51452#47568#51068#49688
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
            Width = 73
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
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #44592#53440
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
            Width = 53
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51204#52404#51068#49688'('#52636#44540#44592#51456')'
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
            Width = 131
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
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51204#52404#51068#49688'('#53748#44540#44592#51456')'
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
            Width = 130
          end>
        ColWidths = (
          40
          70
          70
          79
          90
          77
          115
          90
          90
          98
          73
          53
          131
          130)
        object Panel9: TPanel
          Left = 287
          Top = 139
          Width = 253
          Height = 56
          BevelInner = bvLowered
          BevelWidth = 2
          Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
          Color = 8421631
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          Visible = False
          object Animate6: TAnimate
            Left = 17
            Top = 5
            Width = 272
            Height = 60
            Active = True
            CommonAVI = aviFindComputer
            StopFrame = 1
          end
        end
        object pl_Wait23: TPanel
          Left = 287
          Top = 139
          Width = 253
          Height = 56
          BevelInner = bvLowered
          BevelWidth = 2
          Caption = #51089#50629' '#51473' '#51077#45768#45796'...'
          Color = 8421631
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          Visible = False
          object Animate7: TAnimate
            Left = 17
            Top = 5
            Width = 272
            Height = 60
            Active = True
            CommonAVI = aviFindComputer
            StopFrame = 1
          end
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = #50641#49472#54868#51068'|*.xls'
    Left = 90
    Top = 448
  end
  object AQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 123
    Top = 448
  end
  object BQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 155
    Top = 448
  end
end
