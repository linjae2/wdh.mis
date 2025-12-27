object GB9020S: TGB9020S
  Left = 208
  Top = 208
  BorderStyle = bsSingle
  Caption = 'GB9020S-'#51064#49324#50672#50900#52264' '#51088#47308' '#51060#44288' '#48143' '#44288#47532
  ClientHeight = 623
  ClientWidth = 969
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pn_Progress: TPanel
    Left = 64
    Top = 369
    Width = 386
    Height = 161
    BevelInner = bvLowered
    Color = clSilver
    TabOrder = 0
    Visible = False
    object lb_Save: TLabel
      Left = 2
      Top = 21
      Width = 382
      Height = 19
      Align = alTop
      Alignment = taCenter
      Caption = #51312#54924#45236#50857#51012' '#51200#51109' '#51473#51077#45768#45796'....'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -19
      Font.Name = #44060#49457#52404
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object lb_Sort: TLabel
      Left = 2
      Top = 2
      Width = 382
      Height = 19
      Align = alTop
      Alignment = taCenter
      Caption = #51088#47308#47484' '#51221#47148' '#51473#51077#45768#45796'....'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #44060#49457#52404
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object lb_Query: TLabel
      Left = 2
      Top = 40
      Width = 382
      Height = 19
      Align = alTop
      Alignment = taCenter
      Caption = #51088#47308#47484' '#51312#54924' '#51473#51077#45768#45796'....'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #44060#49457#52404
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object ani_Save: TAnimate
      Left = 14
      Top = 70
      Width = 272
      Height = 60
      CommonAVI = aviCopyFile
      StopFrame = 26
      Visible = False
    end
    object ProgressBar1: TProgressBar
      Left = 2
      Top = 143
      Width = 382
      Height = 16
      Align = alBottom
      TabOrder = 1
    end
    object ani_Sort: TAnimate
      Left = 8
      Top = 46
      Width = 48
      Height = 50
      CommonAVI = aviFindFile
      StopFrame = 23
      Visible = False
    end
    object ani_Query: TAnimate
      Left = 52
      Top = 62
      Width = 48
      Height = 50
      CommonAVI = aviFindFile
      StopFrame = 23
      Visible = False
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 969
    Height = 604
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 1
    object TabSheet1: TTabSheet
      Caption = #51064#49324' '#50672#50900#52264' '#51088#47308' '#51060#44288
      object lbx_Error: TListBox
        Left = 0
        Top = 56
        Width = 961
        Height = 520
        Align = alClient
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
      end
      object GroupBox1: TGroupBox
        Left = 0
        Top = 0
        Width = 961
        Height = 56
        Align = alTop
        Caption = #51060#44288' '#52376#47532
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object Label5: TLabel
          Left = 11
          Top = 61
          Width = 245
          Height = 24
          Alignment = taCenter
          AutoSize = False
          Caption = 'PC'#50640' '#51200#51109#49884#53420' '#51089#50629#44208#44284' '#54028#51068#47749
          Color = clTeal
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clAqua
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object Label6: TLabel
          Left = 13
          Top = 27
          Width = 108
          Height = 22
          Alignment = taCenter
          AutoSize = False
          Caption = #51089#50629#45824#49345#45380#46020
          Color = clNavy
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object Label7: TLabel
          Left = 195
          Top = 30
          Width = 17
          Height = 15
          Caption = #45380
        end
        object bbt_Act: TGradRoundBtn
          left = 224
          top = 16
          width = 270
          height = 36
          BeginColor = clWhite
          Caption = #51064#49324' '#50672#50900#52264' '#51088#47308' '#51060#44288' '#51089#50629
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          ImageList = ImageList1
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = bbt_ActClick
        end
        object ed_SaveFile: TEdit
          Left = 260
          Top = 62
          Width = 245
          Height = 21
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          OnKeyPress = ed_SaveFileKeyPress
        end
        object sped_Year1: TSpinEdit
          Left = 127
          Top = 24
          Width = 63
          Height = 26
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          MaxValue = 3000
          MinValue = 1900
          ParentFont = False
          TabOrder = 1
          Value = 1900
        end
        object bbt_Prize: TBitBtn
          Left = 654
          Top = 17
          Width = 196
          Height = 39
          Caption = #51064#49324' '#54252#49345#50672#50900#52264' '#51060#44288
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          Visible = False
          OnClick = bbt_PrizeClick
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
    object TabSheet2: TTabSheet
      Caption = #50672#50900#52264' '#51088#47308#44288#47532
      ImageIndex = 1
      object gbx_9020: TGroupBox
        Left = 9
        Top = 6
        Width = 942
        Height = 73
        TabOrder = 0
        object Label22: TLabel
          Left = 6
          Top = 14
          Width = 112
          Height = 22
          Alignment = taCenter
          AutoSize = False
          Caption = #50672#50900#52264#51648#44553#51068#51088
          Color = clNavy
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object rg_Find_Condition: TRadioGroup
          Left = 280
          Top = 10
          Width = 191
          Height = 58
          Caption = #51312#54924#51312#44148
          Columns = 2
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ItemIndex = 3
          Items.Strings = (
            #44060#51064#48264#54840
            #49457'    '#47749
            #48512'    '#49436
            #51204#52404#51088#47308)
          ParentFont = False
          TabOrder = 0
          OnClick = rg_Find_ConditionClick
        end
        object gbx_Nm: TGroupBox
          Left = 480
          Top = 18
          Width = 201
          Height = 43
          TabOrder = 2
          Visible = False
          object Label3: TLabel
            Left = 9
            Top = 14
            Width = 68
            Height = 19
            Alignment = taCenter
            AutoSize = False
            Caption = #49457'   '#47749
            Color = clNavy
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object ed_Nm: TEdit
            Left = 81
            Top = 13
            Width = 108
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 0
            OnKeyDown = ed_NmKeyDown
          end
        end
        object gbx_Id: TGroupBox
          Left = 480
          Top = 18
          Width = 142
          Height = 43
          TabOrder = 1
          Visible = False
          object lb_Id: TLabel
            Left = 9
            Top = 14
            Width = 68
            Height = 19
            Alignment = taCenter
            AutoSize = False
            Caption = #44060#51064#48264#54840
            Color = clNavy
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object ed_Id: TEdit
            Left = 81
            Top = 13
            Width = 53
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 0
            OnKeyDown = ed_IdKeyDown
          end
        end
        object rg_Jobtype1: TRadioGroup
          Left = 131
          Top = 10
          Width = 135
          Height = 58
          Caption = #45824#49345#51649#51333
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ItemIndex = 0
          Items.Strings = (
            #51068#48152#51649'/'#51204#44277#51032
            #45800#49884#44036#44540#47924#51088)
          ParentFont = False
          TabOrder = 4
          OnClick = rg_Find_ConditionClick
        end
        object dtp_NorestDt: TDateTimePicker
          Left = 6
          Top = 42
          Width = 111
          Height = 21
          Date = 36504.578508449070000000
          Time = 36504.578508449070000000
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 5
        end
        object bbt_Query: TsBitBtn
          Left = 739
          Top = 25
          Width = 97
          Height = 33
          sStyle.GroupIndex = 0
          sStyle.SkinSection = 'TsBitBtn'
          sStyle.Painting.Color = clBtnFace
          sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
          sStyle.HotStyle.HotBackground.Gradient.Data = 
            '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
            ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
          sStyle.HotStyle.HotPainting.Transparency = 0
          Caption = #51312#54924
          OnClick = bbt_QueryClick
          ShowFocus = False
          TabOrder = 6
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
            FF0000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000000000FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF0000FF0000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000000000FF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF0000FF0000000000FFFFFF8484840000000000008484
            84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF
            0000000000848484FFFFFFFFFFFF848484000000FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFC6C6C6C6C6C6C6C6
            C6FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84848484
            8484FFFFFFFFFFFFFFFFFFFFFFFFC6C6C6C6C6C6848484848484000084FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFC6C6C6FFFFFF0000000000FF000084FFFFFFFFFFFFFFFFFFFFFFFF000000FF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC6C6C6FFFFFF0000000000FF0000FF
            000084FFFFFFFFFFFFFFFFFF848484848484FFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF8484848484840000FFFFFFFF0000FF000084FFFFFFFFFFFFFFFFFF00
            0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF0000FFFFFFFF
            FFFFFF0000FF000084FFFFFFFFFFFFFFFFFF000000848484FFFFFFFFFFFF8484
            84000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF000084FFFFFFFF
            FFFFFFFFFF848484000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFF0000FF000084FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          Layout = blGlyphLeft
          Spacing = 3
        end
        object bbt_Exit: TsBitBtn
          Left = 837
          Top = 25
          Width = 97
          Height = 33
          sStyle.GroupIndex = 0
          sStyle.SkinSection = 'TsBitBtn'
          sStyle.Painting.Color = clBtnFace
          sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
          sStyle.HotStyle.HotBackground.Gradient.Data = 
            '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
            ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
          sStyle.HotStyle.HotPainting.Transparency = 0
          OnClick = bbt_ExitClick
          ShowFocus = False
          TabOrder = 7
          Glyph.Data = {
            B6150000424DB615000000000000B60000002800000038000000200000000100
            1800000000000015000000000000000000001000000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000C0C0C000000000
            0000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF000000
            00C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000000000000000000000000000
            000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000
            000000FFFF00000000000000000000000000000000000000000000000000C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0000000FFFF00FFFF00000000808080808080808080000000C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000
            00C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF0000000080808080808080
            8080000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0000000000000000000000000000000000000000000000000C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C000
            0000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF000000
            00808080808080808080000000C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0
            C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000
            FFFF00FFFF00000000808080808080808080000000C0C0C0C0C0C00000000000
            00C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0000000C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0000000FFFF00FFFF00000000808080808080808080000000C0C0C0
            000000000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C00000000000
            00000000000000000000000000000000C0C0C0000000C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0000000C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF0000000080808080808080
            8080000000C0C0C0C0C0C0000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C000
            0000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF000000
            00808080808080808080000000C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000
            00C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000
            000000000000808080808080808080808080000000C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0000000C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0000000000000808080808080808080808080808080000000C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000000000
            00000000000000000000000000C0C0C0C0C0C0000000C0C0C0C0C0C0C0C0C000
            0000000000000000000000000000000000C0C0C0C0C0C0000000C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000000000000000000000
            0000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0}
          Layout = blGlyphLeft
          Spacing = 3
        end
        object gbx_Dept: TGroupBox
          Left = 480
          Top = 18
          Width = 257
          Height = 43
          TabOrder = 3
          Visible = False
          object Label4: TLabel
            Left = 9
            Top = 14
            Width = 68
            Height = 19
            Alignment = taCenter
            AutoSize = False
            Caption = #48512' '#49436' '#47749
            Color = clNavy
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
          end
          object cbx_CostNm: TComboBox
            Left = 78
            Top = 13
            Width = 172
            Height = 21
            ImeMode = imSHanguel
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 0
            TabOrder = 0
            OnKeyPress = cbx_CostNmKeyPress
          end
        end
      end
      object DBGridEH1: TDBGridEH
        Left = 0
        Top = 82
        Width = 952
        Height = 370
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnKeyPress = DBGridEH1KeyPress
        FooterRowCount = 0
        FrozenCols = 3
        TitleHeight = 0
        TitleLines = 0
        RowsHeight = 0
        RowLines = 0
        DrawMemoText = False
        Columns = <
          item
            FieldName = 'ID'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'SSN'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'Lu_JobNm'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'Lu_PosrkNm'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'Lu_CostUntNm'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'CMVAC_OCCR'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'YMVAC_OCCR'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'YRVAC_PYDY'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'YMVAC_USE'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            FieldName = 'YMVAC_PYDY'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'PY_T_SUM'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'NOREST_ALW'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end
          item
            Color = clSilver
            FieldName = 'NETINCOM'
            Title.Alignment = taCenter
            Title.TitleButton = False
            Title.SortMarker = smNoneEh
            Title.EndEllipsis = False
            AlwaysShowEditButton = False
            EndEllipsis = False
            DropDownWidth = 0
            AutoDropDown = False
          end>
      end
      object gbx_3301B: TGroupBox
        Left = 2
        Top = 504
        Width = 578
        Height = 72
        Caption = #52636#47141#49692' '#49440#53469
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        object Label8: TLabel
          Left = 244
          Top = 47
          Width = 126
          Height = 13
          Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label11: TLabel
          Left = 74
          Top = 45
          Width = 14
          Height = 13
          Caption = #65291
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label12: TLabel
          Left = 152
          Top = 45
          Width = 14
          Height = 13
          Caption = #65291
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object cbx_Jobtype_Cd: TCheckBox
          Left = 12
          Top = 20
          Width = 80
          Height = 17
          Hint = 'JOBTYPE_CD'
          Caption = #51649'    '#51333
          Checked = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          State = cbChecked
          TabOrder = 0
          OnClick = cbx_Jobtype_CdClick
        end
        object cbx_Nm: TCheckBox
          Left = 98
          Top = 20
          Width = 80
          Height = 17
          Hint = 'NM'
          Caption = #49457'    '#47749
          Checked = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          State = cbChecked
          TabOrder = 1
          OnClick = cbx_Jobtype_CdClick
        end
        object pn_Seq1: TPanel
          Left = 11
          Top = 43
          Width = 62
          Height = 21
          Hint = 'JOBTYPE_CD'
          BevelInner = bvLowered
          BevelOuter = bvNone
          Caption = #51649'    '#51333
          Color = clBlack
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object pn_Seq2: TPanel
          Left = 89
          Top = 43
          Width = 62
          Height = 21
          Hint = 'NM'
          BevelInner = bvLowered
          BevelOuter = bvNone
          Caption = #49457'    '#47749
          Color = clBlack
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object pn_Seq3: TPanel
          Left = 167
          Top = 43
          Width = 62
          Height = 21
          BevelInner = bvLowered
          BevelOuter = bvNone
          Color = clBlack
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 4
        end
        object cbx_New_Pystep: TCheckBox
          Left = 189
          Top = 20
          Width = 80
          Height = 17
          Hint = 'NEW_PYSTEP'
          Caption = #54840'    '#48393
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          OnClick = cbx_Jobtype_CdClick
        end
        object cbx_Ssn: TCheckBox
          Left = 280
          Top = 20
          Width = 80
          Height = 17
          Hint = 'SSN'
          Caption = #51452#48124#48264#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 6
          OnClick = cbx_Jobtype_CdClick
        end
        object bbt_Cancel: TsBitBtn
          Left = 370
          Top = 24
          Width = 101
          Height = 32
          sStyle.GroupIndex = 0
          sStyle.SkinSection = 'TsBitBtn'
          sStyle.Painting.Color = clBtnFace
          sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
          sStyle.HotStyle.HotBackground.Gradient.Data = 
            '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
            ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
          sStyle.HotStyle.HotPainting.Transparency = 0
          Caption = #49440#53469#52712#49548
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Margin = 2
          ParentFont = False
          OnClick = bbt_CancelClick
          ShowFocus = False
          TabOrder = 7
          ImageIndex = 2
          Glyph.Data = {
            4E080000424D4E08000000000000B60000002800000024000000120000000100
            1800000000009807000000000000000000001000000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00008080008080
            0080800080800080800080808000008000008000008000008000008000000080
            80008080008080008080008080008080008080008080008080008080008080FF
            FFFF808080808080808080808080808080808080008080FFFFFF008080008080
            0080800080800080800080008000000080800080808000000080000080000080
            0000800000800000800080000080000000808000808000808000808000808080
            8080808080FFFFFF008080808080008080008080008080008080008080008080
            808080808080FFFFFF0080800080800080800080800080000080008000008000
            0000800000800000800000800000800000800000800000800000800080000000
            8080008080008080008080808080FFFFFF808080808080008080008080FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFF008080008080808080FFFFFF0080800080800080
            8000800000800000800000800000800000800000FF0000FF0000FF0000FF0000
            FF00008000008000008000800000008080008080008080808080FFFFFF008080
            008080008080FFFFFF808080808080808080808080808080FFFFFF0080800080
            80808080FFFFFF00808000808000800000800000800000800000800000FF0000
            808000808000808000808000808000FF00008000008000008000800000008080
            008080808080FFFFFF008080008080FFFFFF8080800080800080800080800080
            80008080808080FFFFFF008080008080808080FFFFFF00808000800000800000
            800000800000800000808000808000808000808000808000808000808000FF00
            008000008000800000008080008080808080FFFFFF0080800080808080800080
            80008080008080008080008080008080008080808080FFFFFF008080808080FF
            FFFF008080008000008000008000008000008000008000008080008080008080
            00808000808000808000FF00800000800000800000008080008080808080FFFF
            FFFFFFFFFFFFFFFFFFFF808080FFFFFF00808000808000808000808000808080
            808080808080808080808000808000808000FF0000FF0000FF0000FF0000FF00
            00FF0000FF000080800080800080800080800080800080800080800080800080
            8000808000808080808080808080808080808080808080808080808000808000
            8080008080008080008080008080008080008080008080008080008080008080
            0080800080800080800080800080800080800080800080800080800080800080
            8000808000808000808000808000808000808000808000808000808000808000
            8080008080008080008080008080008080008080FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFF0080800080800080800080800080800080800080800080800080
            8000808000808000808080000080000080000080000080000080000000808000
            8080FFFFFFFFFFFFFFFFFFFFFFFF008080008080008080008080008080008080
            80808080808080808080808080808080808000808000FF008000008000008000
            0000808000808000808000808000808000808000FF0000800000800000800000
            8000008000800000008080808080808080808080808080FFFFFF008080008080
            008080008080008080808080FFFFFF0080800080800080800080808080800080
            8000FF0000800000800080000000808000808000808000808000808000808000
            808000FF00008000008000008000008000800000008080808080FFFFFF008080
            808080FFFFFF0080800080800080800080800080800080808080800080800080
            8000808000808080808000808000808000FF0000800000800080000000808000
            8080008080008080008080800000800000008000008000008000008000800000
            008080008080808080008080008080808080FFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FF80808080808000808000808000808000808080808000808000808000FF0000
            8000008000008000800000800000800000800000800000008000008000008000
            008000008000008000800000008080008080808080FFFFFF0080800080808080
            80808080808080808080808080008080008080008080FFFFFFFFFFFF00808080
            808000808000808000808000FF00008000008000008000008000008000008000
            00800000800000800000800000FF0000FF000080008000000080800080800080
            80808080FFFFFFFFFFFF008080008080008080008080008080008080FFFFFFFF
            FFFF808080808080FFFFFF80808000808000808000808000808000FF0000FF00
            00800000800000800000800000800000800000FF0000FF0000808000808000FF
            00008080008080008080008080008080808080808080FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFF808080808080008080008080808080008080008080008080
            00808000808000808000808000FF0000FF0000FF0000FF0000FF0000FF000080
            8000808000808000808000808000808000808000808000808000808000808000
            8080808080808080808080808080808080808080008080008080008080008080
            0080800080800080800080800080800080800080800080800080800080800080
            8000808000808000808000808000808000808000808000808000808000808000
            8080008080008080008080008080008080008080008080008080008080008080
            008080008080008080008080008080008080}
          Layout = blGlyphLeft
          NumGlyphs = 2
          Spacing = 3
        end
        object bbt_Preview: TsBitBtn
          Left = 473
          Top = 24
          Width = 101
          Height = 32
          sStyle.GroupIndex = 0
          sStyle.SkinSection = 'TsBitBtn'
          sStyle.Painting.Color = clBtnFace
          sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
          sStyle.HotStyle.HotBackground.Gradient.Data = 
            '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
            ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
          sStyle.HotStyle.HotPainting.Transparency = 0
          Caption = #48120#47532#48372#44592
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          OnClick = bbt_PreviewClick
          ShowFocus = False
          TabOrder = 8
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
          Layout = blGlyphLeft
          Spacing = 3
        end
      end
      object GroupBox2: TGroupBox
        Left = 2
        Top = 459
        Width = 949
        Height = 43
        Caption = #49884#44036' '#54633#44228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        object Label9: TLabel
          Left = 211
          Top = 16
          Width = 80
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #45572#51652#51068#49688
          Color = clLime
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object Label13: TLabel
          Left = 34
          Top = 16
          Width = 80
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #48372#51316#51068#49688
          Color = clLime
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object Label15: TLabel
          Left = 563
          Top = 16
          Width = 80
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #49324#50857#51068#49688
          Color = clLime
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object Label19: TLabel
          Left = 739
          Top = 16
          Width = 80
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #51648#44553#51068#49688
          Color = clLime
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object Label20: TLabel
          Left = 388
          Top = 16
          Width = 80
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #50672#52264#51068#49688
          Color = clLime
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Layout = tlCenter
        end
        object st_YMVAC_OCCR: TStaticText
          Left = 293
          Top = 16
          Width = 91
          Height = 18
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object st_CMVAC_OCCR: TStaticText
          Left = 115
          Top = 17
          Width = 91
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object st_YMVAC_USE: TStaticText
          Left = 645
          Top = 17
          Width = 91
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object st_YMVAC_PYDY: TStaticText
          Left = 821
          Top = 17
          Width = 91
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object st_YRVAC_PYDY: TStaticText
          Left = 470
          Top = 17
          Width = 91
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = clWhite
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
      end
      object BitBtn1: TsBitBtn
        Left = 581
        Top = 526
        Width = 103
        Height = 34
        sStyle.GroupIndex = 0
        sStyle.SkinSection = 'TsBitBtn'
        sStyle.Painting.Color = clBtnFace
        sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
        sStyle.HotStyle.HotBackground.Gradient.Data = 
          '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
          ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
        sStyle.HotStyle.HotPainting.Transparency = 0
        Caption = 'Excel'#48320#54872
        OnClick = BitBtn1Click
        ShowFocus = False
        TabOrder = 4
        Glyph.Data = {
          56080000424D560800000000000036000000280000001A0000001A0000000100
          1800000000002008000000000000000000000000000000000000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000FF0000FF
          7F7F007F7F007F7F007F7F007F7F007F7F00BFBFBFBFBFBF0000BFBFBFBFBFBF
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F7F7F7F7FBFBFBF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFFFFF007F7F007F7F007F7F007F
          7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000FF0000FF0000FF
          0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFFFFF007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F
          00BFBFBF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF007F7F007F
          7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF000000FF0000FF
          FFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F
          00FFFF00FFFF00FFFF000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFF
          FF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFFFFBFBFBF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F
          7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F007F7F7F
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          FFBFBFBF7F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F007F7F007F7F00
          7F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBF
          BFBFBFBFFFFF007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF007F7F007F7F00
          7F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBF0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000}
        Layout = blGlyphLeft
        Spacing = 3
      end
      object bbt_Insert: TsBitBtn
        Left = 685
        Top = 526
        Width = 89
        Height = 34
        sStyle.GroupIndex = 0
        sStyle.SkinSection = 'TsBitBtn'
        sStyle.Painting.Color = clBtnFace
        sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
        sStyle.HotStyle.HotBackground.Gradient.Data = 
          '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
          ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
        sStyle.HotStyle.HotPainting.Transparency = 0
        Caption = #49888#44508
        OnClick = bbt_InsertClick
        ShowFocus = False
        TabOrder = 5
        Glyph.Data = {
          B6060000424DB606000000000000B60000002800000020000000100000000100
          1800000000000006000000000000000000001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00800080800080
          8000808000808000808000808000808000808000808000808000808000808000
          80800080800080800080800080800080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF800080FFFFFF8000808000808000807F7F7F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F8000800000
          008000808000808000808000807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F7F7F7F7F7F7F7F7F8000807F7F7FFFFFFF800080800080800080800080
          8000808000808000808000808000808000808000808000808000808000800000
          0080008080008080008080008080008080008080008080008080008080008080
          0080FFFFFFFFFFFF8000808000807F7F7F800080FFFFFF800080800080800080
          8000808000808000808000808000800000000000008000808000800000000080
          800000008000808000808000808000808000808000808000808000808000807F
          7F7F7F7F7F800080FFFFFF7F7F7FFFFFFF7F7F7FFFFFFF800080800080800080
          800080800080800080800080000000FFFFFF00FFFF0000000000000000000000
          000000008000808000808000808000808000808000808000808000807F7F7F80
          00808000807F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF800080800080800080
          800080800080800080000000FFFFFF00FFFF00000000FFFFFFFFFF000000FFFF
          FF0000008000808000808000808000808000808000808000807F7F7F80008080
          00807F7F7F8000808000807F7F7F8000807F7F7FFFFFFF800080800080800080
          800080800080000000FFFFFF00FFFFFFFFFF00FFFFFFFFFF000000FFFFFF00FF
          FF0000008000808000808000808000808000808000807F7F7FFFFFFF80008080
          00808000808000807F7F7F8000808000807F7F7FFFFFFF800080800080800080
          80008080008000000000FFFFFFFFFF00FFFFFFFFFF000000FFFFFF00FFFF0000
          000000008000808000808000808000808000808000807F7F7FFFFFFF80008080
          00808000807F7F7F8000808000807F7F7F7F7F7FFFFFFF800080800080800080
          800080000000000000FFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFF0000000080
          800000008000808000808000808000808000807F7F7F7F7F7FFFFFFF80008080
          00808000808000808000807F7F7FFFFFFF7F7F7FFFFFFF800080800080800080
          000000FFFF0000000000FFFFFFFFFF00FFFFFFFFFF00FFFF0000000000000080
          800000008000808000808000808000807F7F7F8000807F7F7F800080FFFFFF80
          00808000808000807F7F7F7F7F7FFFFFFF7F7F7FFFFFFF800080800080000000
          FFFF00FFFF00FFFF0000000000FFFFFFFFFF00FFFF00000000FFFF0000000080
          800000008000808000808000807F7F7FFFFFFFFFFFFF8000807F7F7F800080FF
          FFFF8000807F7F7F8000807F7F7FFFFFFF7F7F7FFFFFFF800080000000000000
          000000FFFF00FFFF00FFFF0000000000FFFFFFFFFF00FFFFFFFFFF0000000080
          800000008000808000807F7F7F7F7F7F7F7F7FFFFFFFFFFFFF8000807F7F7F80
          0080FFFFFFFFFFFFFFFFFF7F7F7FFFFFFF7F7F7FFFFFFF800080000000000000
          000000000000FFFF00FFFF00FFFF000000000000000000000000000000000080
          800000008000808000807F7F7F7F7F7F7F7F7F7F7F7FFFFFFFFFFFFF8000807F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF7F7F7FFFFFFF800080000000000000
          000000000000000000FFFF0000000080008080008080008080008000FFFF00FF
          FF0000008000808000807F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF7F7F7F80
          00808000808000808000807F7F7F7F7F7F7F7F7FFFFFFF800080800080000000
          0000000000000000000000008000808000808000808000808000800000000080
          800000008000808000808000807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F80008080
          00808000808000808000807F7F7FFFFFFF7F7F7FFFFFFF800080800080800080
          0000000000000000008000808000808000808000808000808000800000FF0000
          FF0000FF8000808000808000808000807F7F7F7F7F7F7F7F7F80008080008080
          00808000808000808000807F7F7F7F7F7F7F7F7F800080800080}
        Layout = blGlyphLeft
        NumGlyphs = 2
        Spacing = 3
      end
      object bbt_Delete: TsBitBtn
        Left = 775
        Top = 526
        Width = 89
        Height = 34
        sStyle.GroupIndex = 0
        sStyle.SkinSection = 'TsBitBtn'
        sStyle.Painting.Color = clBtnFace
        sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
        sStyle.HotStyle.HotBackground.Gradient.Data = 
          '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
          ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
        sStyle.HotStyle.HotPainting.Transparency = 0
        Caption = #49325#51228
        OnClick = bbt_DeleteClick
        ShowFocus = False
        TabOrder = 6
        Glyph.Data = {
          66050000424D6605000000000000B60000002800000014000000140000000100
          180000000000B004000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0000080000080000080C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000000000000000
          00FF0000FF0000FF808080000080000000000000C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFC0C0C0C0C0C00000FFFFFFFF0000
          FF0000FF0000FF808080000080000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0000000FFFFFF000000000000C0C0C00000FF0000FF0000FF
          0000FF0000FF808080000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0000000FFFFFF000000FFFFFF0000FF0000000000FFC0C0C00000FF00
          00FF000000808080000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          000000FFFFFF0000000000000000000000FFFFFFFFC0C0C0C0C0C00000000080
          80800000808080000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
          FFFFC0C0C0C0C0C0C0C0C0C0C0C00000FFFFFFFF00000000FF00008080008080
          800000808080000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFF00000000FF0000FFFF00FF0000808000808000
          0000808080000000C0C0C0C0C0C0C0C0C0C0C0C0000000000000000000000000
          00000000000000000000000000000000FF0000FFFF00FF000000008000008080
          80808080000000C0C0C0C0C0C0C0C0C0000000FF0000FF0000FF0000FF0000FF
          0000FF0000FF0000FF000000000000FF00000000C0C0C000FFFF800000808080
          808080C0C0C0C0C0C0C0C0C00000000000000000000000000000000000000000
          0000000000000000000000000000FFFFC0C0C000FFFF00FFFF800000808080C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C000000000FFFFC0C0C000FFFF00FFFF800000C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C000000000FFFFC0C0C000FFFF00FFFFC0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C000000000FFFFC0C0C000FFFFC0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C000000000FFFFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0}
        Layout = blGlyphLeft
        Spacing = 3
      end
      object bbt_Save: TsBitBtn
        Left = 864
        Top = 526
        Width = 88
        Height = 34
        sStyle.GroupIndex = 0
        sStyle.SkinSection = 'TsBitBtn'
        sStyle.Painting.Color = clBtnFace
        sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
        sStyle.HotStyle.HotBackground.Gradient.Data = 
          '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
          ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
        sStyle.HotStyle.HotPainting.Transparency = 0
        Caption = #51200#51109
        OnClick = bbt_SaveClick
        ShowFocus = False
        TabOrder = 7
        Glyph.Data = {
          B6060000424DB606000000000000B60000002800000020000000100000000100
          1800000000000006000000000000000000001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00008080008080
          0080800080800080800080800080800080800000000000007F7F7F0000007F7F
          7F7F7F7F00000000000000808000808000808000808000808000808000808000
          80807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F008080008080
          008080008080008080008080008080008080000000000000BFBFBF000000BFBF
          BFBFBFBF00000000000000808000808000808000808000808000808000808000
          80807F7F7F7F7F7FFFFFFF7F7F7F0080800080807F7F7F7F7F7F008080008080
          008080008080008080008080008080008080000000000000BFBFBFBFBFBFBFBF
          BFBFBFBF00000000000000808000808000808000808000808000808000808000
          80807F7F7F7F7F7FFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F008080008080
          0080800080800080800080800080800080800000000000000000000000000000
          00000000000000000000008080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F000000FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFF0000007F7F7FFFFFFF00808000808000808000808000808000
          80807F7F7FFFFFFF0080800080800080800080800080807F7F7F000000FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFF0000007F7F7FFFFFFF008080FFFFFFFFFFFF008080FFFFFFFF
          FFFF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F000000FFFFFF
          000000000000FFFFFF000000000000BFBFBF000000FF0000FF0000FF00000000
          FFFF0000FF00000000007F7F7FFFFFFF7F7F7F7F7F7F0080807F7F7F7F7F7F00
          80807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F000000FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000080800000FF0000
          FF0000FF0080800080807F7F7FFFFFFF008080FFFFFFFFFFFFFFFFFFFFFFFF00
          8080FFFFFF7F7F7FFFFFFF7F7F7F7F7F7F7F7F7FFFFFFF008080000000FFFFFF
          000000000000000000000000FFFFFF000000FFFFFF0000000000FF0000FF0000
          FF0000FF0000FF0080807F7F7FFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F0080807F
          7F7F0080807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FFFFFFF000000FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
          FF0000FF0000FF0000FF7F7F7FFFFFFF008080FFFFFFFFFFFF008080FFFFFFFF
          FFFFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F000000FFFFFF
          000000000000FFFFFF0000000000000000000000000000000080800000FF0000
          FF0000FF0080800080807F7F7FFFFFFF7F7F7F7F7F7F0080807F7F7F7F7F7F7F
          7F7F7F7F7F7F7F7F0080807F7F7F7F7F7F7F7F7FFFFFFF008080000000FFFFFF
          FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF0000000080800080800000FF0000
          FF0000FF0080800080807F7F7FFFFFFF008080FFFFFFFFFFFF7F7F7FFFFFFF00
          80807F7F7F0080800080807F7F7F7F7F7F7F7F7FFFFFFF008080000000FFFFFF
          000000BFBFBFFFFFFF000000FFFFFF0000000080800080807F7F7F0000FF0000
          FF0000FF0080800080807F7F7FFFFFFF7F7F7F7F7F7F0080807F7F7FFFFFFF7F
          7F7F008080FFFFFF7F7F7F7F7F7F7F7F7F7F7F7F008080008080000000FFFFFF
          FFFFFFFFFFFFFFFFFF0000000000000080800000FF0000FF0000FF0000FF0000
          FF0080800080800080807F7F7FFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F00
          80807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F008080008080008080000000000000
          0000000000000000000000000080800080800080800080800080800080800080
          800080800080800080807F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F00808000
          8080008080008080008080008080008080008080008080008080}
        Layout = blGlyphLeft
        NumGlyphs = 2
        Spacing = 3
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 604
    Width = 969
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 144
    Top = 264
    Width = 689
    Height = 73
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object Svdlg_File: TSaveDialog
    Filter = 'Txt_File(*.txt,*.TXT)|*.txt|Txt_File(*.txt,*.TXT)|*.TXT'
    InitialDir = 'C:\'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 480
    Top = 68
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 296
    Top = 184
  end
  object DBSL_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'YMVAC_OCCR'
      end
      item
        GroupOperation = goSum
        FieldName = 'YMVAC_USE'
      end
      item
        GroupOperation = goSum
        FieldName = 'YMVAC_PYDY'
      end
      item
        GroupOperation = goSum
        FieldName = 'YRVAC_PYDY'
      end
      item
        GroupOperation = goSum
        FieldName = 'CMVAC_OCCR'
      end>
    DataSet = CDSet1
    SumListChanged = DBSL_ResultSumListChanged
    Left = 359
    Top = 371
  end
  object CDSet_Cnt: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'YR_IN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '  /*'#50672#50900#52264#53580#51060#48660#51032' '#51064#50896#49688' */ COUNT(ID)            CCOUNT'
      'FROM  GBNOREST'
      'WHERE  YR      =:YR_IN')
    Left = 76
    Top = 168
    object CDSet_CntCCOUNT: TIntegerField
      FieldName = 'CCOUNT'
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      ' SELECT  A.*  ,'
      '    /*'#49457#47749'            */     B.NM            NM         ,'
      '    /*'#51452#48124#48264#54840'        */     B.SSN           SSN        ,'
      '    /*'#51649#51333'            */     B.JOBTYPE_CD    JOBTYPE_CD ,'
      '    /*'#51649#44553'            */     B.POSRK_CD      POSRK_CD   ,'
      '    /*'#49548#49549#48512#49436'        */     B.COST_UNT_CD   COST_UNT_CD,'
      '    /* 1'#50900#44553#50668#52509#50529'   */     C.PY_T_SUM      PY_T_SUM   ,'
      '    /* 1'#50900#50672#50900#52264#49688#45817' */     C.NOREST_ALW    NOREST_ALW ,'
      '    /* 1'#50900#49892#51648#44553#50529'   */     C.NETINCOM      NETINCOM'
      '   FROM GBNOREST A, GBSALBCT B, GBMOSALT C'
      '   WHERE 1 = 1'
      '      AND B.JOBTYPE1_CD IN ('#39'1'#39','#39'2'#39')'
      '      AND A.YR       = '#39'2003'#39
      '      AND A.ID       *= B.ID'
      '      AND C.PY_DT    = '#39'20040709'#39
      '      AND C.ID       *= B.ID'
      '')
    Left = 260
    Top = 184
    object CDSet1Ca_Serial: TStringField
      Alignment = taCenter
      DisplayLabel = #49692#48264
      DisplayWidth = 6
      FieldKind = fkCalculated
      FieldName = 'Ca_Serial'
      Calculated = True
    end
    object CDSet1YR: TStringField
      FieldName = 'YR'
    end
    object CDSet1ID: TStringField
      Tag = 1
      Alignment = taCenter
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
      OnChange = CDSet1IDChange
    end
    object CDSet1NM: TStringField
      Tag = 1
      Alignment = taCenter
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      Tag = 1
      DisplayLabel = #51452#48124#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1Lu_JobNm: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_PosrkNm: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_PosrkNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_CostUntNm: TStringField
      Tag = 1
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet1YMVAC_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #45572#51652#51068#49688
      DisplayWidth = 8
      FieldName = 'YMVAC_OCCR'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1YRVAC_OCCR: TIntegerField
      Tag = 1
      DisplayWidth = 8
      FieldName = 'YRVAC_OCCR'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1A_YRV_OCCR: TIntegerField
      Tag = 1
      DisplayWidth = 10
      FieldName = 'A_YRV_OCCR'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1PRVAC_OCCR: TIntegerField
      Tag = 1
      DisplayWidth = 8
      FieldName = 'PRVAC_OCCR'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1YMVAC_USE: TIntegerField
      Tag = 1
      DisplayLabel = #49324#50857#51068#49688
      DisplayWidth = 8
      FieldName = 'YMVAC_USE'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1YRVAC_USE: TIntegerField
      Tag = 1
      DisplayWidth = 8
      FieldName = 'YRVAC_USE'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1A_YRV_USE: TIntegerField
      Tag = 1
      DisplayWidth = 10
      FieldName = 'A_YRV_USE'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1YMVAC_PYDY: TIntegerField
      Tag = 1
      DisplayLabel = #51648#44553#51068#49688
      FieldName = 'YMVAC_PYDY'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1YRVAC_PYDY: TIntegerField
      Tag = 1
      DisplayLabel = #50672#52264#51068#49688
      FieldName = 'YRVAC_PYDY'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1A_YRV_PYDY: TIntegerField
      Tag = 1
      DisplayWidth = 12
      FieldName = 'A_YRV_PYDY'
      DisplayFormat = '#,##0'
      MaxValue = 999
    end
    object CDSet1TIME: TBCDField
      Tag = 1
      FieldName = 'TIME'
      Precision = 12
      Size = 0
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Visible = False
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Visible = False
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Visible = False
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Visible = False
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Visible = False
    end
    object CDSet1PY_T_SUM: TFloatField
      Tag = 1
      DisplayLabel = #44553#50668#52509#50529
      FieldName = 'PY_T_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1NOREST_ALW: TFloatField
      Tag = 1
      DisplayLabel = #50672#50900#52264#49688#45817
      FieldName = 'NOREST_ALW'
      DisplayFormat = '#,##0'
    end
    object CDSet1NETINCOM: TFloatField
      Tag = 1
      DisplayLabel = #49892#51648#44553#50529
      FieldName = 'NETINCOM'
      DisplayFormat = '#,##0'
    end
    object CDSet1C_YRV_OCCR: TIntegerField
      FieldName = 'C_YRV_OCCR'
    end
    object CDSet1CRVAC_OCCR: TIntegerField
      FieldName = 'CRVAC_OCCR'
    end
    object CDSet1CMVAC_OCCR: TIntegerField
      Tag = 1
      DisplayLabel = #48372#51316#51068#49688
      FieldName = 'CMVAC_OCCR'
    end
    object CDSet1CBOAC_OCCR: TIntegerField
      FieldName = 'CBOAC_OCCR'
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 92
    Top = 336
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 135
    Top = 138
  end
  object ImageList1: TImageList
    Left = 236
    Top = 112
    Bitmap = {
      494C010103000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF005050FF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000FF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000070000000700000007000000000000000FF005050FF005050FF005050
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FF000000FF000000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000007F7F000000000000000000000000000000000000000000000000002F10
      7000000070000F008F000F00A0004030DF000F0FFF002020FF003F3FFF005050
      FF008080FF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FF000000FF000000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007F7F007F7F
      00000000000000000000000000000000000000000000000000008F8FFF003F30
      8F001F106F002F10800020109F00000000000000FF003F3FFF005F5FFF006060
      F0007F7FF0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      000000FF000000FF000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000007F7F7F0000000000FFFFFF007F7F00000000
      00000000000000000000000000000000000000000000000000008080FF00B0B0
      FF00000000000000000000000000000000005050FF008080FF00000000000000
      00001F107F001F0F600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FF000000FF
      000000FF000000FF000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007F7F000000000000000000000000
      00000000000000000000000000000000000000000000B0B0FF005050FF006060
      FF00A0A0FF006F6FFF000000000000000000000000008080FF00000000000000
      00001F0080000F00600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007F7F7F0000FF000000FF
      0000000000000000000000FF000000FF000000FF000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFFFF00FFFFFF00FFFF00000000000000000000000000000000
      00000000000000000000000000000000000000000000AFAFFF003F3FFF003F3F
      FF002020FF006060FF0000000000000000000000000000000000000000005F40
      C00010009F004F3F9F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007F7F7F0000FF0000000000000000
      000000000000000000000000000000FF000000FF000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000000000007F7F00007F7F0000FFFFFF00000000007F7F7F00000000000000
      00000000000000000000000000000000000000000000000000003030FF002020
      FF001010FF006060FF00000000000000000000000000000000001000BF001000
      BF001F00B0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000FF000000FF000000FF0000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000000000007F7F00000000000000000000000000000000
      000000000000000000000000000000000000000000004040FF000000FF000000
      FF005050FF000000000000000000000000000000000000000000000000000000
      00002000C0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FF000000FF0000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF00007F7F00000000000000000000000000000000
      000000000000000000000000000000000000000000007070FF008080FF008F8F
      FF00000000000F0FFF00000000000000000000000000000000005F4FCF00705F
      D000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FF000000FF00000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFFFF00FFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004F4FFF000F0FFF006060FF0000000000000000005F4FB00010009F001000
      AF00705FD0000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007F7F7F0000FF
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFFFF00FFFFFF00FFFF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009F9F
      FF004040FF005F5FFF006060FF007F7FF00000005F0010006F001F0080000F00
      5F00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007F7F
      7F0000FF00000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007070FF007070FF008080FF009090FF000F0050000F005F000F005F000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000FF000000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009F9FFF00A0A0FF00A0A0FF007F70CF000F005F00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFF0000FFFFFFFFFF3F0000
      F9FFFFF3F10F0000F0FFFFE7E0070000F0FFFF8FC1070000E07FE01FCF330000
      C07FEE3F83B30000843FC07F83E300001E3FA83FC3C70000FE1F82BF87F70000
      FF1F80BF8BCF0000FF8F81BFF1870000FFC780FFE00F0000FFE3D3FFF01F0000
      FFF8F0FFF83F0000FFFFFFFFFFFF000000000000000000000000000000000000
      000000000000}
  end
end
