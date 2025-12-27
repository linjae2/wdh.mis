object GE5207S0: TGE5207S0
  Left = 183
  Top = 115
  BorderStyle = bsSingle
  Caption = 'GE5207S0 - '#53685#44228#50557#54408' '#49324#50857#54788#54889' '#51665#44228' '#44288#47532
  ClientHeight = 513
  ClientWidth = 1014
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object dbgd_QtyMgt: TDBGrid
    Left = 0
    Top = 58
    Width = 1014
    Height = 436
    Align = alClient
    DataSource = DS_QtyMgt
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnColExit = dbgd_QtyMgtColExit
    OnKeyDown = dbgd_QtyMgtKeyDown
    Columns = <
      item
        Color = 14342874
        Expanded = False
        FieldName = 'MTR_NM_ENG2'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #50557#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 165
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'SZ'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 85
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'OutQty'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #48520#52636
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 16771304
        Expanded = False
        FieldName = 'BACK_QTY'
        Title.Alignment = taCenter
        Title.Caption = #48152#45225
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'EMG_BACK_QTY'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #48708#54408
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'InQty'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51077#44256
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 16771304
        Expanded = False
        FieldName = 'OR_QTY'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 16771304
        Expanded = False
        FieldName = 'N1'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 16771304
        Expanded = False
        FieldName = 'NOR'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 16771304
        Expanded = False
        FieldName = 'DAY'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Color = 16771304
        Expanded = False
        FieldName = 'EVE'
        Title.Alignment = taCenter
        Title.Caption = 'Eve'
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Visible = False
      end
      item
        Color = 16771304
        Expanded = False
        FieldName = 'N2'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DamageQty'
        Title.Alignment = taCenter
        Title.Caption = #54028#49552
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RealStck'
        Title.Alignment = taCenter
        Title.Caption = #49892#51116#44256
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SngStck'
        Title.Alignment = taCenter
        Title.Caption = #49345#44228
        Width = 43
        Visible = True
      end
      item
        Color = clBlue
        Expanded = False
        FieldName = 'Flg'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Visible = False
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'DamageSumQty'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #54028#49552#45572#44228
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 61
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'USE_QTY'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 41
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'BeforeStck'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 38
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'CurrStck'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 36
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'Stck'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 39
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'TYD'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = 'T/Y/D'
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'StateFlg'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Visible = False
      end>
  end
  object Memo1: TMemo
    Left = 72
    Top = 336
    Width = 857
    Height = 129
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1014
    Height = 58
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 15
      Top = 35
      Width = 60
      Height = 13
      Caption = #49324#50857#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 15
      Top = 10
      Width = 60
      Height = 13
      Caption = #49324#50857#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 490
      Top = 10
      Width = 60
      Height = 13
      Caption = #46321#47197#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 490
      Top = 35
      Width = 60
      Height = 13
      Caption = #47932#54408#44148#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object pn_Search: TPanel
      Left = 175
      Top = 28
      Width = 162
      Height = 28
      Color = 63479
      TabOrder = 13
      Visible = False
    end
    object Bbt_Search: TBitBtn
      Left = 180
      Top = 30
      Width = 152
      Height = 23
      Caption = 'OCS '#49324#50857#47049' '#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = Bbt_SearchClick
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
      Spacing = 10
    end
    object Panel3: TPanel
      Left = 430
      Top = 3
      Width = 51
      Height = 52
      Caption = 'Panel3'
      Color = 16745604
      TabOrder = 16
      object SpeedButton1: TSpeedButton
        Left = 4
        Top = 3
        Width = 44
        Height = 47
        Hint = 'T/Y/D '#51068#44292' '#44228#49328
        Caption = #44228#49328
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777700000000000000070777777777777707078078078078070707F07F07F07
          F07070777777777777707078078078078070707F07F07F07F070707777777777
          777070700000000077707070FFFFFFF077707070000000007770707777777777
          7770770000000000000777777777777777777777777777777777}
        Layout = blGlyphTop
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton1Click
      end
    end
    object ed_Check: TEdit
      Left = 468
      Top = 3
      Width = 83
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 14
      Visible = False
    end
    object pn_Query: TPanel
      Left = 666
      Top = 5
      Width = 76
      Height = 50
      Color = 63479
      TabOrder = 12
      Visible = False
    end
    object dtp_Dte: TDateTimePicker
      Left = 80
      Top = 31
      Width = 95
      Height = 21
      Date = 36510.424736689810000000
      Time = 36510.424736689810000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_DteChange
    end
    object edtUser: TEdit
      Left = 80
      Top = 6
      Width = 65
      Height = 21
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      OnExit = edtUserExit
      OnKeyDown = edtUserKeyDown
    end
    object stxDept: TStaticText
      Left = 145
      Top = 6
      Width = 192
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = 15461355
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 2
    end
    object btnSave: TBitBtn
      Left = 742
      Top = 8
      Width = 67
      Height = 44
      Caption = #51200#51109
      Enabled = False
      TabOrder = 4
      OnClick = btnSaveClick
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
    object btnPrint: TBitBtn
      Left = 809
      Top = 31
      Width = 67
      Height = 21
      Caption = #52636#47141
      Enabled = False
      TabOrder = 5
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
      Left = 809
      Top = 8
      Width = 67
      Height = 23
      Caption = 'View'
      Enabled = False
      TabOrder = 6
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
    object btnClose: TBitBtn
      Left = 937
      Top = 8
      Width = 66
      Height = 44
      Hint = #51333#47308
      Caption = #51333#47308
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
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
    object Panel2: TPanel
      Left = 340
      Top = 7
      Width = 6
      Height = 46
      TabOrder = 8
    end
    object Bbt_Query: TBitBtn
      Left = 670
      Top = 8
      Width = 67
      Height = 44
      Caption = #51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnClick = Bbt_QueryClick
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
    object dtp_TDte: TDateTimePicker
      Left = 555
      Top = 6
      Width = 95
      Height = 21
      Date = 36510.424736689810000000
      Time = 36510.424736689810000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
      OnChange = dtp_TDteChange
    end
    object sbt_MtrCnt: TStaticText
      Left = 555
      Top = 31
      Width = 94
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 11
    end
    object rg_DrugCls: TRadioGroup
      Left = 350
      Top = 2
      Width = 72
      Height = 52
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51452' '#49324
        #49328' '#51228)
      ParentFont = False
      TabOrder = 15
    end
    object Bbt_Excel: TBitBtn
      Left = 876
      Top = 8
      Width = 61
      Height = 44
      Hint = #51333#47308
      Caption = #50641#49472
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 17
      OnClick = Bbt_ExcelClick
      Glyph.Data = {
        B6050000424DB605000000000000360000002800000015000000160000000100
        18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
        BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
        FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
        FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
        000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
        000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
        BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
        007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
        007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
        007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
        007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
        007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
    end
  end
  object sgd_OCS: TStringGrid
    Left = 576
    Top = 328
    Width = 433
    Height = 121
    ColCount = 6
    DefaultRowHeight = 15
    FixedCols = 0
    ScrollBars = ssVertical
    TabOrder = 2
    Visible = False
    ColWidths = (
      64
      64
      64
      64
      64
      64)
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 494
    Width = 1014
    Height = 19
    Panels = <>
  end
  object DS_QtyMgt: TDataSource
    DataSet = CDSet_QtyMgt
    Left = 147
    Top = 104
  end
  object CDSet_QtyMgt: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_QtyMgtAfterOpen
    AfterEdit = CDSet_QtyMgtAfterEdit
    OnCalcFields = CDSet_QtyMgtCalcFields
    Parameters = <>
    SQL.Strings = (
      'select  /*+RULE*/'
      
        '        A.ASSET_CLS                                     ASSET_CL' +
        'S,'
      '        A.MTR_CD                                        MTR_CD,'
      
        '        A.MTR_SUBCD                                     MTR_SUBC' +
        'D,'
      '        convert(float,0)                                N1,'
      '        convert(float,0)                                NOR,'
      '        convert(float,0)                                DAY,'
      '        convert(float,0)                                EVE,'
      '        convert(float,0)                                N2,'
      '        convert(float,0)                                USE_QTY,'
      
        '        convert(float,0)                                BACK_QTY' +
        ','
      
        '        convert(float,0)                                EMG_BACK' +
        '_QTY,'
      
        '        A.MTR_NM_ENG2                                   MTR_NM_E' +
        'NG2,'
      '        A.SZ                                            SZ,'
      '        B.UNT                                           UNT,'
      '        convert(float,0)                                InQty,'
      '        convert(float,0)                                OutQty,'
      
        '        convert(float,0)                                DamageQt' +
        'y,'
      
        '        convert(float,0)                                DamageSu' +
        'mQty,'
      
        '        convert(float,0)                                RealStck' +
        ','
      
        '        convert(float,0)                                BeforeSt' +
        'ck,'
      
        '        convert(float,0)                                CurrStck' +
        ','
      '        convert(float,0)                                SngStck,'
      '        convert(float,0)                                Stck,'
      
        '        convert(float,0)                                Sum_Stck' +
        ','
      '        convert(float,0)                                T,'
      '        convert(float,0)                                Y,'
      '        convert(float,0)                                D,'
      
        '        A.MGT_DEPT                                      MGT_DEPT' +
        ','
      '        A.ACCT_CD                                       ACCT_CD,'
      
        '        A.DRUG_MGT_CLS                                  DRUG_MGT' +
        '_CLS,'
      
        '        A.DRUG_CLS                                      DRUG_CLS' +
        ','
      '        convert(varchar,'#39#39' )                            ETC,'
      '        convert(varchar,'#39#39' )                            Flg,'
      '        convert(varchar,'#39'I'#39')                            StateFlg'
      ' from GEMTCDIT A, GEUSDSTT B'
      ' Where '
      '      B.USE_DEPT_CD  = '#39'14AA'#39
      ' AND  B.ASSET_CLS    = A.ASSET_CLS'
      ' AND  B.MTR_CD       = A.MTR_CD'
      ' AND  B.MTR_SUBCD    = A.MTR_SUBCD'
      ' AND  B.MANA_DEPT_CD = A.MGT_DEPT'
      ' AND  A.MGT_DEPT     = '#39'14AA'#39
      ' AND  A.DRUG_MGT_CLS IN ('#39'1'#39','#39'2'#39','#39'3'#39')')
    Left = 152
    Top = 160
    object CDSet_QtyMgtASSET_CLS: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_QtyMgtMTR_CD: TStringField
      DisplayLabel = #47932#54408#53076#46300
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_QtyMgtMTR_SUBCD: TStringField
      DisplayLabel = #47932#54408#48512#53076#46300
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_QtyMgtMTR_NM_ENG2: TStringField
      DisplayLabel = #47932#54408#47749'('#50689#47928')'
      FieldName = 'MTR_NM_ENG2'
      Size = 50
    end
    object CDSet_QtyMgtSZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_QtyMgtUNT: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet_QtyMgtOutQty: TFloatField
      DisplayLabel = #48520#52636#47049
      FieldName = 'OutQty'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtBACK_QTY: TFloatField
      DisplayLabel = #48152#45225#47049
      FieldName = 'BACK_QTY'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtEMG_BACK_QTY: TFloatField
      DisplayLabel = #48708#54408#48152#45225
      FieldName = 'EMG_BACK_QTY'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtInQty: TFloatField
      DisplayLabel = #51077#44256#47049
      FieldName = 'InQty'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtOR_QTY: TFloatField
      DisplayLabel = 'OR'
      FieldName = 'OR_QTY'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtN1: TFloatField
      DisplayLabel = #51025#44553
      FieldName = 'N1'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtNOR: TFloatField
      DisplayLabel = #51221#44508
      FieldName = 'NOR'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtDAY: TFloatField
      DisplayLabel = #52628#44032
      FieldName = 'DAY'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtEVE: TFloatField
      FieldName = 'EVE'
      Visible = False
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtN2: TFloatField
      DisplayLabel = #50808#47000
      FieldName = 'N2'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtDamageQty: TFloatField
      DisplayLabel = #54028#49552#47049
      FieldName = 'DamageQty'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtRealStck: TFloatField
      DisplayLabel = #49892#51116#44256#47049
      FieldName = 'RealStck'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtDamageSumQty: TFloatField
      DisplayLabel = #54028#49552#44228
      FieldName = 'DamageSumQty'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtUSE_QTY: TFloatField
      DisplayLabel = #49324#50857#47049
      FieldName = 'USE_QTY'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtBeforeStck: TFloatField
      DisplayLabel = #50896#48512
      FieldName = 'BeforeStck'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtCurrStck: TFloatField
      DisplayLabel = #54788#54408
      FieldName = 'CurrStck'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtStck: TFloatField
      DisplayLabel = #51116#44256
      FieldName = 'Stck'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtETC: TStringField
      DisplayLabel = #48708#44256'(T/Y/D)'
      FieldName = 'ETC'
      Visible = False
      Size = 30
    end
    object CDSet_QtyMgtMGT_DEPT: TStringField
      FieldName = 'MGT_DEPT'
      Visible = False
      Size = 5
    end
    object CDSet_QtyMgtACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Visible = False
      Size = 5
    end
    object CDSet_QtyMgtT: TFloatField
      FieldName = 'T'
      Visible = False
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtY: TFloatField
      FieldName = 'Y'
      Visible = False
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtD: TFloatField
      FieldName = 'D'
      Visible = False
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtStateFlg: TStringField
      FieldName = 'StateFlg'
      Visible = False
      Size = 30
    end
    object CDSet_QtyMgtFlg: TStringField
      FieldName = 'Flg'
      Visible = False
      Size = 30
    end
    object CDSet_QtyMgtDRUG_MGT_CLS: TStringField
      FieldName = 'DRUG_MGT_CLS'
      Visible = False
      Size = 1
    end
    object CDSet_QtyMgtDRUG_CLS: TStringField
      FieldName = 'DRUG_CLS'
      Visible = False
      Size = 1
    end
    object CDSet_QtyMgtTYD: TStringField
      FieldKind = fkCalculated
      FieldName = 'TYD'
      Size = 100
      Calculated = True
    end
    object CDSet_QtyMgtSngStck: TFloatField
      FieldName = 'SngStck'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
    object CDSet_QtyMgtSum_Stck: TFloatField
      FieldName = 'Sum_Stck'
      DisplayFormat = '#,##0.##'
      EditFormat = '#,##0.#0'
    end
  end
  object CDSet_InOutQty: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 288
    Top = 96
  end
  object ADOQuery2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 280
    Top = 143
  end
  object CDSet_GetCurrQty: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 288
    Top = 191
  end
  object CDSet_GetDmgSum: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 296
    Top = 239
  end
  object CDSet_BeforeT: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 368
    Top = 95
  end
  object CDSet_GetEmgBack: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 368
    Top = 137
  end
end
