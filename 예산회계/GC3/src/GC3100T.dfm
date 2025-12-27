object GC3100S: TGC3100S
  Left = 477
  Top = 543
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GC3100S  '#50696#44552#44592#48376#51221#48372#44288#47532
  ClientHeight = 458
  ClientWidth = 869
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object sgd_accnolist: TStringGrid
    Left = 180
    Top = 42
    Width = 508
    Height = 118
    TabStop = False
    ColCount = 6
    DefaultColWidth = 60
    DefaultRowHeight = 18
    RowCount = 6
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ParentFont = False
    TabOrder = 6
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
    RowHeights = (
      18
      18
      18
      18
      18
      18)
  end
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 869
    Height = 87
    Align = alTop
    Caption = '   '
    TabOrder = 3
    object Label17: TLabel
      Left = 26
      Top = 63
      Width = 48
      Height = 12
      Caption = #51088#44552#51333#47448
    end
    object Label2: TLabel
      Left = 267
      Top = 63
      Width = 48
      Height = 12
      Caption = #50696#44552#51333#47785
    end
    object Label4: TLabel
      Left = 520
      Top = 63
      Width = 48
      Height = 12
      Caption = #50696#52824#44592#44288
    end
    object TLabel
      Left = 26
      Top = 17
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
    object Label6: TLabel
      Left = 755
      Top = 63
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Bevel1: TBevel
      Left = 11
      Top = 43
      Width = 849
      Height = 9
      Shape = bsBottomLine
    end
    object combx_accno: TComboBox
      Left = 89
      Top = 14
      Width = 192
      Height = 20
      Hint = #54868#49332#54364#47484' '#45572#47476#47732' '#44228#51340#51221#48372#47484' '#48380#49688' '#51080#49845#45768#45796'.'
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
      Left = 89
      Top = 59
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 1
      OnChange = ed_KindChange
    end
    object dblcombx_funds_knd: TDBLookupComboBox
      Left = 114
      Top = 59
      Width = 129
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS01
      TabOrder = 2
      OnClick = dblcombx_funds_kndClick
    end
    object ed_Save: TEdit
      Left = 328
      Top = 59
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
      Left = 351
      Top = 59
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
      Left = 578
      Top = 59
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
      Left = 601
      Top = 59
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
      Left = 813
      Top = 59
      Width = 44
      Height = 20
      Hint = #49888#44508#49884' '#48512#50668#54616#51648' '#50506#51004#47732' '#51088#46041#48512#50668#46121#45768#45796'.'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      OnChange = ed_SeqnoChange
    end
    object bbt_sel: TBitBtn
      Left = 761
      Top = 8
      Width = 100
      Height = 35
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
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
  object pn_IJAT: TPanel
    Left = 604
    Top = 108
    Width = 248
    Height = 232
    TabOrder = 0
    Visible = False
    object bbt_ijaExit: TBitBtn
      Left = 172
      Top = 200
      Width = 65
      Height = 24
      Cursor = crHandPoint
      Caption = #45803#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_ijaExitClick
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
    object DBGrid1: TDBGrid
      Left = 8
      Top = 14
      Width = 232
      Height = 177
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'updt_dte'
          Title.Alignment = taCenter
          Title.Caption = #49688#51221#51068
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'old_rat'
          Title.Alignment = taCenter
          Title.Caption = #48320#44221#51204
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'new_rat'
          Title.Alignment = taCenter
          Title.Caption = #48320#44221#54980
          Width = 60
          Visible = True
        end>
    end
  end
  object Panel2: TPanel
    Left = 16
    Top = 108
    Width = 81
    Height = 25
    Caption = 'Panel2'
    Color = 8761814
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
  end
  object Panel1: TPanel
    Left = 13
    Top = 107
    Width = 81
    Height = 24
    Caption = #44228#50557#49324#54637
    Color = 12309223
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
  end
  object Panel3: TPanel
    Left = 0
    Top = 411
    Width = 869
    Height = 47
    Align = alBottom
    Caption = '   '
    TabOrder = 5
    object bbt_New: TBitBtn
      Left = 466
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Hint = #51312#54924#51312#44148#44284' '#51312#54924#45236#50857#51012'  Clear'#54633#45768#45796'. '
      Caption = 'Clear(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_NewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        033333777777777773333330777777703333333773F333773333333330888033
        33333FFFF7FFF7FFFFFF0000000000000003777777777777777F0FFFFFFFFFF9
        FF037F3333333337337F0F78888888887F037F33FFFFFFFFF37F0F7000000000
        8F037F3777777777F37F0F70AAAAAAA08F037F37F3333337F37F0F70ADDDDDA0
        8F037F37F3333337F37F0F70A99A99A08F037F37F3333337F37F0F70A99A99A0
        8F037F37F3333337F37F0F70AAAAAAA08F037F37FFFFFFF7F37F0F7000000000
        8F037F3777777777337F0F77777777777F037F3333333333337F0FFFFFFFFFFF
        FF037FFFFFFFFFFFFF7F00000000000000037777777777777773}
      NumGlyphs = 2
    end
    object bbt_save: TBitBtn
      Left = 565
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Hint = #49888#44508'/'#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_saveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
    end
    object bbt_acclist: TBitBtn
      Left = 8
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Hint = #44228#51340#50640' '#45824#54620' '#50696#44552#45236#50669#51012' '#51312#54924#54868#47732#51004#47196' '#51060#46041#54633#45768#45796'.'
      Caption = #44144#47000#45236#50669
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbt_acclistClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000000
        055557777777777775F508888888888880557F5FFFFFFFFFF75F080000000000
        88057577777777775F755080FFFFFF05088057F7FFFFFF7575F70000000000F0
        F08077777777775757F70FFFFFFFFF0F008075F5FF5FF57577F750F00F00FFF0
        F08057F775775557F7F750FFFFFFFFF0F08057FF5555555757F7000FFFFFFFFF
        0000777FF5FFFFF577770900F00000F000907F775777775777F7090FFFFFFFFF
        00907F7F555555557757000FFFFFFFFF0F00777F5FFF5FF57F77550F000F00FF
        0F05557F777577557F7F550FFFFFFFFF0005557F555FFFFF7775550FFF000000
        05555575FF777777755555500055555555555557775555555555}
      NumGlyphs = 2
    end
    object bbt_closlist: TBitBtn
      Left = 107
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Hint = #44228#51340#50640' '#45824#54620' '#54644#51648#45236#50669' '#51312#54924#48143' '#44288#47532#54868#47732#51004#47196' '#51060#46041#54633#45768#45796'.'
      Caption = #54644#51648#44288#47532
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbt_closlistClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300033300000
        00003777FF377777777707070330FFFFFFF077777F37F3FF3FF707370330F00F
        00F077F77F37F773773707370330FFFFFFF077F77F37F3FFFF3707070330F000
        0FF077777337F777733730003330FFFFFFF037773337F3FF3FF733033330F00F
        0000337FFF37F773777733000330FFFF0FF033777FF7F3FF7F3733007030F08F
        0F03337777F7F7737F7330703700FFFF003337773777FFFF7733307333700000
        0333377FF37777777FFF33073070333000033377F777FF37777F333077000307
        7770333777777F7777773333003300003300333377337777FF77333333333307
        7770333333333377777733333333333000033333333333377773}
      NumGlyphs = 2
    end
    object bbt_Delete: TBitBtn
      Left = 664
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 2
      OnClick = bbt_DeleteClick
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
    object bbt_exit: TBitBtn
      Left = 763
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_exitClick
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
  object pn_data: TPanel
    Left = 0
    Top = 87
    Width = 869
    Height = 324
    Align = alClient
    Caption = '   '
    TabOrder = 4
    object Label7: TLabel
      Left = 26
      Top = 66
      Width = 48
      Height = 12
      Caption = #44060#49444#51068#51088
    end
    object Label9: TLabel
      Left = 267
      Top = 183
      Width = 48
      Height = 12
      Caption = #50672' '#51060' '#50984
    end
    object Label10: TLabel
      Left = 381
      Top = 183
      Width = 6
      Height = 12
      Caption = '%'
    end
    object Label11: TLabel
      Left = 267
      Top = 210
      Width = 48
      Height = 12
      Caption = #48277#51064#49464#50984
    end
    object Label12: TLabel
      Left = 380
      Top = 210
      Width = 6
      Height = 12
      Caption = '%'
    end
    object Label13: TLabel
      Left = 267
      Top = 155
      Width = 48
      Height = 12
      Caption = #51060#51088#51648#44553
    end
    object Label14: TLabel
      Left = 26
      Top = 155
      Width = 48
      Height = 12
      Caption = #44228#50557#44552#50529
    end
    object Label15: TLabel
      Left = 26
      Top = 183
      Width = 48
      Height = 12
      Caption = #50900#45225#51077#50529
    end
    object Label16: TLabel
      Left = 267
      Top = 235
      Width = 48
      Height = 12
      Caption = #51201'    '#50836
    end
    object Label18: TLabel
      Left = 26
      Top = 210
      Width = 48
      Height = 12
      Caption = #45225#51077#51068#51088
    end
    object Label19: TLabel
      Left = 115
      Top = 210
      Width = 48
      Height = 12
      Caption = #51068'('#47588#50900')'
    end
    object Label22: TLabel
      Left = 15
      Top = 261
      Width = 60
      Height = 12
      Caption = #52509#45225#51077#54943#49688
    end
    object Label5: TLabel
      Left = 26
      Top = 114
      Width = 48
      Height = 12
      Caption = #54644#51648#51068#51088
    end
    object Label3: TLabel
      Left = 396
      Top = 183
      Width = 36
      Height = 12
      Caption = #51201#50857#51068
    end
    object Label23: TLabel
      Left = 26
      Top = 235
      Width = 48
      Height = 12
      Caption = #50696#52824#50896#44552
    end
    object Label24: TLabel
      Left = 239
      Top = 276
      Width = 528
      Height = 12
      Caption = #44228#50557#44552#50529'-('#51221#44592' '#50696#44552'/'#51201#44552', '#51201#47549#49885#47785#51201#49888#53441', '#49888#51333#51201#47549#49888#53441', '#53945#51221#44552#51204#49888#53441', '#54364#51648#50612#51020', CD, MMF)'
      Visible = False
    end
    object Label25: TLabel
      Left = 239
      Top = 297
      Width = 534
      Height = 12
      Caption = #50696#52824#50896#44552'-('#45817#51340', '#48372#53685', '#51221#44592#51201#44552', '#51201#47549#49885#47785#51201#49888#53441', '#49888#51333#51201#47549#49888#53441', '#44592#50629#44552#51204#49888#53441', '#44592#50629#51088#50976#50696#44552')'
      Visible = False
    end
    object Label8: TLabel
      Left = 26
      Top = 89
      Width = 48
      Height = 12
      Caption = #47564#44592#51068#51088
    end
    object Label20: TLabel
      Left = 234
      Top = 89
      Width = 12
      Height = 12
      Caption = #51068
    end
    object lbl_msg: TLabel
      Left = 120
      Top = 25
      Width = 223
      Height = 12
      Caption = #54644#51648#44228#51340#51077#45768#45796'. '#49688#51221#54624#49688' '#50630#49845#45768#45796'.'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object Label21: TLabel
      Left = 267
      Top = 66
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Label26: TLabel
      Left = 267
      Top = 89
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object pn_term: TPanel
      Left = 189
      Top = 85
      Width = 42
      Height = 20
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = ' '
      Color = 14342874
      TabOrder = 0
    end
    object bbt_ija: TBitBtn
      Left = 539
      Top = 176
      Width = 86
      Height = 27
      Caption = #51060#50984#51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_ijaClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
        73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
        0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
        0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
        0333337F777777737F333308888888880333337F333333337F33330888888888
        03333373FFFFFFFF733333700000000073333337777777773333}
      NumGlyphs = 2
    end
    object dtp_cont_dte: TDateTimePicker
      Left = 89
      Top = 62
      Width = 100
      Height = 20
      Date = 36075.581380555560000000
      Time = 36075.581380555560000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = dtp_cont_dteChange
    end
    object dtp_edte: TDateTimePicker
      Left = 89
      Top = 85
      Width = 99
      Height = 20
      Date = 36440.581380555560000000
      Time = 36440.581380555560000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = dtp_cont_dteChange
    end
    object med_close_dte: TMaskEdit
      Left = 89
      Top = 110
      Width = 79
      Height = 20
      TabStop = False
      Color = 14342874
      EditMask = '####-##-##;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 4
      Text = '20040513'
    end
    object DBE3: TDBEdit
      Left = 89
      Top = 151
      Width = 139
      Height = 20
      DataField = 'CONT_MONY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
      OnChange = DBE3Change
    end
    object DBE5: TDBEdit
      Left = 89
      Top = 179
      Width = 139
      Height = 20
      DataField = 'MONTH_PY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object DBE6: TDBEdit
      Left = 89
      Top = 206
      Width = 25
      Height = 20
      DataField = 'PY_DTE'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object DBE4: TDBEdit
      Left = 89
      Top = 231
      Width = 139
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'SV_REMAINDER'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 8
    end
    object DBE7: TDBEdit
      Left = 89
      Top = 257
      Width = 38
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'T_PY_CNT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 9
    end
    object dbed_acct_cd: TDBEdit
      Left = 328
      Top = 62
      Width = 52
      Height = 20
      DataField = 'ACCT_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
      OnChange = dbed_acct_cdChange
    end
    object DBLookupComboBox2: TDBLookupComboBox
      Left = 380
      Top = 62
      Width = 163
      Height = 20
      DataField = 'acct_cd_lk'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
      OnClick = DBLookupComboBox2Click
    end
    object dbed_hospi: TDBEdit
      Left = 328
      Top = 85
      Width = 52
      Height = 20
      DataField = 'HOSPI'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
      OnChange = dbed_hospiChange
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 380
      Top = 85
      Width = 163
      Height = 20
      DataField = 'hospi_lk'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 13
      OnClick = DBLookupComboBox1Click
    end
    object DBEdit1: TDBEdit
      Left = 328
      Top = 152
      Width = 47
      Height = 20
      DataField = 'IJA_CLS_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 14
      OnChange = DBEdit1Change
    end
    object DBLCBox11: TDBLookupComboBox
      Left = 375
      Top = 152
      Width = 163
      Height = 20
      DataField = 'IJA_CLS_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS11
      TabOrder = 15
      OnClick = DBLCBox11Click
      OnKeyDown = DBLCBox11KeyDown
    end
    object DBE1: TDBEdit
      Left = 328
      Top = 179
      Width = 49
      Height = 20
      DataField = 'YR_RAT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 16
    end
    object DTP4: TDateTimePicker
      Left = 441
      Top = 179
      Width = 97
      Height = 20
      Date = 36440.581380555560000000
      Time = 36440.581380555560000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 17
      OnChange = DTP4Change
    end
    object DBE2: TDBEdit
      Left = 328
      Top = 206
      Width = 49
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'COTAX_RAT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 18
    end
    object DBE8: TDBEdit
      Left = 328
      Top = 231
      Width = 459
      Height = 20
      DataField = 'COMMENTS'
      DataSource = DS1
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 19
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 351
    Top = 8
  end
  object DataSource1: TDataSource
    DataSet = CDS_IJAT
    Left = 636
    Top = 172
  end
  object CDSetACC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_NM'
      ''
      '')
    Left = 544
    Top = 138
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeOpen = CDSet1BeforeOpen
    AfterOpen = CDSet1AfterOpen
    AfterClose = CDSet1AfterClose
    AfterInsert = CDSet1AfterInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT '#9'A.FUNDS_KND_CD               FUNDS_KND_CD,'#9
      ' '#9#9'A.SVG_CD                     SVG_CD    ,'#9' '#9#9
      ' '#9#9'A.ACCNO                      ACCNO     ,'#9
      ' '#9#9'A.ACCT_CD                    ACCT_CD'#9','#9
      ' '#9#9'A.BNK_CD                     BNK_CD    , '#9#9
      ' '#9#9'A.SEQNO                      SEQNO     ,'
      ' '#9#9'A.REGDTE                     REGDTE    ,'#9
      ' '#9#9'A.REG_USR                    REG_USR   ,'#9
      ' '#9#9'A.UPDT_DTETM                 UPDT_DTETM'#9','#9
      ' '#9#9'A.UPDTPS                     UPDTPS'#9','#9
      ' '#9#9'A.CONT_DTE                   CONT_DTE'#9','#9
      ' '#9#9'A.EDTE                       EDTE'#9','#9
      ' '#9#9'A.CLOSE_DTE                  CLOSE_DTE'#9','#9
      ' '#9#9'A.IJA_CLS_CD                 IJA_CLS_CD'#9','#9
      ' '#9#9'ISNULL(A.YR_RAT,0)           YR_RAT   ,'#9
      ' '#9#9'ISNULL(D.IJA_DTE,A.CONT_DTE) IJA_DTE,'
      ' '#9#9'ISNULL(C.COTAX_RAT,0)        COTAX_RAT,'#9
      ' '#9#9'ISNULL(A.CONT_MONY,0)        CONT_MONY,'#9
      ' '#9#9'ISNULL(B.SV_REMAINDER,0)     SV_REMAINDER,'#9
      ' '#9#9'A.PY_DTE                     PY_DTE,'#9
      ' '#9#9'ISNULL(A.MONTH_PY,0)         MONTH_PY,'#9
      ' '#9#9'A.IJA_ACQ_DTE'#9'             IJA_ACQ_DTE,'#9
      ' '#9#9'A.TERM_CLS_CD'#9'             TERM_CLS_CD,'#9
      
        ' '#9#9'case ISNULL(A.MONTH_PY,0) WHEN 0 THEN 0 else (ISNULL(B.SV_REM' +
        'AINDER,0)/A.MONTH_PY) END T_PY_CNT,'#9
      ' '#9#9'A.COMMENTS                   COMMENTS,'
      ' '#9#9'A.HOSPI                      HOSPI'#9
      '   FROM GCMSVMBT A,  '
      #9'    ('
      #9'        SELECT FUNDS_KND_CD, '
      #9'               SVG_CD, '
      #9'               BNK_CD, '
      #9'               SEQNO,'
      #9'               MAX(UPDT_DTE)  IJA_DTE'
      #9'          FROM GCMNIJAT'
      #9'         WHERE FUNDS_KND_CD = '#39'1'#39
      '                   AND SVG_CD   = '#39'P'#39
      '                   AND BNK_CD   = '#39'A'#39
      '                   AND SEQNO    = '#39'1'#39
      '             GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO'
      '        ) D,'
      #9'    ('
      #9'        SELECT AFT_COTAX   COTAX_RAT'
      '              FROM GCCTXCHT '
      '             WHERE UPDT_DTE = ( SELECT MAX(UPDT_DTE)'
      '                                  FROM GCCTXCHT'
      
        '                                 WHERE UPDT_DTE <= CONVERT(VARCH' +
        'AR(10), GETDATE(), 112)   )  '
      '        ) C,'
      #9'    ('
      #9'        SELECT FUNDS_KND_CD, '
      #9'               SVG_CD,'
      #9'               BNK_CD, '
      #9'               SEQNO, '
      
        #9'               (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)) SV_REM' +
        'AINDER'
      #9'          FROM GCMSVDYT '
      
        #9'         WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DT' +
        'E) IN '
      
        #9'       ( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FI' +
        'S_DTE)'
      #9'           FROM GCMSVDYT'
      #9'          WHERE FIS_DTE <= CONVERT(VARCHAR(10), GETDATE(), 112)'
      #9'            AND FUNDS_KND_CD = '#39'1'#39
      '                AND SVG_CD       = '#39'P'#39
      '                AND BNK_CD       = '#39'A'#39
      '                AND SEQNO        = '#39'1'#39
      #9'          GROUP BY FUNDS_KND_CD, SVG_CD,BNK_CD, SEQNO ) '
      #9'    ) B   '
      '  WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD'
      '    AND B.SVG_CD       =* A.SVG_CD           '
      '    AND B.BNK_CD       =* A.BNK_CD'
      '    AND B.SEQNO        =* A.SEQNO           '
      '    AND D.FUNDS_KND_CD =* A.FUNDS_KND_CD'
      '    AND D.SVG_CD       =* A.SVG_CD           '
      '    AND D.BNK_CD       =* A.BNK_CD'
      '    AND D.SEQNO        =* A.SEQNO           '
      '    AND A.ACCNO LIKE rtrim('#39#39') + '#39'%'#39
      '    AND A.FUNDS_KND_CD = '#39'1'#39
      '    AND A.SVG_CD       = '#39'P'#39
      '    AND A.BNK_CD       = '#39'A'#39
      '    AND A.SEQNO        = '#39'1'#39)
    Left = 320
    Top = 8
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1SVG_CD: TStringField
      FieldName = 'SVG_CD'
      Size = 2
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 5
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1UPDT_DTETM: TDateTimeField
      FieldName = 'UPDT_DTETM'
    end
    object CDSet1UPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSet1CONT_DTE: TStringField
      FieldName = 'CONT_DTE'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet1CLOSE_DTE: TStringField
      FieldName = 'CLOSE_DTE'
      Size = 10
    end
    object CDSet1IJA_CLS_CD: TStringField
      FieldName = 'IJA_CLS_CD'
      Size = 2
    end
    object CDSet1YR_RAT: TBCDField
      FieldName = 'YR_RAT'
      Precision = 4
      Size = 2
    end
    object CDSet1IJA_DTE: TStringField
      FieldName = 'IJA_DTE'
      Size = 10
    end
    object CDSet1COTAX_RAT: TBCDField
      FieldName = 'COTAX_RAT'
      Precision = 4
      Size = 2
    end
    object CDSet1CONT_MONY: TBCDField
      FieldName = 'CONT_MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SV_REMAINDER: TBCDField
      FieldName = 'SV_REMAINDER'
      DisplayFormat = '\#,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1PY_DTE: TStringField
      FieldName = 'PY_DTE'
      Size = 10
    end
    object CDSet1MONTH_PY: TBCDField
      FieldName = 'MONTH_PY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1IJA_ACQ_DTE: TStringField
      FieldName = 'IJA_ACQ_DTE'
      Size = 10
    end
    object CDSet1TERM_CLS_CD: TStringField
      FieldName = 'TERM_CLS_CD'
      Size = 4
    end
    object CDSet1T_PY_CNT: TBCDField
      FieldName = 'T_PY_CNT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 19
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1hospi_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'hospi_lk'
      LookupDataSet = GCCmnDMS.CDSet18
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'hospi'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1acct_cd_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acct_cd_lk'
      LookupDataSet = CDSetACC
      LookupKeyFields = 'acct_cd'
      LookupResultField = 'acct_nm'
      KeyFields = 'acct_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1ija_cls_cd_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'ija_cls_cd_lk'
      LookupDataSet = GCCmnDMS.CDSet11
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ija_cls_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
  object CDS_IJAT: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT FUNDS_KND_CD ,'
      ' '#9'   SVG_CD,'#9
      ' '#9'   BNK_CD,'#9
      ' '#9'   SEQNO,'#9
      ' '#9'   UPDT_DTE,'
      ' '#9'   UPDTPS,'
      ' '#9'   ISNULL(OLD_RAT,0) OLD_RAT,'
      ' '#9'   ISNULL(NEW_RAT,0) NEW_RAT'
      '  FROM GCMNIJAT'
      ' WHERE FUNDS_KND_CD LIKE rtrim('#39#39') + '#39'%'#39'  '
      '   AND SVG_CD       LIKE rtrim('#39#39') + '#39'%'#39'         '
      '   AND BNK_CD       LIKE rtrim('#39#39') + '#39'%'#39'            '
      '   AND SEQNO        LIKE rtrim('#39#39')  + '#39'%'#39' ')
    Left = 616
    Top = 170
  end
end
