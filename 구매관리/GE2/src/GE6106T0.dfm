object GE6106S0: TGE6106S0
  Left = 284
  Top = 212
  BorderStyle = bsSingle
  Caption = 'GE6106S0 '#51228#51228#50896#44032' '#51312#54924'/ '#52636#47141
  ClientHeight = 486
  ClientWidth = 943
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Label12: TLabel
    Left = 48
    Top = 21
    Width = 84
    Height = 13
    Caption = #51077#44256#51648#49884#48264#54840
  end
  object Label14: TLabel
    Left = 281
    Top = 19
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label15: TLabel
    Left = 191
    Top = 19
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label16: TLabel
    Left = 353
    Top = 20
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label17: TLabel
    Left = 741
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label18: TLabel
    Left = 677
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Label19: TLabel
    Left = 803
    Top = 90
    Width = 7
    Height = 13
    Caption = '-'
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 943
    Height = 421
    Align = alClient
    Caption = ' '
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 129
      Top = 97
      Height = 323
      Color = clPurple
      ParentColor = False
    end
    object DBGrid1: TDBGrid
      Left = 132
      Top = 97
      Width = 810
      Height = 323
      Align = alClient
      DataSource = DS_6106T
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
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
          FieldName = 'MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #50896#47308#53076#46300
          Width = 58
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'MTR_SUBCD'
          Title.Alignment = taCenter
          Title.Caption = 'SUB'
          Width = 22
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'MTR_NM_ENG2'
          Title.Alignment = taCenter
          Title.Caption = #50896' '#47308' '#47749
          Width = 188
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 94
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'CONV_UNT'
          Title.Caption = #54252#51109#45800#50948
          Width = 32
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'CONV_QTY'
          Title.Caption = #54872#49328#49688#47049
          Width = 33
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clInfoBk
          Expanded = False
          FieldName = 'UNT'
          Title.Caption = #49324#50857#51116#44256#45800#50948
          Width = 31
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'BASIC_USE'
          Title.Alignment = taCenter
          Title.Caption = #44592#48376#47049
          Width = 68
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'LST_M_PRC'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44396#51077#45800#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clMaroon
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 73
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'LST_U_PRC'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #54872#49328#45800#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clMaroon
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 66
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'V_WON_GA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44592#48376#47049' '#50896#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 92
          Visible = True
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 941
      Height = 96
      Align = alTop
      TabOrder = 1
      DesignSize = (
        941
        96)
      object Label1: TLabel
        Left = 66
        Top = 18
        Width = 42
        Height = 13
        Caption = #51228#51228#47749
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 65
        Top = 40
        Width = 42
        Height = 13
        Caption = '('#50689#47928')'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 69
        Top = 63
        Width = 35
        Height = 13
        Caption = #44508' '#44201
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 303
        Top = 65
        Width = 30
        Height = 13
        Caption = #45800#50948
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 393
        Top = 19
        Width = 42
        Height = 13
        Anchors = [akRight, akBottom]
        Caption = #51228#51228#48277
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 404
        Top = 65
        Width = 28
        Height = 13
        Anchors = [akRight, akBottom]
        Caption = #54952#45733
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object bbtFind: TBitBtn
        Left = 826
        Top = 13
        Width = 109
        Height = 42
        Caption = #51312#54924'(&F)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = bbtFindClick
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
      object DBEdit1: TDBEdit
        Left = 116
        Top = 15
        Width = 271
        Height = 21
        TabStop = False
        Color = clInfoBk
        DataField = 'MTR_NM_KOR'
        DataSource = DS_6106
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit2: TDBEdit
        Left = 116
        Top = 37
        Width = 271
        Height = 21
        TabStop = False
        Color = clInfoBk
        DataField = 'MTR_NM_ENG2'
        DataSource = DS_6106
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
      end
      object DBEdit3: TDBEdit
        Left = 115
        Top = 60
        Width = 179
        Height = 21
        TabStop = False
        Color = clInfoBk
        DataField = 'SZ'
        DataSource = DS_6106
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 3
      end
      object DBEdit4: TDBEdit
        Left = 338
        Top = 61
        Width = 49
        Height = 21
        TabStop = False
        Color = clInfoBk
        DataField = 'UNT'
        DataSource = DS_6106
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 4
      end
      object DBMemo1: TDBMemo
        Left = 440
        Top = 15
        Width = 354
        Height = 46
        Anchors = [akRight, akBottom]
        DataField = 'PROD_MAKE_WAY'
        DataSource = DS_6106
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 500
        TabOrder = 5
      end
      object DBMemo2: TDBMemo
        Left = 440
        Top = 62
        Width = 355
        Height = 22
        Anchors = [akRight, akBottom]
        DataField = 'PROD_AVAR'
        DataSource = DS_6106
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 400
        TabOrder = 6
      end
      object edWonga: TEdit
        Left = 827
        Top = 63
        Width = 104
        Height = 21
        Color = clInfoBk
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 7
      end
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 97
      Width = 128
      Height = 323
      Align = alLeft
      DataSource = DS_6106
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = clTeal
          Expanded = False
          FieldName = 'PROD_CD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51228#51228#53076#46300
          Width = 68
          Visible = True
        end
        item
          Color = clTeal
          Expanded = False
          FieldName = 'PROD_MTR_SUBCD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = 'SUB'
          Width = 26
          Visible = True
        end>
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 421
    Width = 943
    Height = 65
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 820
      Top = 11
      Width = 96
      Height = 45
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtn1Click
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
    object btnPrint: TBitBtn
      Left = 41
      Top = 12
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      Enabled = False
      TabOrder = 1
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
      Left = 153
      Top = 12
      Width = 96
      Height = 41
      Caption = #48120#47532#48372#44592
      Enabled = False
      TabOrder = 2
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
  end
  object DS_6106: TDataSource
    DataSet = CDS_6106
    OnDataChange = DS_6106DataChange
    Left = 147
    Top = 160
  end
  object DS_6106T: TDataSource
    DataSet = CDS_6106T
    Left = 385
    Top = 156
  end
  object CDS_6106: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 80
    Top = 240
  end
  object CDS_6106T: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 336
    Top = 216
    object CDS_6106TASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
    end
    object CDS_6106TMTR_CD: TStringField
      FieldName = 'MTR_CD'
    end
    object CDS_6106TMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
    end
    object CDS_6106TMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
    end
    object CDS_6106TMTR_NM_ENG2: TStringField
      FieldName = 'MTR_NM_ENG2'
    end
    object CDS_6106TSZ: TStringField
      FieldName = 'SZ'
    end
    object CDS_6106TCONV_UNT: TStringField
      FieldName = 'CONV_UNT'
    end
    object CDS_6106TCONV_QTY: TFloatField
      FieldName = 'CONV_QTY'
    end
    object CDS_6106TUNT: TStringField
      FieldName = 'UNT'
    end
    object CDS_6106TLST_M_PRC: TFloatField
      FieldName = 'LST_M_PRC'
      DisplayFormat = '###,##0.#####'
    end
    object CDS_6106TLST_U_PRC: TFloatField
      FieldName = 'LST_U_PRC'
      DisplayFormat = '###,##0.##'
    end
    object CDS_6106TBASIC_USE: TFloatField
      FieldName = 'BASIC_USE'
      DisplayFormat = '###,##0.#####'
    end
    object CDS_6106TV_WON_GA: TFloatField
      FieldName = 'V_WON_GA'
      DisplayFormat = '###,##0.##'
    end
    object CDS_6106TVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
    end
    object CDS_6106TMAKER_CD: TStringField
      FieldName = 'MAKER_CD'
    end
    object CDS_6106TLST_CONT_DTE: TStringField
      FieldName = 'LST_CONT_DTE'
    end
  end
end
