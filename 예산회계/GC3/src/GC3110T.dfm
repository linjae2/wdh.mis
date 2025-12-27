object GC3110S: TGC3110S
  Left = 78
  Top = 92
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GC3110S '#50696#44552#45236#50669#44288#47532
  ClientHeight = 523
  ClientWidth = 869
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object sgd_accnolist: TStringGrid
    Left = 78
    Top = 33
    Width = 508
    Height = 120
    TabStop = False
    ColCount = 6
    DefaultColWidth = 60
    DefaultRowHeight = 18
    RowCount = 6
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 3
    Visible = False
    OnDblClick = sgd_accnolistDblClick
    OnExit = sgd_accnolistExit
    OnKeyDown = sgd_accnolistKeyDown
    ColWidths = (
      8
      76
      134
      120
      87
      57)
  end
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 869
    Height = 95
    Align = alTop
    TabOrder = 0
    object Bevel1: TBevel
      Left = 1
      Top = 50
      Width = 867
      Height = 44
      Align = alBottom
      Style = bsRaised
    end
    object lbl_cap: TLabel
      Left = 319
      Top = 17
      Width = 8
      Height = 13
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TLabel
      Left = 15
      Top = 15
      Width = 52
      Height = 12
      Caption = #44228#51340#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 17
      Top = 66
      Width = 48
      Height = 12
      Caption = #51088#44552#51333#47448
    end
    object Label2: TLabel
      Left = 230
      Top = 66
      Width = 48
      Height = 12
      Caption = #50696#44552#51333#47785
    end
    object Label4: TLabel
      Left = 481
      Top = 67
      Width = 48
      Height = 12
      Caption = #50696#52824#44592#44288
    end
    object Label7: TLabel
      Left = 713
      Top = 66
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object combx_accno: TComboBox
      Left = 78
      Top = 11
      Width = 212
      Height = 20
      Hint = #54868#49332#54364#47484' '#45572#47476#47732' '#44228#51340#51221#48372#47484' '#48380#49688#51080#49845#45768#45796'.'
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentShowHint = False
      ShowHint = True
      Sorted = True
      TabOrder = 0
      OnChange = combx_accnoChange
      OnDropDown = combx_accnoDropDown
      OnKeyDown = combx_accnoKeyDown
    end
    object ed_Kind: TEdit
      Left = 79
      Top = 62
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 1
      OnChange = ed_kindChange
    end
    object dblcombx_funds_knd: TDBLookupComboBox
      Left = 105
      Top = 62
      Width = 116
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS01
      TabOrder = 2
      OnClick = dblcombx_funds_kndClick
    end
    object ed_Save: TEdit
      Left = 292
      Top = 62
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 3
      OnChange = ed_SaveChange
    end
    object dblcombx_save: TDBLookupComboBox
      Left = 314
      Top = 62
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS09
      TabOrder = 4
      OnClick = dblcombx_saveClick
    end
    object ed_Bank: TEdit
      Left = 540
      Top = 62
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 5
      OnChange = ed_BankChange
    end
    object dblcombx_Bank: TDBLookupComboBox
      Left = 564
      Top = 62
      Width = 144
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS08
      TabOrder = 6
      OnClick = dblcombx_BankClick
    end
    object ed_Seqno: TEdit
      Left = 774
      Top = 62
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 7
    end
    object bbt_sel: TBitBtn
      Left = 760
      Top = 8
      Width = 100
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 8
      OnClick = bbt_selClick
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
  object pc_data: TPageControl
    Left = 0
    Top = 95
    Width = 869
    Height = 382
    ActivePage = ts_1
    Align = alClient
    TabOrder = 1
    object ts_1: TTabSheet
      Hint = #50900' '#45225#51077#45236#50669'( '#50900' '#45225#51077#49457' '#50696#44552#47564' '#51312#54924')'
      Caption = #50900#45225#51077#50529' '#45236#50669
      ParentShowHint = False
      ShowHint = True
      object sgd_tmtlist: TStringGrid
        Left = 0
        Top = 0
        Width = 861
        Height = 355
        Align = alClient
        ColCount = 6
        DefaultColWidth = 10
        DefaultRowHeight = 18
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect]
        TabOrder = 0
        OnDrawCell = sgd_tmtlistDrawCell
        ColWidths = (
          10
          111
          81
          184
          184
          182)
      end
    end
    object ts_2: TTabSheet
      Caption = #48120#49688#51060#51088#44228#49345#45236#50669
      ParentShowHint = False
      ShowHint = False
      object sgd_misulist: TStringGrid
        Left = 0
        Top = 0
        Width = 861
        Height = 355
        Align = alClient
        ColCount = 11
        Ctl3D = True
        DefaultColWidth = 10
        DefaultRowHeight = 18
        FixedCols = 0
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect]
        ParentCtl3D = False
        TabOrder = 0
        OnDrawCell = sgd_misulistDrawCell
        ColWidths = (
          31
          81
          91
          83
          111
          49
          36
          34
          121
          118
          70)
      end
    end
    object ts_3: TTabSheet
      Caption = #51333#54633#54788#54889
      object Panel3: TPanel
        Left = 93
        Top = 54
        Width = 625
        Height = 239
        BevelInner = bvLowered
        TabOrder = 0
        object Label1: TLabel
          Left = 130
          Top = 45
          Width = 96
          Height = 12
          Caption = #45225#51077#44552#50529' '#45572#44228'(1)'
        end
        object Label3: TLabel
          Left = 102
          Top = 83
          Width = 120
          Height = 12
          Caption = #50896#44552#44032#49328#51060#51088' '#45572#44228'(2)'
        end
        object Label5: TLabel
          Left = 116
          Top = 122
          Width = 108
          Height = 12
          Caption = #50696#52824#50896#44552' '#52509#50529'(1+2)'
        end
        object Label6: TLabel
          Left = 151
          Top = 160
          Width = 78
          Height = 12
          Caption = #48120#49688#51060#51088' '#45572#44228
        end
        object pn_tottmt: TPanel
          Left = 248
          Top = 41
          Width = 129
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = clWhite
          TabOrder = 0
        end
        object pn_totija: TPanel
          Left = 248
          Top = 79
          Width = 129
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = clWhite
          TabOrder = 1
        end
        object pn_tot: TPanel
          Left = 248
          Top = 118
          Width = 129
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = clWhite
          TabOrder = 2
        end
        object pn_totmisu: TPanel
          Left = 248
          Top = 156
          Width = 129
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = clWhite
          TabOrder = 3
        end
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 477
    Width = 869
    Height = 46
    Align = alBottom
    TabOrder = 2
    object bbt_close: TBitBtn
      Left = 763
      Top = 5
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      TabOrder = 0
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
  end
end
