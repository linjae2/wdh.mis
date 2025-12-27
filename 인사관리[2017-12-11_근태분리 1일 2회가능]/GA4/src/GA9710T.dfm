object GA9710S: TGA9710S
  Left = 322
  Top = 115
  BorderStyle = bsSingle
  Caption = 'GA9710S '#44540#47924#51648#51060#46041#49324#54637#44288#47532
  ClientHeight = 547
  ClientWidth = 907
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 40
    Width = 907
    Height = 44
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label16: TLabel
      Left = 6
      Top = 17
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
    object Label1: TLabel
      Left = 620
      Top = 19
      Width = 75
      Height = 13
      Caption = #51060#46041#44540#47924#51648
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 449
      Top = 19
      Width = 60
      Height = 13
      Caption = #51060#46041#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 188
      Top = 18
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
    object cbb_Cost: TComboBox
      Left = 236
      Top = 13
      Width = 118
      Height = 21
      Style = csDropDownList
      DropDownCount = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 7
      TabStop = False
      OnChange = cbb_CostChange
      OnExit = cbb_DeptExit
      OnKeyDown = cbb_CostKeyDown
    end
    object cbb_Dept: TComboBox
      Left = 697
      Top = 14
      Width = 126
      Height = 21
      DropDownCount = 30
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 3
      TabStop = False
      Visible = False
      OnChange = cbb_DeptChange
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object DBLCBox_DEPT: TDBLookupComboBox
      Left = 697
      Top = 14
      Width = 126
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 6
      OnCloseUp = DBLCBox_DEPTCloseUp
      OnEnter = DBLCBox_DEPTEnter
    end
    object cbb_DEPT2: TComboBox
      Left = 70
      Top = 14
      Width = 111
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
      ItemHeight = 13
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnExit = cbb_DEPT2Exit
      OnKeyPress = cbb_DEPT2KeyPress
    end
    object DBLCBox099: TDBLookupComboBox
      Left = 70
      Top = 14
      Width = 111
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 0
    end
    object bbt_find: TBitBtn
      Left = 356
      Top = 11
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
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
    object DTP1: TDateTimePicker
      Left = 514
      Top = 14
      Width = 97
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
      OnChange = DTP1Change
    end
    object BitBtn3: TBitBtn
      Left = 824
      Top = 11
      Width = 80
      Height = 25
      Caption = #51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = BitBtn3Click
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
  object c: TPanel
    Left = 0
    Top = 0
    Width = 907
    Height = 40
    Align = alTop
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 177
      Top = 6
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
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
    object bbt_save: TBitBtn
      Left = 17
      Top = 6
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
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
    object bbt_delete: TBitBtn
      Left = 97
      Top = 6
      Width = 80
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_deleteClick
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
  object Panel2: TPanel
    Left = 433
    Top = 84
    Width = 43
    Height = 444
    Align = alLeft
    BevelInner = bvLowered
    TabOrder = 4
    object BitBtn1: TBitBtn
      Left = 8
      Top = 99
      Width = 28
      Height = 87
      Caption = #9664
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 8
      Top = 213
      Width = 28
      Height = 87
      Caption = #9654
      TabOrder = 1
      OnClick = BitBtn2Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 84
    Width = 433
    Height = 444
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 2
    object dbgd_Sel: TDBGrid
      Left = 0
      Top = 22
      Width = 433
      Height = 422
      TabStop = False
      Align = alClient
      DataSource = DS3
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      OnCellClick = dbgd_SelCellClick
      OnDrawColumnCell = dbgd_SelDrawColumnCell
      OnDblClick = dbgd_SelDblClick
      OnExit = dbgd_SelExit
      OnTitleClick = dbgd_SelTitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'Ca_NO'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 32
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ID'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 59
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NM'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 68
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_JOBTYPE_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 87
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_POSRK_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 72
          Visible = True
        end
        item
          Color = 13697023
          Expanded = False
          FieldName = 'Lu_COST_UNT_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 90
          Visible = True
        end>
    end
    object Panel3: TPanel
      Left = 0
      Top = 0
      Width = 433
      Height = 22
      Align = alTop
      BevelInner = bvLowered
      Caption = #49548#49549#48512#49436' '#44396#49457#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 476
    Top = 84
    Width = 431
    Height = 444
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 3
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 431
      Height = 22
      Align = alTop
      BevelInner = bvLowered
      Caption = #44540#47924#51648#51060#46041' '#49324#54637
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object dbgd_NotSel: TDBGrid
      Left = 0
      Top = 22
      Width = 431
      Height = 422
      Align = alClient
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      ParentFont = False
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      OnColEnter = dbgd_NotSelColEnter
      Columns = <
        item
          Color = 14803425
          Expanded = False
          FieldName = 'ID'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 62
          Visible = True
        end
        item
          Color = 14803425
          Expanded = False
          FieldName = 'NM'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 66
          Visible = True
        end
        item
          Color = 14803425
          Expanded = False
          FieldName = 'DTE'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 85
          Visible = True
        end
        item
          Color = 14803425
          Expanded = False
          FieldName = 'Lu_WKAT_CD'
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
          Expanded = False
          FieldName = 'CTNT'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 146
          Visible = True
        end>
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 528
    Width = 907
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 608
    Top = 145
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 168
    Top = 145
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 172
    Top = 236
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 610
    Top = 236
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet3BeforePost
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 120
    Top = 236
    object CDSet3ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet3NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet3Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet3Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet3Ca_NO: TIntegerField
      DisplayLabel = 'NO'
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet3JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333#53076#46300
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet3POSRK_CD: TStringField
      DisplayLabel = #51649#44553#53076#46300
      FieldName = 'POSRK_CD'
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet3PYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSet3JOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet3DUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSet3Lu_DUTY_CD1: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD1'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD1'
      Size = 50
      Lookup = True
    end
    object CDSet3COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet3Lu_COST_UNT_CD: TStringField
      DisplayLabel = #44540#47924#51648
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet3ENG_NM: TStringField
      FieldName = 'ENG_NM'
    end
    object CDSet3HANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSet3SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet3BRTH: TStringField
      FieldName = 'BRTH'
      Size = 8
    end
    object CDSet3BRTH_CLS: TStringField
      FieldName = 'BRTH_CLS'
    end
    object CDSet3SEX_CLS: TStringField
      FieldName = 'SEX_CLS'
    end
    object CDSet3POS_DTE1: TStringField
      FieldName = 'POS_DTE1'
      Size = 10
    end
    object CDSet3POS_EDTE1: TStringField
      FieldName = 'POS_EDTE1'
      Size = 10
    end
    object CDSet3DUTY_CD2: TStringField
      FieldName = 'DUTY_CD2'
    end
    object CDSet3POS_DTE2: TStringField
      FieldName = 'POS_DTE2'
      Size = 10
    end
    object CDSet3POS_EDTE2: TStringField
      FieldName = 'POS_EDTE2'
      Size = 10
    end
    object CDSet3DUTY_CD3: TStringField
      FieldName = 'DUTY_CD3'
    end
    object CDSet3POS_DTE3: TStringField
      FieldName = 'POS_DTE3'
      Size = 10
    end
    object CDSet3POS_EDTE3: TStringField
      FieldName = 'POS_EDTE3'
      Size = 10
    end
    object CDSet3DUTY_CD4: TStringField
      FieldName = 'DUTY_CD4'
    end
    object CDSet3POS_DTE4: TStringField
      FieldName = 'POS_DTE4'
      Size = 10
    end
    object CDSet3POS_EDTE4: TStringField
      FieldName = 'POS_EDTE4'
      Size = 10
    end
    object CDSet3DUTY_CD5: TStringField
      FieldName = 'DUTY_CD5'
    end
    object CDSet3POS_DTE5: TStringField
      FieldName = 'POS_DTE5'
    end
    object CDSet3POS_EDTE5: TStringField
      FieldName = 'POS_EDTE5'
      Size = 10
    end
    object CDSet3JIK_CD: TStringField
      FieldName = 'JIK_CD'
    end
    object CDSet3BRANCH_CD: TStringField
      FieldName = 'BRANCH_CD'
    end
    object CDSet3ENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
      Size = 2
    end
    object CDSet3PYSTEP_DTE: TStringField
      FieldName = 'PYSTEP_DTE'
    end
    object CDSet3IN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object CDSet3BLN_DTE: TStringField
      FieldName = 'BLN_DTE'
      Size = 10
    end
    object CDSet3POSRK_DTE: TStringField
      FieldName = 'POSRK_DTE'
      Size = 10
    end
    object CDSet3BOHUN_CD: TStringField
      FieldName = 'BOHUN_CD'
    end
    object CDSet3BOHUN_NO: TStringField
      FieldName = 'BOHUN_NO'
    end
    object CDSet3BOHUN_ORG: TStringField
      FieldName = 'BOHUN_ORG'
    end
    object CDSet3HDC_CD: TStringField
      FieldName = 'HDC_CD'
    end
    object CDSet3HDC_TYPE: TStringField
      FieldName = 'HDC_TYPE'
    end
    object CDSet3RET_DTE: TStringField
      FieldName = 'RET_DTE'
      Size = 10
    end
    object CDSet3ADDR1_CD: TStringField
      FieldName = 'ADDR1_CD'
    end
    object CDSet3HOUSE_HNM: TStringField
      FieldName = 'HOUSE_HNM'
    end
    object CDSet3RELA_HCD: TStringField
      FieldName = 'RELA_HCD'
    end
    object CDSet3HOUSEH_NAM: TStringField
      FieldName = 'HOUSEH_NAM'
    end
    object CDSet3BONKWAN: TStringField
      FieldName = 'BONKWAN'
    end
    object CDSet3RLIGN_NM: TStringField
      FieldName = 'RLIGN_NM'
    end
    object CDSet3HOBBY_CD: TStringField
      FieldName = 'HOBBY_CD'
    end
    object CDSet3HOUSING_YN: TStringField
      FieldName = 'HOUSING_YN'
      Size = 1
    end
    object CDSet3MRY: TStringField
      FieldName = 'MRY'
      Size = 1
    end
    object CDSet3HGHT: TBCDField
      FieldName = 'HGHT'
      Precision = 12
      Size = 0
    end
    object CDSet3BWT: TBCDField
      FieldName = 'BWT'
      Precision = 12
      Size = 0
    end
    object CDSet3ABO: TStringField
      FieldName = 'ABO'
    end
    object CDSet3ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet3ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet3HOUSE_TEL: TStringField
      FieldName = 'HOUSE_TEL'
    end
    object CDSet3PA_DUTY_YN: TStringField
      FieldName = 'PA_DUTY_YN'
    end
    object CDSet3PA_PLACE_CD: TStringField
      FieldName = 'PA_PLACE_CD'
    end
    object CDSet3PA_FROM: TStringField
      FieldName = 'PA_FROM'
    end
    object CDSet3PA_TO: TStringField
      FieldName = 'PA_TO'
    end
    object CDSet3SUSPN_YN: TStringField
      FieldName = 'SUSPN_YN'
      Size = 1
    end
    object CDSet3SUSPN_FROM: TStringField
      FieldName = 'SUSPN_FROM'
      Size = 10
    end
    object CDSet3SUSPN_TO: TStringField
      FieldName = 'SUSPN_TO'
      Size = 10
    end
    object CDSet3PPTIME_FROM: TStringField
      FieldName = 'PPTIME_FROM'
      Size = 10
    end
    object CDSet3PPTIME_TO: TStringField
      FieldName = 'PPTIME_TO'
      Size = 10
    end
    object CDSet3INTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSet3PAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSet3HPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSet3ADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet3PREV_ID: TStringField
      FieldName = 'PREV_ID'
    end
    object CDSet3UNION_YN: TStringField
      FieldName = 'UNION_YN'
      Size = 1
    end
    object CDSet3PTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object CDSet3LICNO: TStringField
      FieldName = 'LICNO'
    end
    object CDSet3REGIT_NO: TStringField
      FieldName = 'REGIT_NO'
    end
    object CDSet3EMAIL_ADDR: TStringField
      FieldName = 'EMAIL_ADDR'
    end
    object CDSet3JOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSet3GIJANG: TStringField
      FieldName = 'GIJANG'
      Size = 4
    end
    object CDSet3SOMEA: TStringField
      FieldName = 'SOMEA'
      Size = 5
    end
    object CDSet3GAUN: TStringField
      FieldName = 'GAUN'
      Size = 5
    end
    object CDSet3POS_SDTE1: TStringField
      FieldName = 'POS_SDTE1'
      Size = 10
    end
    object CDSet3POS_SDTE2: TStringField
      FieldName = 'POS_SDTE2'
      Size = 10
    end
    object CDSet3POS_SDTE3: TStringField
      FieldName = 'POS_SDTE3'
      Size = 10
    end
    object CDSet3POS_SDTE4: TStringField
      FieldName = 'POS_SDTE4'
      Size = 10
    end
    object CDSet3POS_SDTE5: TStringField
      FieldName = 'POS_SDTE5'
      Size = 10
    end
    object CDSet3EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet3EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet3GUN_BO: TStringField
      FieldName = 'GUN_BO'
      Size = 1
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 120
    Top = 145
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '  A.* ,'
      '  C.NM'#9#9'     NM,'
      '  B.DEPT_NM'#9' WKAT_NM'
      'FROM GAAPOINT A, CCDEPART B, GAINSAMT C'
      'WHERE A.WKAT_CD *= B.DEPT_CD'
      'AND A.CLS_CD = '#39'51'#39
      'AND A.ID *= C.ID'
      'AND C.RET_DTE IS NULL'
      'ORDER BY A.DTE DESC')
    Left = 556
    Top = 145
    object CDSet1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1Lu_BLN_CD: TStringField
      DisplayLabel = #48156#47161#49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_BLN_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BLN_CD'
      Lookup = True
    end
    object CDSet1Lu_WKAT_CD: TStringField
      DisplayLabel = #44540#47924#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_WKAT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'WKAT_CD'
      Lookup = True
    end
    object CDSet1DTE: TStringField
      DisplayLabel = #51060#46041#51068#51088
      FieldName = 'DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object CDSet1CTNT: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'CTNT'
      Size = 200
    end
    object CDSet1EDTE: TStringField
      DisplayLabel = #48156#47161#51333#47308#51068
      FieldName = 'EDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1DUTY_CD: TStringField
      FieldName = 'DUTY_CD'
    end
    object CDSet1BLN_CD: TStringField
      FieldName = 'BLN_CD'
    end
    object CDSet1WKAT_CD: TStringField
      FieldName = 'WKAT_CD'
    end
    object CDSet1JOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1CLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet1WKAT_NM: TStringField
      FieldName = 'WKAT_NM'
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 556
    Top = 236
    object CDSet4WKAT_CD: TStringField
      FieldName = 'WKAT_CD'
    end
  end
  object Search_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 692
    Top = 145
  end
end
