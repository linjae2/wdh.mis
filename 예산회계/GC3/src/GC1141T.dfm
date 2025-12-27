object GC1141S: TGC1141S
  Left = 44
  Top = 122
  BorderStyle = bsNone
  Caption = 'GC1141S '#51077#50896#51032#47308#49688#51061#54788#54889
  ClientHeight = 514
  ClientWidth = 951
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 951
    Height = 38
    Align = alTop
    Caption = '  '
    TabOrder = 0
    object Label1: TLabel
      Left = 54
      Top = 13
      Width = 36
      Height = 12
      Caption = #54924#44228#50900
    end
    object Label7: TLabel
      Left = 250
      Top = 13
      Width = 60
      Height = 13
      Caption = #54924#44228#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 517
      Top = 13
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object dtp_FisMonth: TDateTimePicker
      Left = 100
      Top = 9
      Width = 73
      Height = 20
      Date = 36474.879042361110000000
      Time = 36474.879042361110000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_FisMonthChange
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object dtp_FisDte: TDateTimePicker
      Left = 313
      Top = 9
      Width = 97
      Height = 20
      Date = 36474.879042361110000000
      Time = 36474.879042361110000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object ed_Hospi: TEdit
      Left = 562
      Top = 9
      Width = 28
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 2
      OnChange = ed_HospiChange
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object dblcombx_hospi: TDBLookupComboBox
      Left = 590
      Top = 9
      Width = 145
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS18
      TabOrder = 3
      OnClick = dblcombx_hospiClick
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object bbt_select: TBitBtn
      Left = 861
      Top = 5
      Width = 85
      Height = 30
      Hint = #54788#51116' '#49440#53469#54620' '#54168#51060#51648#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbt_selectClick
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
  object Panel2: TPanel
    Left = 0
    Top = 476
    Width = 951
    Height = 38
    Align = alBottom
    Caption = '   '
    TabOrder = 1
    object bbt_trs: TBitBtn
      Left = 679
      Top = 5
      Width = 85
      Height = 30
      Hint = #49440#53469#54620' '#54168#51060#51648#51221#48372#47484' '#44208#51032#49436#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_trsClick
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
    object bbt_Delete: TBitBtn
      Left = 766
      Top = 5
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Hint = #49440#53469#54620' '#54168#51060#51648#44208#51032#49436#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      TabOrder = 1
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
      Left = 852
      Top = 4
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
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
    object bbt_print1: TBitBtn
      Left = 10
      Top = 6
      Width = 162
      Height = 30
      Hint = #51312#54924#46108' '#51032#47308#49688#51061#54788#54889#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #51032#47308#49688#51061#54788#54889#52636#47141'(&P)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_print1Click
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
    object BitBtn1: TBitBtn
      Left = 173
      Top = 6
      Width = 114
      Height = 30
      Caption = #50641#49472#51200#51109
      TabOrder = 4
      OnClick = BitBtn1Click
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
  object ps_Data: TPageControl
    Left = 0
    Top = 38
    Width = 951
    Height = 438
    ActivePage = ts_List
    Align = alClient
    TabOrder = 2
    object ts_List: TTabSheet
      Caption = #51032#47308#49688#51061#54788#54889
      object DBGrid1: TDBGrid
        Left = 0
        Top = 171
        Width = 943
        Height = 214
        Align = alBottom
        DataSource = DS_List
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnKeyDown = DBGrid1KeyDown
        Columns = <
          item
            Color = 14342874
            Expanded = False
            FieldName = 'ACCUTYPE'
            ReadOnly = True
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'ACCT_CD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 41
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'ACCUTYPE_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#51221#44396#48516#47749
            Width = 126
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT01'
            Title.Alignment = taCenter
            Title.Caption = #50900#51032#47308#49688#51061#45824#52404
            Width = 127
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT02'
            Title.Alignment = taCenter
            Title.Caption = #51649#50896#44032#51313
            Width = 125
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT20'
            Title.Alignment = taCenter
            Title.Caption = #49436#50872#45824#54617#44368#48337#50896
            Width = 150
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT03'
            Title.Alignment = taCenter
            Title.Caption = #48516#45817#48337#50896
            Width = 133
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'DISAMT'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #52509#44048#47732#50529
            Width = 152
            Visible = True
          end>
      end
      object DBGrid2: TDBGrid
        Left = 0
        Top = 0
        Width = 943
        Height = 147
        Align = alTop
        DataSource = DS_List
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnKeyDown = DBGrid2KeyDown
        Columns = <
          item
            Color = 14342874
            Expanded = False
            FieldName = 'ACCUTYPE'
            ReadOnly = True
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'ACCT_CD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 45
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'ACCUTYPE_NM'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#51221#44396#48516#47749
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT10'
            Title.Alignment = taCenter
            Title.Caption = #48372#46972#47588#48337#50896
            Width = 94
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT11'
            Title.Alignment = taCenter
            Title.Caption = #49436#50872#45824#44368#51649#50896
            Width = 101
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT12'
            Title.Alignment = taCenter
            Title.Caption = #54732#54792'+'#44592#44288#48120#49688
            Width = 119
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT13'
            Title.Alignment = taCenter
            Title.Caption = #44592#53440#44048#47732
            Width = 101
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT14'
            Title.Alignment = taCenter
            Title.Caption = #44048#50684#44048#47732
            Width = 99
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT15'
            Title.Alignment = taCenter
            Title.Caption = #44592#53440#44048#47732
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AMOUNT16'
            Title.Alignment = taCenter
            Title.Caption = #51228#51613#47749#47308
            Width = 100
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 0
        Top = 385
        Width = 943
        Height = 26
        Align = alBottom
        Caption = '  '
        TabOrder = 2
        object sttxt_amount14: TStaticText
          Left = 610
          Top = 5
          Width = 100
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object sttxt_amount13: TStaticText
          Left = 509
          Top = 5
          Width = 100
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object sttxt_amount12: TStaticText
          Left = 389
          Top = 5
          Width = 120
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object sttxt_amount11: TStaticText
          Left = 288
          Top = 5
          Width = 100
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object sttxt_amount10: TStaticText
          Left = 187
          Top = 5
          Width = 100
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
        object sttxt_amount16: TStaticText
          Left = 812
          Top = 5
          Width = 100
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 5
        end
        object sttxt_amount15: TStaticText
          Left = 711
          Top = 5
          Width = 100
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 6
        end
      end
      object Panel5: TPanel
        Left = 0
        Top = 147
        Width = 943
        Height = 23
        Align = alTop
        Caption = '  '
        TabOrder = 3
        object Label2: TLabel
          Left = 152
          Top = 5
          Width = 30
          Height = 13
          Caption = #54633#44228
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sttxt_amount01: TStaticText
          Left = 186
          Top = 3
          Width = 127
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object sttxt_amount02: TStaticText
          Left = 313
          Top = 3
          Width = 127
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object sttxt_amount20: TStaticText
          Left = 442
          Top = 3
          Width = 136
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object sttxt_amount03: TStaticText
          Left = 580
          Top = 3
          Width = 145
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object sttxt_disamt: TStaticText
          Left = 726
          Top = 3
          Width = 145
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
      end
    end
    object ts_Trs: TTabSheet
      Caption = #48516#44060#45236#50669
      ImageIndex = 2
      TabVisible = False
      object pn_SlpNo: TPanel
        Left = 0
        Top = 0
        Width = 943
        Height = 18
        Align = alTop
        Caption = '   '
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -16
        Font.Name = #46027#50880#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label4: TLabel
          Left = 223
          Top = 2
          Width = 62
          Height = 13
          Caption = #51204#54364'NO :'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #46027#50880#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object DBGrid5: TDBGrid
        Left = 0
        Top = 18
        Width = 943
        Height = 430
        Align = alClient
        DataSource = DS_Trs
        DragCursor = crDefault
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'CaRowNo'
            Title.Alignment = taCenter
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuHOSPI'
            Title.Alignment = taCenter
            Title.Caption = #49324#50629#51109
            Width = 62
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Width = 52
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuACCT_CD'
            Title.Alignment = taCenter
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TITLE'
            Title.Alignment = taCenter
            Width = 248
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'D_MONY'
            Title.Alignment = taCenter
            Width = 166
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_MONY'
            Title.Alignment = taCenter
            Width = 152
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SLP_ACT_CD'
            Visible = False
          end>
      end
      object Panel20: TPanel
        Left = 0
        Top = 448
        Width = 943
        Height = 29
        Align = alBottom
        Caption = '   '
        TabOrder = 2
        object Label6: TLabel
          Left = 459
          Top = 10
          Width = 60
          Height = 13
          Caption = #54633#44228#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label9: TLabel
          Left = 42
          Top = 10
          Width = 60
          Height = 13
          Caption = #46321#47197#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object PnlD_MONY: TPanel
          Left = 523
          Top = 6
          Width = 146
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
        end
        object PnlC_MONY: TPanel
          Left = 671
          Top = 6
          Width = 146
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
        object sttxt_regdte: TPanel
          Left = 106
          Top = 6
          Width = 112
          Height = 21
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Caption = 'sttxt_regdte'
          Color = 14342874
          TabOrder = 2
        end
      end
    end
  end
  object DS_Trs: TDataSource
    AutoEdit = False
    DataSet = CDSetTrs
    Left = 184
    Top = 176
  end
  object DS_List: TDataSource
    DataSet = CDSetList
    Left = 162
    Top = 120
  end
  object CDSetList: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSetListAfterOpen
    AfterClose = CDSetListAfterClose
    BeforeInsert = CDSetListBeforeInsert
    OnCalcFields = CDSetListCalcFields
    Parameters = <>
    SQL.Strings = (
      ' SELECT ACCUTYPE                                    ACCUTYPE,'
      '        CASE ACCUTYPE WHEN '#39'01'#39' THEN '#39'41110'#39
      '                      WHEN '#39'02'#39' THEN '#39'41120'#39
      '                      WHEN '#39'03'#39' THEN '#39'41130'#39
      '                      WHEN '#39'04'#39' THEN '#39'41140'#39
      '                      WHEN '#39'05'#39' THEN '#39'41150'#39
      '                      WHEN '#39'06'#39' THEN '#39'41160'#39
      '                      WHEN '#39'07'#39' THEN '#39'41171'#39
      '                      WHEN '#39'08'#39' THEN '#39'41179'#39
      '                      ELSE ACCUTYPE  END            ACCT_CD,'
      '        CASE ACCUTYPE WHEN '#39'01'#39' THEN '#39#51068#48152#54872#51088#39
      '                      WHEN '#39'02'#39' THEN '#39#49440#53469#51652#47308#39
      '                      WHEN '#39'03'#39' THEN '#39#44148#44053#48372#54744#39
      '                      WHEN '#39'04'#39' THEN '#39#51032#47308#44553#50668#39
      '                      WHEN '#39'05'#39' THEN '#39#51088#46041#52264#48372#54744#39
      '                      WHEN '#39'06'#39' THEN '#39#49328#51116#54872#51088#39
      '                      WHEN '#39'07'#39' THEN '#39#54617#44396#54872#51088#39
      '                      WHEN '#39'08'#39' THEN '#39#44592#53440#54872#51088#39
      '                      ELSE ACCUTYPE  END            ACCUTYPE_NM,'
      '        SUM( CASE ITEMTYPE WHEN '#39'02'#39' THEN AMOUNT'
      '                           WHEN '#39'20'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT01,'
      '        '#39'02'#39'                                      ITEMTYPE02,'
      '        SUM( CASE ITEMTYPE WHEN '#39'02'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT02,'
      '        MAX( CASE ITEMTYPE WHEN '#39'02'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO02,'
      '        '#39'03'#39'                                      ITEMTYPE03,'
      '        SUM( CASE ITEMTYPE WHEN '#39'03'#39' THEN AMOUNT'
      
        '                           ELSE ( CASE SUBSTRING(ITEMTYPE,1,1) W' +
        'HEN '#39'1'#39' THEN (-1)*AMOUNT'
      '                                  ELSE 0 END ) END) AMOUNT03,'
      '        MAX( CASE ITEMTYPE WHEN '#39'03'#39' THEN ROWNO'
      '                           ELSE 0 END )              ROWNO03,'
      '        SUM( CASE SUBSTRING(ITEMTYPE,1,1) WHEN '#39'1'#39' THEN AMOUNT'
      
        '                                          ELSE 0 END )        DI' +
        'SAMT,'
      '        '#39'10'#39'                                      ITEMTYPE10,'
      '        SUM( CASE ITEMTYPE WHEN '#39'10'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT10,'
      '        MAX( CASE ITEMTYPE WHEN '#39'10'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO10 ,'
      '        '#39'11'#39'                                      ITEMTYPE11,'
      '        SUM( CASE ITEMTYPE WHEN '#39'11'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT11,'
      '        MAX( CASE ITEMTYPE WHEN '#39'11'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO11,'
      '        '#39'12'#39'                                      ITEMTYPE12,'
      '        SUM( CASE ITEMTYPE WHEN '#39'12'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT12,'
      '        MAX( CASE ITEMTYPE WHEN '#39'12'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO12,'
      '        '#39'13'#39'                                      ITEMTYPE13,'
      '        SUM( CASE ITEMTYPE WHEN '#39'13'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT13,'
      '        MAX( CASE ITEMTYPE WHEN '#39'13'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO13,'
      '        '#39'14'#39'                                      ITEMTYPE14,'
      '        SUM( CASE ITEMTYPE WHEN '#39'14'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT14,'
      '        MAX( CASE ITEMTYPE WHEN '#39'14'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO14,'
      '        '#39'15'#39'                                      ITEMTYPE15,'
      '        SUM( CASE ITEMTYPE WHEN '#39'15'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT15,'
      '        MAX( CASE ITEMTYPE WHEN '#39'15'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO15,'
      '        '#39'16'#39'                                      ITEMTYPE16,'
      '        SUM( CASE ITEMTYPE WHEN '#39'16'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT16,'
      '        MAX( CASE ITEMTYPE WHEN '#39'16'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO16,'
      '        '#39'20'#39'                                      ITEMTYPE20,'
      '        SUM( CASE ITEMTYPE WHEN '#39'20'#39' THEN AMOUNT'
      '                           ELSE 0 END )             AMOUNT20,'
      '        MAX( CASE ITEMTYPE WHEN '#39'20'#39' THEN ROWNO'
      '                           ELSE 0 END )          ROWNO20'
      '  FROM GCSLPWNT'
      ' WHERE FIS_DTE   = '#39'20041231'#39
      '   AND WORKTYPE  = '#39'03'#39
      '   AND HOSPI LIKE rtrim('#39'1'#39') || '#39'%'#39
      ' GROUP BY ACCUTYPE')
    Left = 108
    Top = 118
    object CDSetListCadate: TStringField
      DisplayLabel = #54924#44228#45380#50900
      FieldKind = fkCalculated
      FieldName = 'Cadate'
      Size = 10
      Calculated = True
    end
    object CDSetListcahospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'cahospi'
      Size = 50
      Calculated = True
    end
    object CDSetListACCUTYPE: TStringField
      FieldName = 'ACCUTYPE'
      Size = 2
    end
    object CDSetListACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 5
    end
    object CDSetListACCUTYPE_NM: TStringField
      FieldName = 'ACCUTYPE_NM'
      Size = 10
    end
    object CDSetListAMOUNT01: TBCDField
      FieldName = 'AMOUNT01'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListITEMTYPE02: TStringField
      FieldName = 'ITEMTYPE02'
      Size = 2
    end
    object CDSetListAMOUNT02: TBCDField
      FieldName = 'AMOUNT02'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO02: TBCDField
      FieldName = 'ROWNO02'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE03: TStringField
      FieldName = 'ITEMTYPE03'
      Size = 2
    end
    object CDSetListAMOUNT03: TBCDField
      FieldName = 'AMOUNT03'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO03: TBCDField
      FieldName = 'ROWNO03'
      Precision = 10
      Size = 0
    end
    object CDSetListDISAMT: TBCDField
      FieldName = 'DISAMT'
      Precision = 32
      Size = 2
    end
    object CDSetListITEMTYPE10: TStringField
      FieldName = 'ITEMTYPE10'
      Size = 2
    end
    object CDSetListAMOUNT10: TBCDField
      FieldName = 'AMOUNT10'
      OnSetText = CDSetListamount10SetText
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO10: TBCDField
      FieldName = 'ROWNO10'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE11: TStringField
      FieldName = 'ITEMTYPE11'
      Size = 2
    end
    object CDSetListAMOUNT11: TBCDField
      FieldName = 'AMOUNT11'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO11: TBCDField
      FieldName = 'ROWNO11'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE12: TStringField
      FieldName = 'ITEMTYPE12'
      Size = 2
    end
    object CDSetListAMOUNT12: TBCDField
      FieldName = 'AMOUNT12'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO12: TBCDField
      FieldName = 'ROWNO12'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE13: TStringField
      FieldName = 'ITEMTYPE13'
      Size = 2
    end
    object CDSetListAMOUNT13: TBCDField
      FieldName = 'AMOUNT13'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO13: TBCDField
      FieldName = 'ROWNO13'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE14: TStringField
      FieldName = 'ITEMTYPE14'
      Size = 2
    end
    object CDSetListAMOUNT14: TBCDField
      FieldName = 'AMOUNT14'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO14: TBCDField
      FieldName = 'ROWNO14'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE15: TStringField
      FieldName = 'ITEMTYPE15'
      Size = 2
    end
    object CDSetListAMOUNT15: TBCDField
      FieldName = 'AMOUNT15'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO15: TBCDField
      FieldName = 'ROWNO15'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE16: TStringField
      FieldName = 'ITEMTYPE16'
      Size = 2
    end
    object CDSetListAMOUNT16: TBCDField
      FieldName = 'AMOUNT16'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO16: TBCDField
      FieldName = 'ROWNO16'
      Precision = 10
      Size = 0
    end
    object CDSetListITEMTYPE20: TStringField
      FieldName = 'ITEMTYPE20'
      Size = 2
    end
    object CDSetListAMOUNT20: TBCDField
      FieldName = 'AMOUNT20'
      OnSetText = CDSetListamount20SetText
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetListROWNO20: TBCDField
      FieldName = 'ROWNO20'
      Precision = 10
      Size = 0
    end
  end
  object CDSetTrs: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSetTrsAfterOpen
    OnCalcFields = CDSetTrsCalcFields
    Parameters = <>
    SQL.Strings = (
      'select '#9'FIS_DTE'#9','#9#9
      ' '#9#9'SLP_CD'#9','#9
      ' '#9#9'SEQNO,'#9
      ' '#9#9'ROWNO,'#9#9
      ' '#9#9'HOSPI,'
      ' '#9#9'VALID,'
      ' '#9#9'DET_REQ_NO'#9','#9
      ' '#9#9'BUD_AGRE_NO'#9','#9
      ' '#9#9'ACCT_CD'#9','#9
      #9#9'DEPT_CD'#9','
      ' '#9#9'COST_UNT,'#9
      ' '#9#9'OCC_DTE'#9','#9
      ' '#9#9'REGDTE'#9','#9
      ' '#9#9'REG_USR'#9','#9
      ' '#9#9'UPDT_DTE'#9','#9
      ' '#9#9'UPDTPS'#9','#9
      ' '#9#9'FUNDS_KND_CD'#9','#9
      ' '#9#9'ISNULL(D_MONY,0)  D_MONY,'#9
      ' '#9#9'ISNULL(C_MONY,0)  C_MONY,'#9
      ' '#9#9'FUNDS_CD,'
      ' '#9#9'RPLC_SLPNO'#9','#9
      ' '#9#9'SLP_ACT_CD'#9','
      ' '#9#9'TITLE'#9','
      ' '#9#9'VENDOR'#9','
      ' '#9#9'BNK_CD'#9','
      ' '#9#9'ACCNO'#9','
      ' '#9#9'MGTNO'#9','
      ' '#9#9'BIL_CD'#9','
      ' '#9#9'BIL_NO'#9','
      ' '#9#9'CUR_CD'#9','
      ' '#9#9'EXC_RAT'#9','
      ' '#9#9'SDTE'#9','
      ' '#9#9'EDTE'#9','
      ' '#9#9'COMMENTS,'
      ' '#9#9'SVG_TRS_CD,'
      ' '#9#9'MGTITEM1,'#9
      ' '#9#9'MGTITEM2,'
      ' '#9#9'MGTITEM3,'
      '        CHECK_NO,'
      ' '#9#9#39' '#39' '#9'FLAG'
      '   from GCPSLPFT'
      '  where FIS_DTE = '#39'20040420'#39
      '    and REGDTE  = '#39'20040420'#39
      #9'and'#9'SLP_CD  = '#39'2'#39
      #9'and'#9'SEQNO   = '#39'1'#39
      #9'and'#9'DEPT_CD LIKE '#39'%'#39
      '  order by FIS_DTE, SLP_CD, HOSPI, SEQNO, ROWNO')
    Left = 163
    Top = 179
    object CDSetTrsFIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSetTrsSLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSetTrsSEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSetTrsROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSetTrsHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSetTrsVALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSetTrsDET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSetTrsBUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSetTrsACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetTrsDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSetTrsCOST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSetTrsOCC_DTE: TStringField
      FieldName = 'OCC_DTE'
      Size = 10
    end
    object CDSetTrsREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSetTrsREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSetTrsUPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSetTrsUPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSetTrsFUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSetTrsD_MONY: TBCDField
      FieldName = 'D_MONY'
      Precision = 16
      Size = 2
    end
    object CDSetTrsC_MONY: TBCDField
      FieldName = 'C_MONY'
      Precision = 16
      Size = 2
    end
    object CDSetTrsFUNDS_CD: TStringField
      DisplayWidth = 9
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSetTrsRPLC_SLPNO: TStringField
      FieldName = 'RPLC_SLPNO'
      Size = 13
    end
    object CDSetTrsSLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSetTrsTITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSetTrsVENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSetTrsBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSetTrsACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSetTrsMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSetTrsBIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSetTrsBIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object CDSetTrsCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSetTrsEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSetTrsSDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSetTrsEDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSetTrsCOMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSetTrsSVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSetTrsMGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSetTrsMGTITEM2: TStringField
      FieldName = 'MGTITEM2'
      Size = 22
    end
    object CDSetTrsMGTITEM3: TStringField
      FieldName = 'MGTITEM3'
      Size = 22
    end
    object CDSetTrsCHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSetTrsFLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSetTrsCaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      ReadOnly = True
      Calculated = True
    end
    object CDSetTrsLuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Visible = False
      Lookup = True
    end
    object CDSetTrsLuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Lookup = True
    end
  end
end
