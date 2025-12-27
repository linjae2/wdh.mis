object GA9720S: TGA9720S
  Left = 269
  Top = 211
  BorderStyle = bsSingle
  Caption = 'GA9720S '#44036#54840#49324#44288#47532
  ClientHeight = 623
  ClientWidth = 973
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 973
    Height = 41
    Align = alTop
    TabOrder = 2
    object bbt_close: TBitBtn
      Left = 420
      Top = 8
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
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
    object bbt_save: TBitBtn
      Left = 340
      Top = 8
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_saveClick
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
    object bbt_find: TBitBtn
      Left = 15
      Top = 8
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_findClick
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
    object bbt_Delete: TBitBtn
      Left = 260
      Top = 8
      Width = 80
      Height = 25
      Caption = #49325#51228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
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
    object BitBtn1: TBitBtn
      Left = 96
      Top = 8
      Width = 84
      Height = 25
      Caption = #49345#49464#51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 180
      Top = 8
      Width = 80
      Height = 25
      Caption = '&Clear'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = BitBtn2Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        55555FFFFFFF5F55FFF5777777757559995777777775755777F7555555555550
        305555555555FF57F7F555555550055BB0555555555775F777F55555550FB000
        005555555575577777F5555550FB0BF0F05555555755755757F555550FBFBF0F
        B05555557F55557557F555550BFBF0FB005555557F55575577F555500FBFBFB0
        B05555577F555557F7F5550E0BFBFB00B055557575F55577F7F550EEE0BFB0B0
        B05557FF575F5757F7F5000EEE0BFBF0B055777FF575FFF7F7F50000EEE00000
        B0557777FF577777F7F500000E055550805577777F7555575755500000555555
        05555777775555557F5555000555555505555577755555557555}
      NumGlyphs = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 973
    Height = 103
    Align = alTop
    TabOrder = 0
    object Label18: TLabel
      Left = 24
      Top = 12
      Width = 60
      Height = 13
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 158
      Top = 12
      Width = 46
      Height = 13
      Caption = #49457'  '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label34: TLabel
      Left = 24
      Top = 52
      Width = 60
      Height = 13
      Caption = #51452#48124#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 592
      Top = 52
      Width = 62
      Height = 13
      Caption = #51649'    '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 790
      Top = 52
      Width = 60
      Height = 13
      Caption = #54788#51116#54840#48393
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label48: TLabel
      Left = 592
      Top = 79
      Width = 75
      Height = 13
      Caption = #55092#51649#51333#47308#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label47: TLabel
      Left = 391
      Top = 79
      Width = 75
      Height = 13
      Caption = #55092#51649#49884#51089#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 207
      Top = 79
      Width = 60
      Height = 13
      Caption = #53748#51649#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 24
      Top = 79
      Width = 60
      Height = 13
      Caption = #51077#49324#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 25
      Top = 34
      Width = 280
      Height = 4
    end
    object Label3: TLabel
      Left = 207
      Top = 52
      Width = 60
      Height = 13
      Caption = #49548#49549#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 391
      Top = 52
      Width = 45
      Height = 13
      Caption = #44540#47924#51648
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbed_ID: TDBEdit
      Left = 87
      Top = 8
      Width = 46
      Height = 21
      DataField = 'ID'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 0
      OnChange = dbed_IDChange
      OnKeyDown = dbed_IDKeyDown
    end
    object dbed_NM: TDBEdit
      Left = 206
      Top = 8
      Width = 97
      Height = 21
      TabStop = False
      DataField = 'NM'
      DataSource = DSnm
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = dbed_NMKeyPress
    end
    object dbed_SSN: TDBEdit
      Left = 88
      Top = 48
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'SSN'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_Lu_POSRK_CD: TDBEdit
      Left = 672
      Top = 48
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_POSRK_CD'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object dbed_PYSTEP: TDBEdit
      Left = 871
      Top = 48
      Width = 49
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'PYSTEP'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_SUSPN_TO: TDBEdit
      Left = 672
      Top = 75
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'SUSPN_TO'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object dbed_SUSPN_FROM: TDBEdit
      Left = 472
      Top = 75
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'SUSPN_FROM'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object dbed_IN_DTE: TDBEdit
      Left = 88
      Top = 75
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IN_DTE'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 7
    end
    object dbed_RET_DTE: TDBEdit
      Left = 272
      Top = 75
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'RET_DTE'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
    end
    object dbchbx_MRY: TDBCheckBox
      Left = 792
      Top = 76
      Width = 97
      Height = 17
      TabStop = False
      AllowGrayed = True
      Caption = #44208#54844#50668#48512
      DataField = 'MRY'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
    end
    object dbed_DEPT_CD: TDBEdit
      Left = 272
      Top = 48
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_DEPT_CD'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 10
    end
    object dbed_COST_UNIT_CD: TDBEdit
      Left = 472
      Top = 48
      Width = 105
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_COST_UNT_CD'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 11
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 144
    Width = 973
    Height = 244
    Align = alTop
    Enabled = False
    TabOrder = 1
    object Label8: TLabel
      Left = 13
      Top = 135
      Width = 75
      Height = 13
      Caption = #55148#47581#44540#47924#51648
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 13
      Top = 160
      Width = 78
      Height = 13
      Caption = #48708'      '#44256
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 9
      Top = 59
      Width = 45
      Height = 13
      Caption = #51204#48337#46041
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 9
      Top = 84
      Width = 120
      Height = 13
      Caption = #54788#44540#47924#51648#48156#47161#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbb_DEPT4: TComboBox
      Left = 60
      Top = 55
      Width = 133
      Height = 21
      Color = 14548991
      DropDownCount = 10
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 5
      TabStop = False
      Visible = False
      OnClick = cbb_DEPT4Click
      OnExit = cbb_DEPT4Exit
      OnKeyPress = cbb_DEPT4KeyPress
    end
    object dblkcb_PAST: TDBLookupComboBox
      Left = 60
      Top = 55
      Width = 133
      Height = 21
      DataField = 'PAST_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS_dept
      TabOrder = 1
      OnEnter = dblkcb_PASTEnter
    end
    object DTP1: TDateTimePicker
      Left = 68
      Top = 100
      Width = 123
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
      OnCloseUp = DTP1CloseUp
      OnEnter = DTP1Enter
    end
    object DBRadioGroup1: TDBRadioGroup
      Left = 9
      Top = 8
      Width = 185
      Height = 40
      Caption = '< '#51320#50629#54617#44368' GRADE >'
      Columns = 2
      DataField = 'SCHOOL_GRD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      Items.Strings = (
        '3'#45380#51228
        '4'#45380#51228)
      ParentFont = False
      TabOrder = 0
      Values.Strings = (
        '1'
        '2')
    end
    object GroupBox1: TGroupBox
      Left = 202
      Top = 8
      Width = 762
      Height = 115
      Caption = '< '#45824#54617#50896' '#49324#54637' >'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object Bevel4: TBevel
        Left = 9
        Top = 17
        Width = 744
        Height = 41
      end
      object Bevel2: TBevel
        Left = 9
        Top = 67
        Width = 744
        Height = 41
      end
      object Label1: TLabel
        Left = 16
        Top = 32
        Width = 77
        Height = 13
        Caption = #9670' '#49437' '#49324' :'
      end
      object Label2: TLabel
        Left = 16
        Top = 81
        Width = 77
        Height = 13
        Caption = #9670' '#48149' '#49324' :'
      end
      object Label9: TLabel
        Left = 107
        Top = 32
        Width = 45
        Height = 13
        Caption = #54617#44368#47749
      end
      object Label10: TLabel
        Left = 370
        Top = 32
        Width = 60
        Height = 13
        Caption = #51204#44277#54617#44284
      end
      object Label11: TLabel
        Left = 107
        Top = 80
        Width = 45
        Height = 13
        Caption = #54617#44368#47749
      end
      object Label13: TLabel
        Left = 370
        Top = 81
        Width = 60
        Height = 13
        Caption = #51204#44277#54617#44284
      end
      object cbb_MAJ: TComboBox
        Left = 433
        Top = 27
        Width = 185
        Height = 21
        Color = 14548991
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        OnExit = cbb_MAJExit
        OnKeyPress = cbb_MAJKeyPress
      end
      object dblcbx_MAS_MAJ: TDBLookupComboBox
        Tag = 17
        Left = 433
        Top = 27
        Width = 185
        Height = 21
        DataField = 'MAS_MAJ'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS023
        ParentFont = False
        TabOrder = 2
        OnEnter = dblcbx_MAS_MAJEnter
      end
      object cbb_MAJ2: TComboBox
        Left = 433
        Top = 76
        Width = 185
        Height = 21
        Color = 14548991
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 8
        OnExit = cbb_MAJ2Exit
        OnKeyPress = cbb_MAJ2KeyPress
      end
      object dblcbx_DOC_MAJ: TDBLookupComboBox
        Tag = 17
        Left = 433
        Top = 76
        Width = 185
        Height = 21
        DataField = 'DOC_MAJ'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS023
        ParentFont = False
        TabOrder = 7
        OnEnter = dblcbx_DOC_MAJEnter
      end
      object cbb_School2: TComboBox
        Left = 156
        Top = 76
        Width = 185
        Height = 21
        Color = 14548991
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 6
        OnExit = cbb_School2Exit
        OnKeyPress = cbb_School2KeyPress
      end
      object dblcbx_DOC_NM: TDBLookupComboBox
        Tag = 16
        Left = 156
        Top = 76
        Width = 185
        Height = 21
        DataField = 'DOC_NM'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS001
        ParentFont = False
        TabOrder = 5
        OnEnter = dblcbx_DOC_NMEnter
      end
      object cbb_School: TComboBox
        Left = 156
        Top = 27
        Width = 185
        Height = 21
        Color = 14548991
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnExit = cbb_SchoolExit
        OnKeyPress = cbb_SchoolKeyPress
      end
      object dblcbx_MAS_NM: TDBLookupComboBox
        Tag = 16
        Left = 156
        Top = 27
        Width = 185
        Height = 21
        DataField = 'MAS_NM'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS001
        ParentFont = False
        TabOrder = 0
        OnEnter = dblcbx_MAS_NMEnter
      end
      object dgrdbtn_MAS_CLS: TDBRadioGroup
        Left = 624
        Top = 18
        Width = 121
        Height = 33
        Columns = 2
        Ctl3D = False
        DataField = 'MAS_CLS'
        DataSource = DS1
        Items.Strings = (
          #51116#54617
          #51320#50629)
        ParentCtl3D = False
        TabOrder = 4
        Values.Strings = (
          '1'
          '2')
      end
      object dgrdbtn_DOC_CLS: TDBRadioGroup
        Left = 624
        Top = 68
        Width = 121
        Height = 33
        Columns = 2
        Ctl3D = False
        DataField = 'DOC_CLS'
        DataSource = DS1
        Items.Strings = (
          #51116#54617
          #51320#50629)
        ParentCtl3D = False
        TabOrder = 9
        Values.Strings = (
          '1'
          '2')
      end
    end
    object dbmm_REM: TDBMemo
      Left = 96
      Top = 160
      Width = 411
      Height = 78
      DataField = 'REM'
      DataSource = DS1
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 200
      TabOrder = 9
    end
    object dbed_EXP_WKAT: TDBEdit
      Left = 96
      Top = 132
      Width = 411
      Height = 21
      DataField = 'EXP_WKAT'
      DataSource = DS1
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
    end
    object DBEdit2: TDBEdit
      Left = 68
      Top = 100
      Width = 105
      Height = 21
      DataField = 'CUR_DTE'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object GroupBox2: TGroupBox
      Left = 514
      Top = 128
      Width = 451
      Height = 45
      Caption = '< '#52489#53441#49884#44036#51228' >'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object Label16: TLabel
        Left = 12
        Top = 22
        Width = 60
        Height = 13
        Caption = #44228#50557#51068#51088
      end
      object Label17: TLabel
        Left = 186
        Top = 22
        Width = 8
        Height = 13
        Caption = '~'
      end
      object Label20: TLabel
        Left = 309
        Top = 22
        Width = 90
        Height = 13
        Caption = #44228#50557#44540#47924#49884#44036
      end
      object DTP3: TDateTimePicker
        Left = 199
        Top = 18
        Width = 103
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 3
        OnCloseUp = DTP3CloseUp
        OnEnter = DTP3Enter
      end
      object DTP2: TDateTimePicker
        Left = 80
        Top = 18
        Width = 103
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
        OnCloseUp = DTP2CloseUp
        OnEnter = DTP2Enter
      end
      object DBEdit3: TDBEdit
        Left = 78
        Top = 18
        Width = 86
        Height = 21
        DataField = 'PPTIME_FROM'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 0
      end
      object DBEdit4: TDBEdit
        Left = 199
        Top = 18
        Width = 86
        Height = 21
        DataField = 'PPTIME_TO'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 2
      end
      object DBEdit5: TDBEdit
        Left = 405
        Top = 18
        Width = 34
        Height = 21
        DataField = 'PTM_WKTM'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 4
      end
    end
    object GroupBox3: TGroupBox
      Left = 514
      Top = 176
      Width = 451
      Height = 62
      Caption = '< '#44540#47924#45236#50669' >'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      object Label22: TLabel
        Left = 329
        Top = 31
        Width = 8
        Height = 13
        Caption = '~'
        Visible = False
      end
      object DTP5: TDateTimePicker
        Left = 341
        Top = 27
        Width = 103
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 4
        TabStop = False
        Visible = False
        OnCloseUp = DTP5CloseUp
        OnEnter = DTP5Enter
      end
      object DTP4: TDateTimePicker
        Left = 226
        Top = 27
        Width = 103
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 2
        TabStop = False
        Visible = False
        OnCloseUp = DTP4CloseUp
        OnEnter = DTP4Enter
      end
      object dbed_6: TDBEdit
        Left = 226
        Top = 27
        Width = 86
        Height = 21
        DataField = 'RET_DTE'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
        Visible = False
      end
      object dbed_7: TDBEdit
        Left = 341
        Top = 27
        Width = 86
        Height = 21
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 3
        Visible = False
      end
      object RG_1: TRadioGroup
        Left = 238
        Top = -11
        Width = 208
        Height = 34
        Columns = 4
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #49324#51649
          #55092#51649
          #49328#55092
          #48337#44032)
        ParentFont = False
        TabOrder = 0
        Visible = False
        OnClick = RG_1Click
      end
      object chk1: TCheckBox
        Left = 9
        Top = 30
        Width = 46
        Height = 17
        Caption = #49324#51649
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        OnClick = chk1Click
      end
      object chk2: TCheckBox
        Left = 61
        Top = 30
        Width = 46
        Height = 17
        Caption = #55092#51649
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnClick = chk2Click
      end
      object chk3: TCheckBox
        Left = 113
        Top = 30
        Width = 46
        Height = 17
        Caption = #49328#55092
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 7
        OnClick = chk3Click
      end
      object chk4: TCheckBox
        Left = 166
        Top = 30
        Width = 46
        Height = 17
        Caption = #48337#44032
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        OnClick = chk4Click
      end
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 387
    Width = 973
    Height = 235
    BevelOuter = bvNone
    TabOrder = 3
    object PageControl1: TPageControl
      Left = 0
      Top = 10
      Width = 974
      Height = 226
      ActivePage = TabSheet3
      Enabled = False
      MultiLine = True
      TabOrder = 0
      OnChange = PageControl1Change
      object TabSheet3: TTabSheet
        Caption = #48156#47161
        object DBGrid7: TDBGrid
          Left = 0
          Top = 5
          Width = 868
          Height = 192
          DataSource = DS11
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColEnter = DBGrid7ColEnter
          OnDrawColumnCell = DBGrid7DrawColumnCell
          Columns = <
            item
              Alignment = taCenter
              Color = 13697023
              Expanded = False
              FieldName = 'SerialNo'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'DTE'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 97
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_WKAT_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 129
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'CTNT'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 257
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'EDTE'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 83
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'Lu_CLS_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 80
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'Lu_JOBTYPE_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 91
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'Lu_POSRK_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 89
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'Lu_DUTY_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 96
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'PYSTEP'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 36
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'Lu_BLN_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 101
              Visible = True
            end
            item
              Color = 14737632
              Expanded = False
              FieldName = 'Lu_JOB_CD'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = [fsBold]
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clNavy
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = [fsBold]
              Width = 68
              Visible = True
            end>
        end
        object Btn3000: TBitBtn
          Left = 880
          Top = 3
          Width = 75
          Height = 25
          Caption = #48156#47161#51077#47141
          Enabled = False
          TabOrder = 1
          Visible = False
          OnClick = Btn3000Click
        end
        object bbt_del11: TBitBtn
          Left = 880
          Top = 37
          Width = 75
          Height = 25
          Caption = #49325#51228
          Enabled = False
          TabOrder = 2
          Visible = False
          OnClick = bbt_del11Click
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
        object cbx_YN: TCheckBox
          Left = 875
          Top = 77
          Width = 90
          Height = 23
          Caption = #44540#47924#51648#48156#47161
          Color = clSilver
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
          OnClick = cbx_YNClick
        end
        object cbb_Dept: TComboBox
          Left = 233
          Top = 60
          Width = 273
          Height = 21
          Color = 14548991
          DropDownCount = 10
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          ParentFont = False
          TabOrder = 4
          TabStop = False
          Visible = False
          OnExit = cbb_DeptExit
          OnKeyDown = cbb_DeptKeyDown
          OnKeyPress = cbb_DeptKeyPress
        end
      end
      object TabSheet1: TTabSheet
        Caption = #49345#54984#49324#54637
        object DBGrid10: TDBGrid
          Left = 0
          Top = 6
          Width = 951
          Height = 192
          TabStop = False
          DataSource = DS8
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
          OnColEnter = DBGrid10ColEnter
          OnColExit = DBGrid10ColExit
          OnDrawColumnCell = DBGrid10DrawColumnCell
          Columns = <
            item
              Expanded = False
              FieldName = 'SerialNo'
              Title.Alignment = taCenter
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'GIV_DTE'
              Title.Alignment = taCenter
              Width = 82
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_AWARD_CD'
              Title.Alignment = taCenter
              Width = 103
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_GIV_ORGN_CD'
              Title.Alignment = taCenter
              Width = 91
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ADDPTS'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_THN_POSRK_CD'
              Title.Alignment = taCenter
              Width = 93
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_THN_DEPT_CD'
              Title.Alignment = taCenter
              Width = 98
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_THN_JOBTYPE_CD'
              Title.Alignment = taCenter
              Width = 99
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'REM'
              Title.Alignment = taCenter
              Width = 238
              Visible = True
            end>
        end
        object cbb_DEPT2: TComboBox
          Left = 349
          Top = 64
          Width = 273
          Height = 21
          Color = 14548991
          DropDownCount = 30
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 0
          ParentFont = False
          TabOrder = 1
          TabStop = False
          Visible = False
          OnExit = cbb_DEPT2Exit
          OnKeyDown = cbb_DEPT2KeyDown
          OnKeyPress = cbb_DEPT2KeyPress
        end
      end
      object TabSheet2: TTabSheet
        Caption = #51669#44228#49324#54637
        ImageIndex = 1
        object DBGrid11: TDBGrid
          Left = 0
          Top = 6
          Width = 951
          Height = 192
          TabStop = False
          DataSource = DS9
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
          OnColEnter = DBGrid11ColEnter
          OnColExit = DBGrid11ColExit
          OnDrawColumnCell = DBGrid11DrawColumnCell
          Columns = <
            item
              Expanded = False
              FieldName = 'SerialNo'
              Title.Alignment = taCenter
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'DTE'
              Title.Alignment = taCenter
              Width = 89
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_CD'
              Title.Alignment = taCenter
              Width = 121
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EDTE'
              Title.Alignment = taCenter
              Width = 109
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_DEPT_CD'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Lu_POSRK_CD'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CTNT'
              Title.Alignment = taCenter
              Width = 271
              Visible = True
            end>
        end
        object cbb_DEPT3: TComboBox
          Left = 349
          Top = 64
          Width = 273
          Height = 21
          Color = 14548991
          DropDownCount = 30
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 0
          ParentFont = False
          TabOrder = 1
          TabStop = False
          Visible = False
          OnExit = cbb_DEPT3Exit
          OnKeyDown = cbb_DEPT3KeyDown
          OnKeyPress = cbb_DEPT3KeyPress
        end
      end
    end
    object Btn107_I: TBitBtn
      Left = 811
      Top = 0
      Width = 75
      Height = 25
      Caption = #52628#44032
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = Btn107_IClick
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
    object Btn107_D: TBitBtn
      Left = 888
      Top = 0
      Width = 75
      Height = 25
      Caption = #49325#51228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Visible = False
      OnClick = Btn107_DClick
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
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 626
    Top = 40
  end
  object DS8: TDataSource
    DataSet = CDSet8
    Left = 76
    Top = 546
  end
  object DS9: TDataSource
    DataSet = CDSet9
    Left = 132
    Top = 546
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 866
    Top = 40
  end
  object DS12: TDataSource
    DataSet = CDSet12
    Left = 215
    Top = 249
  end
  object DS11: TDataSource
    DataSet = CDSet11
    Left = 22
    Top = 546
  end
  object DS11_1: TDataSource
    DataSet = CDSet11_1
    Left = 188
    Top = 546
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 576
    Top = 40
    object CDSetnmLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSetnmLu_COST_UNT_CD: TStringField
      DisplayLabel = #44540#47924#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSetnmID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmPYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object CDSetnmENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
    end
    object CDSetnmJOB_CD: TStringField
      DisplayLabel = #51649#47924
      FieldName = 'JOB_CD'
    end
    object CDSetnmSSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSetnmMRY: TStringField
      FieldName = 'MRY'
    end
    object CDSetnmSUSPN_YN: TStringField
      DisplayLabel = #55092#51649#50668#48512
      FieldName = 'SUSPN_YN'
    end
    object CDSetnmSUSPN_FROM: TStringField
      DisplayLabel = #55092#51649#49884#51089#51068#51088
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmRET_DTE: TStringField
      DisplayLabel = #53748#51649#51068#51088
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmSUSPN_TO: TStringField
      DisplayLabel = #55092#51649#51333#47308#51068#51088
      FieldName = 'SUSPN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmIN_DTE: TStringField
      FieldName = 'IN_DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSetnmDUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    BeforePost = CDSet1BeforePost
    OnNewRecord = CDSet1NewRecord
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GANURSET'
      'WHERE ID = :IN_ID')
    Left = 822
    Top = 40
    object CDSet1Lu_PAST_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_PAST_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'PAST_CD'
      Size = 50
      Lookup = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1SCHOOL_GRD: TStringField
      FieldName = 'SCHOOL_GRD'
    end
    object CDSet1MAS_NM: TStringField
      FieldName = 'MAS_NM'
    end
    object CDSet1MAS_MAJ: TStringField
      FieldName = 'MAS_MAJ'
    end
    object CDSet1MAS_CLS: TStringField
      FieldName = 'MAS_CLS'
    end
    object CDSet1DOC_NM: TStringField
      FieldName = 'DOC_NM'
    end
    object CDSet1DOC_MAJ: TStringField
      FieldName = 'DOC_MAJ'
    end
    object CDSet1DOC_CLS: TStringField
      FieldName = 'DOC_CLS'
    end
    object CDSet1REM: TStringField
      FieldName = 'REM'
      Size = 200
    end
    object CDSet1EXP_WKAT: TStringField
      FieldName = 'EXP_WKAT'
      Size = 100
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet1PPTIME_FROM: TStringField
      FieldName = 'PPTIME_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PPTIME_TO: TStringField
      FieldName = 'PPTIME_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PAST_CD: TStringField
      FieldName = 'PAST_CD'
    end
    object CDSet1CUR_DTE: TStringField
      FieldName = 'CUR_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1RET_DTE: TStringField
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SUSPN_FROM: TStringField
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SUSPN_TO: TStringField
      FieldName = 'SUSPN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SAN_FROM: TStringField
      FieldName = 'SAN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SAN_TO: TStringField
      FieldName = 'SAN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1BUNG_FROM: TStringField
      FieldName = 'BUNG_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1BUNG_TO: TStringField
      FieldName = 'BUNG_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet8: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet8BeforePost
    BeforeDelete = CDSet8BeforeDelete
    OnNewRecord = CDSet8NewRecord
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GAAWARNT'
      'WHERE ID = :IN_ID'
      'ORDER BY AWARD_CD')
    Left = 79
    Top = 494
    object CDSet8Lu_AWARD_CD: TStringField
      DisplayLabel = #49345#54984#47749
      FieldKind = fkLookup
      FieldName = 'Lu_AWARD_CD'
      LookupDataSet = GADMCOS.CDSet044
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'AWARD_CD'
      Lookup = True
    end
    object CDSet8Lu_GIV_ORGN_CD: TStringField
      DisplayLabel = #49688#50668#44592#44288
      FieldKind = fkLookup
      FieldName = 'Lu_GIV_ORGN_CD'
      LookupDataSet = GADMCOS.CDSet032
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'GIV_ORGN_CD'
      Lookup = True
    end
    object CDSet8Lu_THN_POSRK_CD: TStringField
      DisplayLabel = #45817#49884#51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_THN_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_POSRK_CD'
      Lookup = True
    end
    object CDSet8Lu_THN_DEPT_CD: TStringField
      DisplayLabel = #45817#49884#49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_THN_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_DEPT_CD'
      Lookup = True
    end
    object CDSet8Lu_THN_JOBTYPE_CD: TStringField
      DisplayLabel = #45817#49884#51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_THN_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_JOBTYPE_CD'
      Lookup = True
    end
    object CDSet8GIV_DTE: TStringField
      DisplayLabel = #49688#50668#51068#51088
      FieldName = 'GIV_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet8ADDPTS: TFloatField
      DisplayLabel = #44032#51216
      FieldName = 'ADDPTS'
    end
    object CDSet8REM: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'REM'
      Size = 100
    end
    object CDSet8ID: TStringField
      FieldName = 'ID'
    end
    object CDSet8THN_JOBTYPE_CD: TStringField
      FieldName = 'THN_JOBTYPE_CD'
    end
    object CDSet8THN_DEPT_CD: TStringField
      FieldName = 'THN_DEPT_CD'
    end
    object CDSet8THN_POSRK_CD: TStringField
      FieldName = 'THN_POSRK_CD'
    end
    object CDSet8GIV_ORGN_CD: TStringField
      FieldName = 'GIV_ORGN_CD'
    end
    object CDSet8AWARD_CD: TStringField
      FieldName = 'AWARD_CD'
    end
    object CDSet8EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet8EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet9: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet9BeforePost
    BeforeDelete = CDSet9BeforeDelete
    OnNewRecord = CDSet9NewRecord
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GAPUNSNT'
      'WHERE ID = :IN_ID'
      'ORDER BY DTE')
    Left = 133
    Top = 495
    object CDSet9Lu_CD: TStringField
      DisplayLabel = #51669#44228#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CD'
      LookupDataSet = GADMCOS.CDSet033
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CD'
      Lookup = True
    end
    object CDSet9Lu_DEPT_CD: TStringField
      DisplayLabel = #45817#49884#49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet9Lu_POSRK_CD: TStringField
      DisplayLabel = #45817#49884#51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet9DTE: TStringField
      DisplayLabel = #51669#44228#51068#51088
      FieldName = 'DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet9EDTE: TStringField
      DisplayLabel = #51669#44228#51333#47308#51068#51088
      FieldName = 'EDTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet9CTNT: TStringField
      DisplayLabel = #51669#44228#45236#50669
      FieldName = 'CTNT'
      Size = 50
    end
    object CDSet9POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet9DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet9ID: TStringField
      FieldName = 'ID'
    end
    object CDSet9CD: TStringField
      FieldName = 'CD'
    end
    object CDSet9EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet9EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet11_1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet11_1BeforePost
    BeforeDelete = CDSet11_1BeforeDelete
    AfterScroll = CDSet11_1AfterScroll
    OnNewRecord = CDSet11_1NewRecord
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT  * FROM GAAPOINT'
      'WHERE ID = :IN_ID')
    Left = 189
    Top = 495
    object CDSet11_1Lu_CLS_CD: TStringField
      DisplayLabel = #48156#47161#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet010
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      Lookup = True
    end
    object CDSet11_1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet11_1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet11_1Lu_DUTY_CD: TStringField
      DisplayLabel = #51649#52293
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD'
      Lookup = True
    end
    object CDSet11_1Lu_BLN_CD: TStringField
      DisplayLabel = #48156#47161#49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_BLN_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BLN_CD'
      Lookup = True
    end
    object CDSet11_1Lu_WKAT_CD: TStringField
      DisplayLabel = #44540#47924#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_WKAT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'WKAT_CD'
      Lookup = True
    end
    object CDSet11_1Lu_JOB_CD: TStringField
      DisplayLabel = #51649#47924
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
    object CDSet11_1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet11_1DTE: TStringField
      DisplayLabel = #48156#47161#51068#51088
      FieldName = 'DTE'
      EditMask = '!9999-99-99;0; '
      Size = 8
    end
    object CDSet11_1CLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
    object CDSet11_1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet11_1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet11_1DUTY_CD: TStringField
      FieldName = 'DUTY_CD'
    end
    object CDSet11_1PYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object CDSet11_1BLN_CD: TStringField
      FieldName = 'BLN_CD'
    end
    object CDSet11_1WKAT_CD: TStringField
      FieldName = 'WKAT_CD'
    end
    object CDSet11_1CTNT: TStringField
      DisplayLabel = #48156#47161#45236#50669
      FieldName = 'CTNT'
    end
    object CDSet11_1EDTE: TStringField
      DisplayLabel = #48156#47161#51333#47308#51068
      FieldName = 'EDTE'
    end
    object CDSet11_1JOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet11_1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet11_1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet11_1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet11: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GAAPOINT'
      'WHERE ID = :IN_ID'
      'ORDER BY DTE DESC, SEQ DESC')
    Left = 23
    Top = 492
    object CDSet11Lu_CLS_CD: TStringField
      DisplayLabel = #48156#47161#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet010
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      Lookup = True
    end
    object CDSet11Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet11Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet11Lu_DUTY_CD: TStringField
      DisplayLabel = #51649#52293
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD'
      Lookup = True
    end
    object CDSet11Lu_BLN_CD: TStringField
      DisplayLabel = #48156#47161#49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_BLN_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BLN_CD'
      Lookup = True
    end
    object CDSet11Lu_WKAT_CD: TStringField
      DisplayLabel = #44540#47924#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_WKAT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'WKAT_CD'
      Lookup = True
    end
    object CDSet11Lu_JOB_CD: TStringField
      DisplayLabel = #51649#47924
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
    object CDSet11DTE: TStringField
      DisplayLabel = #48156#47161#51068#51088
      FieldName = 'DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet11PYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object CDSet11CTNT: TStringField
      DisplayLabel = #48156#47161#45236#50669
      DisplayWidth = 200
      FieldName = 'CTNT'
      Size = 200
    end
    object CDSet11EDTE: TStringField
      DisplayLabel = #48156#47161#51333#47308#51068
      FieldName = 'EDTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet11DUTY_CD: TStringField
      FieldName = 'DUTY_CD'
    end
    object CDSet11WKAT_CD: TStringField
      FieldName = 'WKAT_CD'
    end
    object CDSet11BLN_CD: TStringField
      FieldName = 'BLN_CD'
    end
    object CDSet11JOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet11ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet11JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet11CLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
    object CDSet11POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet11SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet11EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet11EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet12: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'IN_CODE'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_CODENM'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '    CCD,        /*Y*/   /*'#44277#53685#53076#46300'*/'
      '    CODEGUBN,   /*Y*/   /*'#44277#53685#53076#46300#44396#48516'*//*'#44277#53685#53076#46300#47749#52845'*/'
      '    CODNAME,'
      '    ETC'
      'FROM CCCODEST'
      'WHERE CODEGUBN = :IN_CODE'
      'AND   CODNAME LIKE :IN_CODENM')
    Left = 218
    Top = 200
  end
  object tmp_GETSEQ: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT MAX(SEQ) + 1 SEQ FROM GAAPOINT')
    Left = 572
    Top = 473
    object tmp_GETSEQSEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
end
