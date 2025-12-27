object GB2810S: TGB2810S
  Left = 271
  Top = 205
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GB2810S-'#44049#51333#44540#47196#49548#46301#49464' '#51613#47749#50896' '#52636#47141
  ClientHeight = 585
  ClientWidth = 426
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
  object Label11: TLabel
    Left = 55
    Top = 539
    Width = 68
    Height = 19
    Alignment = taCenter
    AutoSize = False
    Caption = #54633'    '#44228
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Layout = tlCenter
  end
  object lb_tot_pay: TLabel
    Left = 128
    Top = 539
    Width = 129
    Height = 19
    Alignment = taRightJustify
    AutoSize = False
    Color = clBtnFace
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
    Layout = tlCenter
  end
  object lb_tot_tax: TLabel
    Left = 262
    Top = 539
    Width = 107
    Height = 19
    Alignment = taRightJustify
    AutoSize = False
    Color = clBtnFace
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
    Layout = tlCenter
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 426
    Height = 77
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object lb_Id: TLabel
      Left = 139
      Top = 18
      Width = 104
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840'/'#49457#47749
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object bbt_Query: TBitBtn
      Left = 147
      Top = 48
      Width = 82
      Height = 25
      Caption = #51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_QueryClick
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
    object bbt_Exit: TBitBtn
      Left = 313
      Top = 48
      Width = 82
      Height = 25
      Caption = #51333#47308
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_ExitClick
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
    object ed_Id: TEdit
      Left = 246
      Top = 18
      Width = 70
      Height = 20
      CharCase = ecUpperCase
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      ParentFont = False
      TabOrder = 0
      OnKeyDown = ed_IdKeyDown
      OnKeyPress = ed_IdKeyPress
    end
    object ed_Nm: TEdit
      Left = 317
      Top = 18
      Width = 72
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      OnKeyPress = ed_NmKeyPress
    end
    object bbt_Preview: TBitBtn
      Left = 230
      Top = 48
      Width = 82
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_PreviewClick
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
    object rg_Sel_Print: TRadioGroup
      Left = 7
      Top = 7
      Width = 128
      Height = 34
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #54620#44544
        #50689#47928)
      ParentFont = False
      TabOrder = 5
    end
  end
  object gbx_Display: TGroupBox
    Left = 0
    Top = 77
    Width = 426
    Height = 123
    Align = alTop
    Caption = #44060#51064#51221#48372
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label15: TLabel
      Left = 1
      Top = 26
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #49457'   '#47749
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label1: TLabel
      Left = 1
      Top = 49
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51649'   '#51333
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 1
      Top = 96
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #49548'   '#49549
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label17: TLabel
      Left = 1
      Top = 72
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51649'   '#44553
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label7: TLabel
      Left = 196
      Top = 96
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #54840'    '#48393
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 196
      Top = 72
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51077' '#49324' '#51068
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label10: TLabel
      Left = 196
      Top = 49
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#48124#48264#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label12: TLabel
      Left = 196
      Top = 26
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #50689#47928#49457#47749
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object dbed_Nm: TDBEdit
      Left = 69
      Top = 25
      Width = 100
      Height = 20
      Color = clCream
      DataField = 'NM'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 30
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbed_JobNm: TDBEdit
      Left = 69
      Top = 48
      Width = 100
      Height = 20
      Color = clCream
      DataField = 'Lu_JobNm'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object dbed_CostUntNm: TDBEdit
      Left = 69
      Top = 95
      Width = 100
      Height = 20
      Color = clCream
      DataField = 'Lu_CostUntNm'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_PosrkNm: TDBEdit
      Left = 69
      Top = 71
      Width = 100
      Height = 20
      Color = clCream
      DataField = 'Lu_PosrkNm'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object dbed_Ssn: TDBEdit
      Left = 266
      Top = 48
      Width = 100
      Height = 20
      Color = clCream
      DataField = 'SSN'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_Newpystep: TDBEdit
      Left = 266
      Top = 95
      Width = 43
      Height = 20
      Color = clCream
      DataField = 'NEW_PYSTEP'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_Inhospidt: TDBEdit
      Left = 266
      Top = 71
      Width = 100
      Height = 20
      Color = clCream
      DataField = 'IN_HOSPI_DT'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object dbed_EngNm: TDBEdit
      Left = 266
      Top = 25
      Width = 100
      Height = 20
      Color = clCream
      DataField = 'ENG_NM'
      DataSource = DS_Comm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 30
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
  end
  object gbx_Input: TGroupBox
    Left = 0
    Top = 200
    Width = 426
    Height = 97
    Align = alTop
    Caption = #51077#47141#48512#48516
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clFuchsia
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Label2: TLabel
      Left = 296
      Top = 74
      Width = 12
      Height = 12
      Caption = #45380
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 159
      Top = 71
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #44592#51456#45380#46020
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label5: TLabel
      Left = 1
      Top = 21
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51452'    '#49548
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label8: TLabel
      Left = 1
      Top = 46
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #50857'    '#46020
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label13: TLabel
      Left = 1
      Top = 71
      Width = 68
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #49548#50836#49688#47049
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label3: TLabel
      Left = 117
      Top = 74
      Width = 12
      Height = 12
      Caption = #53685
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object sped_Year: TSpinEdit
      Left = 231
      Top = 70
      Width = 60
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxValue = 3000
      MinValue = 1900
      ParentFont = False
      TabOrder = 0
      Value = 1900
    end
    object sped_Number: TSpinEdit
      Left = 71
      Top = 70
      Width = 42
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxValue = 99
      MinValue = 1
      ParentFont = False
      TabOrder = 1
      Value = 1
    end
    object ed_Address: TEdit
      Left = 71
      Top = 20
      Width = 348
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 76
      ParentFont = False
      TabOrder = 2
    end
    object ed_Object: TEdit
      Left = 71
      Top = 45
      Width = 144
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 20
      ParentFont = False
      TabOrder = 3
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 297
    Width = 426
    Height = 269
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    ParentFont = False
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clBlack
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
    Columns = <
      item
        FieldName = 'Ca_Serial'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'PY_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'PAY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'TAX'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object Memo1: TMemo
    Left = 8
    Top = 400
    Width = 337
    Height = 113
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 4
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 566
    Width = 426
    Height = 19
    Panels = <>
  end
  object DS_Comm: TDataSource
    DataSet = CDSet_Comm
    Left = 244
    Top = 456
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 160
    Top = 456
  end
  object DBSL_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'PAY'
      end
      item
        GroupOperation = goSum
        FieldName = 'TAX'
      end>
    DataSet = CDSet1
    SumListChanged = DBSL_ResultSumListChanged
    Left = 279
    Top = 456
  end
  object CDSet_Comm: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '  SELECT   /*'#44060#51064#48264#54840'        */'#9'A.ID'#9#9'     ID,'
      '  '#9#9'/*'#51649#51333#53076#46300'        */'#9'A.JOBTYPE_CD'#9'JOBTYPE_CD,'
      '  '#9#9'/*'#49457#47749'            */'#9'A.NM'#9#9'     NM,'
      '  '#9#9'/*'#49457#47749'('#50689#47928')      */'#9'B.ENG_NM'#9'     ENG_NM,'
      '  '#9#9'/*'#51452#48124#46321#47197#48264#54840'    */'#9'A.SSN'#9#9'SSN,'
      '  '#9#9'/*'#51649#51333#44396#48516'        */'#9'A.JOBTYPE1_CD'#9'JOBTYPE1_CD,'
      '  '#9#9'/*'#51649#44553#53076#46300'        */'#9'A.POSRK_CD'#9'POSRK_CD,'
      '  '#9#9'/*'#52572#49888#54840#48393'        */'#9'A.NEW_PYSTEP'#9'NEW_PYSTEP,'
      '  '#9#9'/*'#44396#54840#48393'          */'#9'A.OLD_PYSTEP'#9'OLD_PYSTEP,'
      '  '#9#9'/*'#54788#51116#51649#52293#53076#46300'    */'#9'A.CU_DUTY_CD'#9'CU_DUTY_CD,'
      '  '#9#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9'A.COST_UNT_CD'#9'COST_UNT_CD,'
      '  '#9#9'/*'#51077#49324#51068#51088'        */'#9'A.IN_HOSPI_DT'#9'IN_HOSPI_DT,'
      '  '#9#9'/*'#53748#51649#51068#51088'        */'#9'A.RET_DT'#9'     RET_DT,'
      '  '#9#9'/*'#48176#50864#51088'          */'#9'A.SPSE'#9#9'SPSE,'
      '  '#9#9'/*'#49464#44277#51228#48512#50577#44032#51313'  */'#9'A.DTAX_SPRT'#9'DTAX_SPRT,'
      '  '#9#9'/*'#48512#50577#44032#51313'        */'#9'A.SPRT'#9#9'SPRT,'
      '  '#9#9'/*'#44221#47196#48512#50577'        */'#9'A.ROLD_SPRT'#9'ROLD_SPRT,'
      '  '#9#9'/*'#51109#50528#51088'          */'#9'A.CRIPPLE'#9'     CRIPPLE,'
      '  '#9#9'/*'#50668#51088#49464#45824#51452'      */'#9'A.F_HUSEH'#9'     F_HUSEH,'
      '  '#9#9'/*'#47924#51452#53469'          */'#9'A.NO_HOUSE'#9'NO_HOUSE,'
      '  '#9#9'/*'#47582#48268#51060'          */'#9'A.DINCME_D'#9'DINCME_D,'
      '  '#9#9'/*'#51008#54665#53076#46300'1       */'#9'A.PY_BNK_CD1'#9'PY_BNK_CD1,'
      '  '#9#9'/*'#53685#51109#48264#54840'1       */'#9'A.PY_BOOK_1'#9'PY_BOOK_1,'
      '  '#9#9'/*'#50864#54200#48264#54840'        */'#9'B.ADDR_ZIP'#9'ADDR_ZIP,'
      '  '#9#9'/*'#51452#49548'('#49884#44396#46041')    */'#9'C.ZIPNM'#9#9'ADDR2,'
      '  '#9#9'/*'#51452#49548'('#48264#51648')      */'#9'B.ADDR'#9#9'ADDR'
      '   FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C'
      '  WHERE A.ID       = '#39'20755'#39
      '    AND A.ID       *= B.ID'
      '    AND B.ADDR_ZIP *= C.ZIPCODE')
    Left = 200
    Top = 456
    object CDSet_CommID: TStringField
      FieldName = 'ID'
    end
    object CDSet_CommJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_CommNM: TStringField
      FieldName = 'NM'
    end
    object CDSet_CommENG_NM: TStringField
      FieldName = 'ENG_NM'
      Size = 50
    end
    object CDSet_CommSSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet_CommJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_CommPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_CommNEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_CommCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet_CommIN_HOSPI_DT: TStringField
      Alignment = taCenter
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_CommPY_BNK_CD1: TStringField
      FieldName = 'PY_BNK_CD1'
    end
    object CDSet_CommPY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object CDSet_CommLu_JobNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_CommLu_CostUntNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet_CommLu_PosrkNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_PosrkNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    Left = 112
    Top = 456
    object CDSet1RecNo: TStringField
      Alignment = taCenter
      DisplayLabel = #49692#48264
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'Ca_Serial'
      Calculated = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1PY_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #44553#50668#51068#51088
      DisplayWidth = 10
      FieldName = 'PY_DT'
    end
    object CDSet1NAP_DT: TStringField
      FieldName = 'NAP_DT'
    end
    object CDSet1PAY: TFloatField
      DisplayLabel = #44553#50668#50529'('#50896')'
      DisplayWidth = 16
      FieldName = 'PAY'
      DisplayFormat = '#,###'
    end
    object CDSet1TAX: TFloatField
      DisplayLabel = #49464#50529'('#50896')'
      DisplayWidth = 14
      FieldName = 'TAX'
      DisplayFormat = '#,###'
    end
  end
end
