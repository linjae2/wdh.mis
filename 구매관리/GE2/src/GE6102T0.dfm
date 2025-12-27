object GE6102S0: TGE6102S0
  Left = 42
  Top = 110
  BorderStyle = bsSingle
  Caption = 'GE6102S0  '#49373#49328'BOM'#44288#47532
  ClientHeight = 559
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
  Position = poDesktopCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 197
    Top = 0
    Height = 501
    Beveled = True
    Color = clBlue
    ParentColor = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 501
    Width = 902
    Height = 58
    Align = alBottom
    TabOrder = 2
    object bbtClose: TBitBtn
      Left = 764
      Top = 10
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbtCloseClick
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
    object bbtDelete: TBitBtn
      Left = 386
      Top = 10
      Width = 96
      Height = 41
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 1
      OnClick = bbtSaveClick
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
    object bbtSearch: TBitBtn
      Left = 26
      Top = 10
      Width = 147
      Height = 41
      Caption = #50896#47308#53076#46300' '#51312#54924
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbtSearchClick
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
    object bbtSave: TBitBtn
      Left = 586
      Top = 10
      Width = 87
      Height = 41
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 2
      OnClick = bbtSaveClick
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
    object btnCancel: TBitBtn
      Left = 486
      Top = 10
      Width = 96
      Height = 41
      Caption = #52712#49548'(&C)'
      Enabled = False
      TabOrder = 4
      OnClick = btnCancelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333333333333333333FFF33FF333FFF339993370733
        999333777FF37FF377733339993000399933333777F777F77733333399970799
        93333333777F7377733333333999399933333333377737773333333333990993
        3333333333737F73333333333331013333333333333777FF3333333333910193
        333333333337773FF3333333399000993333333337377737FF33333399900099
        93333333773777377FF333399930003999333337773777F777FF339993370733
        9993337773337333777333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object Panel7: TPanel
    Left = 200
    Top = 0
    Width = 702
    Height = 501
    Align = alClient
    TabOrder = 1
    object Label1: TLabel
      Left = 37
      Top = 21
      Width = 68
      Height = 13
      Caption = #51228#51228' '#53076#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 14
      Top = 50
      Width = 91
      Height = 13
      Caption = #51228#51228#47749'('#54620#44544')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 44
      Top = 121
      Width = 61
      Height = 13
      Caption = #51228' '#51228' '#48277
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 43
      Top = 191
      Width = 62
      Height = 13
      Caption = #54952'    '#45733
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 59
      Top = 74
      Width = 46
      Height = 13
      Caption = '('#50689#47928')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 43
      Top = 258
      Width = 62
      Height = 13
      Caption = #48708'    '#44256
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 444
      Top = 101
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
    object Label4: TLabel
      Left = 567
      Top = 101
      Width = 60
      Height = 13
      Caption = #54252#51109#45800#50948
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 67
      Top = 101
      Width = 38
      Height = 13
      Caption = #44508' '#44201
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 43
      Top = 286
      Width = 62
      Height = 13
      Caption = #50896#47308'List'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 283
      Top = 21
      Width = 83
      Height = 13
      Caption = #44592#48376' '#49373#49328#47049
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbgdData: TDBGrid
      Left = 1
      Top = 293
      Width = 700
      Height = 182
      Align = alBottom
      DataSource = dsr3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 10
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgdDataColExit
      OnKeyDown = dbgdDataKeyDown
      Columns = <
        item
          Expanded = False
          FieldName = 'A_RAW_MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #50896#47308#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 61
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_RAW_MTR_SUBCD'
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
          Title.Caption = #50896#47308#47749
          Width = 309
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'B_SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 125
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'C_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 38
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_BASIC_USE'
          Title.Alignment = taCenter
          Title.Caption = #44592#48376#49324#50857#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 76
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'StateFlag'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49345#53468
          Width = 35
          Visible = True
        end>
    end
    object DBEdit1: TDBEdit
      Left = 110
      Top = 17
      Width = 87
      Height = 21
      Color = clInfoBk
      DataField = 'A_PROD_CD'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 110
      Top = 48
      Width = 575
      Height = 21
      Color = clInfoBk
      DataField = 'B_MTR_NM_KOR'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 2
    end
    object DBEdit3: TDBEdit
      Left = 110
      Top = 72
      Width = 575
      Height = 21
      Color = clInfoBk
      DataField = 'B_MTR_NM_ENG2'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 3
    end
    object DBEdit4: TDBEdit
      Left = 110
      Top = 96
      Width = 303
      Height = 21
      Color = clInfoBk
      DataField = 'B_SZ'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 4
    end
    object DBEdit5: TDBEdit
      Left = 476
      Top = 96
      Width = 57
      Height = 21
      Color = clInfoBk
      DataField = 'B_UNT'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 5
    end
    object DBEdit6: TDBEdit
      Left = 628
      Top = 96
      Width = 57
      Height = 21
      Color = clInfoBk
      DataField = 'B_CASE_UNT'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 6
    end
    object DBEdit7: TDBEdit
      Left = 198
      Top = 17
      Width = 31
      Height = 21
      Color = clInfoBk
      DataField = 'A_PROD_MTR_SUBCD'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 1
    end
    object DBMemo1: TDBMemo
      Left = 110
      Top = 120
      Width = 575
      Height = 68
      DataField = 'A_PROD_MAKE_WAY'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 500
      TabOrder = 7
      WordWrap = False
    end
    object DBMemo2: TDBMemo
      Left = 110
      Top = 188
      Width = 575
      Height = 67
      DataField = 'A_PROD_AVAR'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 400
      TabOrder = 8
      WordWrap = False
    end
    object DBNavigator1: TDBNavigator
      Left = 1
      Top = 475
      Width = 700
      Height = 25
      DataSource = dsr3
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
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
      TabOrder = 11
      BeforeAction = DBNavigator1BeforeAction
    end
    object DBEdit8: TDBEdit
      Left = 110
      Top = 256
      Width = 575
      Height = 21
      DataField = 'A_REM'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 40
      TabOrder = 9
    end
    object DBEdit9: TDBEdit
      Left = 370
      Top = 18
      Width = 61
      Height = 21
      Color = clInfoBk
      DataField = 'C_CONV_QTY'
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 12
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 197
    Height = 501
    Align = alLeft
    TabOrder = 0
    object Label10: TLabel
      Left = 13
      Top = 41
      Width = 60
      Height = 13
      Caption = #51228#51228#53076#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object spdInsert: TSpeedButton
      Left = 97
      Top = 63
      Width = 87
      Height = 22
      Hint = #52628#44032
      Caption = #52628#44032
      Enabled = False
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = spdInsertClick
    end
    object Label12: TLabel
      Left = 12
      Top = 13
      Width = 60
      Height = 13
      Caption = #48512#49436#53076#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object sbtSear: TSpeedButton
      Left = 7
      Top = 63
      Width = 87
      Height = 22
      Hint = #51312#54924
      Caption = #51312#54924
      Flat = True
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
      ParentShowHint = False
      ShowHint = True
      OnClick = sbtSearClick
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 81
      Width = 195
      Height = 419
      Align = alBottom
      DataSource = dsr2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_PROD_CD'
          Title.Alignment = taCenter
          Title.Caption = #51228#51228#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 60
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'A_PROD_MTR_SUBCD'
          Title.Caption = 'SUB'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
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
          Title.Alignment = taCenter
          Title.Caption = #51228#51228#47749
          Width = 82
          Visible = True
        end>
    end
    object edtDept: TEdit
      Left = 76
      Top = 8
      Width = 51
      Height = 21
      AutoSize = False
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
    end
    object edCode: TEdit
      Left = 76
      Top = 36
      Width = 65
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 2
    end
    object edSub: TEdit
      Left = 144
      Top = 37
      Width = 25
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 3
      Text = '01'
    end
  end
  object dsr3: TDataSource
    DataSet = CDSet3
    OnStateChange = dsr3StateChange
    OnDataChange = dsr3DataChange
    Left = 492
    Top = 356
  end
  object dsr2: TDataSource
    DataSet = CDSet2
    OnDataChange = dsr2DataChange
    Left = 128
    Top = 132
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet2AfterOpen
    AfterClose = CDSet2AfterClose
    BeforeInsert = CDSet2BeforeEdit
    BeforeEdit = CDSet2BeforeEdit
    Parameters = <>
    SQL.Strings = (
      ' Select  A_ASSET_CLS  = A.ASSET_CLS,'
      '     '#9'  A_PROD_CD    = A.PROD_CD ,'
      '   '#9#9'  A_PROD_MTR_SUBCD = A.PROD_MTR_SUBCD,'
      '  '#9#9'    A_PROD_SZE   = A.PROD_SZE,'
      #9#9'      A_PROD_MAKE_WAY = A.PROD_MAKE_WAY,'
      #9#9'      A_PROD_AVAR  = A.PROD_AVAR ,'
      '    '#9#9'  A_REM        = A.REM,'
      #9#9'      B_MTR_NM_KOR = B.MTR_NM_KOR ,'
      #9#9'      B_MTR_NM_ENG2= B.MTR_NM_ENG2,'
      #9#9'      B_SZ         = B.SZ ,'
      '         B_UNT        = B.UNT,'
      #9#9'      B_CASE_UNT   = B.CASE_UNT,'
      #9'        B_FRM_CLS    = B.FRM_CLS ,'
      '       '#9'C_CONV_QTY   = IsNull(C.CONV_QTY,0)'
      ' from GEPDTBMT A, GEMTCDIT B, GEUSDSTT C'
      ' where A.ASSET_CLS  = '#39'1'#39
      '   and B.BUY_REQ_YN   = '#39'Y'#39
      '   and'#9'B.ASSET_CLS    = A.ASSET_CLS'
      '   and'#9'B.MTR_CD       = A.PROD_CD'
      '   and'#9'B.MTR_SUBCD    = A.PROD_MTR_SUBCD'
      '   and C.USE_DEPT_CD  = '#39'PHCE'#39
      '   and C.MANA_DEPT_CD = B.MGT_DEPT'
      '   and C.ASSET_CLS    = B.ASSET_CLS'
      '   and C.MTR_CD       = B.MTR_CD'
      '   and C.MTR_SUBCD    = B.MTR_SUBCD')
    Left = 88
    Top = 136
  end
  object CDSetTmp: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet2AfterOpen
    AfterClose = CDSet2AfterClose
    BeforeInsert = CDSet2BeforeEdit
    BeforeEdit = CDSet2BeforeEdit
    Parameters = <>
    Left = 208
    Top = 440
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterClose = CDSet3AfterClose
    AfterEdit = CDSet3AfterEdit
    BeforePost = CDSet3BeforePost
    OnNewRecord = CDSet3NewRecord
    Parameters = <>
    SQL.Strings = (
      '  Select A.RAW_ASSET_CLS A_RAW_ASSET_CLS ,'
      '             A.RAW_MTR_SUBCD A_RAW_MTR_SUBCD,'
      '               A.RAW_MTR_CD    A_RAW_MTR_CD,'
      '               IsNull(A.BASIC_USE,0) A_BASIC_USE,'
      '               B.MTR_NM_KOR    B_MTR_NM_KOR,'
      '               B.MTR_NM_ENG2   B_MTR_NM_ENG2,'
      '               B.SZ            B_SZ,'
      '               B.UNT           B_UNT,'
      '               C.CONV_UNT      C_CONV_UNT,'
      '               C.UNT           C_UNT, A.PROD_CD,'
      '               '#39' '#39' StateFlag'
      '      from    GEPDTBST A,GEMTCDIT B ,GEUSDSTT C'
      '      where-- A.PROD_CD        = '#39'AA'#39
      '        --and'
      '        A.PROD_ASSET_CLS = '#39'1'#39
      '        and A.PROD_MTR_SUBCD = '#39'01'#39
      '        and B.BUY_REQ_YN     = '#39'Y'#39
      '        and B.ASSET_CLS      = A.RAW_ASSET_CLS'
      '        and B.MTR_CD         = A.RAW_MTR_CD'
      '        and B.MTR_SUBCD      = A.RAW_MTR_SUBCD'
      '        and C.USE_DEPT_CD    = '#39'054'#39
      '        and C.MANA_DEPT_CD   = B.MGT_DEPT'
      '        and C.ASSET_CLS      = A.RAW_ASSET_CLS'
      '        and C.MTR_CD         = A.RAW_MTR_CD'
      '        and C.MTR_SUBCD      = A.RAW_MTR_SUBCD')
    Left = 440
    Top = 360
    object CDSet3A_RAW_ASSET_CLS: TStringField
      FieldName = 'A_RAW_ASSET_CLS'
      Size = 1
    end
    object CDSet3A_RAW_MTR_SUBCD: TStringField
      FieldName = 'A_RAW_MTR_SUBCD'
      Size = 2
    end
    object CDSet3A_RAW_MTR_CD: TStringField
      FieldName = 'A_RAW_MTR_CD'
      Size = 7
    end
    object CDSet3A_BASIC_USE: TBCDField
      FieldName = 'A_BASIC_USE'
      Precision = 13
      Size = 3
    end
    object CDSet3B_MTR_NM_KOR: TStringField
      FieldName = 'B_MTR_NM_KOR'
      Size = 50
    end
    object CDSet3B_MTR_NM_ENG2: TStringField
      FieldName = 'B_MTR_NM_ENG2'
      Size = 50
    end
    object CDSet3B_SZ: TStringField
      FieldName = 'B_SZ'
      Size = 40
    end
    object CDSet3B_UNT: TStringField
      FieldName = 'B_UNT'
      Size = 4
    end
    object CDSet3C_CONV_UNT: TStringField
      FieldName = 'C_CONV_UNT'
      Size = 4
    end
    object CDSet3C_UNT: TStringField
      FieldName = 'C_UNT'
      Size = 4
    end
    object CDSet3StateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 30
    end
  end
  object CDSetItem: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 264
    Top = 440
  end
end
