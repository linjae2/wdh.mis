object Form1: TForm1
  Left = 103
  Top = 151
  Width = 773
  Height = 464
  Caption = #49548#49828#44288#47532'2'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter6: TSplitter
    Left = 195
    Top = 41
    Height = 396
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 765
    Height = 41
    Align = alTop
    TabOrder = 0
  end
  object Panel8: TPanel
    Left = 198
    Top = 41
    Width = 567
    Height = 396
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    Caption = 'Panel8'
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 6
      Top = 6
      Width = 555
      Height = 384
      ActivePage = TabSheet4
      Align = alClient
      Style = tsFlatButtons
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = #49548#49828#54028#51068
        object Panel9: TPanel
          Left = 0
          Top = 0
          Width = 547
          Height = 354
          Align = alClient
          BevelInner = bvLowered
          BorderWidth = 4
          Caption = 'Panel8'
          TabOrder = 0
          object Panel18: TPanel
            Left = 6
            Top = 6
            Width = 535
            Height = 41
            Align = alTop
            BorderWidth = 10
            TabOrder = 0
            object Label1: TLabel
              Left = 11
              Top = 11
              Width = 513
              Height = 19
              Align = alClient
              Caption = 'D:\nilriri\My Project\'#53076#46300#44288#47532
            end
          end
          object LsFilelistView281: TLsFilelistView28
            Left = 6
            Top = 47
            Width = 535
            Height = 301
            ColWidth_Mod = 125
            TimeFormat = tfLongFormat
            Directory = 'Drives'
            DirTreeCombo = LsDirTreeCombo281
            DirTree = LsDirTree211
            DblClickToOpen = False
            FileType = [ftReadOnly, ftHidden, ftSystem, ftArchive]
            Mask = '*.*'
            PopUpMenuEnabled = False
            About = 'Version 2.8.6.0'
            Align = alClient
            BorderStyle = bsNone
            Items.Data = {
              BF0000000200000004000000FFFFFFFFFFFFFFFF060000000000000013202843
              3A292020B7CEC4C320B5F0BDBAC5A9200A4669786564204469736B0933362C37
              3033204D6208362C313438204D620003433A5C0364727604000000FFFFFFFFFF
              FFFFFF0600000000000000132028443A292020B7CEC4C320B5F0BDBAC5A9200A
              4669786564204469736B0934312C343433204D620932382C363934204D620003
              443A5C03647276FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            ParentColor = False
            ReadOnly = True
            TabOrder = 1
            TabStop = True
            OnDblClick = LsFilelistView281DblClick
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = #49548#49828#53076#46300
        ImageIndex = 1
        object Panel16: TPanel
          Left = 0
          Top = 0
          Width = 547
          Height = 354
          Align = alClient
          BevelInner = bvLowered
          BorderWidth = 4
          Caption = 'Panel8'
          TabOrder = 0
          object Panel17: TPanel
            Left = 6
            Top = 6
            Width = 535
            Height = 41
            Align = alTop
            Caption = 'Source Code'
            TabOrder = 0
          end
          object SynMemo1: TSynMemo
            Left = 6
            Top = 47
            Width = 535
            Height = 301
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Courier New'
            Font.Style = []
            TabOrder = 1
            BorderStyle = bsNone
            Gutter.AutoSize = True
            Gutter.Font.Charset = DEFAULT_CHARSET
            Gutter.Font.Color = clWindowText
            Gutter.Font.Height = -11
            Gutter.Font.Name = 'Courier New'
            Gutter.Font.Style = []
            Gutter.ShowLineNumbers = True
            Gutter.Gradient = True
            Highlighter = SynPasSyn1
          end
        end
      end
      object TabSheet3: TTabSheet
        Caption = #49548#49828#48516#49437
        ImageIndex = 2
        object Splitter2: TSplitter
          Left = 250
          Top = 0
          Height = 354
        end
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 250
          Height = 354
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 0
          object Splitter3: TSplitter
            Left = 0
            Top = 211
            Width = 250
            Height = 4
            Cursor = crVSplit
            Align = alBottom
          end
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 250
            Height = 211
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 0
            object Panel7: TPanel
              Left = 6
              Top = 6
              Width = 238
              Height = 41
              Align = alTop
              Caption = 'Procedure'
              TabOrder = 0
            end
            object ListBox1: TListBox
              Left = 6
              Top = 47
              Width = 238
              Height = 158
              Align = alClient
              BorderStyle = bsNone
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              TabOrder = 1
              OnDblClick = ListBox1DblClick
            end
          end
          object Panel4: TPanel
            Left = 0
            Top = 215
            Width = 250
            Height = 139
            Align = alBottom
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            object ListBox3: TListBox
              Left = 6
              Top = 47
              Width = 238
              Height = 86
              Align = alClient
              BorderStyle = bsNone
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ItemHeight = 12
              TabOrder = 0
              OnDblClick = ListBox1DblClick
            end
            object Panel6: TPanel
              Left = 6
              Top = 6
              Width = 238
              Height = 41
              Align = alTop
              Caption = 'Function'
              TabOrder = 1
            end
          end
        end
        object Panel3: TPanel
          Left = 253
          Top = 0
          Width = 294
          Height = 354
          Align = alClient
          BevelInner = bvLowered
          BorderWidth = 4
          TabOrder = 1
          object Splitter4: TSplitter
            Left = 6
            Top = 218
            Width = 282
            Height = 4
            Cursor = crVSplit
            Align = alTop
          end
          object StringGrid1: TStringGrid
            Left = 6
            Top = 47
            Width = 282
            Height = 171
            Align = alTop
            BorderStyle = bsNone
            ColCount = 6
            DefaultColWidth = 30
            RowCount = 15
            Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing]
            TabOrder = 0
            ColWidths = (
              30
              35
              137
              75
              74
              102)
            RowHeights = (
              24
              24
              24
              24
              24
              24
              24
              24
              24
              24
              24
              24
              24
              24
              24)
          end
          object Panel10: TPanel
            Left = 6
            Top = 6
            Width = 282
            Height = 41
            Align = alTop
            Caption = 'Argument List'
            TabOrder = 1
          end
          object Panel11: TPanel
            Left = 6
            Top = 222
            Width = 282
            Height = 126
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            Caption = 'Procedure & Function Body'
            TabOrder = 2
            object Memo2: TMemo
              Left = 6
              Top = 47
              Width = 270
              Height = 73
              Align = alClient
              BorderStyle = bsNone
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              ScrollBars = ssBoth
              TabOrder = 0
              WordWrap = False
            end
            object Panel12: TPanel
              Left = 6
              Top = 6
              Width = 270
              Height = 41
              Align = alTop
              Caption = 'Procedure & Function Body'
              TabOrder = 1
              object Memo3: TMemo
                Left = 65
                Top = 104
                Width = 555
                Height = 266
                BorderStyle = bsNone
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                Lines.Strings = (
                  'Memo2')
                ScrollBars = ssBoth
                TabOrder = 0
                WordWrap = False
              end
            end
          end
        end
      end
      object TabSheet4: TTabSheet
        Caption = #44208#44284#47785#47197
        ImageIndex = 3
        object Panel15: TPanel
          Left = 0
          Top = 0
          Width = 547
          Height = 354
          Align = alClient
          BevelInner = bvLowered
          BorderWidth = 4
          TabOrder = 0
          object StringGrid2: TStringGrid
            Left = 6
            Top = 6
            Width = 535
            Height = 342
            Align = alClient
            BorderStyle = bsNone
            DefaultColWidth = 30
            RowCount = 2
            Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSizing, goColSizing]
            TabOrder = 0
            ColWidths = (
              30
              115
              137
              211
              425)
            RowHeights = (
              24
              24)
          end
        end
      end
    end
  end
  object Panel13: TPanel
    Left = 0
    Top = 41
    Width = 195
    Height = 396
    Align = alLeft
    BevelInner = bvLowered
    BorderWidth = 4
    Caption = 'Panel8'
    TabOrder = 2
    object Panel14: TPanel
      Left = 6
      Top = 6
      Width = 183
      Height = 31
      Align = alTop
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 0
      object LsDirTreeCombo281: TLsDirTreeCombo28
        Left = 6
        Top = 6
        Width = 171
        Height = 19
        FileList = LsFilelistView281
        About = 'Version 2.8.6.0'
        Align = alClient
        BorderStyle = bsNone
        Glyph.Data = {
          62010000424D620100000000000042000000280000000C0000000C0000000100
          1000030000002001000000000000000000000000000000000000007C0000E003
          00001F0000001863186318631863186318631863186318631863186318631863
          1863186318631863186318631863186318631863186318631863186318631863
          1863186318631863186318631863186318631863186318631863186318631863
          1863186318631863186318631863186300001863186318631863186318631863
          1863186318630000000000001863186318631863186318631863186300000000
          0000000000001863186318631863186318630000000000000000000000000000
          1863186318631863186318631863186318631863186318631863186318631863
          1863186318631863186318631863186318631863186318631863186318631863
          1863186318631863186318631863186318631863186318631863186318631863
          186318631863}
        ReadOnly = True
        TabOrder = 0
        TreeHeight = 240
      end
    end
    object LsDirTree211: TLsDirTree21
      Left = 6
      Top = 37
      Width = 183
      Height = 353
      FileList = LsFilelistView281
      About = 'Version 2.1.6.0'
      Align = alClient
      BorderStyle = bsNone
      Ctl3D = False
      HideSelection = False
      Indent = 19
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 1
      TabStop = True
    end
  end
  object SynPasSyn1: TSynPasSyn
    AsmAttri.Background = clWindow
    AsmAttri.Foreground = clOlive
    CommentAttri.Background = clWindow
    CommentAttri.Foreground = clGreen
    DirectiveAttri.Background = clWindow
    DirectiveAttri.Foreground = clGreen
    KeyAttri.Foreground = 10485760
    FloatAttri.Background = clWindow
    HexAttri.Background = clWindow
    StringAttri.Foreground = 4194432
    CharAttri.Background = clWindow
    CharAttri.Foreground = clMaroon
    Left = 380
    Top = 179
  end
end
