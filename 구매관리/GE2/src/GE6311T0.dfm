object GE6311S0: TGE6311S0
  Left = 293
  Top = 295
  BorderStyle = bsSingle
  ClientHeight = 574
  ClientWidth = 956
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 389
    Top = 69
    Height = 442
    Beveled = True
    Color = clBlue
    ParentColor = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 511
    Width = 956
    Height = 63
    Align = alBottom
    TabOrder = 3
    object btnClose: TBitBtn
      Left = 828
      Top = 11
      Width = 96
      Height = 41
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object btnPrint: TBitBtn
      Left = 41
      Top = 12
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      Enabled = False
      TabOrder = 0
      OnClick = btnPreviewClick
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
    object btnPreview: TBitBtn
      Left = 153
      Top = 12
      Width = 96
      Height = 41
      Caption = #48120#47532#48372#44592
      Enabled = False
      TabOrder = 1
      OnClick = btnPreviewClick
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 956
    Height = 69
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 357
      Top = 15
      Width = 68
      Height = 13
      Caption = #44592#51456' '#45380#50900
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 379
      Top = 35
      Width = 280
      Height = 13
      Caption = '('#51312#54924#54616#45716' '#51088#47308#45716' '#51228#54805#48324', '#53076#46300#49692' '#51077#45768#45796'.)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 73
      Top = 15
      Width = 60
      Height = 13
      Caption = #50896#47308#53076#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object spdGo: TSpeedButton
      Left = 222
      Top = 12
      Width = 23
      Height = 21
      Hint = #51228#51228#53076#46300#47196' '#51060#46041
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = spdGoClick
    end
    object Label2: TLabel
      Left = 508
      Top = 13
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
    object btnSearch: TBitBtn
      Left = 812
      Top = 7
      Width = 101
      Height = 53
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = btnSearchClick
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
    object dtpDate: TDateTimePicker
      Left = 432
      Top = 11
      Width = 74
      Height = 21
      Date = 36224.545755902780000000
      Time = 36224.545755902780000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
    end
    object edtCode: TEdit
      Left = 136
      Top = 11
      Width = 61
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 0
      OnChange = edtCodeChange
    end
    object edtSub: TEdit
      Left = 196
      Top = 11
      Width = 25
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 1
    end
    object dtpDateTo: TDateTimePicker
      Left = 521
      Top = 11
      Width = 74
      Height = 21
      Date = 36224.545755902780000000
      Time = 36224.545755902780000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
    end
  end
  object DBGrid2: TDBGrid
    Left = 0
    Top = 69
    Width = 389
    Height = 442
    Align = alLeft
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_PROD_CD'
        Title.Alignment = taCenter
        Title.Caption = #50557#54408#53076#46300
        Width = 62
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_PROD_MTR_SUBCD'
        Title.Caption = 'SUB'
        Width = 18
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_MTR_NM_KOR'
        Title.Alignment = taCenter
        Title.Caption = #50557#54408#47749
        Width = 150
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Width = 86
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Width = 36
        Visible = True
      end>
  end
  object Panel3: TPanel
    Left = 392
    Top = 69
    Width = 564
    Height = 442
    Align = alClient
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 1
      Top = 33
      Width = 562
      Height = 408
      Align = alClient
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'NowDte'
          Title.Alignment = taCenter
          Title.Caption = #51068' '#51088
          Width = 115
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'InQty'
          Title.Alignment = taCenter
          Title.Caption = #51077' '#44256' '#47049
          Width = 108
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'Quan'
          Title.Alignment = taCenter
          Title.Caption = #49324' '#50857' '#47049
          Width = 99
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'OutQty'
          Title.Alignment = taCenter
          Title.Caption = #48520' '#52636' '#47049
          Width = 99
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'StckQty'
          Title.Alignment = taCenter
          Title.Caption = #51116' '#44256' '#47049
          Width = 103
          Visible = True
        end>
    end
    object DBGrid3: TDBGrid
      Left = 1
      Top = 33
      Width = 562
      Height = 408
      Align = alClient
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Visible = False
      Columns = <
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'NowDte'
          Title.Alignment = taCenter
          Title.Caption = #51068#51088
          Width = 136
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'RealSum'
          Title.Alignment = taCenter
          Title.Caption = #49373#49328#47049
          Width = 87
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'ProdSum'
          Title.Alignment = taCenter
          Title.Caption = #49892#49373#49328#47049
          Width = 78
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'BackSum'
          Title.Alignment = taCenter
          Title.Caption = #48152#45225#47049
          Width = 67
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'OutQty'
          Title.Alignment = taCenter
          Title.Caption = #48520#52636#47049
          Width = 69
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'StckQty'
          Title.Alignment = taCenter
          Title.Caption = #51116#44256#47049
          Width = 75
          Visible = True
        end>
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 562
      Height = 32
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      DesignSize = (
        562
        32)
      object Label23: TLabel
        Left = 328
        Top = 7
        Width = 102
        Height = 15
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        Caption = #51204#51068#51116#44256#49688#47049
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object stxQty: TStaticText
        Left = 436
        Top = 5
        Width = 114
        Height = 20
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        Color = clInfoBk
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 0
      end
    end
  end
  object DS1: TDataSource
    DataSet = CD1
    OnDataChange = DS1DataChange
    Left = 144
    Top = 168
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 592
    Top = 163
  end
  object CD1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 104
    Top = 240
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 568
    Top = 221
    object CDSet2NowDte: TStringField
      FieldName = 'NowDte'
      Size = 10
    end
    object CDSet2NowYYYYMM: TStringField
      FieldName = 'NowYYYYMM'
    end
    object CDSet2InQty: TFloatField
      FieldName = 'InQty'
      DisplayFormat = '###,###.##'
    end
    object CDSet2OutQty: TFloatField
      FieldName = 'OutQty'
      DisplayFormat = '###,###.##'
    end
    object CDSet2StckQty: TFloatField
      FieldName = 'StckQty'
      DisplayFormat = '###,##0.##'
    end
    object CDSet2Quan: TFloatField
      FieldName = 'Quan'
      DisplayFormat = '###,###.##'
    end
    object CDSet2ProdSum: TFloatField
      FieldName = 'ProdSum'
      DisplayFormat = '###,###.##'
    end
    object CDSet2RealSum: TFloatField
      FieldName = 'RealSum'
      DisplayFormat = '###,###.##'
    end
    object CDSet2BackSum: TFloatField
      FieldName = 'BackSum'
      DisplayFormat = '###,###.##'
    end
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 560
    Top = 277
    object CDSet3NowDte: TStringField
      FieldName = 'NowDte'
    end
    object CDSet3InQty: TFloatField
      FieldName = 'InQty'
      DisplayFormat = '#,###.##'
    end
    object CDSet3OutQty: TFloatField
      FieldName = 'OutQty'
      DisplayFormat = '#,###.##'
    end
    object CDSet3StckQty: TFloatField
      FieldName = 'StckQty'
      DisplayFormat = '#,###.##'
    end
    object CDSet3Quan: TFloatField
      FieldName = 'Quan'
      DisplayFormat = '#,###.##'
    end
    object CDSet3ProdSum: TFloatField
      FieldName = 'ProdSum'
      DisplayFormat = '#,###.##'
    end
    object CDSet3RealSum: TFloatField
      FieldName = 'RealSum'
      DisplayFormat = '#,###.##'
    end
    object CDSet3BackSum: TFloatField
      FieldName = 'BackSum'
      DisplayFormat = '#,###.##'
    end
  end
end
