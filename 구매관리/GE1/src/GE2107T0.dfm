object GE2107S0: TGE2107S0
  Left = 310
  Top = 191
  BorderStyle = bsSingle
  Caption = 'GE2107S0 '#44396#47588#50836#44396#44288#47532'('#44288#47532#48512#49436')'
  ClientHeight = 583
  ClientWidth = 954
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel7: TPanel
    Left = 0
    Top = 137
    Width = 954
    Height = 328
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    Caption = 'K'
    TabOrder = 0
    object Label21: TLabel
      Left = 528
      Top = 208
      Width = 77
      Height = 13
      Caption = 'BUD_AGRE_YN'
    end
    object dbgd_ReqMgt: TDBGrid
      Left = 5
      Top = 31
      Width = 944
      Height = 292
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS_ReqMgt
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgd_ReqMgtColExit
      OnEnter = dbgd_ReqMgtEnter
      OnKeyDown = dbgd_ReqMgtKeyDown
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'A_MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 60
          Visible = True
        end
        item
          Color = 14737632
          Expanded = False
          FieldName = 'MTR_NM'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47932' '#54408' '#47749
          Width = 296
          Visible = True
        end
        item
          Color = 14737632
          Expanded = False
          FieldName = 'MTR_SZ'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 150
          Visible = True
        end
        item
          Color = 14737632
          Expanded = False
          FieldName = 'UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_REQ_QTY'
          Title.Alignment = taCenter
          Title.Caption = #49888#52397#49688#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 67
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'AUTH_QTY'
          Title.Alignment = taCenter
          Title.Caption = #49849#51064#49688#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_MAYB_PRC'
          Title.Alignment = taCenter
          Title.Caption = #52628#51221#45800#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 85
          Visible = True
        end
        item
          Color = 14737632
          Expanded = False
          FieldName = 'BUY_REQ_MONY'
          Title.Alignment = taCenter
          Title.Caption = #54633#44228
          Width = 126
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FXASSET_MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #44256#51221' '#44288#47532#48264#54840
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 122
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'A_LINE_NO'
          Title.Alignment = taCenter
          Title.Caption = #48264#54840
          Width = 60
          Visible = True
        end
        item
          Alignment = taRightJustify
          Color = 14737632
          Expanded = False
          FieldName = 'StateFlag'
          Title.Alignment = taCenter
          Title.Caption = #44396#48516
          Width = 50
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'A_MTR_SUBCD'
          Visible = False
        end>
    end
    object DBNavigator1: TDBNavigator
      Left = 5
      Top = 5
      Width = 944
      Height = 26
      DataSource = DS_ReqMgt
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
      Align = alTop
      TabOrder = 1
      BeforeAction = DBNavigator1BeforeAction
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 525
    Width = 954
    Height = 58
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 842
      Top = 8
      Width = 96
      Height = 41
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
    object Bbt_Delete: TBitBtn
      Left = 648
      Top = 8
      Width = 96
      Height = 41
      Caption = #49325#51228'(&D)'
      TabOrder = 1
      OnClick = Bbt_DeleteClick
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
    object BitBtn6: TBitBtn
      Left = 13
      Top = 8
      Width = 132
      Height = 41
      Caption = #47932#54408#53076#46300' '#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn6Click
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
    object BitBtn2: TBitBtn
      Left = 146
      Top = 8
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      TabOrder = 3
      OnClick = Bbt_PreviewClick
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
    object Bbt_Preview: TBitBtn
      Left = 243
      Top = 8
      Width = 96
      Height = 41
      Caption = #48120#47532#48372#44592
      TabOrder = 4
      OnClick = Bbt_PreviewClick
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
    object Bbt_Save: TBitBtn
      Left = 745
      Top = 8
      Width = 96
      Height = 41
      Caption = #51200#51109'(&S)'
      TabOrder = 5
      OnClick = Bbt_SaveClick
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
    object bbt_Insert: TBitBtn
      Left = 551
      Top = 8
      Width = 96
      Height = 41
      Caption = #52628#44032'(&N)'
      TabOrder = 6
      OnClick = bbt_InsertClick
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
      NumGlyphs = 2
    end
    object Bbt_Transmit: TBitBtn
      Left = 351
      Top = 8
      Width = 96
      Height = 41
      Caption = 'EZ'#51204#49569
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      OnClick = Bbt_TransmitClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
    end
    object bbt_EZ_Print: TBitBtn
      Left = 447
      Top = 8
      Width = 96
      Height = 41
      Caption = 'EZ'#52636#47141
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      TabStop = False
      OnClick = bbt_EZ_PrintClick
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 954
    Height = 137
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Label8: TLabel
      Left = 29
      Top = 102
      Width = 77
      Height = 13
      Caption = #50836' '#44396' '#51068' '#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 234
      Top = 102
      Width = 63
      Height = 13
      Caption = #51088#49328' '#44396#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 303
      Top = 69
      Width = 42
      Height = 13
      Caption = 'EZ'#51204#49569
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 409
      Top = 69
      Width = 28
      Height = 13
      Caption = #48152#47140
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 29
      Top = 70
      Width = 77
      Height = 13
      Caption = #44228' '#50557' '#44396' '#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Panel6: TPanel
      Left = 520
      Top = 5
      Width = 429
      Height = 127
      Align = alRight
      TabOrder = 8
      object Label1: TLabel
        Left = 55
        Top = 60
        Width = 63
        Height = 13
        Caption = #47932#54408' '#44148#49688
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 9
        Top = 14
        Width = 108
        Height = 12
        Caption = #44396#47588#50836#44396#48264#54840'('#49888#52397')'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label6: TLabel
        Left = 227
        Top = 61
        Width = 63
        Height = 13
        Caption = #54633#44228' '#44552#50529
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 206
        Top = 85
        Width = 84
        Height = 13
        Caption = #50696#49328#54633#51032#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 34
        Top = 82
        Width = 84
        Height = 13
        Caption = #50696#49328#54633#51032#50668#48512
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 34
        Top = 40
        Width = 84
        Height = 13
        Caption = #49888' '#52397'  '#48512' '#49436
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 55
        Top = 103
        Width = 63
        Height = 13
        Caption = #51217#49688' '#48264#54840
        Visible = False
      end
      object stx_AcptNo: TStaticText
        Left = 124
        Top = 100
        Width = 178
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 0
        Visible = False
      end
      object stx_AskDept: TStaticText
        Left = 124
        Top = 37
        Width = 213
        Height = 19
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        ParentColor = False
        TabOrder = 1
      end
      object stx_BudAgNo: TStaticText
        Left = 292
        Top = 78
        Width = 121
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 2
      end
      object stx_BudAgYN: TStaticText
        Left = 124
        Top = 78
        Width = 68
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 3
      end
      object stx_SumMony: TStaticText
        Left = 292
        Top = 57
        Width = 121
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 4
      end
      object stx_MtrCnt: TStaticText
        Left = 124
        Top = 57
        Width = 68
        Height = 20
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSingle
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 5
      end
      object Bbt_Search: TBitBtn
        Left = 342
        Top = 4
        Width = 82
        Height = 30
        Caption = ' '#51312#54924'(&G)'
        TabOrder = 6
        OnClick = Bbt_SearchClick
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
      object Panel3: TPanel
        Left = 124
        Top = 5
        Width = 212
        Height = 29
        BevelInner = bvLowered
        Color = 16769505
        TabOrder = 7
        object Label2: TLabel
          Left = 23
          Top = 8
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label3: TLabel
          Left = 89
          Top = 7
          Width = 7
          Height = 13
          Caption = '-'
        end
        object Label4: TLabel
          Left = 144
          Top = 6
          Width = 7
          Height = 13
          Caption = '-'
        end
        object StaticText1: TStaticText
          Left = 5
          Top = 6
          Width = 11
          Height = 17
          BorderStyle = sbsSunken
          Caption = 'K'
          Color = 14942207
          ParentColor = False
          TabOrder = 0
        end
        object ed_AdmDept: TEdit
          Left = 35
          Top = 5
          Width = 49
          Height = 21
          Color = 14942207
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 1
          OnChange = ed_AdmDeptChange
        end
        object ed_Yr: TEdit
          Left = 101
          Top = 5
          Width = 39
          Height = 21
          Color = 14942207
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 4
          TabOrder = 2
          Text = '1999'
        end
        object ed_Seq: TEdit
          Left = 155
          Top = 5
          Width = 52
          Height = 21
          Color = clWhite
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 3
          OnKeyDown = ed_SeqKeyDown
        end
      end
    end
    object Panel5: TPanel
      Left = 22
      Top = 17
      Width = 324
      Height = 36
      BevelInner = bvLowered
      Color = 16769505
      TabOrder = 4
      object Label13: TLabel
        Left = 5
        Top = 10
        Width = 102
        Height = 16
        Alignment = taCenter
        Caption = #44396#47588#50836#44396#48264#54840
        Color = 16769505
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label14: TLabel
        Left = 129
        Top = 11
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label15: TLabel
        Left = 194
        Top = 11
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label16: TLabel
        Left = 248
        Top = 11
        Width = 7
        Height = 13
        Caption = '-'
      end
      object StaticText2: TStaticText
        Left = 111
        Top = 8
        Width = 13
        Height = 20
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = 'K'
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 0
      end
      object ed_Dept: TEdit
        Left = 140
        Top = 8
        Width = 52
        Height = 20
        AutoSize = False
        Color = 14942207
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 1
      end
      object ed_ReqYr: TEdit
        Left = 204
        Top = 8
        Width = 43
        Height = 20
        AutoSize = False
        Color = 14942207
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 2
        Text = '1999'
      end
      object ed_ReqSeq: TEdit
        Left = 260
        Top = 8
        Width = 56
        Height = 20
        AutoSize = False
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 3
        OnKeyDown = ed_ReqSeqKeyDown
      end
    end
    object ed_Trans_Result: TEdit
      Left = 350
      Top = 63
      Width = 47
      Height = 24
      TabStop = False
      AutoSize = False
      Color = 14942207
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 0
    end
    object ed_Cancel_Result: TEdit
      Left = 441
      Top = 63
      Width = 22
      Height = 23
      TabStop = False
      AutoSize = False
      Color = 14942207
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 1
    end
    object Bbt_Cancel_Reason: TBitBtn
      Left = 465
      Top = 63
      Width = 26
      Height = 22
      BiDiMode = bdLeftToRight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentBiDiMode = False
      ParentFont = False
      TabOrder = 2
      TabStop = False
      OnClick = Bbt_Cancel_ReasonClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        777777770070070070077770BB0BB0BB0BB07770BB0BB0BB0BB0777700700700
        70077770BB07777777777770BB07777777777770BBB07777777777770BBB0777
        7777777770BBB07777777700770BB077777770BB000BB077777770BBBBBBB077
        7777770BBBBB0777777777700000777777777777777777777777}
    end
    object Bbt_ReqNoSearch: TBitBtn
      Left = 348
      Top = 17
      Width = 100
      Height = 36
      Caption = ' '#51312#54924'(&F)'
      TabOrder = 3
      OnClick = Bbt_ReqNoSearchClick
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
    object rgBUY_REQ_CLS: TRadioGroup
      Left = 110
      Top = 55
      Width = 185
      Height = 38
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#44228#50557
        #45800#44032#44228#50557)
      TabOrder = 5
    end
    object dtp_Dte: TDateTimePicker
      Left = 111
      Top = 98
      Width = 95
      Height = 21
      Date = 36244.624774884260000000
      Time = 36244.624774884260000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnChange = dtp_DteChange
    end
    object Combx_AsstCls: TComboBox
      Left = 303
      Top = 98
      Width = 138
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 7
      OnEnter = Combx_AsstClsEnter
      OnExit = Combx_AsstClsExit
      Items.Strings = (
        '1'
        '2'
        '3'
        '4')
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 465
    Width = 954
    Height = 60
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    Caption = '  '
    TabOrder = 3
    object ed_BuyRsn: TMemo
      Left = 190
      Top = 5
      Width = 759
      Height = 50
      Align = alClient
      BorderStyle = bsNone
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      MaxLength = 200
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object Panel8: TPanel
      Left = 5
      Top = 5
      Width = 185
      Height = 50
      Align = alLeft
      Caption = #44396#47588#49324#50976
      TabOrder = 1
    end
  end
  object DS_ReqMgt: TDataSource
    DataSet = CDSet_ReqMgt
    OnStateChange = DS_ReqMgtStateChange
    Left = 73
    Top = 289
  end
  object DS_MtrQry: TDataSource
    DataSet = CDSet_MtrQry
    Left = 73
    Top = 256
  end
  object DBSumList_Mony: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'BUY_REQ_MONY'
      end>
    DataSet = CDSet_ReqMgt
    SumListChanged = DBSumList_MonySumListChanged
    Left = 40
    Top = 357
  end
  object CDSet_ReqMgt: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterClose = CDSet_ReqMgtAfterClose
    BeforeInsert = CDSet_ReqMgt1BeforeInsert
    AfterEdit = CDSet_ReqMgt1AfterEdit
    BeforePost = CDSet_ReqMgtBeforePost
    BeforeCancel = CDSet_ReqMgt1BeforeCancel
    BeforeDelete = CDSet_ReqMgt1BeforeDelete
    AfterDelete = CDSet_ReqMgt1AfterDelete
    OnNewRecord = CDSet_ReqMgt1NewRecord
    Parameters = <>
    Left = 40
    Top = 289
    object CDSet_ReqMgtA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_ReqMgtA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object CDSet_ReqMgtA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
    end
    object CDSet_ReqMgtA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object CDSet_ReqMgtA_REQ_QTY: TFloatField
      FieldName = 'A_REQ_QTY'
      DisplayFormat = '#,##0.##'
    end
    object CDSet_ReqMgtA_MAYB_PRC: TFloatField
      FieldName = 'A_MAYB_PRC'
      DisplayFormat = '#,##0.#0'
    end
    object CDSet_ReqMgtB_MTR_CNT: TIntegerField
      FieldName = 'B_MTR_CNT'
    end
    object CDSet_ReqMgtB_TOT_MONY: TFloatField
      FieldName = 'B_TOT_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSet_ReqMgtB_BUY_REQ_RSN: TStringField
      FieldName = 'B_BUY_REQ_RSN'
      Size = 200
    end
    object CDSet_ReqMgtBUD_AGRE_YN: TStringField
      FieldName = 'BUD_AGRE_YN'
    end
    object CDSet_ReqMgtFXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
    end
    object CDSet_ReqMgtBUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
    end
    object CDSet_ReqMgtStateFlag: TStringField
      FieldName = 'StateFlag'
    end
    object CDSet_ReqMgtBUY_REQ_MONY: TFloatField
      FieldName = 'BUY_REQ_MONY'
      DisplayFormat = '#,##0.'
    end
    object CDSet_ReqMgtAUTH_QTY: TFloatField
      FieldName = 'AUTH_QTY'
      DisplayFormat = '#,##0.##'
    end
    object CDSet_ReqMgtMTR_NM: TStringField
      FieldName = 'MTR_NM'
      Size = 50
    end
    object CDSet_ReqMgtMTR_SZ: TStringField
      FieldName = 'MTR_SZ'
      Size = 30
    end
    object CDSet_ReqMgtUNT: TStringField
      FieldName = 'UNT'
    end
    object CDSet_ReqMgtACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSet_ReqMgtDTE: TStringField
      FieldName = 'DTE'
    end
    object CDSet_ReqMgtB_ACPTNO: TStringField
      FieldName = 'B_ACPTNO'
    end
    object CDSet_ReqMgtPROC_END_YN: TStringField
      FieldName = 'PROC_END_YN'
      Size = 1
    end
    object CDSet_ReqMgtBUY_NO: TStringField
      FieldName = 'BUY_NO'
      Size = 30
    end
    object CDSet_ReqMgtBUY_REQ_CLS: TStringField
      FieldName = 'BUY_REQ_CLS'
      Size = 30
    end
  end
  object CDSet_Cloned: TADOQuery
    Parameters = <>
    Left = 40
    Top = 323
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 40
    Top = 256
    object CDSet_MtrQryASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
    end
    object CDSet_MtrQryMTR_CD: TStringField
      FieldName = 'MTR_CD'
    end
    object CDSet_MtrQryMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
    end
    object CDSet_MtrQryMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_MtrQrySZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSet_MtrQryUNT: TStringField
      FieldName = 'UNT'
    end
    object CDSet_MtrQryACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSet_MtrQryLST_PRC: TFloatField
      FieldName = 'LST_PRC'
    end
  end
  object CDSet_MgtNo: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGTNO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' Select     MGTNO '
      '   from    GCFXASTT'
      '  Where   MGTNO = :I_MGTNO')
    Left = 73
    Top = 323
  end
  object ADOQuery1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select                                                        '
      '        A.DEPT_CD               A_DEPT_CD,   '
      '        A.LINE_NO               A_LINE_NO,                    '
      '        A.ASSET_CLS             A_ASSET_CLS,                  '
      '        A.MTR_CD                A_MTR_CD,                     '
      '        A.MTR_SUBCD             A_MTR_SUBCD,                  '
      '        C.MTR_NM_KOR            MTR_NM,                       '
      '        C.SZ                    MTR_SZ,                       '
      '        C.UNT                   UNT,                          '
      '        C.ACCT_CD               ACCT_CD,                      '
      '        isnull(A.REQ_QTY,0)     A_REQ_QTY,                    '
      '        isnull(A.MAYB_PRC,0)    A_MAYB_PRC,                   '
      '        isnull(A.MONY,0)        BUY_REQ_MONY,                 '
      '        A.FXASSET_MGTNO         FXASSET_MGTNO,                '
      '        isnull(A.AUTH_QTY,0)    AUTH_QTY,                     '
      '        B.MTR_CNT               B_MTR_CNT,                    '
      '        B.TOT_MONY              B_TOT_MONY,                   '
      '        B.BUY_REQ_RSN           B_BUY_REQ_RSN,                '
      '        B.ACPTNO                B_ACPTNO,                     '
      '        B.DTE                   DTE,      '
      '        B.SEQ                  SEQ,                    '
      '        B.BUD_AGRE_YN           BUD_AGRE_YN,                  '
      '        B.BUD_AGRE_NO           BUD_AGRE_NO,                  '
      '        B.PROC_END_YN           PROC_END_YN,                  '
      
        '        B.BUY_CLS||B.DEPT_CD||B.YR||convert(varchar,B.SEQ) BUY_N' +
        'O,  '
      '        B.BUY_REQ_CLS           BUY_REQ_CLS,                  '
      '        '#39' '#39'                   StateFlag                     '
      '   from GEBRDEST A, GEBRCMST B, GEMTCDIT C                    '
      '  Where A.BUY_CLS =  B.BUY_CLS                                '
      '   And  A.DEPT_CD =  B.DEPT_CD                                '
      '   And  A.YR      =  B.YR                                     '
      '   And  A.SEQ     =  B.SEQ                                    '
      '   And  A.ASSET_CLS = C.ASSET_CLS                             '
      '   And  A.MTR_CD    = C.MTR_CD                                '
      '   And  A.MTR_SUBCD = C.MTR_SUBCD                             '
      '   And  A.ASSET_CLS <> '#39'1'#39'                                  '
      '   And  C.BUY_REQ_YN   = '#39'Y'#39'                                '
      '   And  A.BUY_CLS = '#39'K'#39'                                     '
      '   And  A.YR      = '#39'2005'#39'                     '
      ' order by A_LINE_NO                                           '
      '')
    Left = 40
    Top = 221
    object IntegerField1: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object StringField1: TStringField
      FieldName = 'A_ASSET_CLS'
    end
    object StringField2: TStringField
      FieldName = 'A_MTR_CD'
    end
    object StringField3: TStringField
      FieldName = 'A_MTR_SUBCD'
    end
    object FloatField1: TFloatField
      FieldName = 'A_REQ_QTY'
      DisplayFormat = '#,##0.##'
    end
    object FloatField2: TFloatField
      FieldName = 'A_MAYB_PRC'
      DisplayFormat = '#,##0.#0'
    end
    object IntegerField2: TIntegerField
      FieldName = 'B_MTR_CNT'
    end
    object FloatField3: TFloatField
      FieldName = 'B_TOT_MONY'
      DisplayFormat = '#,##0'
    end
    object StringField4: TStringField
      FieldName = 'B_BUY_REQ_RSN'
      Size = 200
    end
    object StringField5: TStringField
      FieldName = 'BUD_AGRE_YN'
    end
    object StringField6: TStringField
      FieldName = 'FXASSET_MGTNO'
    end
    object StringField7: TStringField
      FieldName = 'BUD_AGRE_NO'
    end
    object StringField8: TStringField
      FieldName = 'StateFlag'
    end
    object FloatField4: TFloatField
      FieldName = 'BUY_REQ_MONY'
      DisplayFormat = '#,##0.'
    end
    object FloatField5: TFloatField
      FieldName = 'AUTH_QTY'
      DisplayFormat = '#,##0.##'
    end
    object StringField9: TStringField
      FieldName = 'MTR_NM'
      Size = 50
    end
    object StringField10: TStringField
      FieldName = 'MTR_SZ'
      Size = 30
    end
    object StringField11: TStringField
      FieldName = 'UNT'
    end
    object StringField12: TStringField
      FieldName = 'ACCT_CD'
    end
    object StringField13: TStringField
      FieldName = 'DTE'
    end
    object StringField14: TStringField
      FieldName = 'B_ACPTNO'
    end
    object StringField15: TStringField
      FieldName = 'PROC_END_YN'
      Size = 1
    end
    object StringField16: TStringField
      FieldName = 'BUY_NO'
      Size = 30
    end
    object StringField17: TStringField
      FieldName = 'BUY_REQ_CLS'
      Size = 30
    end
    object ADOQuery1A_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
      Size = 5
    end
    object ADOQuery1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    OnStateChange = DS_ReqMgtStateChange
    Left = 73
    Top = 221
  end
end
