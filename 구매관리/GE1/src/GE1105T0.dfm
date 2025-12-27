object GE1105S0: TGE1105S0
  Left = 133
  Top = 174
  ActiveControl = bbt_Query
  BorderStyle = bsSingle
  Caption = #52397#44396'SET '#46321#47197' (GE1105S0)'
  ClientHeight = 585
  ClientWidth = 951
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel7: TPanel
    Left = 0
    Top = 52
    Width = 951
    Height = 533
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    Caption = ' '
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 195
      Top = 5
      Width = 1
      Height = 523
    end
    object Panel3: TPanel
      Left = 196
      Top = 5
      Width = 750
      Height = 523
      Align = alClient
      BevelInner = bvLowered
      TabOrder = 1
      object Splitter2: TSplitter
        Left = 2
        Top = 359
        Width = 746
        Height = 3
        Cursor = crVSplit
        Align = alTop
      end
      object Panel5: TPanel
        Left = 2
        Top = 2
        Width = 746
        Height = 357
        Align = alTop
        Caption = 'Panel5'
        TabOrder = 0
        object dbgd1: TDBGrid
          Left = 1
          Top = 1
          Width = 744
          Height = 294
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = DS1
          FixedColor = 12176070
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWhite
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = dbgd1ColExit
          OnKeyDown = dbgd1KeyDown
          Columns = <
            item
              Expanded = False
              FieldName = 'MTR_CD'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 73
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_SUBCD'
              ReadOnly = True
              Title.Caption = 'SUB'
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 27
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NM_KOR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 264
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'SZ'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44508#44201
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 118
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'UNT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45800#50948
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 50
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'CASE_UNT'
              ReadOnly = True
              Title.Caption = #54252#51109#45800#50948
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 63
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SOME_STCK'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #54364#51456#49688#47049
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'QTY'
              Title.Alignment = taCenter
              Title.Caption = #52397#44396#50696#51221#49688#47049
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 93
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag'
              Title.Alignment = taCenter
              Title.Caption = #49345#53468
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 36
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEL_YN'
              Title.Caption = #49325#51228
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = False
            end>
        end
        object Panel9: TPanel
          Left = 1
          Top = 295
          Width = 744
          Height = 61
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 1
          object DBNavigator1: TDBNavigator
            Left = 2
            Top = 2
            Width = 740
            Height = 25
            DataSource = DS1
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
            Align = alTop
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
            ShowHint = True
            TabOrder = 0
            BeforeAction = DBNavigator1BeforeAction
            OnClick = DBNavigator1Click
          end
          object bbtDelete: TBitBtn
            Left = 404
            Top = 28
            Width = 150
            Height = 30
            Hint = #52397#44396'SET '#51204#52404#47484' '#49325#51228' '#49884' '#49440#53469#54633#45768#45796'.'
            Caption = #51204#52404#49325#51228
            Enabled = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = bitBtnOnClick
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
          object bbtMtr_find: TBitBtn
            Left = 5
            Top = 28
            Width = 150
            Height = 30
            Caption = #47932#54408#44592#48376#51221#48372#51312#54924
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = False
            TabOrder = 2
            OnClick = bbtMtr_findClick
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
          object bbtSelect: TBitBtn
            Left = 154
            Top = 28
            Width = 125
            Height = 30
            Hint = #47932#54408#52397#44396#47196' '#51088#47308#47484' '#48373#49324' '#49884' '#49440#53469#54616#49464#50836'!!'
            Caption = #52397#44396' SET '#49440#53469
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ModalResult = 1
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
            Visible = False
            OnClick = bbtSelectClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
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
          object bbt_Print: TBitBtn
            Left = 313
            Top = 28
            Width = 90
            Height = 30
            Hint = #54788#51116' '#49440#53469#46108' Set'#47484' '#52636#47141#54616#49892' '#46412' '#49440#53469#54616#49464#50836
            Caption = #52636#47141'(&P)'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 4
            OnClick = bbt_PrintClick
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
          object BitBtn: TBitBtn
            Left = 554
            Top = 28
            Width = 90
            Height = 30
            Hint = #51340#52769#51032' '#49440#53469#46108' '#45236#50857#51012' '#49325#51228' '#54633#45768#45796'.'
            Caption = #49325#51228'(&D)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 5
            OnClick = BitBtnClick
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
          object bbtSave: TBitBtn
            Left = 645
            Top = 28
            Width = 90
            Height = 30
            Caption = #51200#51109'(&S)'
            Enabled = False
            ParentShowHint = False
            ShowHint = False
            TabOrder = 6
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
        end
      end
      object Panel6: TPanel
        Left = 2
        Top = 362
        Width = 746
        Height = 159
        Align = alClient
        TabOrder = 1
        object DBGrid1: TDBGrid
          Left = 1
          Top = 20
          Width = 662
          Height = 138
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = DS_Delete
          FixedColor = 12176070
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWhite
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'MTR_CD'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 73
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_SUBCD'
              ReadOnly = True
              Title.Caption = 'SUB'
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 27
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'MTR_NM_KOR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 264
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'SZ'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44508#44201
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 118
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'UNT'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45800#50948
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 50
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'CASE_UNT'
              ReadOnly = True
              Title.Caption = #54252#51109#45800#50948
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 63
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SOME_STCK'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #54364#51456#49688#47049
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'QTY'
              Title.Alignment = taCenter
              Title.Caption = #52397#44396#50696#51221#49688#47049
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 93
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'StateFlag'
              Title.Alignment = taCenter
              Title.Caption = #49345#53468
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 36
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEL_YN'
              Title.Caption = #49325#51228
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = False
            end>
        end
        object Panel8: TPanel
          Left = 663
          Top = 20
          Width = 82
          Height = 138
          Align = alRight
          BevelInner = bvLowered
          TabOrder = 1
          object BitBtn1: TBitBtn
            Left = 4
            Top = 12
            Width = 75
            Height = 107
            Hint = #51340#52769#51032' '#49440#53469#46108' '#45236#50857#51012' '#49325#51228' '#54633#45768#45796'.'
            Caption = #49325#51228'(&D)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = BitBtn1Click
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
        object Panel10: TPanel
          Left = 1
          Top = 1
          Width = 744
          Height = 19
          Align = alTop
          BevelInner = bvLowered
          Caption = #49688' '#49888' '#48512' '#49436' '#49324' '#50857' '#51473' '#51648' '#47932' '#54408' '#47785' '#47197
          Color = 9612724
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
      end
    end
    object Memo1: TMemo
      Left = 452
      Top = 72
      Width = 185
      Height = 89
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 0
      Visible = False
    end
    object Panel4: TPanel
      Left = 5
      Top = 5
      Width = 190
      Height = 523
      Align = alLeft
      BevelInner = bvLowered
      Caption = 'Panel4'
      TabOrder = 2
      object dbgd0: TDBGrid
        Left = 2
        Top = 2
        Width = 186
        Height = 519
        BorderStyle = bsNone
        DataSource = DS0
        FixedColor = 12176070
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentShowHint = False
        ShowHint = False
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnColExit = dbgd0ColExit
        OnKeyDown = dbgd1KeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'DMD_SET_CD'
            Title.Alignment = taCenter
            Title.Caption = 'SET'
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SET_NM'
            Title.Alignment = taCenter
            Title.Caption = 'SET'#47749
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 126
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'StateFlag'
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -13
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Visible = False
          end>
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 951
    Height = 52
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    TabStop = True
    object Bevel1: TBevel
      Left = 11
      Top = 6
      Width = 420
      Height = 39
      Shape = bsFrame
    end
    object Label9: TLabel
      Left = 19
      Top = 19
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
    object spbDept: TSpeedButton
      Left = 401
      Top = 15
      Width = 23
      Height = 23
      Hint = #48512#49436#53076#46300#51312#54924
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333CCCCC33
        33333FFFF77777FFFFFFCCCCCC808CCCCCC3777777F7F777777F008888070888
        8003777777777777777F0F0770F7F0770F0373F33337F333337370FFFFF7FFFF
        F07337F33337F33337F370FFFB99FBFFF07337F33377F33337F330FFBF99BFBF
        F033373F337733333733370BFBF7FBFB0733337F333FF3337F33370FBF98BFBF
        0733337F3377FF337F333B0BFB990BFB03333373FF777FFF73333FB000B99000
        B33333377737777733333BFBFBFB99FBF33333333FF377F333333FBF99BF99BF
        B333333377F377F3333333FB99FB99FB3333333377FF77333333333FB9999FB3
        333333333777733333333333FBFBFB3333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = spbDeptClick
    end
    object Label1: TLabel
      Left = 436
      Top = 31
      Width = 280
      Height = 13
      Caption = 'SET'#45236#50857#51060#45208' '#47932#54408#52628#44032#45716' '#50644#53552#53412#47484' '#45572#47476#49464#50836
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object bbt_Query: TBitBtn
      Left = 759
      Top = 13
      Width = 90
      Height = 30
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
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
    object Edit_DeptCd: TEdit
      Left = 87
      Top = 16
      Width = 49
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      TabOrder = 0
      OnExit = Edit_DeptCdExit
    end
    object Dept_StaticTxt1: TStaticText
      Left = 142
      Top = 16
      Width = 254
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object edtMgt: TEdit
      Left = 444
      Top = 7
      Width = 121
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      Text = 'edtMgt'
      Visible = False
    end
    object bbtExit: TBitBtn
      Left = 849
      Top = 13
      Width = 90
      Height = 30
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = False
      TabOrder = 4
      OnClick = bbtExitClick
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
  object DS1: TDataSource
    DataSet = CDSet1
    OnStateChange = DS1StateChange
    OnDataChange = DS1DataChange
    Left = 377
    Top = 153
  end
  object DS0: TDataSource
    DataSet = CDSet0
    Left = 36
    Top = 212
  end
  object CDSet0: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet0AfterOpen
    BeforeInsert = CDSet0BeforeInsert
    AfterEdit = CDSet0AfterEdit
    BeforePost = CDSet0BeforePost
    AfterPost = CDSet0AfterPost
    AfterScroll = CDSet0AfterScroll
    OnNewRecord = CDSet0NewRecord
    Parameters = <>
    SQL.Strings = (
      'select               '
      #9#9'distinct DEPT_CD, '
      #9#9'DMD_SET_CD,       '
      #9#9'SET_NM,'
      '                        convert(varchar,'#39#39')   StateFlag'
      'from                 '
      #9'GEREQSTT            ')
    Left = 70
    Top = 213
    object CDSet0DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet0DMD_SET_CD: TStringField
      FieldName = 'DMD_SET_CD'
      Size = 3
    end
    object CDSet0SET_NM: TStringField
      FieldName = 'SET_NM'
      Size = 30
    end
    object CDSet0StateFlag: TStringField
      FieldName = 'StateFlag'
      Size = 30
    end
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Filter = 'DEL_YN <> '#39'Y'#39
    Filtered = True
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterPost = CDSet1AfterPost
    AfterScroll = CDSet1AfterScroll
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    Left = 320
    Top = 153
  end
  object CDSet_Cloned: TADOQuery
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 316
    Top = 221
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 400
    Top = 213
  end
  object CDS_Stand: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 456
    Top = 221
  end
  object ADOQuery9: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 212
    Top = 241
  end
  object CDSet_Delete: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Filter = 'DEL_YN = '#39'Y'#39
    Filtered = True
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 312
    Top = 441
  end
  object DS_Delete: TDataSource
    DataSet = CDSet_Delete
    Left = 377
    Top = 441
  end
end
