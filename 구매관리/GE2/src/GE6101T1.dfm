object GE6101S1: TGE6101S1
  Left = 114
  Top = 129
  BorderStyle = bsSingle
  Caption = 'GE6101S1  '#50896#45236#51228#51228' '#51077#44256#44288#47532
  ClientHeight = 582
  ClientWidth = 902
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 902
    Height = 81
    Align = alTop
    BevelInner = bvLowered
    Caption = ' '
    TabOrder = 0
    object Label5: TLabel
      Left = 71
      Top = 42
      Width = 45
      Height = 13
      Caption = #48512#49436#47749
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object spbNum: TSpeedButton
      Left = 26
      Top = 9
      Width = 94
      Height = 22
      GroupIndex = 1
      Caption = #49373#49328#51648#49884#48264#54840
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = spbNumClick
    end
    object spb1: TSpeedButton
      Left = 392
      Top = 10
      Width = 35
      Height = 23
      Hint = #49373#49328#51648#49884#51068#51012' '#48320#44221#49884' '#49324#50857#54620#45796'.'
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333CCCCC33
        33333FFFF77777FFFFFFCCCCCC808CCCCCC3777777F7F777777F008888070888
        8003777777777777777F0F0770F7F0770F0373F33337F333337370FFFFF7FFFF
        F07337F33337F33337F370FFFB99FBFFF07337F33377F33337F330FFBF99BFBF
        F033373F337733333733370BFBF7FBFB0733337F333FF3337F33370FBF98BFBF
        0733337F3377FF337F333B0BFB990BFB03333373FF777FFF73333FB000B99000
        B33333377737777733333BFBFBFB99FBF33333333FF377F333333FBF99BF99BF
        B333333377F377F3333333FB99FB99FB3333333377FF77333333333FB9999FB3
        333333333777733333333333FBFBFB3333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = spb1Click
    end
    object pnFr_To: TPanel
      Left = 120
      Top = 6
      Width = 266
      Height = 28
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      object Label1: TLabel
        Left = 124
        Top = 7
        Width = 8
        Height = 13
        Caption = '~'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DTP_F: TDateTimePicker
        Left = 2
        Top = 4
        Width = 100
        Height = 21
        Date = 36404.425363541700000000
        Time = 36404.425363541700000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxDate = 219512.000000000000000000
        MinDate = -36522.000000000000000000
        ParentFont = False
        TabOrder = 0
      end
      object DTP_T: TDateTimePicker
        Left = 159
        Top = 4
        Width = 100
        Height = 21
        Date = 36404.425363541700000000
        Time = 36404.425363541700000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxDate = 219512.000000000000000000
        MinDate = -36522.000000000000000000
        ParentFont = False
        TabOrder = 1
      end
    end
    object pnProd: TPanel
      Left = 120
      Top = 3
      Width = 264
      Height = 34
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object Label2: TLabel
        Left = 86
        Top = 9
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 18
        Top = 9
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 140
        Top = 9
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 200
        Top = 10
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
      object stxType: TStaticText
        Left = 3
        Top = 6
        Width = 14
        Height = 20
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = 'Q'
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 0
      end
      object edtDept: TEdit
        Left = 31
        Top = 5
        Width = 53
        Height = 21
        Color = clInfoBk
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 1
        Text = 'PHMAM'
        OnExit = edtDeptExit
      end
      object edtSeq: TEdit
        Left = 152
        Top = 7
        Width = 46
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 2
        Text = '0'
        OnChange = edtSeqChange
        OnExit = edtSeqExit
      end
      object edtTo: TEdit
        Left = 212
        Top = 7
        Width = 46
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 3
        Text = '0'
        OnChange = edtSeqChange
        OnExit = edtSeqExit
      end
      object edYear: TEdit
        Left = 96
        Top = 5
        Width = 42
        Height = 21
        Color = clInfoBk
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 4
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 4
        Text = '1999'
        OnExit = edtDeptExit
      end
    end
    object bbtSearch: TBitBtn
      Left = 766
      Top = 8
      Width = 96
      Height = 53
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbtSearchClick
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
    object stxName: TStaticText
      Left = 123
      Top = 38
      Width = 194
      Height = 20
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
    end
    object gbx1: TGroupBox
      Left = 434
      Top = 5
      Width = 324
      Height = 64
      TabOrder = 2
      Visible = False
      object Label8: TLabel
        Left = 50
        Top = 39
        Width = 45
        Height = 13
        Caption = #49373#49328#51068
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 201
        Top = 15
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
      object spbDate: TSpeedButton
        Left = 14
        Top = 10
        Width = 83
        Height = 22
        GroupIndex = 1
        Caption = #49373#49328#51648#49884#51068
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dtpDate: TDateTimePicker
        Left = 100
        Top = 36
        Width = 99
        Height = 21
        Date = 36310.425363541700000000
        Time = 36310.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxDate = 219512.000000000000000000
        MinDate = -36522.000000000000000000
        TabOrder = 0
        OnChange = dtpDateChange
      end
      object dtpOrder: TDateTimePicker
        Left = 100
        Top = 11
        Width = 99
        Height = 21
        Date = 36310.425363541700000000
        Time = 36310.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxDate = 219512.000000000000000000
        MinDate = -36522.000000000000000000
        TabOrder = 1
        OnChange = dtpDateChange
      end
      object dtpOrder_T: TDateTimePicker
        Left = 216
        Top = 11
        Width = 99
        Height = 21
        Date = 36310.425363541700000000
        Time = 36310.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxDate = 219512.000000000000000000
        MinDate = -36522.000000000000000000
        TabOrder = 2
        OnChange = dtpDateChange
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 445
    Width = 902
    Height = 57
    Align = alBottom
    TabOrder = 3
    object spb2: TSpeedButton
      Left = 142
      Top = 8
      Width = 142
      Height = 41
      Hint = #51228#51228#53076#46300#50640' '#45824#54620' '#50896#47308' '#51116#44256#47049' '#51312#54924' '#49884' '#49324#50857#54620#45796'.'
      Caption = #50896#47308#51116#44256#47049#51312#54924
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        0000377777777777777707FFFFFFFFFFFF70773FF33333333F770F77FFFFFFFF
        77F07F773FFFFFFF77F70FFF7700000000007F337777777777770FFFFF0FFFFF
        FFF07F333F7F3FFFF3370FFF700F0000FFF07F3F777F777733370F707F0FFFFF
        FFF07F77337F3FFFFFF7007EEE0F000000F077FFFF7F777777370777770FFFFF
        FFF07777777F3FFFFFF7307EEE0F000000F03773FF7F7777773733707F0FFFFF
        FFF03337737F3FFF33373333700F000FFFF03333377F77733FF73333330FFFFF
        00003333337F3FF377773333330F00FF0F033333337F77337F733333330FFFFF
        00333333337FFFFF773333333300000003333333337777777333}
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = spb2Click
    end
    object btnClose: TBitBtn
      Left = 773
      Top = 8
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
    object btnSave: TBitBtn
      Left = 620
      Top = 8
      Width = 96
      Height = 41
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 2
      OnClick = btnDeleteClick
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
    object btn8204: TBitBtn
      Left = 10
      Top = 8
      Width = 124
      Height = 41
      Caption = #47932#54408#53076#46300' '#51312#54924
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = btn8204Click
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
    object btnInsert: TBitBtn
      Left = 522
      Top = 8
      Width = 96
      Height = 41
      Caption = #52628#44032'(&I)'
      TabOrder = 1
      OnClick = btnInsertClick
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
    object bbtProd: TBitBtn
      Left = 310
      Top = 8
      Width = 178
      Height = 41
      Caption = #49373#49328#51648#49884#44288#47532#47196' '#51060#46041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbtProdClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555000555
        55555555008880055555555088CCC880555555508C888C8055555508CCCCCCC8
        05555508CECCCCC805555508CEECCCC8055555508C444C805555555088FFF880
        5555555508FFF80555555555508F805555555555508F805555555555508F8055
        55555555508F8055555555550888880555555555500000555555}
    end
  end
  object dbgrdData: TDBGrid
    Left = 0
    Top = 81
    Width = 902
    Height = 343
    Align = alClient
    DataSource = dsr1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnColExit = dbgrdDataColExit
    OnEnter = dbgrdDataEnter
    OnKeyDown = dbgrdDataKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'A_PROD_ODR_CD'
        Title.Alignment = taCenter
        Title.Caption = #51228#51228#53076#46300
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_PROD_ODR_SUBCD'
        Title.Caption = 'SUB'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 17
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_MTR_NM_KOR'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51228' '#51228' '#47749
        Width = 251
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'B_SZ'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44508' '#44201
        Width = 150
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'C_UNT'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Width = 34
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'CONV_QTY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Caption = #49324#50857#54872#49328#49688#47049
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 1
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_PLAN_STCK'
        Title.Alignment = taCenter
        Title.Caption = #49373#49328#51648#49884#47049
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_REAL_PROD'
        Title.Alignment = taCenter
        Title.Caption = #49892#49373#49328#47049
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 78
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'A_SEQ'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #49373#49328#48264#54840
        Width = 69
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'PROD_IN_NO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51077#44256#48264#54840
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 71
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'StateFlg'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #49345#53468
        Width = 33
        Visible = True
      end>
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 424
    Width = 902
    Height = 21
    DataSource = dsr1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
    Align = alBottom
    Flat = True
    Hints.Strings = (
      #47592#50526
      #50526#51004#47196
      #46244#47196
      #47592#46244
      #52628#44032
      #49325#51228
      #49688#51221
      #51200#51109
      #52712#49548
      #49325#51228#52712#49548)
    ParentShowHint = False
    ConfirmDelete = False
    ShowHint = True
    TabOrder = 2
    BeforeAction = DBNavigator1BeforeAction
  end
  object lstQty: TListBox
    Left = 724
    Top = 180
    Width = 137
    Height = 153
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 4
    Visible = False
  end
  object lstProd: TListBox
    Left = 580
    Top = 180
    Width = 137
    Height = 153
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 5
    Visible = False
  end
  object Panel_Won: TPanel
    Left = 0
    Top = 502
    Width = 902
    Height = 80
    Align = alBottom
    TabOrder = 6
    object dbgd_Won: TDBGrid
      Left = 1
      Top = 1
      Width = 900
      Height = 78
      Align = alClient
      DataSource = DS_Won
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'ROWNUM'
          Title.Alignment = taCenter
          Title.Caption = #48264#54840
          Width = 33
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_RAW_ASSET_CLS'
          Title.Alignment = taCenter
          Title.Caption = #51088#49328
          Width = 30
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_RAW_MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #50896#47308#53076#46300
          Width = 60
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_RAW_MTR_SUBCD'
          Title.Alignment = taCenter
          Title.Caption = 'SUB'
          Width = 24
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_MGT_DEPT'
          Title.Alignment = taCenter
          Title.Caption = #44288#47532#48512#49436
          Width = 67
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_MTR_NM_KOR'
          Title.Alignment = taCenter
          Title.Caption = #50896' '#47308' '#47749
          Width = 235
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508' '#44201
          Width = 164
          Visible = True
        end
        item
          Alignment = taRightJustify
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_BASIC_USE'
          Title.Alignment = taCenter
          Title.Caption = #44592#48376#49324#50857#47049
          Width = 83
          Visible = True
        end
        item
          Alignment = taRightJustify
          Color = clInfoBk
          Expanded = False
          FieldName = 'C_B_M_STCK_QTY'
          Title.Alignment = taCenter
          Title.Caption = #54788#51116#44256#47049
          Width = 70
          Visible = True
        end
        item
          Alignment = taRightJustify
          Color = clInfoBk
          Expanded = False
          FieldName = 'REAL_QTY'
          Title.Alignment = taCenter
          Title.Caption = #54596#50836' '#51116#44256#47049
          Width = 86
          Visible = True
        end>
    end
  end
  object dsr1: TDataSource
    DataSet = CDSet1
    OnStateChange = dsr1StateChange
    Left = 249
    Top = 242
  end
  object PopupMenu1: TPopupMenu
    Left = 423
    Top = 165
    object N1: TMenuItem
      Caption = #49373#49328' '#51648#49884' '#44288#47532
      OnClick = N1Click
    end
  end
  object DS_Won: TDataSource
    DataSet = CDS_Won
    OnStateChange = dsr1StateChange
    Left = 257
    Top = 334
  end
  object CDSetTmp: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 164
    Top = 128
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    AfterOpen = CDSet1AfterOpen
    BeforeClose = CDSet1BeforeClose
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    Left = 312
    Top = 240
  end
  object CDS_Won: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 312
    Top = 336
  end
  object CDClone: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 336
    Top = 112
  end
  object CDS_Dup: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 568
    Top = 280
  end
end
