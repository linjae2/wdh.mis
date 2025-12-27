object GC5100S3: TGC5100S3
  Left = 356
  Top = 290
  BorderStyle = bsSingle
  Caption = 'GC5100S3 '#50672#44036#44592#48376#50696#49328' '#49345#49464#45236#50669' '
  ClientHeight = 434
  ClientWidth = 802
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsStayOnTop
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 802
    Height = 51
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 9
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 156
      Top = 9
      Width = 24
      Height = 12
      Caption = #48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 115
      Top = 9
      Width = 12
      Height = 12
      Caption = #45380
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 156
      Top = 30
      Width = 24
      Height = 12
      Caption = #44228#51221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 489
      Top = 9
      Width = 60
      Height = 12
      Caption = #52509#50836#44396#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 514
      Top = 30
      Width = 36
      Height = 12
      Caption = #48176#51221#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object pn_YR: TPanel
      Left = 72
      Top = 5
      Width = 37
      Height = 17
      BevelOuter = bvLowered
      Caption = '2001'
      Color = clBtnHighlight
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object sttxt_dept: TStaticText
      Left = 187
      Top = 7
      Width = 280
      Height = 16
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 1
    end
    object sttxt_acct: TStaticText
      Left = 187
      Top = 28
      Width = 280
      Height = 16
      AutoSize = False
      BorderStyle = sbsSunken
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 2
    end
    object sttxt_BudSum: TStaticText
      Left = 559
      Top = 7
      Width = 142
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'sttxt_BudSum'
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 3
    end
    object StaticText1: TStaticText
      Left = 716
      Top = 36
      Width = 78
      Height = 11
      AutoSize = False
      Caption = '('#45800#50948' : '#52380#50896')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object sttxt_Bud: TStaticText
      Left = 559
      Top = 28
      Width = 142
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'sttxt_Bud'
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 5
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 391
    Width = 802
    Height = 43
    Align = alBottom
    TabOrder = 1
    object bbt_New: TBitBtn
      Left = 455
      Top = 6
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #49888#44508'(&N)'
      TabOrder = 0
      OnClick = bbt_NewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        033333777777777773333330777777703333333773F333773333333330888033
        33333FFFF7FFF7FFFFFF0000000000000003777777777777777F0FFFFFFFFFF9
        FF037F3333333337337F0F78888888887F037F33FFFFFFFFF37F0F7000000000
        8F037F3777777777F37F0F70AAAAAAA08F037F37F3333337F37F0F70ADDDDDA0
        8F037F37F3333337F37F0F70A99A99A08F037F37F3333337F37F0F70A99A99A0
        8F037F37F3333337F37F0F70AAAAAAA08F037F37FFFFFFF7F37F0F7000000000
        8F037F3777777777337F0F77777777777F037F3333333333337F0FFFFFFFFFFF
        FF037FFFFFFFFFFFFF7F00000000000000037777777777777773}
      NumGlyphs = 2
    end
    object bbt_save: TBitBtn
      Left = 541
      Top = 6
      Width = 85
      Height = 30
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_saveClick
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
    object bbt_delete: TBitBtn
      Left = 626
      Top = 6
      Width = 85
      Height = 30
      Caption = #49325#51228'(&D)'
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
    object bbt_Exit: TBitBtn
      Left = 711
      Top = 6
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 51
    Width = 802
    Height = 340
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 2
    object Panel6: TPanel
      Left = 6
      Top = 6
      Width = 790
      Height = 35
      Align = alTop
      Caption = '<<<'#50696#49328#48512#49436' '#51312#51221#45236#50669'>>>'
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object BitBtn3: TBitBtn
        Left = 0
        Top = 0
        Width = 109
        Height = 36
        Caption = #50836#44396#45236#50669#48373#49324
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clGreen
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = BitBtn3Click
      end
    end
    object dbg_Control: TDBGrid
      Left = 6
      Top = 41
      Width = 790
      Height = 125
      Align = alTop
      BorderStyle = bsNone
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnEditButtonClick = dbg_ControlEditButtonClick
      Columns = <
        item
          Color = 14277081
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Width = 30
          Visible = True
        end
        item
          ButtonStyle = cbsEllipsis
          Expanded = False
          FieldName = 'COMMENTS_T'
          Title.Alignment = taCenter
          Title.Caption = #49328#52636#45236#50669
          Width = 363
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REQ_MONY_T'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529'('#52380#50896')'
          Width = 124
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHG_RSN_T'
          Title.Alignment = taCenter
          Title.Caption = #51613#44048#49324#50976
          Width = 249
          Visible = True
        end>
    end
    object Panel8: TPanel
      Left = 6
      Top = 166
      Width = 790
      Height = 35
      Align = alTop
      Caption = '<<<'#49324#50857#48512#49436' '#50836#44396#45236#50669'>>>'
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object dbg_Detail: TDBGrid
      Left = 6
      Top = 201
      Width = 790
      Height = 159
      Align = alTop
      BorderStyle = bsNone
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 3
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnEditButtonClick = dbg_DetailEditButtonClick
      Columns = <
        item
          Color = 14277081
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Width = 30
          Visible = True
        end
        item
          ButtonStyle = cbsEllipsis
          Expanded = False
          FieldName = 'COMMENTS'
          Title.Alignment = taCenter
          Title.Caption = #49328#52636#45236#50669
          Width = 348
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REQ_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529'('#52380#50896')'
          Width = 125
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHG_RSN'
          Title.Alignment = taCenter
          Title.Caption = #51613#44048#49324#50976
          Width = 252
          Visible = True
        end>
    end
    object pl_Calculator: TPanel
      Left = 173
      Top = 113
      Width = 424
      Height = 179
      BevelInner = bvLowered
      BorderWidth = 8
      TabOrder = 4
      Visible = False
      object m_Expression: TMemo
        Left = 10
        Top = 62
        Width = 404
        Height = 51
        Align = alClient
        BorderStyle = bsNone
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ScrollBars = ssVertical
        TabOrder = 0
        OnKeyDown = m_ExpressionKeyDown
      end
      object Panel5: TPanel
        Left = 10
        Top = 113
        Width = 404
        Height = 56
        Align = alBottom
        BorderWidth = 4
        TabOrder = 1
        object Label9: TLabel
          Left = 5
          Top = 5
          Width = 394
          Height = 12
          Align = alTop
          AutoSize = False
          Caption = #44228#49328#44208#44284#47484' '#54869#51064#54616#49901#49884#50724'.'
        end
        object Label11: TLabel
          Left = 122
          Top = 30
          Width = 24
          Height = 12
          Caption = #52380#50896
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object BitBtn1: TBitBtn
          Left = 292
          Top = 11
          Width = 100
          Height = 35
          Caption = #54869#51064
          TabOrder = 0
          OnClick = BitBtn1Click
        end
        object ne_value: TNumEdit
          Left = 8
          Top = 27
          Width = 109
          Height = 20
          AutoSize = False
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 1
          Text = '                0'
          DisplayFormat = '#,##0;0;'
          ErrorMessage = '[No Text]'
        end
        object BitBtn2: TBitBtn
          Left = 187
          Top = 11
          Width = 100
          Height = 35
          Caption = #44228#49328
          TabOrder = 2
          OnClick = BitBtn2Click
        end
      end
      object Panel4: TPanel
        Left = 10
        Top = 10
        Width = 404
        Height = 52
        Align = alTop
        BorderWidth = 4
        TabOrder = 2
        object Label5: TLabel
          Left = 5
          Top = 5
          Width = 394
          Height = 16
          Align = alTop
          AutoSize = False
          Caption = #44036#45800#54620' 4'#52825#50672#49328#44592#45733#47564#51012' '#51648#50896#54633#45768#45796'. (+, -, *, /)'
        end
        object Label6: TLabel
          Left = 5
          Top = 36
          Width = 394
          Height = 12
          Align = alTop
          AutoSize = False
          Caption = #50896#45800#50948#47196' '#51077#47141#54616#49464#50836'. ('#44228#49328#44208#44284#45716' '#52380#50896#45800#50948#47196' '#54364#49884#46121#45768#45796'.)'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label10: TLabel
          Left = 5
          Top = 21
          Width = 394
          Height = 15
          Align = alTop
          AutoSize = False
          Caption = 'ex) '#52636#51109#48708' 5,5000'#50896' * 12'#44060#50900' + ('#48708#49345' 500,000)'
        end
      end
    end
  end
  object CDset1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDset1AfterOpen
    BeforeInsert = CDset1BeforeInsert
    AfterEdit = CDset1AfterEdit
    OnNewRecord = CDset1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT *, '#39' '#39' RECORD_TYPE FROM GCBGBGDT'
      'WHERE FIS_YR = '#39'2004'#39
      'AND COST_UNT = '#39'AC'#39
      'AND BUD_CD LIKE '#39'3%'#39
      'AND SLIP_DEPT = '#39'AC'#39
      'AND ACCT_CD = '#39'11311'#39)
    Left = 24
    Top = 120
    object StringField1: TStringField
      FieldName = 'FIS_YR'
    end
    object StringField2: TStringField
      FieldName = 'COST_UNT'
    end
    object StringField3: TStringField
      FieldName = 'BUD_CD'
    end
    object StringField4: TStringField
      FieldName = 'ACCT_CD'
    end
    object StringField5: TStringField
      FieldName = 'COMMENTS'
      Size = 60
    end
    object FloatField1: TFloatField
      DisplayWidth = 17
      FieldName = 'REQ_MONY'
      DisplayFormat = '#,##0'
    end
    object StringField7: TStringField
      FieldName = 'CHG_RSN'
      Size = 60
    end
    object IntegerField2: TIntegerField
      DisplayLabel = 'No'
      FieldName = 'SEQNO'
    end
    object StringField8: TStringField
      FieldName = 'HOSPI'
    end
    object StringField9: TStringField
      FieldName = 'RECORD_TYPE'
    end
    object CDset1BUD_SEQNO: TIntegerField
      FieldName = 'BUD_SEQNO'
    end
    object CDset1COMMENTS_T: TStringField
      FieldName = 'COMMENTS_T'
      Size = 200
    end
    object CDset1REQ_MONY_T: TBCDField
      FieldName = 'REQ_MONY_T'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDset1CHG_RSN_T: TStringField
      FieldName = 'CHG_RSN_T'
      Size = 100
    end
  end
  object DS1: TDataSource
    DataSet = CDset1
    OnDataChange = DS2DataChange
    Left = 91
    Top = 120
  end
end
