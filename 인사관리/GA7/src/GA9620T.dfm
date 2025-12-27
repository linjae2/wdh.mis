object GA9620S: TGA9620S
  Left = 290
  Top = 96
  BorderStyle = bsSingle
  Caption = 'GA9620S '#46041#50896#51064#47141#51088#50896#54788#54889#51064#49604
  ClientHeight = 344
  ClientWidth = 648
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
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GB_5: TGroupBox
    Left = 322
    Top = 128
    Width = 263
    Height = 164
    Caption = '[ '#51473#51216#44288#47532#45824#49345#50629#52404#51064#47141#54788#54889' ]'
    TabOrder = 3
    Visible = False
    object Label2: TLabel
      Left = 37
      Top = 57
      Width = 56
      Height = 13
      Caption = #49884#54665#51068#51088
    end
    object Label3: TLabel
      Left = 37
      Top = 108
      Width = 56
      Height = 13
      Caption = #48516#47448#44592#54840
    end
    object DTP5: TDateTimePicker
      Left = 101
      Top = 53
      Width = 97
      Height = 21
      Date = 36423.000000000000000000
      Time = 36423.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object Edit5: TEdit
      Left = 101
      Top = 104
      Width = 130
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
  end
  object GB_3: TGroupBox
    Left = 262
    Top = 41
    Width = 387
    Height = 302
    Caption = '[ '#51064#47141#44288#47532#45824#49345#51088' '#53685#48372#49436' ]'
    TabOrder = 2
    Visible = False
    object Label9: TLabel
      Left = 16
      Top = 30
      Width = 56
      Height = 13
      Caption = #49884#54665#51068#51088
    end
    object Label1: TLabel
      Left = 16
      Top = 58
      Width = 56
      Height = 13
      Caption = #48516#47448#44592#54840
    end
    object Label85: TLabel
      Left = 16
      Top = 90
      Width = 38
      Height = 13
      Caption = #49457' '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbed_NM: TDBEdit
      Left = 58
      Top = 85
      Width = 78
      Height = 21
      Color = 12582911
      DataField = 'NM'
      DataSource = DS3
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 20
      ParentFont = False
      TabOrder = 2
      OnKeyPress = dbed_NMKeyPress
    end
    object Edit1: TEdit
      Left = 80
      Top = 54
      Width = 130
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      Text = #48708#49345' 140-'
    end
    object DTP1: TDateTimePicker
      Left = 80
      Top = 26
      Width = 97
      Height = 21
      Date = 38200.000000000000000000
      Time = 38200.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object bbt_delete: TBitBtn
      Tag = 1
      Left = 140
      Top = 83
      Width = 80
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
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
    object DBGrid1: TDBGrid
      Left = 11
      Top = 116
      Width = 365
      Height = 181
      DataSource = DS3_1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 4
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = 15724527
          Expanded = False
          FieldName = 'ID'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44060#51064#48264#54840
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 65
          Visible = True
        end
        item
          Color = 15724527
          Expanded = False
          FieldName = 'NM'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49457#47749
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 69
          Visible = True
        end
        item
          Color = 15724527
          Expanded = False
          FieldName = 'Ca_DEPT_CD'
          ReadOnly = True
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
          FieldName = 'MIL_DIS_DUTY'
          ImeMode = imSHanguel
          Title.Alignment = taCenter
          Title.Caption = #49688#49888
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 104
          Visible = True
        end>
    end
    object ed_ID: TEdit
      Left = 227
      Top = 84
      Width = 64
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 5
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 648
    Height = 41
    Align = alTop
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 192
      Top = 8
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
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
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 12
      Top = 8
      Width = 90
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_printClick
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
    object bbt_print: TBitBtn
      Tag = 2
      Left = 102
      Top = 8
      Width = 90
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_printClick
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
  object rg_1: TRadioGroup
    Left = 0
    Top = 46
    Width = 257
    Height = 297
    Caption = #51064#49604#47932#49440#53469
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    Items.Strings = (
      #51064#47141#51088#50896#50672#47161#48324#54788#54889
      #51064#47141#46041#50896#45824#49345#51088#47749#48512
      #51064#47141#44288#47532#45824#49345#51088#53685#48372#49436)
    ParentFont = False
    TabOrder = 1
    OnClick = rg_1Click
  end
  object pl_Wait2: TPanel
    Left = 198
    Top = 155
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 4
    Visible = False
    object Label17: TLabel
      Left = 77
      Top = 23
      Width = 160
      Height = 13
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 17
      Top = 5
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 200
    Top = 56
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 200
    Top = 116
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 200
    Top = 176
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 200
    Top = 234
  end
  object DS5: TDataSource
    DataSet = CDSet5
    Left = 200
    Top = 288
  end
  object DS3_1: TDataSource
    DataSet = CDSet3_1
    Left = 586
    Top = 138
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    ISNULL(A.TOTALCNT,0) TOTALCNT,'
      '    ISNULL(B.APPCNT,0)'#9#9' APPCNT,'
      '    ISNULL(C.NOAPPCNT,0)'#9'NOAPCNT,'
      '    ISNULL(D.DTE01,0)'#9#9'  DTE01,'
      '    ISNULL(D.DTE02,0) '#9'  DTE02,'
      '    ISNULL(D.DTE03,0)'#9#9'  DTE03,'
      '    ISNULL(D.DTE04,0)'#9#9'  DTE04,'
      '    ISNULL(D.DTE05,0)'#9#9'  DTE05,'
      '    ISNULL(D.YEARCNT,0)'#9' YEARCNT,'
      '    ISNULL(E.CHEMCNT,0)'#9' CHEMCNT'
      'FROM'
      '('
      #9'SELECT'
      '  '#9#9'COUNT(ID) TOTALCNT'
      #9'FROM GAMILSET'
      #9'WHERE FLAG = '#39'M'#39
      ') A,'
      '('
      #9'SELECT'
      '  '#9#9'COUNT(ID) APPCNT'
      #9'FROM GAMILSET'
      #9'WHERE FLAG = '#39'M'#39
      #9'AND   MIN_APP_YN = '#39'Y'#39
      ') B,'
      '('
      #9'SELECT'
      '  '#9#9'COUNT(ID) NOAPPCNT'
      #9'FROM GAMILSET'
      #9'WHERE FLAG = '#39'M'#39
      #9'AND   MIN_APP_YN <> '#39'Y'#39
      ') C,'
      '('
      #9'SELECT'
      
        #9'    ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE),' +
        ' GETDATE()) WHEN 00 THEN 1 END), 0)'#9'DTE01,'
      
        #9'    ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE),' +
        ' GETDATE()) WHEN 01 THEN 1 END), 0)'#9'DTE02,'
      
        #9'    ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE),' +
        ' GETDATE()) WHEN 02 THEN 1 END), 0)'#9'DTE03,'
      
        #9'    ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE),' +
        ' GETDATE()) WHEN 03 THEN 1 END), 0)'#9'DTE04,'
      
        #9'    ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE),' +
        ' GETDATE()) WHEN 04 THEN 1 END), 0)'#9'DTE05,'
      #9'COUNT(ID) YEARCNT'
      #9'FROM'
      '  '#9'GAMILSET'
      #9'WHERE FLAG = '#39'M'#39
      #9'AND   MIN_CHEM_YN <> '#39'Y'#39
      ') D,'
      '('
      #9'SELECT'
      #9'COUNT(ID) CHEMCNT'
      #9'FROM'
      '  '#9'GAMILSET'
      #9'WHERE FLAG = '#39'M'#39
      #9'AND   MIN_CHEM_YN = '#39'Y'#39
      ') E')
    Left = 234
    Top = 56
    object CDSet1TOTALCNT: TIntegerField
      FieldName = 'TOTALCNT'
    end
    object CDSet1APPCNT: TIntegerField
      FieldName = 'APPCNT'
    end
    object CDSet1NOAPCNT: TIntegerField
      FieldName = 'NOAPCNT'
    end
    object CDSet1DTE01: TIntegerField
      FieldName = 'DTE01'
    end
    object CDSet1DTE02: TIntegerField
      FieldName = 'DTE02'
    end
    object CDSet1DTE03: TIntegerField
      FieldName = 'DTE03'
    end
    object CDSet1DTE04: TIntegerField
      FieldName = 'DTE04'
    end
    object CDSet1DTE05: TIntegerField
      FieldName = 'DTE05'
    end
    object CDSet1YEARCNT: TIntegerField
      FieldName = 'YEARCNT'
    end
    object CDSet1CHEMCNT: TIntegerField
      FieldName = 'CHEMCNT'
    end
    object CDSet1Ca_DTE06: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_DTE06'
      Calculated = True
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet2CalcFields
    Parameters = <>
    SQL.Strings = (
      'select'
      #9'A.ID'#9#9#9'ID,'#9'                   '
      #9'A.MILSERVE_SDTE'#9#9'MILSERVE_SDTE, '
      #9'A.MILSERVE_EDTE'#9#9'MILSERVE_EDTE, '
      #9'A.MIL_CLS_CD'#9#9'  MIL_CLS_CD,'#9#9' '
      #9'A.MIL_OJT_CD'#9#9'  MIL_OJT_CD,'#9#9' '
      #9'A.RK_CD'#9#9#9'      RK_CD,'#9#9'     '
      #9'A.MIL_NO'#9#9'      MIL_NO,'#9#9'     '
      #9'A.MILDIS_CLS_CD'#9#9'MILDIS_CLS_CD, '
      #9'A.MIL_NO_CD'#9#9'    MIL_NO_CD,'#9#9' '
      #9'A.SRVCECLS_CD'#9#9'  SRVCECLS_CD,'#9' '
      #9'A.EXEMP_GRD'#9#9'    EXEMP_GRD,'#9#9' '
      #9'A.EXEMP_DTE'#9#9'    EXEMP_DTE,'#9#9' '
      #9'A.VET_CLS'#9#9'      VET_CLS,'#9#9'   '
      #9'A.CALL_UNT_NM'#9#9'  CALL_UNT_NM,'#9' '
      #9'A.MIL_DIS_UNT'#9#9'  MIL_DIS_UNT,'#9' '
      #9'A.MIL_DIS_ORD'#9#9'  MIL_DIS_ORD,'#9' '
      #9'A.MIL_DIS_DUTY'#9#9'MIL_DIS_DUTY,'#9' '
      #9'A.MIN_JOB_CD'#9#9'  MIN_JOB_CD,'#9#9' '
      #9'A.MIN_UNIT_CD'#9#9'  MIN_UNIT_CD,'#9' '
      #9'A.MIN_APP_YN'#9#9'  MIN_APP_YN,'#9#9' '
      #9'A.MIN_CHEM_YN'#9#9'  MIN_CHEM_YN,'#9' '
      #9'A.DTL_DEPT_NM'#9#9'  DTL_DEPT_NM,'#9' '
      #9'A.DONG_CD'#9#9'      DONG_CD,'#9#9'   '
      #9'A.APP_JOBTYPE_CD'#9'APP_JOBTYPE_CD,'
      #9'A.APP_LIC_CD'#9#9'  APP_LIC_CD,'#9#9' '
      #9'A.APP_LIC_ORG'#9#9'  APP_LIC_ORG,'#9' '
      #9'A.APP_LIC_YR'#9#9'  APP_LIC_YR,'#9#9' '
      #9'A.VET_IN_DTE'#9#9'  VET_IN_DTE,'#9#9' '
      #9'A.VET_OUT_DTE'#9#9'  VET_OUT_DTE,'#9' '
      #9'A.MIN_NEW_DTE'#9#9'  MIN_NEW_DTE,'#9' '
      #9'A.MIN_IN_DTE'#9#9'  MIN_IN_DTE,'#9#9' '
      #9'A.MIN_OUT_DTE'#9#9'  MIN_OUT_DTE,'#9' '
      #9'A.CALL_MAN_IDTE'#9#9'CALL_MAN_IDTE, '
      #9'A.CALL_MAN_ODTE'#9#9'CALL_MAN_ODTE, '
      #9'A.TEL'#9#9#9'        TEL,           '
      #9'A.APP_LIC_NO'#9#9'  APP_LIC_NO,    '
      #9'A.FLAG'#9#9#9'      FLAG,          '
      #9'A.ADDR'#9#9#9'      APP_ADDR,      '
      ' B.ADDR_ZIP'#9'      ADDR_ZIP,      '
      ' B.ADDR'#9#9#9'      ADDR,          '
      ' B.NM'#9#9#9'        NM,            '
      ' B.SSN'#9#9#9'        SSN,           '
      ' B.DEPT_CD'#9#9'      DEPT_CD,       '
      ' B.HOUSEH_NAM'#9#9'  HOUSEH_NAM,    '
      ' B.IN_DTE'#9#9'      IN_DTE,        '
      ' B.RET_DTE'#9#9'      RET_DTE        '
      'from GAMILSET A, GAINSAMT B       '
      'where A.ID = B.ID                 '
      'and'#9'APP_LIC_CD is not null       '
      'order by B.DEPT_CD,B.ID           ')
    Left = 234
    Top = 118
    object CDSet2ID: TStringField
      FieldName = 'ID'
    end
    object CDSet2MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet2MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet2MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet2MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet2RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet2MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet2MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet2MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet2SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet2EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet2EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet2VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet2CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet2MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet2MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet2MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet2MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet2MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet2MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet2MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet2DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet2DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet2APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet2APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet2APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet2APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet2VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet2VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet2MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet2MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet2CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet2TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet2APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet2FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet2ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0; '
    end
    object CDSet2ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet2Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet2Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 150
      Calculated = True
    end
    object CDSet2Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2NM: TStringField
      FieldName = 'NM'
    end
    object CDSet2SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0; '
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2Lu_APP_LIC_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_LIC_CD'
      LookupDataSet = GADMCOS.CDSet034
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APP_LIC_CD'
      Size = 50
      Lookup = True
    end
  end
  object CDSet3_1: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet3_1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    A.*,'
      '    B.ADDR_ZIP'#9#9'ADDR_ZIP,'
      '    B.ADDR'#9#9#9'ADDR,'
      '    B.NM'#9#9#9'NM,'
      '    B.SSN'#9#9#9'SSN,'
      '    B.DEPT_CD'#9#9'DEPT_CD,'
      '    B.JOBTYPE_CD'#9#9'JOBTYPE_CD,'
      '    B.HOUSEH_NAM'#9#9'HOUSEH_NAM,'
      '    B.IN_DTE'#9#9'IN_DTE,'
      '    B.RET_DTE'#9#9'RET_DTE'
      'FROM GAMILSET A, GAINSAMT B'
      'WHERE A.ID = B.ID'
      'ORDER BY B.ID')
    Left = 536
    Top = 139
    object CDSet3_1Ca_DEPT_CD: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Ca_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 100
      Lookup = True
    end
    object CDSet3_1Lu_APP_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet035
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APP_JOBTYPE_CD'
      Size = 100
      Lookup = True
    end
    object CDSet3_1Lu_APP_LIC_ORG: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_LIC_ORG'
      LookupDataSet = GADMCOS.CDSet032
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APP_LIC_ORG'
      Size = 100
      Lookup = True
    end
    object CDSet3_1Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet3_1Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 200
      Calculated = True
    end
    object CDSet3_1Lu_APP_LIC_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_LIC_CD'
      LookupDataSet = GADMCOS.CDSet024
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APP_LIC_CD'
      Size = 50
      Lookup = True
    end
    object CDSet3_1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet3_1MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
      Size = 10
    end
    object CDSet3_1MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
      Size = 10
    end
    object CDSet3_1MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet3_1MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet3_1RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet3_1MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet3_1MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet3_1MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet3_1SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet3_1EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet3_1EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
      Size = 10
    end
    object CDSet3_1VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet3_1CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet3_1MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet3_1MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet3_1MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet3_1MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet3_1MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet3_1MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
      Size = 1
    end
    object CDSet3_1MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
      Size = 1
    end
    object CDSet3_1DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
      Size = 50
    end
    object CDSet3_1DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet3_1APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet3_1APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet3_1APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet3_1APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
      Size = 4
    end
    object CDSet3_1VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
      Size = 10
    end
    object CDSet3_1VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
      Size = 10
    end
    object CDSet3_1MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
      Size = 10
    end
    object CDSet3_1MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
      Size = 10
    end
    object CDSet3_1MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
      Size = 10
    end
    object CDSet3_1CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
      Size = 10
    end
    object CDSet3_1CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet3_1TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet3_1APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet3_1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet3_1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet3_1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet3_1APP_CLS: TStringField
      FieldName = 'APP_CLS'
    end
    object CDSet3_1MIN_YR: TIntegerField
      FieldName = 'MIN_YR'
    end
    object CDSet3_1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet3_1MIN_DUTY: TStringField
      FieldName = 'MIN_DUTY'
    end
    object CDSet3_1MIL_OJT_NM: TStringField
      FieldName = 'MIL_OJT_NM'
    end
    object CDSet3_1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet3_1ADDR_1: TStringField
      FieldName = 'ADDR_1'
      Size = 50
    end
    object CDSet3_1NM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet3_1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet3_1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet3_1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet3_1HOUSEH_NAM: TStringField
      FieldName = 'HOUSEH_NAM'
    end
    object CDSet3_1IN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object CDSet3_1RET_DTE: TStringField
      FieldName = 'RET_DTE'
      Size = 10
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    A.*,'
      '    B.ADDR_ZIP'#9#9'ADDR_ZIP,'
      '    B.ADDR'#9#9#9'ADDR,'
      '    B.NM'#9#9#9'NM,'
      '    B.SSN'#9#9#9'SSN,'
      '    B.DEPT_CD'#9#9'DEPT_CD,'
      '    B.JOBTYPE_CD'#9#9'JOBTYPE_CD,'
      '    B.HOUSEH_NAM'#9#9'HOUSEH_NAM,'
      '    B.IN_DTE'#9#9'IN_DTE,'
      '    B.RET_DTE'#9#9'RET_DTE'
      'FROM GAMILSET A, GAINSAMT B'
      'WHERE A.ID = B.ID'
      'ORDER BY B.ID')
    Left = 234
    Top = 176
    object CDSet3Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet3Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 150
      Calculated = True
    end
    object CDSet3Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet3Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet3Lu_APP_LIC_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_LIC_CD'
      LookupDataSet = GADMCOS.CDSet034
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APP_LIC_CD'
      Size = 50
      Lookup = True
    end
    object CDSet3Lu_APP_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet035
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APP_JOBTYPE_CD'
      Size = 50
      Lookup = True
    end
    object CDSet3Lu_APP_LIC_ORG: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_LIC_ORG'
      LookupDataSet = GADMCOS.CDSet032
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APP_LIC_ORG'
      Size = 50
      Lookup = True
    end
    object CDSet3Lu_APP_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_APP_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'DONG_CD'
      Size = 100
      Lookup = True
    end
    object CDSet3Ca_No: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_No'
      Calculated = True
    end
    object CDSet3ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet3MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
      Size = 10
    end
    object CDSet3MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
      Size = 10
    end
    object CDSet3MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet3MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet3RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet3MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet3MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet3MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet3SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet3EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet3EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
      Size = 10
    end
    object CDSet3VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet3CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet3MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet3MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet3MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet3MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet3MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet3MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
      Size = 1
    end
    object CDSet3MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
      Size = 1
    end
    object CDSet3DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
      Size = 50
    end
    object CDSet3DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet3APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet3APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet3APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet3APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
      Size = 4
    end
    object CDSet3VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
      Size = 10
    end
    object CDSet3VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
      Size = 10
    end
    object CDSet3MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
      Size = 10
    end
    object CDSet3MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
      Size = 10
    end
    object CDSet3MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
      Size = 10
    end
    object CDSet3CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
      Size = 10
    end
    object CDSet3CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet3TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet3APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet3EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet3EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet3FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet3APP_CLS: TStringField
      FieldName = 'APP_CLS'
    end
    object CDSet3MIN_YR: TIntegerField
      FieldName = 'MIN_YR'
    end
    object CDSet3ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet3MIN_DUTY: TStringField
      FieldName = 'MIN_DUTY'
    end
    object CDSet3MIL_OJT_NM: TStringField
      FieldName = 'MIL_OJT_NM'
    end
    object CDSet3ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet3ADDR_1: TStringField
      FieldName = 'ADDR_1'
      Size = 50
    end
    object CDSet3NM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet3SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet3JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet3HOUSEH_NAM: TStringField
      FieldName = 'HOUSEH_NAM'
    end
    object CDSet3IN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object CDSet3RET_DTE: TStringField
      FieldName = 'RET_DTE'
      Size = 10
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 234
    Top = 233
    object CDSet4ID: TStringField
      FieldName = 'ID'
    end
    object CDSet4MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet4MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet4MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet4MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet4RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet4MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet4MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet4MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet4SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet4EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet4EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet4VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet4CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet4MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet4MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet4MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet4MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet4MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet4MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet4MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet4DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet4DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet4APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet4APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet4APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet4APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet4VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet4VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet4MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet4MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet4MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet4CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet4CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet4TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet4APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet4FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet4ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet4ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet4NM: TStringField
      FieldName = 'NM'
    end
    object CDSet4SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0; '
    end
    object CDSet4DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet4Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 200
      Calculated = True
    end
    object CDSet4Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 200
      Lookup = True
    end
    object CDSet4Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
  end
  object CDSet5: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '  '#9'A.ID'#9#9#9'ID,'
      '  '#9'A.MILSERVE_SDTE'#9#9'MILSERVE_SDTE,'
      '  '#9'A.MILSERVE_EDTE'#9#9'MILSERVE_EDTE,'
      '  '#9'A.MIL_CLS_CD'#9#9'MIL_CLS_CD,'#9#9'   '
      '  '#9'A.MIL_OJT_CD'#9#9'MIL_OJT_CD,'#9#9'   '
      '  '#9'A.RK_CD'#9#9#9'RK_CD,'#9#9'           '
      '  '#9'A.MIL_NO'#9#9'MIL_NO,'#9#9'           '
      '  '#9'A.MILDIS_CLS_CD'#9#9'MILDIS_CLS_CD,'
      '  '#9'A.MIL_NO_CD'#9#9'MIL_NO_CD,'#9#9'     '
      '  '#9'A.SRVCECLS_CD'#9#9'SRVCECLS_CD,'#9#9' '
      '  '#9'A.EXEMP_GRD'#9#9'EXEMP_GRD,'#9#9'     '
      '  '#9'A.EXEMP_DTE'#9#9'EXEMP_DTE,'#9#9'     '
      '  '#9'A.VET_CLS'#9#9'VET_CLS,'#9#9'         '
      '  '#9'A.CALL_UNT_NM'#9#9'CALL_UNT_NM,'#9#9' '
      '  '#9'A.MIL_DIS_UNT'#9#9'MIL_DIS_UNT,'#9#9' '
      '  '#9'A.MIL_DIS_ORD'#9#9'MIL_DIS_ORD,'#9#9' '
      '  '#9'A.MIL_DIS_DUTY'#9#9'MIL_DIS_DUTY,'#9
      '  '#9'A.MIN_JOB_CD'#9#9'MIN_JOB_CD,'#9#9'   '
      '  '#9'A.MIN_UNIT_CD'#9#9'MIN_UNIT_CD,'#9#9' '
      '  '#9'A.MIN_APP_YN'#9#9'MIN_APP_YN,'#9#9'   '
      '  '#9'A.MIN_CHEM_YN'#9#9'MIN_CHEM_YN,'#9#9' '
      '  '#9'A.DTL_DEPT_NM'#9#9'DTL_DEPT_NM,'#9#9' '
      '  '#9'A.DONG_CD'#9#9'DONG_CD,'#9#9'         '
      '  '#9'A.APP_JOBTYPE_CD'#9'APP_JOBTYPE_CD,'
      '  '#9'A.APP_LIC_CD'#9#9'APP_LIC_CD,'#9#9'   '
      '  '#9'A.APP_LIC_ORG'#9#9'APP_LIC_ORG,'#9#9' '
      '  '#9'A.APP_LIC_YR'#9#9'APP_LIC_YR,'#9#9'   '
      '  '#9'A.VET_IN_DTE'#9#9'VET_IN_DTE,'#9#9'   '
      '  '#9'A.VET_OUT_DTE'#9#9'VET_OUT_DTE,'#9#9' '
      '  '#9'A.MIN_NEW_DTE'#9#9'MIN_NEW_DTE,'#9#9' '
      '  '#9'A.MIN_IN_DTE'#9#9'MIN_IN_DTE,'#9#9'   '
      '  '#9'A.MIN_OUT_DTE'#9#9'MIN_OUT_DTE,'#9#9' '
      '  '#9'A.CALL_MAN_IDTE'#9#9'CALL_MAN_IDTE,'
      '  '#9'A.CALL_MAN_ODTE'#9#9'CALL_MAN_ODTE, '
      '  '#9'A.TEL'#9#9#9'TEL,                   '
      '  '#9'A.APP_LIC_NO'#9#9'APP_LIC_NO,      '
      '  '#9'A.FLAG'#9#9#9'FLAG,                '
      '   B.ADDR_ZIP'#9#9'ADDR_ZIP,          '
      '   B.ADDR'#9#9#9'ADDR,                '
      '   B.NM'#9#9#9'NM,                    '
      '   B.SSN'#9#9#9'SSN,                   '
      '   B.DEPT_CD'#9#9'DEPT_CD              '
      'FROM GAMILSET A, GAINSAMT B         '
      'WHERE A.ID = B.ID                   '
      'AND '#9'A.FLAG = '#39'M'#39'                 '
      'ORDER BY B.NM')
    Left = 240
    Top = 291
    object CDSet5ID: TStringField
      FieldName = 'ID'
    end
    object CDSet5MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet5MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet5MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet5MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet5RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet5MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet5MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet5MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet5SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet5EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet5EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet5VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet5CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet5MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet5MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet5MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet5MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet5MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet5MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet5MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet5DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet5DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet5APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet5APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet5APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet5APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet5VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet5VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet5MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet5MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet5MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet5CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet5CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet5TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet5APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet5FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet5ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet5ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet5NM: TStringField
      FieldName = 'NM'
    end
    object CDSet5SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet5DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet5Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
  end
end
