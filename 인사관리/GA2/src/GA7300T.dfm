object GA7300S: TGA7300S
  Left = 345
  Top = 323
  BorderStyle = bsSingle
  Caption = 'GA7300S '#51064#53556#49457#51201#44288#47532
  ClientHeight = 474
  ClientWidth = 860
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 119
    Width = 860
    Height = 336
    Align = alClient
    Color = clWhite
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Color = clWindow
        Expanded = False
        FieldName = 'ID'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 76
        Visible = True
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'NM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 84
        Visible = True
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'SSN'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 105
        Visible = True
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'M_TOT'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 77
        Visible = True
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'M_AVG'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CCNT'
        ReadOnly = True
        Visible = True
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'RKNG'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'GRADE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 45
        Visible = True
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'IN_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 104
        Visible = True
      end
      item
        Color = clWindow
        Expanded = False
        FieldName = 'RET_DTE'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #49688#47144#51333#47308#50696#51221#51068
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 110
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 860
    Height = 119
    Align = alTop
    Caption = 'Panel1'
    TabOrder = 1
    object GroupBox2: TGroupBox
      Left = 408
      Top = 1
      Width = 451
      Height = 117
      Align = alRight
      Caption = '['#44540#47924#54217#44032#54364#51064#49604']'
      TabOrder = 0
      object Label1: TLabel
        Left = 16
        Top = 24
        Width = 38
        Height = 13
        Caption = #49688#49888':'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 16
        Top = 47
        Width = 98
        Height = 13
        Caption = #44592#53440#53945#51060#49324#54637':'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 214
        Top = 24
        Width = 38
        Height = 13
        Caption = #48708#44256':'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object bbt_print2: TBitBtn
        Left = 268
        Top = 40
        Width = 148
        Height = 25
        Caption = #54217#44032#54364' '#51064#49604'(&P)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnClick = bbt_print2Click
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
      object ed_org: TEdit
        Left = 69
        Top = 20
        Width = 140
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object Memo1: TMemo
        Left = 17
        Top = 65
        Width = 400
        Height = 48
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
      end
      object ed_05: TEdit
        Left = 267
        Top = 20
        Width = 148
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        Visible = False
      end
      object DBEdit1: TDBEdit
        Left = 208
        Top = 42
        Width = 60
        Height = 21
        Color = clSilver
        DataField = 'NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 4
      end
    end
    object GroupBox1: TGroupBox
      Left = 1
      Top = 1
      Width = 407
      Height = 117
      Align = alClient
      Caption = '['#51312#54924#51312#44148']'
      TabOrder = 1
      object Label2: TLabel
        Left = 19
        Top = 25
        Width = 38
        Height = 13
        Caption = #45380' '#46020
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object SpinEditYY: TSpinEdit
        Left = 58
        Top = 21
        Width = 57
        Height = 22
        MaxValue = 2090
        MinValue = 1990
        TabOrder = 0
        Value = 2004
      end
      object bbt_search: TBitBtn
        Left = 120
        Top = 18
        Width = 84
        Height = 35
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = bbt_searchClick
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
      object bbt_print: TBitBtn
        Left = 205
        Top = 18
        Width = 84
        Height = 35
        Caption = #51064#49604'(&P)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = bbt_printClick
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
      object bbt_close: TBitBtn
        Left = 290
        Top = 18
        Width = 84
        Height = 35
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnClick = bbt_closeClick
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
      object btn_EXCEL: TBitBtn
        Left = 274
        Top = 55
        Width = 100
        Height = 35
        Caption = '&EXCEL'#48320#54872
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
        OnClick = btn_EXCELClick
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
      end
      object bbt_RANK: TBitBtn
        Left = 5
        Top = 88
        Width = 72
        Height = 25
        Caption = #49437#52264
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
        Visible = False
        OnClick = bbt_RANKClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF000FFFFFFFFFFFFF0B000F00000FFFFF000E00BFBFB0
          FFFF000E0BFBF000FFFF000E0FBFBFBF0FFF000E0BFBF000000F000E0FBFBFBF
          BFB0000E0BF00000000F000000BFB0FFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      end
      object BitBtn1: TBitBtn
        Left = 122
        Top = 55
        Width = 151
        Height = 35
        Caption = #51200#51109
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = BitBtn1Click
        NumGlyphs = 2
      end
    end
    object bbt_insert: TBitBtn
      Left = 224
      Top = 150
      Width = 75
      Height = 25
      Caption = #52628#44032'(&N)'
      Enabled = False
      TabOrder = 2
      Visible = False
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_delete: TBitBtn
      Left = 314
      Top = 150
      Width = 75
      Height = 25
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 3
      Visible = False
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
    object DTP1: TDateTimePicker
      Left = 88
      Top = 155
      Width = 97
      Height = 21
      Date = 36402.743340856480000000
      Time = 36402.743340856480000000
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      Visible = False
    end
    object Panel5: TPanel
      Left = 8
      Top = 1
      Width = 86
      Height = 19
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object Panel2: TPanel
      Left = 418
      Top = 0
      Width = 121
      Height = 19
      BevelOuter = bvNone
      Caption = #44540#47924#54217#44032#54364#51064#49604
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 455
    Width = 860
    Height = 19
    Panels = <>
  end
  object pl_Wait2: TPanel
    Left = 292
    Top = 156
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 3
    Visible = False
    object Label17: TLabel
      Left = 56
      Top = 23
      Width = 160
      Height = 13
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 10
      Top = 5
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object Memo2: TMemo
    Left = 656
    Top = 248
    Width = 249
    Height = 153
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo2')
    TabOrder = 4
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 344
    Top = 208
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Filtered = True
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT A.ID, A.YR, MIN(B.NM) NM, MIN(B.SSN) SSN, (SUM(R1) + SUM' +
        '(R2) + SUM(R3)+ SUM(R4)+ SUM(R5)+ SUM(R6)+ SUM(R7)) M_TOT,'
      
        '   CONVERT(NUMERIC(5,2),ROUND(((((SUM(R1) + SUM(R2) + SUM(R3)+ S' +
        'UM(R4)+ SUM(R5)+ SUM(R6)+ SUM(R7))/(70 * CNT)) * 100)),2)) AS  M' +
        '_AVG,  MIN(0) RKNG, MIN('#39'F'#39') GRADE,'
      '   MIN(IN_DTE) IN_DTE, MIN(RET_DTE) RET_DTE, CCNT, A.CNT AS CNT'
      ' FROM    ('
      
        '      SELECT ID, SUBSTRING(YR_MON, 1,4) YR, SUM(R1) R1, SUM(R2) ' +
        'R2, SUM(R3) R3, SUM(R4) R4,'
      
        '                 SUM(R5) R5, SUM(R6) R6, SUM(R7) R7, COUNT(YR_MO' +
        'N) CNT, 0 CCNT'
      '      FROM GAINRTPTT'
      '      WHERE T_PT  <> 0'
      '      AND SUBSTRING(YR_MON, 1,4) = '#39'2006'#39
      '      GROUP BY ID, SUBSTRING(YR_MON, 1,4)'
      '    ) A, GAINSAMT B'
      ' WHERE A.ID = B.ID'
      ' AND SUBSTRING(A.YR, 1,4) = '#39'2006'#39
      ' GROUP BY A.ID, SUBSTRING(A.YR, 1,4)'
      ' ORDER BY A.M_TOT DESC, A.M_AVG ,A.ID,RET_DTE'
      '')
    Left = 288
    Top = 208
    object CDSet1YR: TStringField
      Tag = 1
      DisplayLabel = #45380#46020
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1SSN: TStringField
      Tag = 1
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1M_TOT: TBCDField
      Tag = 1
      DisplayLabel = #52509#51216
      FieldName = 'M_TOT'
      Precision = 32
      Size = 10
    end
    object CDSet1M_AVG: TBCDField
      Tag = 1
      DisplayLabel = #54217#44512
      FieldName = 'M_AVG'
      DisplayFormat = '#,###.##'
      Precision = 32
      Size = 12
    end
    object CDSet1CCNT: TIntegerField
      Tag = 1
      DisplayLabel = #49437#52264
      FieldName = 'CCNT'
    end
    object CDSet1RKNG: TIntegerField
      DisplayLabel = #49437#52264
      FieldName = 'RKNG'
    end
    object CDSet1GRADE: TStringField
      Tag = 1
      DisplayLabel = #46321#44553
      FieldName = 'GRADE'
      Size = 1
    end
    object CDSet1IN_DTE: TStringField
      Tag = 1
      DisplayLabel = #49688#47144#49884#51089#51068
      FieldName = 'IN_DTE'
    end
    object CDSet1RET_DTE: TStringField
      Tag = 1
      DisplayLabel = #49688#47144#51333#47308#51068
      FieldName = 'RET_DTE'
      Size = 10
    end
    object CDSet1CNT: TIntegerField
      FieldName = 'CNT'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 343
    Top = 66
  end
  object ADOQuery1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Filtered = True
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT A.ID, A.YR, MIN(B.NM) NM, MIN(B.SSN) SSN, (SUM(R1) + SUM' +
        '(R2) + SUM(R3)+ SUM(R4)+ SUM(R5)+ SUM(R6)+ SUM(R7)) M_TOT,'
      
        '   CONVERT(NUMERIC(5,2),ROUND(((((SUM(R1) + SUM(R2) + SUM(R3)+ S' +
        'UM(R4)+ SUM(R5)+ SUM(R6)+ SUM(R7))/(70 * CNT)) * 100)),2)) AS  M' +
        '_AVG,  MIN(0) RKNG, MIN('#39'F'#39') GRADE,'
      '   MIN(IN_DTE) IN_DTE, MIN(RET_DTE) RET_DTE, CCNT'
      ' FROM    ('
      
        '      SELECT ID, SUBSTRING(YR_MON, 1,4) YR, SUM(R1) R1, SUM(R2) ' +
        'R2, SUM(R3) R3, SUM(R4) R4,'
      
        '                 SUM(R5) R5, SUM(R6) R6, SUM(R7) R7, COUNT(YR_MO' +
        'N) CNT, 0 CCNT'
      '      FROM GAINRTPTT'
      '      WHERE T_PT  <> 0'
      '      AND SUBSTRING(YR_MON, 1,4) = '#39'2006'#39
      '      GROUP BY ID, SUBSTRING(YR_MON, 1,4)'
      '    ) A, GAINSAMT B'
      ' WHERE A.ID = B.ID'
      ' AND SUBSTRING(A.YR, 1,4) = '#39'2006'#39
      ' GROUP BY A.ID, SUBSTRING(A.YR, 1,4)'
      ' ORDER BY A.M_TOT DESC, A.M_AVG ,A.ID,RET_DTE'
      '')
    Left = 344
    Top = 288
  end
end
