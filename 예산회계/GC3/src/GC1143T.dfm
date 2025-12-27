object GC1143S: TGC1143S
  Left = 12
  Top = 98
  BorderStyle = bsNone
  Caption = 'GC1143S '#51077#50896#48120#49688#44552#54788#54889
  ClientHeight = 581
  ClientWidth = 997
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 997
    Height = 38
    Align = alTop
    Caption = '  '
    TabOrder = 0
    object Label1: TLabel
      Left = 51
      Top = 14
      Width = 42
      Height = 13
      Caption = #54924#44228#50900
    end
    object Label7: TLabel
      Left = 194
      Top = 14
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
      Left = 376
      Top = 14
      Width = 42
      Height = 13
      Caption = #49324#50629#51109
    end
    object dtp_FisMonth: TDateTimePicker
      Left = 99
      Top = 10
      Width = 73
      Height = 21
      Date = 36474.879042361110000000
      Time = 36474.879042361110000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_FisMonthChange
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object dtp_FisDte: TDateTimePicker
      Left = 254
      Top = 9
      Width = 105
      Height = 21
      Date = 36474.879042361110000000
      Time = 36474.879042361110000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object ed_Hospi: TEdit
      Left = 422
      Top = 9
      Width = 32
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 2
      OnChange = ed_HospiChange
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object dblcombx_hospi: TDBLookupComboBox
      Left = 455
      Top = 9
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS18
      TabOrder = 3
      OnClick = dblcombx_hospiClick
      OnKeyDown = dtp_FisMonthKeyDown
    end
    object bbt_select: TBitBtn
      Left = 901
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
    Top = 543
    Width = 997
    Height = 38
    Align = alBottom
    Caption = '   '
    TabOrder = 1
    object bbt_trs: TBitBtn
      Left = 727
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
      Left = 814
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
      Left = 900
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
  end
  object ps_Data: TPageControl
    Left = 0
    Top = 38
    Width = 997
    Height = 505
    ActivePage = ts_List
    Align = alClient
    TabOrder = 2
    object ts_List: TTabSheet
      Caption = #51032#47308#49688#51061#54788#54889
      object DBGrid1: TDBGrid
        Left = 0
        Top = 0
        Width = 989
        Height = 214
        Align = alTop
        DataSource = DS_List
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnKeyDown = DBGrid1KeyDown
        Columns = <
          item
            Color = 14342874
            Expanded = False
            FieldName = 'accutype'
            ReadOnly = True
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'acct_cd'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 31
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'accutype_nm'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 110
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'pre_amount'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 94
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount02'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 94
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'slp_amount'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 96
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'amount04'
            Title.Alignment = taCenter
            Width = 94
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'amount05'
            Title.Alignment = taCenter
            Width = 97
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'amount06'
            Title.Alignment = taCenter
            Width = 87
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'amount12'
            Title.Alignment = taCenter
            Width = 79
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'amount17'
            Title.Alignment = taCenter
            Width = 88
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'curr_amt'
            ReadOnly = True
            Title.Alignment = taCenter
            Width = 92
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount90'
            ReadOnly = True
            Title.Alignment = taCenter
            Visible = True
          end>
      end
      object DBGrid2: TDBGrid
        Left = 0
        Top = 237
        Width = 989
        Height = 214
        Align = alClient
        DataSource = DS_List
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = 14342874
            Expanded = False
            FieldName = 'accutype'
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'acct_cd'
            Title.Alignment = taCenter
            Width = 34
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'accutype_nm'
            Title.Alignment = taCenter
            Width = 112
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'disamt'
            Title.Alignment = taCenter
            Width = 108
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount10'
            Title.Alignment = taCenter
            Width = 103
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount11'
            Title.Alignment = taCenter
            Title.Caption = #44397#47549#50516#49468#53552#51649#50896
            Width = 118
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount13'
            Title.Alignment = taCenter
            Width = 111
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount14'
            Title.Alignment = taCenter
            Width = 103
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount15'
            Title.Alignment = taCenter
            Width = 104
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'amount16'
            Title.Alignment = taCenter
            Width = 106
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 0
        Top = 451
        Width = 989
        Height = 26
        Align = alBottom
        Caption = '  '
        TabOrder = 2
        object sttxt_amount14: TStaticText
          Left = 607
          Top = 5
          Width = 103
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object sttxt_amount13: TStaticText
          Left = 496
          Top = 5
          Width = 109
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object sttxt_amount11: TStaticText
          Left = 374
          Top = 5
          Width = 121
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object sttxt_amount10: TStaticText
          Left = 272
          Top = 5
          Width = 100
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object sttxt_amount15: TStaticText
          Left = 712
          Top = 5
          Width = 103
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
        object sttxt_disamt: TStaticText
          Left = 173
          Top = 5
          Width = 97
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 5
        end
        object sttxt_amount16: TStaticText
          Left = 817
          Top = 5
          Width = 103
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 6
        end
      end
      object Panel5: TPanel
        Left = 0
        Top = 214
        Width = 989
        Height = 23
        Align = alTop
        Caption = '  '
        TabOrder = 3
        object Label2: TLabel
          Left = 120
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
        object sttxt_PreAmount: TStaticText
          Left = 156
          Top = 3
          Width = 95
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object sttxt_amount02: TStaticText
          Left = 252
          Top = 3
          Width = 95
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object sttxt_SlpAmount: TStaticText
          Left = 348
          Top = 3
          Width = 95
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object sttxt_amount04: TStaticText
          Left = 443
          Top = 3
          Width = 95
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object sttxt_amount05: TStaticText
          Left = 540
          Top = 3
          Width = 95
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
        object sttxt_CurrAmt: TStaticText
          Left = 894
          Top = 4
          Width = 95
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 5
        end
        object sttxt_amount17: TStaticText
          Left = 805
          Top = 4
          Width = 87
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 6
        end
        object sttxt_amount12: TStaticText
          Left = 726
          Top = 4
          Width = 78
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 7
        end
        object sttxt_amount06: TStaticText
          Left = 636
          Top = 3
          Width = 89
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14344159
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 8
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
        Width = 989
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
        Width = 989
        Height = 430
        Align = alClient
        DataSource = DS_Trs
        DragCursor = crDefault
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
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
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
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
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TITLE'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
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
        Width = 989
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
          Color = 14342874
          TabOrder = 2
        end
      end
    end
  end
  object BitBtn1: TBitBtn
    Left = 173
    Top = 551
    Width = 114
    Height = 28
    Caption = #50641#49472#51200#51109
    TabOrder = 3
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
  object CDSetTrs: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP_Trs'
    ReadOnly = True
    AfterOpen = CDSetTrsAfterOpen
    OnCalcFields = CDSetTrsCalcFields
    Left = 704
    Top = 8
    object CDSetTrsFIS_DTE: TStringField
      DisplayLabel = #54924#44228#51068#51088
      DisplayWidth = 10
      FieldName = 'FIS_DTE'
      Visible = False
      EditMask = '9999-99-99;0;_'
    end
    object CDSetTrsSLP_CD: TStringField
      DisplayLabel = #51204#54364#44396#48516
      DisplayWidth = 2
      FieldName = 'SLP_CD'
      Visible = False
    end
    object CDSetTrsSEQNO: TStringField
      DisplayLabel = #51204#54364#48264#54840
      DisplayWidth = 8
      FieldName = 'SEQNO'
      Visible = False
    end
    object CDSetTrsROWNO: TIntegerField
      DisplayLabel = #54665#48264#54840
      DisplayWidth = 3
      FieldName = 'ROWNO'
      Visible = False
    end
    object CDSetTrsCaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      ReadOnly = True
      Calculated = True
    end
    object CDSetTrsHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldName = 'HOSPI'
      ReadOnly = True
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
      ReadOnly = True
      Lookup = True
    end
    object CDSetTrsVALID: TStringField
      FieldName = 'VALID'
    end
    object CDSetTrsTITLE: TStringField
      DisplayLabel = #54408#47749
      DisplayWidth = 20
      FieldName = 'TITLE'
      Size = 60
    end
    object CDSetTrsDET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Visible = False
    end
    object CDSetTrsBUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Visible = False
    end
    object CDSetTrsACCT_CD: TStringField
      DisplayLabel = #44228#51221
      DisplayWidth = 5
      FieldName = 'ACCT_CD'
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
      Visible = False
      Lookup = True
    end
    object CDSetTrsDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Visible = False
    end
    object CDSetTrsCOST_UNT: TStringField
      DisplayLabel = #49324#50857#48512#49436
      DisplayWidth = 5
      FieldName = 'COST_UNT'
      Visible = False
    end
    object CDSetTrsOCC_DTE: TStringField
      DisplayLabel = #49324#50857#51068#51088
      DisplayWidth = 10
      FieldName = 'OCC_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetTrsREGDTE: TStringField
      DisplayWidth = 10
      FieldName = 'REGDTE'
      Visible = False
    end
    object CDSetTrsREG_USR: TStringField
      FieldName = 'REG_USR'
      Visible = False
    end
    object CDSetTrsUPDT_DTE: TStringField
      DisplayWidth = 10
      FieldName = 'UPDT_DTE'
      Visible = False
    end
    object CDSetTrsUPDTPS: TStringField
      FieldName = 'UPDTPS'
      Visible = False
    end
    object CDSetTrsFUNDS_KND_CD: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 4
      FieldName = 'FUNDS_KND_CD'
      ReadOnly = True
      Visible = False
    end
    object CDSetTrsFUNDS_CD: TStringField
      FieldName = 'FUNDS_CD'
    end
    object CDSetTrsRPLC_SLPNO: TStringField
      FieldName = 'RPLC_SLPNO'
      Visible = False
    end
    object CDSetTrsSLP_ACT_CD: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 2
      FieldName = 'SLP_ACT_CD'
      Visible = False
    end
    object CDSetTrsCOMMENTS: TMemoField
      DisplayLabel = #51201#50836
      FieldName = 'COMMENTS'
      Visible = False
      BlobType = ftMemo
    end
    object CDSetTrsSVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
    end
    object CDSetTrsVENDOR: TStringField
      FieldName = 'VENDOR'
      Visible = False
    end
    object CDSetTrsBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Visible = False
    end
    object CDSetTrsACCNO: TStringField
      FieldName = 'ACCNO'
      Visible = False
    end
    object CDSetTrsMGTNO: TStringField
      FieldName = 'MGTNO'
      Visible = False
    end
    object CDSetTrsBIL_CD: TStringField
      FieldName = 'BIL_CD'
      Visible = False
    end
    object CDSetTrsBIL_NO: TStringField
      FieldName = 'BIL_NO'
      Visible = False
    end
    object CDSetTrsCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Visible = False
    end
    object CDSetTrsEXC_RAT: TFloatField
      FieldName = 'EXC_RAT'
      Visible = False
    end
    object CDSetTrsSDTE: TStringField
      FieldName = 'SDTE'
      Visible = False
    end
    object CDSetTrsEDTE: TStringField
      FieldName = 'EDTE'
      Visible = False
    end
    object CDSetTrsMGTITEM1: TStringField
      FieldName = 'MGTITEM1'
    end
    object CDSetTrsMGTITEM2: TStringField
      FieldName = 'MGTITEM2'
    end
    object CDSetTrsMGTITEM3: TStringField
      FieldName = 'MGTITEM3'
    end
    object CDSetTrsD_MONY: TFloatField
      DisplayLabel = #52264#48320#44552#50529
      FieldName = 'D_MONY'
      currency = True
    end
    object CDSetTrsC_MONY: TFloatField
      DisplayLabel = #45824#48320#44552#50529
      DisplayWidth = 10
      FieldName = 'C_MONY'
      currency = True
    end
    object CDSetTrsCHECK_NO: TStringField
      FieldName = 'CHECK_NO'
    end
  end
  object DS_Trs: TDataSource
    AutoEdit = False
    DataSet = CDSetTrs
    Left = 736
    Top = 8
  end
  object CDSetList: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP_List'
    AfterOpen = CDSetListAfterOpen
    AfterClose = CDSetListAfterClose
    BeforeInsert = CDSetListBeforeInsert
    OnCalcFields = CDSetListCalcFields
    Left = 520
    Top = 8
    object CDSetListCaDate: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaDate'
      Size = 10
      Calculated = True
    end
    object CDSetListCaHospi: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaHospi'
      Size = 50
      Calculated = True
    end
    object CDSetListaccutype: TStringField
      DisplayLabel = #44221#47532#44228#51221
      FieldName = 'accutype'
      Visible = False
    end
    object CDSetListslpno: TStringField
      DisplayLabel = #51204#54364#48264#54840
      FieldName = 'slpno'
      Visible = False
      EditMask = '########-#-###;0;'
    end
    object CDSetListacct_cd: TStringField
      DisplayLabel = #44228#51221
      FieldName = 'acct_cd'
    end
    object CDSetListaccutype_nm: TStringField
      DisplayLabel = #44228#51221#47749
      FieldName = 'accutype_nm'
    end
    object CDSetListpre_amount: TFloatField
      DisplayLabel = #51204#50900#48120#49688#44552
      FieldName = 'pre_amount'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount02: TFloatField
      DisplayLabel = #51077#50896#51032#47308#49688#51061
      FieldName = 'amount02'
      DisplayFormat = '#,##0'
    end
    object CDSetListslp_amount: TFloatField
      DisplayLabel = #49688#45225#50529
      FieldName = 'slp_amount'
      DisplayFormat = '#,##0'
    end
    object CDSetListitemtype04: TStringField
      DisplayLabel = #50808#47000#51221#49328#50529
      FieldName = 'itemtype04'
      Visible = False
    end
    object CDSetListamount04: TFloatField
      DisplayLabel = #50808#47000#51221#49328#50529
      FieldName = 'amount04'
      OnSetText = CDSetListamount04SetText
      DisplayFormat = '#,##0'
    end
    object CDSetListrowno04: TStringField
      DisplayLabel = #50808#47000#51221#49328#50529
      FieldName = 'rowno04'
      Visible = False
    end
    object CDSetListitemtype05: TStringField
      DisplayLabel = #53748#50896#48120#49688
      FieldName = 'itemtype05'
      Visible = False
    end
    object CDSetListamount05: TFloatField
      DisplayLabel = #53748#50896#48120#49688
      FieldName = 'amount05'
      OnSetText = CDSetListamount04SetText
      DisplayFormat = '#,##0'
    end
    object CDSetListrowno05: TStringField
      DisplayLabel = #53748#50896#48120#49688
      FieldName = 'rowno05'
      Visible = False
    end
    object CDSetListitemtype06: TStringField
      DisplayLabel = #48372#54744#44284
      FieldName = 'itemtype06'
      Visible = False
    end
    object CDSetListamount06: TFloatField
      DisplayLabel = #48372#54744#44284
      FieldName = 'amount06'
      OnSetText = CDSetListamount04SetText
      DisplayFormat = '#,##0'
    end
    object CDSetListrowno06: TStringField
      DisplayLabel = #48372#54744#44284
      FieldName = 'rowno06'
      Visible = False
    end
    object CDSetListitemtype12: TStringField
      DisplayLabel = #44032#49688#44552
      FieldName = 'itemtype12'
      Visible = False
    end
    object CDSetListamount12: TFloatField
      DisplayLabel = #44032#49688#44552
      FieldName = 'amount12'
      OnSetText = CDSetListamount04SetText
      DisplayFormat = '#,##0'
    end
    object CDSetListrowno12: TStringField
      DisplayLabel = #44032#49688#44552
      FieldName = 'rowno12'
      Visible = False
    end
    object CDSetListitemtype17: TStringField
      DisplayLabel = #51060#49345#54788
      FieldName = 'itemtype17'
      Visible = False
    end
    object CDSetListamount17: TFloatField
      DisplayLabel = #51060#49345#54788
      FieldName = 'amount17'
      OnSetText = CDSetListamount04SetText
      DisplayFormat = '#,##0'
    end
    object CDSetListrowno17: TStringField
      DisplayLabel = #51060#49345#54788
      FieldName = 'rowno17'
      Visible = False
    end
    object CDSetListitemtype90: TStringField
      DisplayLabel = #50808#47000#48120#49688#44552#45824#52404
      FieldName = 'itemtype90'
      Visible = False
    end
    object CDSetListcurr_amt: TFloatField
      DisplayLabel = #45817#50900#48120#49688#44552
      FieldName = 'curr_amt'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount90: TFloatField
      DisplayLabel = #50808#47000#48120#49688#44552#45824#52404
      FieldName = 'amount90'
      DisplayFormat = '#,##0'
    end
    object CDSetListrowno90: TStringField
      DisplayLabel = #50808#47000#48120#49688#44552#45824#52404
      FieldName = 'rowno90'
      Visible = False
    end
    object CDSetListdisamt: TFloatField
      DisplayLabel = #52509#44048#47732#50529
      FieldName = 'disamt'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount10: TFloatField
      DisplayLabel = #51649#50896#48143#44032#51313
      FieldName = 'amount10'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount11: TFloatField
      DisplayLabel = #49436#50872#45824#44368#51649#50896
      FieldName = 'amount11'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount13: TFloatField
      DisplayLabel = #44592#44288#44048#47732
      FieldName = 'amount13'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount14: TFloatField
      DisplayLabel = #44048#50684#44048#47732
      FieldName = 'amount14'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount15: TFloatField
      DisplayLabel = #44592#53440#44048#47732
      FieldName = 'amount15'
      DisplayFormat = '#,##0'
    end
    object CDSetListamount16: TFloatField
      DisplayLabel = #51208#49324#44048#47732
      FieldName = 'amount16'
      DisplayFormat = '#,##0'
    end
  end
  object DS_List: TDataSource
    DataSet = CDSetList
    Left = 552
    Top = 8
  end
end
