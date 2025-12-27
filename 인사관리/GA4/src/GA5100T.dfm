object GA5100S: TGA5100S
  Left = 402
  Top = 124
  BorderStyle = bsSingle
  Caption = 'GA5100S '#48512#49436#48324#44540#53468#51077#47141#48143#44221#51312#48708#49888#52397
  ClientHeight = 626
  ClientWidth = 924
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 244
    Width = 924
    Height = 363
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object Label11: TLabel
      Left = 282
      Top = 13
      Width = 46
      Height = 13
      Caption = #44592'  '#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 434
      Top = 14
      Width = 8
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBGrid2: TDBGrid
      Left = 2
      Top = 35
      Width = 920
      Height = 305
      TabStop = False
      Align = alBottom
      DataSource = DS2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      OnCellClick = DBGrid2CellClick
      OnDrawColumnCell = DBGrid2DrawColumnCell
      OnDblClick = DBGrid2DblClick
      OnExit = DBGrid2Exit
      Columns = <
        item
          Expanded = False
          FieldName = 'ID'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 65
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
          Width = 61
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SDTE'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 76
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'EDTE'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 76
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DTE_CNT'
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
          Expanded = False
          FieldName = 'ACPTNO'
          Title.Alignment = taCenter
          Title.Caption = #51217#49688#48264#54840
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
          FieldName = 'OCC_DTE'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 94
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REM'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 161
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_DEPT_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_CLS_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 63
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Lu_RSN_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 90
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
          Width = 109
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
          Width = 48
          Visible = True
        end>
    end
    object bbt_find2: TBitBtn
      Left = 553
      Top = 6
      Width = 80
      Height = 25
      Caption = #51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_find2Click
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
    object DTP4: TDateTimePicker
      Left = 333
      Top = 9
      Width = 97
      Height = 21
      Date = 38200.000000000000000000
      Time = 38200.000000000000000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
      OnChange = DTP4Change
    end
    object DTP5: TDateTimePicker
      Left = 448
      Top = 9
      Width = 97
      Height = 21
      Date = 38200.000000000000000000
      Time = 38200.000000000000000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 2
      OnChange = DTP5Change
    end
    object bbt_Print4: TBitBtn
      Tag = 6
      Left = 755
      Top = 6
      Width = 83
      Height = 25
      Caption = #51064#49604
      TabOrder = 5
      OnClick = bbt_Print4Click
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
    object bbt_Preview3: TBitBtn
      Tag = 5
      Left = 633
      Top = 6
      Width = 122
      Height = 25
      Caption = #48120#47532#48372#44592'('#48512#49436')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_Print4Click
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
    object RG1: TRadioGroup
      Left = 133
      Top = 1
      Width = 131
      Height = 32
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #44060#51064
        #48512#49436)
      TabOrder = 0
      OnClick = RG1Click
    end
    object Panel6: TPanel
      Left = 3
      Top = 2
      Width = 119
      Height = 20
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Caption = ' '#44540#53468#49324#54637' '#51312#54924
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      object Edit2: TEdit
        Left = 178
        Top = 20
        Width = 121
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        Text = 'Edit1'
      end
    end
    object Panel7: TPanel
      Left = 2
      Top = 340
      Width = 920
      Height = 21
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 8
      object Panel11: TPanel
        Left = 244
        Top = 4
        Width = 120
        Height = 16
        BevelOuter = bvNone
        Caption = #48120#54869#51064#46108' '#44540#53468#49324#54637
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object Panel8: TPanel
        Left = 123
        Top = 4
        Width = 120
        Height = 16
        BevelOuter = bvNone
        Caption = #54869#51064#46108' '#44540#53468#49324#54637
        Color = 11912036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object Panel12: TPanel
        Left = 2
        Top = 4
        Width = 120
        Height = 16
        BevelOuter = bvNone
        Caption = #48152#47140#46108' '#44540#53468#49324#54637
        Color = 13210623
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
    end
    object Memo1: TMemo
      Left = 112
      Top = 168
      Width = 633
      Height = 105
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 9
      Visible = False
    end
    object BitBtn1: TBitBtn
      Tag = 5
      Left = 839
      Top = 6
      Width = 79
      Height = 25
      Caption = 'G/W '#44208#51116
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnClick = BitBtn1Click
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 924
    Height = 39
    Align = alTop
    TabOrder = 1
    object bbt_Clear: TBitBtn
      Left = 21
      Top = 7
      Width = 90
      Height = 25
      Caption = '&Clear'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_ClearClick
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
    object bbt_close: TBitBtn
      Left = 111
      Top = 7
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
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
  end
  object Panel10: TPanel
    Left = 0
    Top = 39
    Width = 924
    Height = 205
    Align = alTop
    Caption = 'Panel10'
    TabOrder = 2
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 712
      Height = 203
      Align = alLeft
      BevelInner = bvLowered
      Caption = 'Panel1'
      TabOrder = 0
      object Label20: TLabel
        Left = 7
        Top = 34
        Width = 75
        Height = 13
        Caption = #55092#44032#49888#52397#51068
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object GroupBox1: TGroupBox
        Left = 2
        Top = 52
        Width = 708
        Height = 149
        Align = alBottom
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label85: TLabel
          Left = 182
          Top = 16
          Width = 60
          Height = 13
          Caption = #44060#51064#48264#54840
        end
        object Label10: TLabel
          Left = 17
          Top = 16
          Width = 38
          Height = 13
          Caption = #49457' '#47749
        end
        object Label21: TLabel
          Left = 529
          Top = 16
          Width = 90
          Height = 13
          Caption = #50896#45236#51204#54868#48264#54840
        end
        object Bevel1: TBevel
          Left = 12
          Top = 36
          Width = 685
          Height = 3
        end
        object Label12: TLabel
          Left = 315
          Top = 16
          Width = 38
          Height = 13
          Caption = #48512' '#49436
        end
        object dbed_ID: TDBEdit
          Left = 248
          Top = 11
          Width = 52
          Height = 21
          Color = clSilver
          DataField = 'ID'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          TabOrder = 0
          OnKeyPress = dbed_IDKeyPress
        end
        object dbed_INTEL: TDBEdit
          Left = 622
          Top = 11
          Width = 64
          Height = 21
          TabStop = False
          DataField = 'INTEL'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 2
        end
        object dbed_DEPT: TDBEdit
          Left = 358
          Top = 11
          Width = 163
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'Lu_DEPT_CD'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
        object pl_Input: TPanel
          Left = 12
          Top = 41
          Width = 685
          Height = 107
          BevelOuter = bvNone
          Enabled = False
          TabOrder = 1
          object Label1: TLabel
            Left = 5
            Top = 11
            Width = 60
            Height = 13
            Caption = #44540#53468#44396#48516
          end
          object Label2: TLabel
            Left = 189
            Top = 11
            Width = 46
            Height = 13
            Caption = #49324'  '#50976
          end
          object Label19: TLabel
            Left = 5
            Top = 62
            Width = 90
            Height = 13
            Caption = #44221#51312#48156#49373#51068#51088
          end
          object Label9: TLabel
            Left = 530
            Top = 62
            Width = 30
            Height = 13
            Caption = #51068#44036
          end
          object Label13: TLabel
            Left = 422
            Top = 62
            Width = 68
            Height = 13
            Caption = #49440#53469#51068#49688':'
          end
          object Label5: TLabel
            Left = 359
            Top = 36
            Width = 30
            Height = 13
            Caption = #44620#51648
          end
          object Label4: TLabel
            Left = 187
            Top = 35
            Width = 30
            Height = 13
            Caption = #48512#53552
          end
          object Label3: TLabel
            Left = 5
            Top = 35
            Width = 62
            Height = 13
            Caption = #44592'    '#44036
          end
          object Label8: TLabel
            Left = 5
            Top = 85
            Width = 62
            Height = 13
            Caption = #51201'    '#50836
          end
          object DTP6: TDateTimePicker
            Left = 241
            Top = 32
            Width = 116
            Height = 21
            Date = 38200.000000000000000000
            Time = 38200.000000000000000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 11
            OnChange = DTP6Change
            OnEnter = DTP6Enter
          end
          object DTP3: TDateTimePicker
            Left = 71
            Top = 32
            Width = 113
            Height = 21
            Date = 38200.000000000000000000
            Time = 38200.000000000000000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 9
            OnChange = DTP3Change
            OnEnter = DTP3Enter
          end
          object DTP2: TDateTimePicker
            Left = 100
            Top = 57
            Width = 113
            Height = 21
            Date = 36441.000000000000000000
            Time = 36441.000000000000000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 7
            OnChange = DTP2Change
            OnEnter = DTP2Enter
          end
          object dblcbx_003: TDBLookupComboBox
            Left = 71
            Top = 7
            Width = 113
            Height = 21
            DataField = 'CLS_CD'
            DataSource = DS1
            DropDownRows = 15
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            KeyField = 'CCD'
            ListField = 'CODNAME'
            ListSource = GADMCOS.DS003
            ParentFont = False
            TabOrder = 0
            OnClick = dblcbx_003Click
            OnExit = dblcbx_003Click
          end
          object dblcbx_003r: TDBLookupComboBox
            Left = 241
            Top = 7
            Width = 319
            Height = 21
            DataField = 'RSN_CD'
            DataSource = DS1
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            KeyField = 'RSN_CD'
            ListField = 'RSN_NM'
            ListSource = GADMCOS.DS003r
            ParentFont = False
            TabOrder = 1
            OnClick = dblcbx_003rClick
          end
          object dbed_OCC_DTE: TDBEdit
            Left = 100
            Top = 57
            Width = 96
            Height = 21
            Hint = #44221#51312#48156#49373#51068#51088#47484' '#51077#47141#54616#49492#50556#47564' '#44221#51312#48708' '#48156#49373#45236#50669#51060' '#55092#44032#50896#50640' '#45208#53440#45225#45768#45796'.'
            DataField = 'OCC_DTE'
            DataSource = DS1
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeMode = imSAlpha
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 4
          end
          object CListBox1: TCheckListBox
            Left = 565
            Top = 8
            Width = 119
            Height = 98
            TabStop = False
            OnClickCheck = CListBox1ClickCheck
            Color = clWhite
            Font.Charset = HANGEUL_CHARSET
            Font.Color = 12615680
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 13
            ParentFont = False
            Style = lbOwnerDrawFixed
            TabOrder = 3
            OnDrawItem = CListBox1DrawItem
          end
          object bbt_inserDate: TBitBtn
            Left = 421
            Top = 29
            Width = 138
            Height = 25
            Caption = #44592#44036#49440#53469
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnClick = bbt_inserDateClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              3333333333333333333333333333333333333333333333333333333333333333
              3333333333333333333333333333333333333333333FF3333333333333003333
              3333333333773FF3333333333309003333333333337F773FF333333333099900
              33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
              99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
              33333333337F3F77333333333309003333333333337F77333333333333003333
              3333333333773333333333333333333333333333333333333333333333333333
              3333333333333333333333333333333333333333333333333333}
            Layout = blGlyphRight
            NumGlyphs = 2
          end
          object DBEdit5: TDBEdit
            Left = 494
            Top = 58
            Width = 30
            Height = 21
            TabStop = False
            Color = clSilver
            DataField = 'DTE_CNT'
            DataSource = DS1
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            ReadOnly = True
            TabOrder = 6
          end
          object dbed_REM: TDBEdit
            Left = 71
            Top = 81
            Width = 485
            Height = 21
            DataField = 'REM'
            DataSource = DS1
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 5
          end
          object dbed_SDTE: TDBEdit
            Left = 71
            Top = 32
            Width = 96
            Height = 21
            DataField = 'SDTE'
            DataSource = DS1
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeMode = imSAlpha
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 8
            OnExit = dbed_SDTEExit
          end
          object dbed_EDTE: TDBEdit
            Left = 241
            Top = 32
            Width = 98
            Height = 21
            DataField = 'EDTE'
            DataSource = DS1
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeMode = imSAlpha
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 10
            OnExit = dbed_EDTEExit
          end
        end
        object dbeb_NM: TEdit
          Left = 56
          Top = 11
          Width = 121
          Height = 21
          CharCase = ecUpperCase
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 4
          OnChange = dbeb_NMChange
          OnKeyDown = dbeb_NMKeyDown
        end
      end
      object Panel4: TPanel
        Left = 2
        Top = 3
        Width = 200
        Height = 20
        BevelOuter = bvNone
        Caption = #44060#51064#48324' '#44540#53468' '#51312#54924' '#48143' '#51077#47141
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object Edit1: TEdit
          Left = 178
          Top = 20
          Width = 121
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
          Text = 'Edit1'
        end
      end
      object bbt_Find: TBitBtn
        Left = 183
        Top = 26
        Width = 80
        Height = 25
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = bbt_FindClick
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
      object bbt_input: TBitBtn
        Left = 263
        Top = 26
        Width = 80
        Height = 25
        Caption = #52628#44032'(&N)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnClick = bbt_inputClick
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
      end
      object bbt_Preview4: TBitBtn
        Tag = 7
        Left = 503
        Top = 26
        Width = 127
        Height = 25
        Caption = #48120#47532#48372#44592'('#44060#51064')'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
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
        Tag = 8
        Left = 630
        Top = 26
        Width = 80
        Height = 25
        Caption = #51064#49604
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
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
      object bbt_save: TBitBtn
        Left = 423
        Top = 26
        Width = 80
        Height = 25
        Caption = #51200#51109'(&S)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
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
        Tag = 1
        Left = 343
        Top = 26
        Width = 80
        Height = 25
        Caption = #49325#51228'(&D)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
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
      object DTP1: TDateTimePicker
        Left = 85
        Top = 29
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
        TabOrder = 8
      end
    end
    object Panel9: TPanel
      Left = 713
      Top = 1
      Width = 210
      Height = 203
      Align = alClient
      BevelInner = bvLowered
      TabOrder = 1
      object Bevel3: TBevel
        Left = 3
        Top = 24
        Width = 201
        Height = 50
        Shape = bsFrame
      end
      object Label6: TLabel
        Left = 90
        Top = 50
        Width = 28
        Height = 13
        Caption = #45380#46020
      end
      object Label7: TLabel
        Left = 173
        Top = 50
        Width = 14
        Height = 13
        Caption = #50900
      end
      object Label15: TLabel
        Left = 73
        Top = 28
        Width = 56
        Height = 13
        Caption = #51064#49604#45380#50900
      end
      object Panel5: TPanel
        Left = 16
        Top = 4
        Width = 159
        Height = 19
        BevelOuter = bvNone
        Caption = #44540#47924#49345#54889#51216#44160#54364#51064#49604
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object SpinEditYY: TSpinEdit
        Left = 29
        Top = 45
        Width = 54
        Height = 22
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        MaxLength = 4
        MaxValue = 2090
        MinValue = 1000
        ParentFont = False
        TabOrder = 1
        Value = 2004
      end
      object SpinEditMM: TSpinEdit
        Left = 126
        Top = 45
        Width = 41
        Height = 22
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        MaxLength = 4
        MaxValue = 12
        MinValue = 1
        ParentFont = False
        TabOrder = 2
        Value = 6
      end
      object GroupBox2: TGroupBox
        Left = 4
        Top = 77
        Width = 201
        Height = 52
        Caption = '< '#51221#44508#51649#44540#47924#49345#54889#51216#44160#54364' >'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        object bbt_print2: TBitBtn
          Tag = 2
          Left = 101
          Top = 19
          Width = 95
          Height = 25
          Caption = ' '#51064#49604
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = bbt_print2Click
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
        object bbt_Preview: TBitBtn
          Tag = 1
          Left = 5
          Top = 19
          Width = 95
          Height = 25
          Caption = #48120#47532#48372#44592
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = bbt_print2Click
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
      end
      object GroupBox4: TGroupBox
        Left = 4
        Top = 133
        Width = 201
        Height = 54
        Caption = '< '#45800#49884#44036#44540#47924#51088#44540#47924#51216#44160#54364' >'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        object bbt_Preview2: TBitBtn
          Tag = 3
          Left = 6
          Top = 21
          Width = 95
          Height = 25
          Caption = #48120#47532#48372#44592
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = bbt_print3Click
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
        object bbt_print3: TBitBtn
          Tag = 4
          Left = 101
          Top = 21
          Width = 95
          Height = 25
          Caption = #51064#49604
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = bbt_print3Click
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
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 607
    Width = 924
    Height = 19
    Panels = <>
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 97
    Top = 324
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 193
    Top = 324
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 309
    Top = 324
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 435
    Top = 324
  end
  object DS8840: TDataSource
    DataSet = CDSet8840
    Left = 746
    Top = 363
  end
  object DS8880: TDataSource
    DataSet = CDSet8880
    Left = 757
    Top = 458
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 56
    Top = 324
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmINTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSetnmLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmRET_DTE: TStringField
      FieldName = 'RET_DTE'
    end
    object CDSetnmCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    AfterClose = CDSet1AfterClose
    BeforePost = CDSet1BeforePost
    AfterScroll = CDSet1AfterScroll
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT A.NM'#9'NM, B.*                '
      'FROM GAINSAMT A, GAWRKSAT B '
      'WHERE A.ID = B.ID')
    Left = 160
    Top = 324
    object CDSet1Lu_CLS_CD: TStringField
      DisplayLabel = #44540#53468#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet003
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_RSN_CD: TStringField
      DisplayLabel = #44540#53468#49324#50976
      FieldKind = fkLookup
      FieldName = 'Lu_RSN_CD'
      LookupDataSet = GADMCOS.CDSet003r
      LookupKeyFields = 'RSN_CD'
      LookupResultField = 'RSN_NM'
      KeyFields = 'RSN_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 30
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
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1SDTE: TStringField
      FieldName = 'SDTE'
      OnChange = CDSet1SDTEChange
      EditMask = '!0000/00/00;0;_'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      OnChange = CDSet1EDTEChange
      EditMask = '!0000/00/00;0;_'
      Size = 10
    end
    object CDSet1CLS_CD: TStringField
      FieldName = 'CLS_CD'
      Size = 5
    end
    object CDSet1RSN_CD: TStringField
      FieldName = 'RSN_CD'
    end
    object CDSet1REM: TStringField
      FieldName = 'REM'
      Size = 200
    end
    object CDSet1A_YN: TStringField
      FieldName = 'A_YN'
    end
    object CDSet1A_ID: TStringField
      FieldName = 'A_ID'
    end
    object CDSet1B_YN: TStringField
      FieldName = 'B_YN'
    end
    object CDSet1B_ID: TStringField
      FieldName = 'B_ID'
    end
    object CDSet1YN: TStringField
      FieldName = 'YN'
      Size = 1
    end
    object CDSet1DTE_CNT: TBCDField
      FieldName = 'DTE_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1ACPTNO: TStringField
      FieldName = 'ACPTNO'
    end
    object CDSet1OCC_DTE: TStringField
      FieldName = 'OCC_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      Precision = 12
      Size = 0
    end
    object CDSet1BOKJI_YN: TStringField
      FieldName = 'BOKJI_YN'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1WORD_YN: TStringField
      FieldName = 'WORD_YN'
    end
    object CDSet1TRIP_PURPOSE: TStringField
      FieldName = 'TRIP_PURPOSE'
    end
    object CDSet1TRIP_PLACE: TStringField
      FieldName = 'TRIP_PLACE'
    end
    object CDSet1TRIP_CAR: TStringField
      FieldName = 'TRIP_CAR'
    end
    object CDSet1TRIP_COST: TStringField
      FieldName = 'TRIP_COST'
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet2BeforePost
    OnCalcFields = CDSet2CalcFields
    Parameters = <>
    SQL.Strings = (
      ' SELECT  A.ID ID, A.NM'#9'NM, B.*,C.PY_BOOK_1'
      ' FROM GAINSAMT A, GAWRKSAT B, GBSALBCT C'
      ' WHERE A.ID = B.ID'
      ' AND B.ID = '#39'02370'#39
      ' AND A.ID *= C.ID'
      ' AND (B.SDTE >= '#39'20041221'#39' AND B.SDTE <= '#39'20041221'#39' )'
      ' ORDER BY  SDTE DESC, ID ASC'
      ''
      '')
    Left = 264
    Top = 316
    object CDSet2Lu_CLS_CD: TStringField
      DisplayLabel = #44540#53468#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet003
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_RSN_CD: TStringField
      DisplayLabel = #44540#53468#49324#50976
      FieldKind = fkLookup
      FieldName = 'Lu_RSN_CD'
      LookupDataSet = GADMCOS.CDSet003r
      LookupKeyFields = 'RSN_CD'
      LookupResultField = 'RSN_NM'
      KeyFields = 'RSN_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_DEPT_CD: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet2NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet2SDTE: TStringField
      Tag = 1
      DisplayLabel = #44540#53468#49884#51089#51068
      FieldName = 'SDTE'
      EditMask = '!0000/00/00;0;_'
    end
    object CDSet2EDTE: TStringField
      Tag = 2
      DisplayLabel = #44540#53468#51333#47308#51068
      FieldName = 'EDTE'
      EditMask = '!0000/00/00;0;_'
    end
    object CDSet2CLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
    object CDSet2RSN_CD: TStringField
      FieldName = 'RSN_CD'
    end
    object CDSet2REM: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'REM'
      Size = 100
    end
    object CDSet2YN: TStringField
      DisplayLabel = #44208#51116#50668#48512
      FieldName = 'YN'
    end
    object CDSet2OCC_DTE: TStringField
      Tag = 3
      DisplayLabel = #44221#51312#48156#49373#51068#51088
      FieldName = 'OCC_DTE'
      EditMask = '!0000/00/00;0;_'
    end
    object CDSet2MONY: TBCDField
      FieldName = 'MONY'
      Precision = 12
      Size = 0
    end
    object CDSet2BOKJI_YN: TStringField
      FieldName = 'BOKJI_YN'
    end
    object CDSet2DTE_CNT: TBCDField
      DisplayLabel = #44540#53468#51068#49688
      FieldName = 'DTE_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet2ACPTNO: TStringField
      FieldName = 'ACPTNO'
    end
    object CDSet2EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet2EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet2A_YN: TStringField
      FieldName = 'A_YN'
    end
    object CDSet2A_ID: TStringField
      FieldName = 'A_ID'
    end
    object CDSet2B_YN: TStringField
      FieldName = 'B_YN'
    end
    object CDSet2B_ID: TStringField
      FieldName = 'B_ID'
    end
    object CDSet2WORD_YN: TStringField
      FieldName = 'WORD_YN'
    end
    object CDSet2TRIP_PURPOSE: TStringField
      FieldName = 'TRIP_PURPOSE'
    end
    object CDSet2TRIP_PLACE: TStringField
      FieldName = 'TRIP_PLACE'
    end
    object CDSet2TRIP_CAR: TStringField
      FieldName = 'TRIP_CAR'
    end
    object CDSet2TRIP_COST: TStringField
      FieldName = 'TRIP_COST'
    end
    object CDSet2Ca_No: TIntegerField
      DisplayLabel = #49692#49436
      FieldKind = fkCalculated
      FieldName = 'Ca_No'
      Calculated = True
    end
    object CDSet2PY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet3BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT    A.* ,B.CODNAME'#9'CODNAME '
      '               FROM GAWRKSDT A, CCCODEST B  '
      '               WHERE  1   =   1'
      '                 AND (B.CODEGUBN = '#39'003'#39')')
    Left = 400
    Top = 324
    object CDSet3DTE: TStringField
      DisplayLabel = #44540#53468#51068#51088
      FieldName = 'DTE'
      EditMask = '!9999-99-00;0; '
    end
    object CDSet3CLS_CD: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'CLS_CD'
    end
    object CDSet3CODNAME: TStringField
      DisplayLabel = #44540#53468#44396#48516
      FieldName = 'CODNAME'
    end
    object CDSet3ID: TStringField
      FieldName = 'ID'
      Visible = False
    end
    object CDSet3SDTE: TStringField
      FieldName = 'SDTE'
      Visible = False
    end
    object CDSet3EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet3EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet8840: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID, B.COST_U' +
        'NT_CD,IN_DTE, RET_DTE,'
      '                 ISNULL(DTE01,0 ) DTE01,'
      '                 ISNULL(DTE02,0 ) DTE02,'
      '                 ISNULL(DTE03,0 ) DTE03,'
      '                 ISNULL(DTE04,0 ) DTE04,'
      '                 ISNULL(DTE05,0 ) DTE05,'
      '                 ISNULL(DTE06,0 ) DTE06,'
      '                 ISNULL(DTE07,0 ) DTE07,'
      '                 ISNULL(DTE08,0 ) DTE08,'
      '                 ISNULL(DTE09,0 ) DTE09,'
      '                 ISNULL(DTE10,0 ) DTE10,'
      '                 ISNULL(DTE11,0 ) DTE11,'
      '                 ISNULL(DTE12,0 ) DTE12,'
      '                 ISNULL(DTE13,0 ) DTE13,'
      '                 ISNULL(DTE14,0 ) DTE14,'
      '                 ISNULL(DTE15,0 ) DTE15,'
      '                 ISNULL(DTE16,0 ) DTE16'
      ''
      'FROM ('
      '            SELECT'
      '                 A.ID             ID,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'01'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE01,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'02'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE02,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'03'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE03,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'04'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE04,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'05'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE05,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'06'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE06,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'07'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE07,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'08'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE08,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'09'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE09,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'10'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE10,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'11'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE11,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'12'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE12,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'13'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE13,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'14'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE14,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'15'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE15,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'16'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE16'
      '            FROM  GAWRKSAT A, GAWRKSDT B'
      '              WHERE A.SDTE = B.SDTE'
      '              AND A.ID = B.ID'
      '              AND A.CLS_CD = B.CLS_CD'
      '             AND B.DTE LIKE '#39'200410%'#39
      ' GROUP BY A.ID'
      
        ') A , (SELECT DEPT_CD, COST_UNT_CD,JOBTYPE_CD, POSRK_CD, NM, ID,' +
        'IN_DTE, RET_DTE FROM GAINSAMT'
      '       WHERE  1   =  1'
      '       AND JOBTYPE_CD = '#39'61'#39
      '       AND (RET_DTE IS NULL OR RET_DTE LIKE '#39'200410%'#39' )'
      '   AND DEPT_CD = '#39'22BA'#39
      ') B'
      'WHERE B.ID *= A.ID'
      
        'ORDER BY B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID,B.COST_' +
        'UNT_CD')
    Left = 696
    Top = 364
    object CDSet8840DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet8840JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet8840POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet8840NM: TStringField
      FieldName = 'NM'
    end
    object CDSet8840ID: TStringField
      FieldName = 'ID'
    end
    object CDSet8840DTE01: TIntegerField
      FieldName = 'DTE01'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE02: TIntegerField
      FieldName = 'DTE02'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE03: TIntegerField
      FieldName = 'DTE03'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE04: TIntegerField
      FieldName = 'DTE04'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE05: TIntegerField
      FieldName = 'DTE05'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE06: TIntegerField
      FieldName = 'DTE06'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE07: TIntegerField
      FieldName = 'DTE07'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE08: TIntegerField
      FieldName = 'DTE08'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE09: TIntegerField
      FieldName = 'DTE09'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE10: TIntegerField
      FieldName = 'DTE10'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE11: TIntegerField
      FieldName = 'DTE11'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE12: TIntegerField
      FieldName = 'DTE12'
      DisplayFormat = '#,###'
    end
    object CDSet8840Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8840Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8840Lu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8840DTE13: TIntegerField
      FieldName = 'DTE13'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE14: TIntegerField
      FieldName = 'DTE14'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE15: TIntegerField
      FieldName = 'DTE15'
      DisplayFormat = '#,###'
    end
    object CDSet8840DTE16: TIntegerField
      FieldName = 'DTE16'
      DisplayFormat = '#,###'
    end
    object CDSet8840COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet8840Lu_COST_UNT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      LookupCache = True
      Lookup = True
    end
  end
  object CDSet8880: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet8880CalcFields
    Parameters = <>
    SQL.Strings = (
      
        'SELECT B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID, B.COST_U' +
        'NT_CD,IN_DTE, RET_DTE,'
      '                 ISNULL(DTE01,0 ) DTE01,'
      '                 ISNULL(DTE02,0 ) DTE02,'
      '                 ISNULL(DTE03,0 ) DTE03,'
      '                 ISNULL(DTE04,0 ) DTE04,'
      '                 ISNULL(DTE05,0 ) DTE05,'
      '                 ISNULL(DTE06,0 ) DTE06,'
      '                 ISNULL(DTE07,0 ) DTE07,'
      '                 ISNULL(DTE08,0 ) DTE08,'
      '                 ISNULL(DTE09,0 ) DTE09,'
      '                 ISNULL(DTE10,0 ) DTE10,'
      '                 ISNULL(DTE11,0 ) DTE11,'
      '                 ISNULL(DTE12,0 ) DTE12,'
      '                 ISNULL(DTE13,0 ) DTE13,'
      '                 ISNULL(DTE14,0 ) DTE14,'
      '                 ISNULL(DTE15,0 ) DTE15,'
      '                 ISNULL(DTE16,0 ) DTE16'
      ''
      'FROM ('
      '            SELECT'
      '                 A.ID             ID,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'01'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE01,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'02'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE02,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'03'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE03,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'04'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE04,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'05'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE05,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'06'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE06,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'07'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE07,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'08'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE08,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'09'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE09,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'10'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE10,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'11'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE11,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'12'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE12,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'13'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE13,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'14'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE14,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'15'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE15,'
      
        '                 ISNULL(SUM(CASE B.CLS_CD WHEN  '#39'16'#39' THEN 1 ELSE' +
        ' 0 END),0 ) DTE16'
      '            FROM  GAWRKSAT A, GAWRKSDT B'
      '              WHERE A.SDTE = B.SDTE'
      '              AND A.ID = B.ID'
      '              AND A.CLS_CD = B.CLS_CD'
      '             AND B.DTE LIKE '#39'200410%'#39
      ' GROUP BY A.ID'
      
        ') A , (SELECT DEPT_CD, COST_UNT_CD,JOBTYPE_CD, POSRK_CD, NM, ID,' +
        'IN_DTE, RET_DTE FROM GAINSAMT'
      '       WHERE  1   =  1'
      '       AND JOBTYPE_CD = '#39'61'#39
      '       AND (RET_DTE IS NULL OR RET_DTE LIKE '#39'200410%'#39' )'
      '   AND DEPT_CD = '#39'22BA'#39
      ') B'
      'WHERE B.ID *= A.ID'
      
        'ORDER BY B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID,B.COST_' +
        'UNT_CD')
    Left = 696
    Top = 460
    object CDSet8880Lu_COST_UNT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8880DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet8880POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet8880NM: TStringField
      FieldName = 'NM'
    end
    object CDSet8880ID: TStringField
      FieldName = 'ID'
    end
    object CDSet8880DTE01: TIntegerField
      FieldName = 'DTE01'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE02: TIntegerField
      FieldName = 'DTE02'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE03: TIntegerField
      FieldName = 'DTE03'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE04: TIntegerField
      FieldName = 'DTE04'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE05: TIntegerField
      FieldName = 'DTE05'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE06: TIntegerField
      FieldName = 'DTE06'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE07: TIntegerField
      FieldName = 'DTE07'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE08: TIntegerField
      FieldName = 'DTE08'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE09: TIntegerField
      FieldName = 'DTE09'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE10: TIntegerField
      FieldName = 'DTE10'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE11: TIntegerField
      FieldName = 'DTE11'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE12: TIntegerField
      FieldName = 'DTE12'
      DisplayFormat = '#,###'
    end
    object CDSet8880Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8880Lu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8880Ca_MON_YN: TStringField
      DisplayLabel = #50900#52264#48156#49373#50668#48512
      FieldKind = fkCalculated
      FieldName = 'Ca_MON_YN'
      Calculated = True
    end
    object CDSet8880IN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object CDSet8880RET_DTE: TStringField
      FieldName = 'RET_DTE'
    end
    object CDSet8880DTE13: TIntegerField
      FieldName = 'DTE13'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE14: TIntegerField
      FieldName = 'DTE14'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE15: TIntegerField
      FieldName = 'DTE15'
      DisplayFormat = '#,###'
    end
    object CDSet8880DTE16: TIntegerField
      FieldName = 'DTE16'
      DisplayFormat = '#,###'
    end
    object CDSet8880JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet8880COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
  end
  object ExecQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    BeforePost = CDSet3BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT    A.* ,B.CODNAME'#9'CODNAME '
      '               FROM GAWRKSDT A, CCCODEST B  '
      '               WHERE  1   =   1'
      '                 AND (B.CODEGUBN = '#39'003'#39')')
    Left = 400
    Top = 388
  end
  object ADOCommand1: TADOCommand
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 512
    Top = 356
  end
end
