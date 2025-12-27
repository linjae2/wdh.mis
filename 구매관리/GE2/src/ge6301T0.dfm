object GE6301S0: TGE6301S0
  Left = 267
  Top = 221
  BorderStyle = bsSingle
  Caption = 'GE6301S0  '#50896#47308' '#50557#54408#52852#46300' '#51312#54924'/ '#52636#47141
  ClientHeight = 543
  ClientWidth = 949
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 337
    Top = 69
    Height = 416
    Beveled = True
    Color = clBlue
    ParentColor = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 485
    Width = 949
    Height = 58
    Align = alBottom
    TabOrder = 0
    object bbtClose: TBitBtn
      Left = 820
      Top = 9
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbtCloseClick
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
    object bbtPrint: TBitBtn
      Left = 33
      Top = 8
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      Enabled = False
      TabOrder = 1
      OnClick = bbtPreviewClick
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
    object bbtPreview: TBitBtn
      Left = 137
      Top = 8
      Width = 96
      Height = 41
      Caption = #48120#47532#48372#44592
      Enabled = False
      TabOrder = 2
      OnClick = bbtPreviewClick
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
      NumGlyphs = 2
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 949
    Height = 69
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label6: TLabel
      Left = 134
      Top = 23
      Width = 68
      Height = 13
      Caption = #44592#44036' '#49440#53469
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 305
      Top = 21
      Width = 9
      Height = 16
      Caption = '~'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 479
      Top = 23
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
      Left = 631
      Top = 20
      Width = 23
      Height = 21
      Hint = #50896#47308#53076#46300#47196' '#51060#46041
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
    object dtpFrom: TDateTimePicker
      Left = 206
      Top = 19
      Width = 97
      Height = 21
      Date = 36443.428685763880000000
      Time = 36443.428685763880000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = 2.000000000000000000
      TabOrder = 0
    end
    object dtpTo: TDateTimePicker
      Left = 317
      Top = 19
      Width = 95
      Height = 21
      Date = 36443.428685763880000000
      Time = 36443.428685763880000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = 2.000000000000000000
      TabOrder = 1
    end
    object edtCD: TEdit
      Left = 542
      Top = 19
      Width = 61
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 2
      OnChange = edtCDChange
      OnKeyDown = edtCDKeyDown
    end
    object edtSub: TEdit
      Left = 604
      Top = 19
      Width = 25
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 3
      OnKeyDown = edtCDKeyDown
    end
    object Bbt_Srch: TBitBtn
      Left = 808
      Top = 11
      Width = 105
      Height = 46
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = Bbt_SrchClick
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
  end
  object DBGrid2: TDBGrid
    Left = 0
    Top = 69
    Width = 337
    Height = 416
    Align = alLeft
    DataSource = dsr1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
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
        Title.Caption = #50896#47308#53076#46300
        Width = 62
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_PROD_MTR_SUBCD'
        Title.Caption = 'SUB'
        Width = 17
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_MTR_NM_KOR'
        Title.Alignment = taCenter
        Title.Caption = #50896#47308#47749
        Width = 106
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Width = 82
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'C_UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Width = 34
        Visible = True
      end>
  end
  object Panel3: TPanel
    Left = 340
    Top = 69
    Width = 609
    Height = 416
    Align = alClient
    TabOrder = 3
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 607
      Height = 32
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      DesignSize = (
        607
        32)
      object Label23: TLabel
        Left = 360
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
        Left = 468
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
    object DBGrid1: TDBGrid
      Left = 1
      Top = 33
      Width = 607
      Height = 382
      Align = alClient
      DataSource = dsr2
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
          FieldName = 'AA_Dte'
          Title.Alignment = taCenter
          Title.Caption = #51068#51088
          Width = 85
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_InQty'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#47049
          Width = 55
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'OutQty'
          Title.Alignment = taCenter
          Title.Caption = #48520#52636#47049
          Width = 55
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_Quan'
          Title.Alignment = taCenter
          Title.Caption = #49324#50857#47049
          Width = 55
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_LossSum'
          Title.Alignment = taCenter
          Title.Caption = 'LOSS'#47049
          Width = 55
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_GarStck'
          Title.Alignment = taCenter
          Title.Caption = #54224#44592#47049
          Width = 55
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_StckQty'
          Title.Alignment = taCenter
          Title.Caption = #51116#44256#47049
          Width = 68
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_ProdCd'
          Title.Alignment = taCenter
          Title.Caption = #51228#51228#53076#46300
          Width = 63
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_ProdSub'
          Title.Caption = 'SUB'
          Width = 18
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'AA_RealProd'
          Title.Alignment = taCenter
          Title.Caption = #49373#49328#47049
          Width = 55
          Visible = True
        end>
    end
  end
  object dsr2: TDataSource
    DataSet = CDSet2
    Left = 491
    Top = 204
  end
  object dsr1: TDataSource
    DataSet = CDSet1
    OnDataChange = dsr1DataChange
    Left = 103
    Top = 194
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 80
    Top = 256
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 460
    Top = 261
    object CDSet2AA_NO: TStringField
      FieldName = 'AA_NO'
    end
    object CDSet2AA_Dte: TStringField
      FieldName = 'AA_Dte'
    end
    object CDSet2AA_Quan: TFloatField
      FieldName = 'AA_Quan'
      DisplayFormat = '###,###.##'
    end
    object CDSet2AA_LossSum: TFloatField
      FieldName = 'AA_LossSum'
      DisplayFormat = '###,###.##'
    end
    object CDSet2AA_GarStck: TFloatField
      FieldName = 'AA_GarStck'
      DisplayFormat = '###,###.##'
    end
    object CDSet2AA_ProdAsset: TStringField
      FieldName = 'AA_ProdAsset'
    end
    object CDSet2AA_ProdCd: TStringField
      FieldName = 'AA_ProdCd'
    end
    object CDSet2AA_ProdSub: TStringField
      FieldName = 'AA_ProdSub'
    end
    object CDSet2AA_RealProd: TFloatField
      FieldName = 'AA_RealProd'
      DisplayFormat = '###,###.##'
    end
    object CDSet2AA_InQty: TFloatField
      FieldName = 'AA_InQty'
      DisplayFormat = '###,###.##'
    end
    object CDSet2OutQty: TFloatField
      FieldName = 'OutQty'
      DisplayFormat = '###,###.##'
    end
    object CDSet2AA_StckQty: TFloatField
      FieldName = 'AA_StckQty'
      DisplayFormat = '###,###.##'
    end
  end
end
