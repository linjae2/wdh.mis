object GE2105S1: TGE2105S1
  Left = 303
  Top = 31
  BorderStyle = bsSingle
  Caption = 'GE2105S1  '#44396#47588#50836#44396#44288#47532'('#49888#52397#48512#49436')'
  ClientHeight = 605
  ClientWidth = 867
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
    Top = 123
    Width = 867
    Height = 428
    Align = alClient
    TabOrder = 0
    object dbgd_AdmDept: TDBGrid
      Left = 1
      Top = 1
      Width = 865
      Height = 366
      Align = alClient
      DataSource = DS_AdmDept
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = dbgd_AdmDeptColExit
      OnEnter = dbgd_AdmDeptEnter
      OnKeyDown = dbgd_AdmDeptKeyDown
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'B_MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'B_MTR_SUBCD'
          Title.Caption = 'SUB'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'B_MTR_NM'
          Title.Alignment = taCenter
          Title.Caption = #47932' '#54408' '#47749
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 325
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_MTR_SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508' '#44201
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 129
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_UNT'
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 63
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'B_REQ_QTY'
          Title.Alignment = taCenter
          Title.Caption = #49888#52397#49688#47049
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 81
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_MAYB_PRC'
          Title.Alignment = taCenter
          Title.Caption = #52628#51221#45800#44032
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlack
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 101
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'B_BUY_REQ_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 127
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'StateFlag'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'B_LINE_NO'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'B_ACCT_CD'
          Visible = False
        end>
    end
    object Panel3: TPanel
      Left = 1
      Top = 367
      Width = 865
      Height = 60
      Align = alBottom
      BevelOuter = bvNone
      Caption = '  '
      TabOrder = 1
      object Label7: TLabel
        Left = 8
        Top = 11
        Width = 63
        Height = 13
        Caption = #44396#47588' '#51060#50976
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object ed_BuyRsn: TMemo
        Left = 77
        Top = 6
        Width = 650
        Height = 45
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        MaxLength = 200
        TabOrder = 0
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 551
    Width = 867
    Height = 54
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 756
      Top = 6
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
      Left = 562
      Top = 6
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
      Top = 6
      Width = 124
      Height = 41
      Caption = ' '#47932#54408#53076#46300#51312#54924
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
    object Bbt_Save: TBitBtn
      Left = 659
      Top = 6
      Width = 96
      Height = 41
      Caption = #51200#51109'(&S)'
      TabOrder = 3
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
      Left = 466
      Top = 6
      Width = 96
      Height = 41
      Caption = #52628#44032'(&N)'
      TabOrder = 4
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
    object BitBtn2: TBitBtn
      Left = 146
      Top = 8
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      TabOrder = 5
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
      TabOrder = 6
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 867
    Height = 123
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 685
      Top = 75
      Width = 63
      Height = 13
      Caption = #47932#54408' '#44148#49688
    end
    object Label8: TLabel
      Left = 29
      Top = 46
      Width = 63
      Height = 13
      Caption = #49888#52397' '#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 684
      Top = 50
      Width = 63
      Height = 13
      Caption = #54633#44228' '#44552#50529
    end
    object Label10: TLabel
      Left = 237
      Top = 46
      Width = 63
      Height = 13
      Caption = #44288#47532' '#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 457
      Top = 75
      Width = 84
      Height = 13
      Caption = #50696#49328#54633#51032#48264#54840
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label3: TLabel
      Left = 237
      Top = 75
      Width = 63
      Height = 13
      Caption = #44228#51221' '#44284#47785
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 457
      Top = 50
      Width = 84
      Height = 13
      Caption = #44288#47532#49849#51064#48264#54840
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object stx_BudAgNo: TStaticText
      Left = 543
      Top = 71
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
      TabOrder = 6
      Visible = False
    end
    object dtp_Dte: TDateTimePicker
      Left = 98
      Top = 41
      Width = 95
      Height = 21
      Date = 36098.425363541670000000
      Time = 36098.425363541670000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_DteChange
    end
    object Combx_MgtDept: TComboBox
      Left = 302
      Top = 42
      Width = 148
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 1
      OnExit = Combx_MgtDeptExit
      OnKeyPress = Combx_MgtDeptKeyPress
    end
    object Bbt_Search: TBitBtn
      Left = 422
      Top = 5
      Width = 115
      Height = 28
      Caption = ' '#51312#54924'(&F)'
      TabOrder = 2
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
    object stx_SumMony: TStaticText
      Left = 750
      Top = 45
      Width = 107
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = 14942207
      ParentColor = False
      TabOrder = 3
    end
    object stx_MtrCnt: TStaticText
      Left = 750
      Top = 71
      Width = 107
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = 14942207
      ParentColor = False
      TabOrder = 4
    end
    object Panel5: TPanel
      Left = 39
      Top = 4
      Width = 302
      Height = 30
      BevelInner = bvLowered
      Color = 16769505
      TabOrder = 5
      object Label13: TLabel
        Left = 19
        Top = 9
        Width = 68
        Height = 13
        Caption = #44396#47588' '#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 117
        Top = 9
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label12: TLabel
        Left = 180
        Top = 9
        Width = 7
        Height = 13
        Caption = '-'
      end
      object Label14: TLabel
        Left = 235
        Top = 9
        Width = 7
        Height = 13
        Caption = '-'
      end
      object StaticText1: TStaticText
        Left = 100
        Top = 6
        Width = 13
        Height = 19
        BorderStyle = sbsSunken
        Caption = 'K'
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 0
      end
      object ed_Dept: TEdit
        Left = 129
        Top = 5
        Width = 49
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 1
      end
      object ed_Yr: TEdit
        Left = 191
        Top = 5
        Width = 41
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 4
        TabOrder = 2
        Text = '1999'
      end
      object ed_Seq: TEdit
        Left = 247
        Top = 5
        Width = 48
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 3
        OnKeyDown = ed_SeqKeyDown
      end
    end
    object pn_AssetCls: TPanel
      Left = 16
      Top = 68
      Width = 217
      Height = 25
      BevelOuter = bvNone
      TabOrder = 7
      object Label5: TLabel
        Left = 12
        Top = 8
        Width = 63
        Height = 13
        Caption = #51088#49328' '#44396#48516
      end
      object Combx_AsstCls: TComboBox
        Left = 81
        Top = 4
        Width = 135
        Height = 21
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 0
        Text = '2 '#50976#54805#51088#49328
        OnExit = Combx_AsstClsExit
        Items.Strings = (
          '2 '#50976#54805#51088#49328
          '3 '#48512#50808#51088#49328
          '4 '#51649#51217#48708#50857)
      end
    end
    object Cbo_acct1: TComboBox
      Left = 302
      Top = 71
      Width = 148
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 8
      OnExit = Cbo_acct1Exit
      OnKeyPress = Cbo_acct1KeyPress
    end
    object DBNavigator1: TDBNavigator
      Left = 1
      Top = 102
      Width = 865
      Height = 20
      DataSource = DS_AdmDept
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
      Align = alBottom
      ConfirmDelete = False
      TabOrder = 9
      BeforeAction = DBNavigator1BeforeAction
    end
    object stxSumBuyNo: TStaticText
      Left = 543
      Top = 46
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
      TabOrder = 10
    end
  end
  object DS_AdmDept: TDataSource
    DataSet = CDSet_AdmDept
    OnStateChange = DS_AdmDeptStateChange
    Left = 440
    Top = 200
  end
  object DS_MtrQry: TDataSource
    DataSet = CDSet_MtrQry
    Left = 224
    Top = 288
  end
  object DBSumList_Mony: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'B_BUY_REQ_MONY'
      end>
    DataSet = CDSet_AdmDept
    SumListChanged = DBSumList_MonySumListChanged
    Left = 792
    Top = 9
  end
  object CDSet_AdmDept: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_AdmDept111AfterOpen
    BeforeInsert = CDSet_AdmDept111BeforeInsert
    AfterEdit = CDSet_AdmDept111AfterEdit
    BeforePost = CDSet_AdmDeptBeforePost
    BeforeDelete = CDSet_AdmDeptBeforeDelete
    OnNewRecord = CDSet_AdmDept111NewRecord
    Parameters = <>
    Left = 528
    Top = 208
    object CDSet_AdmDeptA_BUY_CLS: TStringField
      FieldName = 'A_BUY_CLS'
    end
    object CDSet_AdmDeptA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDSet_AdmDeptA_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDSet_AdmDeptA_DTE: TStringField
      FieldName = 'A_DTE'
    end
    object CDSet_AdmDeptA_MTR_CNT: TIntegerField
      FieldName = 'A_MTR_CNT'
    end
    object CDSet_AdmDeptA_BUY_REQ_RSN: TStringField
      FieldName = 'A_BUY_REQ_RSN'
      Size = 200
    end
    object CDSet_AdmDeptB_LINE_NO: TIntegerField
      FieldName = 'B_LINE_NO'
    end
    object CDSet_AdmDeptB_ASSET_CLS: TStringField
      FieldName = 'B_ASSET_CLS'
    end
    object CDSet_AdmDeptB_MTR_CD: TStringField
      FieldName = 'B_MTR_CD'
    end
    object CDSet_AdmDeptB_MTR_SUBCD: TStringField
      FieldName = 'B_MTR_SUBCD'
    end
    object CDSet_AdmDeptB_MTR_NM: TStringField
      FieldName = 'B_MTR_NM'
      Size = 50
    end
    object CDSet_AdmDeptB_MTR_SZ: TStringField
      FieldName = 'B_MTR_SZ'
      Size = 30
    end
    object CDSet_AdmDeptB_UNT: TStringField
      FieldName = 'B_UNT'
    end
    object CDSet_AdmDeptB_REQ_DTE: TStringField
      FieldName = 'B_REQ_DTE'
    end
    object CDSet_AdmDeptB_REQ_QTY: TFloatField
      FieldName = 'B_REQ_QTY'
      DisplayFormat = '#,##0.##'
    end
    object CDSet_AdmDeptB_MAYB_PRC: TFloatField
      FieldName = 'B_MAYB_PRC'
      DisplayFormat = '#,##0.##'
    end
    object CDSet_AdmDeptB_BUY_REQ_MONY: TFloatField
      FieldName = 'B_BUY_REQ_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSet_AdmDeptStateFlag: TStringField
      FieldName = 'StateFlag'
    end
    object CDSet_AdmDeptA_MGT_DEPT: TStringField
      FieldName = 'A_MGT_DEPT'
    end
    object CDSet_AdmDeptA_SEQ: TFloatField
      FieldName = 'A_SEQ'
    end
    object CDSet_AdmDeptB_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDSet_AdmDeptA_BUD_AGRE_NO: TStringField
      FieldName = 'A_BUD_AGRE_NO'
    end
    object CDSet_AdmDeptSUM_BUY_NO: TStringField
      FieldName = 'SUM_BUY_NO'
      Size = 30
    end
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 160
    Top = 360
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
  object CDSet_Cloned: TADOQuery
    Parameters = <>
    Left = 432
    Top = 264
  end
end
