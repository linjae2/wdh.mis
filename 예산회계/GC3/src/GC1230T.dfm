object GC1230S: TGC1230S
  Left = 4
  Top = 67
  BorderStyle = bsSingle
  Caption = 'GC1230S  '#47588#51077#52376#50896#51109
  ClientHeight = 604
  ClientWidth = 1008
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1008
    Height = 88
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 14
      Width = 36
      Height = 12
      Caption = #44144#47000#52376
    end
    object Label2: TLabel
      Left = 293
      Top = 14
      Width = 48
      Height = 12
      Caption = #51312#54924#44592#44036
    end
    object Label8: TLabel
      Left = 442
      Top = 15
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label6: TLabel
      Left = 57
      Top = 50
      Width = 72
      Height = 12
      Caption = #51077#44256#44552#50529#54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 344
      Top = 50
      Width = 72
      Height = 12
      Caption = #51648#52404#49345#44552#54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 57
      Top = 69
      Width = 72
      Height = 12
      Caption = #51648#52636#54624'  '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 344
      Top = 69
      Width = 72
      Height = 12
      Caption = #51648#52636#50696#51221#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 607
      Top = 69
      Width = 84
      Height = 12
      Caption = #48120#51648#52636#44552#50529#54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel2: TBevel
      Left = 6
      Top = 35
      Width = 894
      Height = 9
      Shape = bsBottomLine
    end
    object MEdit1: TMaskEdit
      Left = 53
      Top = 11
      Width = 92
      Height = 20
      EditMask = '999-99-99999;0;'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 12
      TabOrder = 0
      OnChange = MEdit1Change
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxVC: TDBLookupComboBox
      Left = 145
      Top = 11
      Width = 140
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'BIZSNO'
      ListField = 'VENDOR_NM'
      ListSource = GCCmnDMS.DSVC
      TabOrder = 1
      OnClick = DBLCBoxVCClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object DTP1: TDateTimePicker
      Left = 354
      Top = 11
      Width = 97
      Height = 20
      Date = 36081.741415277780000000
      Time = 36081.741415277780000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object DTP2: TDateTimePicker
      Left = 458
      Top = 11
      Width = 97
      Height = 20
      Date = 36081.741415277780000000
      Time = 36081.741415277780000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnKeyPress = EnterKeyPress
    end
    object CheckBox1: TCheckBox
      Left = 914
      Top = 6
      Width = 65
      Height = 17
      Caption = #51648'  '#48520
      Checked = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 7
      OnKeyPress = EnterKeyPress
    end
    object CheckBox2: TCheckBox
      Left = 914
      Top = 23
      Width = 65
      Height = 13
      Caption = #48120#51648#48520
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object StaticText1: TStaticText
      Left = 134
      Top = 48
      Width = 150
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 6
    end
    object StaticText2: TStaticText
      Left = 423
      Top = 48
      Width = 150
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 9
    end
    object StaticText3: TStaticText
      Left = 134
      Top = 67
      Width = 150
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 10
    end
    object StaticText4: TStaticText
      Left = 423
      Top = 67
      Width = 150
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 11
    end
    object StaticText5: TStaticText
      Left = 697
      Top = 67
      Width = 124
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 12
    end
    object BitBtn1: TBitBtn
      Left = 916
      Top = 53
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      OnClick = BitBtnSelClick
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
    object RadioGroup1: TRadioGroup
      Left = 563
      Top = 3
      Width = 342
      Height = 33
      Columns = 4
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      Items.Strings = (
        #51204#52404
        #47932#44148#48708
        #51068#48152#51648#52636)
      ParentFont = False
      TabOrder = 4
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 88
    Width = 1008
    Height = 475
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1006
      Height = 473
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'CaMBRYN'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'SHEET_NO'
          Title.Alignment = taCenter
          Width = 110
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'OG_DTE'
          Title.Alignment = taCenter
          Width = 77
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'VENDOR'
          Title.Alignment = taCenter
          Width = 103
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_NM'
          Title.Alignment = taCenter
          Title.Caption = #49345' '#54840
          Width = 148
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRESI'
          Title.Alignment = taCenter
          Width = 57
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCNO'
          Title.Alignment = taCenter
          Width = 143
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ORDER_DTE'
          Title.Alignment = taCenter
          Width = 83
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Width = 97
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DELAY_MONY'
          Title.Alignment = taCenter
          Width = 67
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TITLE'
          Title.Alignment = taCenter
          Title.Caption = #45236'  '#50669
          Width = 264
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 48
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'DET_REQ_NO'
          Title.Alignment = taCenter
          Width = 112
          Visible = True
        end>
    end
    object pnlMeasure: TPanel
      Left = 304
      Top = 168
      Width = 342
      Height = 104
      BorderStyle = bsSingle
      TabOrder = 1
      Visible = False
      object Bevel1: TBevel
        Left = 8
        Top = 15
        Width = 318
        Height = 41
      end
      object Label4: TLabel
        Left = 21
        Top = 26
        Width = 87
        Height = 12
        Caption = #49328' '#52636' '#44540' '#44144' :'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 255
        Top = 26
        Width = 13
        Height = 12
        Caption = #48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object cbxBig: TComboBox
        Left = 155
        Top = 24
        Width = 89
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        MaxLength = 5
        TabOrder = 0
        Text = 'cbxBig'
      end
      object edtSmall: TEdit
        Left = 278
        Top = 24
        Width = 35
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 4
        TabOrder = 1
        Text = '1.5'
      end
      object bbtOk: TBitBtn
        Left = 242
        Top = 63
        Width = 85
        Height = 30
        Hint = #47588#51077#52376#50896#51109#51012' '#52636#47141#54633#45768#45796'.'
        Caption = #54869#51064'(&O)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = bbtOkClick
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
    end
    object Memo1: TMemo
      Left = 692
      Top = 176
      Width = 185
      Height = 89
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 2
      Visible = False
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 563
    Width = 1008
    Height = 41
    Align = alBottom
    TabOrder = 2
    object btnPrint: TBitBtn
      Left = 6
      Top = 6
      Width = 85
      Height = 30
      Hint = #47588#51077#52376#50896#51109#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnPrintClick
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
    object BitBtn3: TBitBtn
      Left = 917
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnEndClick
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
    object btn_DelPrint: TBitBtn
      Left = 92
      Top = 6
      Width = 192
      Height = 30
      Hint = #51648#52404#49345#44552#50689#49688#51613#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #51648#52404#49345#44552#50689#49688#51613#52636#47141'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btn_DelPrintClick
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
    object bbt_Excel: TBitBtn
      Left = 285
      Top = 6
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_ExcelClick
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 40
    Top = 144
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        '     select A.FIS_DTE+'#39'-'#39'+A.SLP_CD+'#39'-'#39'+A.BIL_NO'#9#9'        SHEET_N' +
        'O,'
      #9'         A.CHECK_NO'#9#9#9#9#9#9'                CHECK_NO,'
      '             A.FIS_DTE'#9#9#9#9#9#9'                OG_DTE,'
      '           '#9' C.OG_SCHDTE'#9#9#9#9'                    OG_SCHDTE,'
      
        '             case A.BIL_CD WHEN '#39'3'#39' THEN NULL     WHEN '#39'4'#39' THEN ' +
        'NULL     else A.VENDOR    END VENDOR,'
      
        '    '#9'     case A.BIL_CD WHEN '#39'3'#39' THEN A.VENDOR WHEN '#39'4'#39' THEN A.V' +
        'ENDOR else D.VENDOR_NM END VENDOR_NM,'
      #9'      '#9' D.PRESI'#9#9#9#9#9#9'                PRESI,'
      #9#9'     D.ACCNO'#9#9#9#9#9#9'                ACCNO,'
      
        #9#9'     case C.ORDER_DTE WHEN NULL THEN CONVERT(VARCHAR(8), DATEA' +
        'DD(DD, ISNULL(C.DELAY_DAYS,0), CONVERT(DATE, C.FIS_DTE)), 112) e' +
        'lse C.ORDER_DTE END ORDER_DTE,'
      ' '#9#9'     C.FIS_DTE'#9#9#9#9#9#9'                FIS_DTE,'
      '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)'#9#9#9'D_MONY,'
      #9#9'     ISNULL(B.DELAY_MONY,0)'#9#9#9#9#9'        DELAY_MONY,'
      
        '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)- ISNULL(B.DEL' +
        'AY_MONY,0)'#9'MONY,'
      #9#9'     A.TITLE'#9#9#9#9#9#9'                TITLE,'
      
        '             case A.SLP_CD WHEN '#39'5'#39' THEN C.FUNDS_CD else A.ACCT_' +
        'CD END'#9'ACCT_CD,'
      #9#9'     E.ACCT_NM'#9#9#9#9#9#9'                ACCT_NM,'
      #9#9'     A.DET_REQ_NO'#9#9#9#9#9#9'            DET_REQ_NO,'
      #9#9'     C.DELAY_DAYS'#9#9#9#9#9#9'            DELAY_DAYS,'
      #9#9'     case D.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_YN'
      '         from'
      '             ('
      
        '                 select BIL_CD, ACCT_CD, CHECK_NO, TITLE,  ISNUL' +
        'L(DET_REQ_NO,'#39#39') DET_REQ_NO,'
      
        '                        VENDOR, FIS_DTE, SLP_CD,   BIL_NO, ROWNO' +
        ', D_MONY,   C_MONY'
      '                  from GCSLIPFT'
      '                 where FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20041130'#39
      '                   and SLP_CD <> '#39'6'#39
      
        '                   and ACCT_CD NOT IN (case SLP_CD WHEN '#39'1'#39' THEN' +
        ' '#39'*'#39' else '#39'72999'#39' END, '#39'11291'#39')'
      '                   and SUBSTRING(VENDOR,1,1) between '#39'0'#39' and '#39'9'#39
      '                   and CHECK_NO like rtrim('#39#39')  +  '#39'%'#39
      '                   and LEN(VENDOR) >= 10'
      '             ) A,'
      '             ('
      
        '                select aa.TITLE,   ISNULL(aa.DET_REQ_NO,'#39#39')  DET' +
        '_REQ_NO,'
      #9#9'               aa.VENDOR,  aa.FIS_DTE, aa.SLP_CD, aa.BIL_NO,'
      
        '                       bb.C_MONY DELAY_MONY, MAX(aa.ROWNO)  ROWN' +
        'O'
      '                  from'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, D_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20' +
        '041130'#39
      '                          and SLP_CD <> '#39'6'#39
      
        '                          and ACCT_CD NOT IN (case SLP_CD WHEN '#39 +
        '1'#39' THEN '#39'*'#39' else '#39'72999'#39' END,'#39'11291'#39')'
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      '                          and CHECK_NO like rtrim('#39#39')  +  '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                    )  aa,'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, C_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20' +
        '041130'#39
      '                          and SLP_CD <> '#39'6'#39
      '                          and ACCT_CD = '#39'72999'#39
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      '                          and CHECK_NO like rtrim('#39#39') + '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                    )  bb'
      '                 where aa.FIS_DTE    = bb.FIS_DTE'
      '                   and aa.BIL_NO     = bb.BIL_NO'
      '                   and aa.SLP_CD     = bb.SLP_CD'
      
        '                   and ISNULL(aa.DET_REQ_NO,'#39'0'#39') = ISNULL(bb.DET' +
        '_REQ_NO,'#39'0'#39')'
      '                   and aa.TITLE      = bb.TITLE'
      '                   and aa.ROWNO      < bb.ROWNO'
      
        '              group by aa.VENDOR, aa.TITLE,  aa.DET_REQ_NO, aa.F' +
        'IS_DTE,'
      #9#9'               aa.SLP_CD, aa.BIL_NO, bb.C_MONY'
      '             ) B,'
      '             ('
      '                select b.C_ACCT_CD  '#9#9'ACCT_CD,'
      #9#9'               a.ACCT_CD'#9#9'    FUNDS_CD,'
      '                       MAX(a.FIS_DTE)'#9#9'FIS_DTE,'
      #9#9'               a.OG_DTE'#9#9#9'    OG_DTE,'
      #9#9'               a.OG_SCHDTE'#9#9'    OG_SCHDTE,'
      '                       MAX(a.ORDER_DTE)'#9#9'ORDER_DTE,'
      '                       a.VENDOR_CD'#9#9'    VENDOR_CD,'
      #9#9'               a.PUTIN_NO'#9#9'    PUTIN_NO,'
      #9#9'               MAX(a.DELAY_DAYS)'#9'DELAY_DAYS,'
      #9#9'               sum(a.MONY)          MONY'
      '                  from GCSLNPYT a, GCCACCTT b'
      #9'             where a.OG_DTE BETWEEN '#39'20040901'#39' AND '#39'20041130'#39
      
        '                   and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' an' +
        'd '#39'9'#39
      '                   and a.CHECK_NO like rtrim('#39#39') + '#39'%'#39
      '                   and a.RPLC_YN = '#39'Y'#39
      '                   and a.COMP_YN = '#39'M'#39
      #9#9'           and a.ACCT_CD = b.ACCT_CD'
      
        '                 group by b.C_ACCT_CD, a.ACCT_CD, a.OG_DTE, a.OG' +
        '_SCHDTE, a.VENDOR_CD, a.PUTIN_NO'
      '             ) C,'
      '             ('
      
        '                select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_r' +
        'eplace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
        '                  from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CC' +
        'CODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                 where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                   and  a.BNK_CD *= b.CCD'
      '             ) D,'
      '               GCCACCTT E'
      '      where A.FIS_DTE   *= B.FIS_DTE'
      '        and A.SLP_CD    *= B.SLP_CD'
      '        and A.BIL_NO    *= B.BIL_NO'
      '        and A.ROWNO     *= B.ROWNO'
      '        and A.VENDOR    *= B.VENDOR'
      '        and A.ACCT_CD   = E.ACCT_CD'
      '        and C.PUTIN_NO  =* A.DET_REQ_NO'
      '        and C.OG_DTE    =* A.FIS_DTE'
      '        and C.VENDOR_CD =* A.VENDOR'
      '         and A.VENDOR LIKE rtrim('#39'2040644510'#39')  +  '#39'%'#39
      '        and C.ACCT_CD   =* A.ACCT_CD'
      '        and C.MONY      =* A.D_MONY'
      '        and A.VENDOR    *= D.BIZSNO'
      '      union all'
      '     select  '#39#39#9#9#9#9#9'    SHEET_NO,'
      '             a.CHECK_NO'#9#9#9#9'CHECK_NO,'
      '             a.OG_DTE'#9#9#9#9'OG_DTE,'
      '        '#9' a.OG_SCHDTE'#9#9#9'OG_SCHDTE,'
      '             a.VENDOR_CD'#9#9#9'VENDOR,'
      '             b.VENDOR_NM'#9#9#9'VENDOR_NM,'
      '       '#9'     b.PRESI'#9#9#9#9'PRESI,'
      '             b.ACCNO'#9#9#9#9'ACCNO,'
      '             a.ORDER_DTE   '#9#9#9'ORDER_DTE,'
      '  '#9'         a.FIS_DTE'#9#9#9#9'FIS_DTE,'
      '             ISNULL(a.MONY,0)'#9#9'D_MONY,'
      '             ISNULL(a.DELAY_MONY,0) DELAY_MONY,'
      '             ISNULL(a.MONY,0)- ISNULL(a.DELAY_MONY,0)'#9'MONY,'
      '             a.TEXT'#9#9#9#9#9'TITLE,'
      '             a.ACCT_CD'#9#9#9#9'ACCT_CD,'
      '             c.ACCT_NM'#9#9#9#9'ACCT_NM,'
      '             a.PUTIN_NO'#9#9#9#9'DET_REQ_NO,'
      '             ISNULL(a.DELAY_DAYS,0)'#9'DELAY_DAYS,'
      
        '             case b.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_' +
        'YN'
      '        from GCSLNPYT a,'
      '            ('
      
        '               select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_re' +
        'place(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
        '                 from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCC' +
        'ODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                  and  a.BNK_CD *= b.CCD'
      '             ) b,'
      '               GCCACCTT c'
      '       where a.FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20041130'#39
      '         and a.OG_DTE IS NULL'
      '         and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' and '#39'9'#39
      '         and a.COMP_YN = '#39'M'#39
      '         and a.RPLC_YN = '#39'Y'#39
      '         and a.VENDOR_CD LIKE rtrim('#39'2040644510'#39')  +  '#39'%'#39
      '         and a.VENDOR_CD *= b.BIZSNO'
      #9'     and a.ACCT_CD *= c.ACCT_CD'
      #9'   order by ACCNO_YN, VENDOR_NM, FIS_DTE, SHEET_NO')
    Left = 16
    Top = 144
    object CDSet1CaMBRYN: TStringField
      DisplayLabel = #44396#47588#52852#46300
      FieldKind = fkCalculated
      FieldName = 'CaMBRYN'
      Size = 1
      Calculated = True
    end
    object CDSet1SHEET_NO: TStringField
      DisplayLabel = #51204#54364#48264#54840
      FieldName = 'SHEET_NO'
      Size = 31
    end
    object CDSet1OG_DTE: TStringField
      DisplayLabel = #51648#52636#51068#51088
      FieldName = 'OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1VENDOR: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'VENDOR'
      EditMask = '999-99-99999;0;'
    end
    object CDSet1VENDOR_NM: TStringField
      DisplayLabel = #49345#54840
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1PRESI: TStringField
      DisplayLabel = #45824#54364#51088
      FieldName = 'PRESI'
    end
    object CDSet1ACCNO: TStringField
      DisplayLabel = #44228#51340
      FieldName = 'ACCNO'
      Size = 118
    end
    object CDSet1ORDER_DTE: TStringField
      DisplayLabel = #45225#54408#51068
      FieldName = 'ORDER_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1FIS_DTE: TStringField
      DisplayLabel = #44160#49688#51068
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1D_MONY: TBCDField
      DisplayLabel = #51077#44256#44552#50529
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1DELAY_MONY: TBCDField
      DisplayLabel = #51648#52404#49345#44552
      FieldName = 'DELAY_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MONY: TBCDField
      DisplayLabel = #51648#52636#44552#50529
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1TITLE: TStringField
      DisplayLabel = #45236#50669
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      DisplayLabel = #44228#51221#47749
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1DET_REQ_NO: TStringField
      DisplayLabel = #51077#44256#48264#54840
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSet1OG_SCHDTE: TStringField
      FieldName = 'OG_SCHDTE'
      Visible = False
      EditMask = '9999-99-99;0;'
      Size = 8
    end
    object CDSet1DELAY_DAYS: TIntegerField
      FieldName = 'DELAY_DAYS'
      Visible = False
      DisplayFormat = '#,##0'
    end
    object CDSet1CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Visible = False
      Size = 8
    end
    object CDSet1ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
      Visible = False
      Size = 1
    end
  end
  object CDSetTemp: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        '     select A.FIS_DTE+'#39'-'#39'+A.SLP_CD+'#39'-'#39'+A.BIL_NO'#9#9'        SHEET_N' +
        'O,'
      #9'         A.CHECK_NO'#9#9#9#9#9#9'                CHECK_NO,'
      '             A.FIS_DTE'#9#9#9#9#9#9'                OG_DTE,'
      '           '#9' C.OG_SCHDTE'#9#9#9#9'                    OG_SCHDTE,'
      
        '             case A.BIL_CD WHEN '#39'3'#39' THEN NULL     WHEN '#39'4'#39' THEN ' +
        'NULL     else A.VENDOR    END VENDOR,'
      
        '    '#9'     case A.BIL_CD WHEN '#39'3'#39' THEN A.VENDOR WHEN '#39'4'#39' THEN A.V' +
        'ENDOR else D.VENDOR_NM END VENDOR_NM,'
      #9'      '#9' D.PRESI'#9#9#9#9#9#9'                PRESI,'
      #9#9'     D.ACCNO'#9#9#9#9#9#9'                ACCNO,'
      
        #9#9'     case C.ORDER_DTE WHEN NULL THEN CONVERT(VARCHAR(8), DATEA' +
        'DD(DD, ISNULL(C.DELAY_DAYS,0), CONVERT(DATE, C.FIS_DTE)), 112) e' +
        'lse C.ORDER_DTE END ORDER_DTE,'
      ' '#9#9'     C.FIS_DTE'#9#9#9#9#9#9'                FIS_DTE,'
      '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)'#9#9#9'D_MONY,'
      #9#9'     ISNULL(B.DELAY_MONY,0)'#9#9#9#9#9'        DELAY_MONY,'
      
        '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)- ISNULL(B.DEL' +
        'AY_MONY,0)'#9'MONY,'
      #9#9'     A.TITLE'#9#9#9#9#9#9'                TITLE,'
      
        '             case A.SLP_CD WHEN '#39'5'#39' THEN C.FUNDS_CD else A.ACCT_' +
        'CD END'#9'ACCT_CD,'
      #9#9'     E.ACCT_NM'#9#9#9#9#9#9'                ACCT_NM,'
      #9#9'     A.DET_REQ_NO'#9#9#9#9#9#9'            DET_REQ_NO,'
      #9#9'     C.DELAY_DAYS'#9#9#9#9#9#9'            DELAY_DAYS,'
      #9#9'     case D.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_YN'
      '         from'
      '             ('
      
        '                 select BIL_CD, ACCT_CD, CHECK_NO, TITLE,  ISNUL' +
        'L(DET_REQ_NO,'#39#39') DET_REQ_NO,'
      
        '                        VENDOR, FIS_DTE, SLP_CD,   BIL_NO, ROWNO' +
        ', D_MONY,   C_MONY'
      '                  from GCSLIPFT'
      '                 where FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20041130'#39
      '                   and SLP_CD <> '#39'6'#39
      
        '                   and ACCT_CD NOT IN (case SLP_CD WHEN '#39'1'#39' THEN' +
        ' '#39'*'#39' else '#39'72999'#39' END, '#39'11291'#39')'
      '                   and SUBSTRING(VENDOR,1,1) between '#39'0'#39' and '#39'9'#39
      '                   and CHECK_NO like rtrim('#39#39')  +  '#39'%'#39
      '                   and LEN(VENDOR) >= 10'
      '             ) A,'
      '             ('
      
        '                select aa.TITLE,   ISNULL(aa.DET_REQ_NO,'#39#39')  DET' +
        '_REQ_NO,'
      #9#9'               aa.VENDOR,  aa.FIS_DTE, aa.SLP_CD, aa.BIL_NO,'
      
        '                       bb.C_MONY DELAY_MONY, MAX(aa.ROWNO)  ROWN' +
        'O'
      '                  from'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, D_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20' +
        '041130'#39
      '                          and SLP_CD <> '#39'6'#39
      
        '                          and ACCT_CD NOT IN (case SLP_CD WHEN '#39 +
        '1'#39' THEN '#39'*'#39' else '#39'72999'#39' END,'#39'11291'#39')'
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      '                          and CHECK_NO like rtrim('#39#39')  +  '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                    )  aa,'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, C_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20' +
        '041130'#39
      '                          and SLP_CD <> '#39'6'#39
      '                          and ACCT_CD = '#39'72999'#39
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      '                          and CHECK_NO like rtrim('#39#39') + '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                    )  bb'
      '                 where aa.FIS_DTE    = bb.FIS_DTE'
      '                   and aa.BIL_NO     = bb.BIL_NO'
      '                   and aa.SLP_CD     = bb.SLP_CD'
      
        '                   and ISNULL(aa.DET_REQ_NO,'#39'0'#39') = ISNULL(bb.DET' +
        '_REQ_NO,'#39'0'#39')'
      '                   and aa.TITLE      = bb.TITLE'
      '                   and aa.ROWNO      < bb.ROWNO'
      
        '              group by aa.VENDOR, aa.TITLE,  aa.DET_REQ_NO, aa.F' +
        'IS_DTE,'
      #9#9'               aa.SLP_CD, aa.BIL_NO, bb.C_MONY'
      '             ) B,'
      '             ('
      '                select b.C_ACCT_CD  '#9#9'ACCT_CD,'
      #9#9'               a.ACCT_CD'#9#9'    FUNDS_CD,'
      '                       MAX(a.FIS_DTE)'#9#9'FIS_DTE,'
      #9#9'               a.OG_DTE'#9#9#9'    OG_DTE,'
      #9#9'               a.OG_SCHDTE'#9#9'    OG_SCHDTE,'
      '                       MAX(a.ORDER_DTE)'#9#9'ORDER_DTE,'
      '                       a.VENDOR_CD'#9#9'    VENDOR_CD,'
      #9#9'               a.PUTIN_NO'#9#9'    PUTIN_NO,'
      #9#9'               MAX(a.DELAY_DAYS)'#9'DELAY_DAYS,'
      #9#9'               sum(a.MONY)          MONY'
      '                  from GCSLNPYT a, GCCACCTT b'
      #9'             where a.OG_DTE BETWEEN '#39'20040901'#39' AND '#39'20041130'#39
      
        '                   and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' an' +
        'd '#39'9'#39
      '                   and a.CHECK_NO like rtrim('#39#39') + '#39'%'#39
      '                   and a.RPLC_YN = '#39'Y'#39
      '                   and a.COMP_YN = '#39'M'#39
      #9#9'           and a.ACCT_CD = b.ACCT_CD'
      
        '                 group by b.C_ACCT_CD, a.ACCT_CD, a.OG_DTE, a.OG' +
        '_SCHDTE, a.VENDOR_CD, a.PUTIN_NO'
      '             ) C,'
      '             ('
      
        '                select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_r' +
        'eplace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
        '                  from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CC' +
        'CODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                 where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                   and  a.BNK_CD *= b.CCD'
      '             ) D,'
      '               GCCACCTT E'
      '      where A.FIS_DTE   *= B.FIS_DTE'
      '        and A.SLP_CD    *= B.SLP_CD'
      '        and A.BIL_NO    *= B.BIL_NO'
      '        and A.ROWNO     *= B.ROWNO'
      '        and A.VENDOR    *= B.VENDOR'
      '        and A.ACCT_CD   = E.ACCT_CD'
      '        and C.PUTIN_NO  =* A.DET_REQ_NO'
      '        and C.OG_DTE    =* A.FIS_DTE'
      '        and C.VENDOR_CD =* A.VENDOR'
      '         and A.VENDOR LIKE rtrim('#39'2040644510'#39')  +  '#39'%'#39
      '        and C.ACCT_CD   =* A.ACCT_CD'
      '        and C.MONY      =* A.D_MONY'
      '        and A.VENDOR    *= D.BIZSNO'
      '      union all'
      '     select  '#39#39#9#9#9#9#9'    SHEET_NO,'
      '             a.CHECK_NO'#9#9#9#9'CHECK_NO,'
      '             a.OG_DTE'#9#9#9#9'OG_DTE,'
      '        '#9' a.OG_SCHDTE'#9#9#9'OG_SCHDTE,'
      '             a.VENDOR_CD'#9#9#9'VENDOR,'
      '             b.VENDOR_NM'#9#9#9'VENDOR_NM,'
      '       '#9'     b.PRESI'#9#9#9#9'PRESI,'
      '             b.ACCNO'#9#9#9#9'ACCNO,'
      '             a.ORDER_DTE   '#9#9#9'ORDER_DTE,'
      '  '#9'         a.FIS_DTE'#9#9#9#9'FIS_DTE,'
      '             ISNULL(a.MONY,0)'#9#9'D_MONY,'
      '             ISNULL(a.DELAY_MONY,0) DELAY_MONY,'
      '             ISNULL(a.MONY,0)- ISNULL(a.DELAY_MONY,0)'#9'MONY,'
      '             a.TEXT'#9#9#9#9#9'TITLE,'
      '             a.ACCT_CD'#9#9#9#9'ACCT_CD,'
      '             c.ACCT_NM'#9#9#9#9'ACCT_NM,'
      '             a.PUTIN_NO'#9#9#9#9'DET_REQ_NO,'
      '             ISNULL(a.DELAY_DAYS,0)'#9'DELAY_DAYS,'
      
        '             case b.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_' +
        'YN'
      '        from GCSLNPYT a,'
      '            ('
      
        '               select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_re' +
        'place(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
        '                 from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCC' +
        'ODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                  and  a.BNK_CD *= b.CCD'
      '             ) b,'
      '               GCCACCTT c'
      '       where a.FIS_DTE BETWEEN '#39'20040901'#39' AND '#39'20041130'#39
      '         and a.OG_DTE IS NULL'
      '         and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' and '#39'9'#39
      '         and a.COMP_YN = '#39'M'#39
      '         and a.RPLC_YN = '#39'Y'#39
      '         and a.VENDOR_CD LIKE rtrim('#39'2040644510'#39')  +  '#39'%'#39
      '         and a.VENDOR_CD *= b.BIZSNO'
      #9'     and a.ACCT_CD *= c.ACCT_CD'
      #9'   order by ACCNO_YN, VENDOR_NM, FIS_DTE, SHEET_NO')
    Left = 24
    Top = 192
  end
  object ADOQuery1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select A.FIS_DTE+'#39'-'#39'+A.SLP_CD+'#39'-'#39'+A.BIL_NO  SHEET_NO,'
      '       ISNULL(A.CHECK_NO, '#39#39')                 CHECK_NO,'
      '       A.FIS_DTE      OG_DTE,'
      '       C.OG_SCHDTE     OG_SCHDTE,'
      
        '       case A.BIL_CD WHEN '#39'3'#39' THEN '#39#39'     WHEN '#39'4'#39' THEN '#39#39'  else' +
        ' A.VENDOR    END VENDOR,'
      
        '       case A.BIL_CD WHEN '#39'3'#39' THEN A.VENDOR WHEN '#39'4'#39' THEN A.VEND' +
        'OR else D.VENDOR_NM END VENDOR_NM,'
      '       D.PRESI   PRESI,'
      '       D.ACCNO   ACCNO,'
      
        '       case ISNULL(C.ORDER_DTE,'#39'*'#39') WHEN '#39'*'#39' THEN CONVERT(VARCHA' +
        'R(8), DATEADD(DD, ISNULL(C.DELAY_DAYS,0), CONVERT(DATE, C.FIS_DT' +
        'E)), 112) else C.ORDER_DTE END ORDER_DTE,'
      '       C.FIS_DTE   FIS_DTE,'
      '       ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)       D_MONY,'
      '       ISNULL(B.DELAY_MONY,0)                      DELAY_MONY,'
      
        '       ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)- ISNULL(B.DELAY_MON' +
        'Y,0)   MONY,'
      
        '       A.TITLE                                             TITLE' +
        ','
      
        '       case A.SLP_CD WHEN '#39'5'#39' THEN C.FUNDS_CD else A.ACCT_CD END' +
        ' ACCT_CD,'
      
        '       E.ACCT_NM                                           ACCT_' +
        'NM,'
      '       ISNULL(A.DET_REQ_NO,'#39#39')                DET_REQ_NO,'
      '       ISNULL(C.DELAY_DAYS,0)                   DELAY_DAYS,'
      
        '       case ISNULL(D.ACCNO,'#39'*'#39') WHEN '#39'*'#39' THEN '#39'2'#39' else '#39'1'#39' END A' +
        'CCNO_YN,'
      
        '       A.SLP_CD                                            SLP_C' +
        'D'
      'from'
      '('
      
        '     select BIL_CD, ACCT_CD, CHECK_NO, TITLE,  ISNULL(DET_REQ_NO' +
        ','#39#39') DET_REQ_NO,'
      '            VENDOR, FIS_DTE, SLP_CD, BIL_NO,'
      
        '            ISNULL(ROWNO,0) ROWNO, ISNULL(D_MONY,0) D_MONY, ISNU' +
        'LL(C_MONY,0) C_MONY'
      '       from GCSLIPFT'
      '       where FIS_DTE BETWEEN '#39'20041013'#39' AND '#39'20041113'#39
      '       and SLP_CD <> '#39'6'#39
      
        '       and ACCT_CD NOT IN (case ISNULL(SLP_CD,'#39#39') WHEN '#39'1'#39' THEN ' +
        #39'*'#39' else '#39'612992'#39' END,'#39'11113'#39', '#39'11114'#39')'
      '       and SUBSTRING(VENDOR,1,1) between '#39'0'#39' and '#39'9'#39
      '       and LEN(VENDOR) >= 10'
      ' ) A,'
      ' ('
      '     select aa.TITLE,   ISNULL(aa.DET_REQ_NO,'#39#39')  DET_REQ_NO,'
      '            aa.VENDOR,  aa.FIS_DTE, aa.SLP_CD, aa.BIL_NO,'
      '            ISNULL(bb.C_MONY,0)  DELAY_MONY,'
      '            ISNULL(MAX(aa.ROWNO),0) ROWNO'
      
        '       from  ( select TITLE, DET_REQ_NO, VENDOR, FIS_DTE, SLP_CD' +
        ', BIL_NO, ROWNO, D_MONY, ACCT_CD'
      '                from GCSLIPFT'
      '               where FIS_DTE BETWEEN '#39'20041013'#39' AND '#39'20041113'#39
      '               and SLP_CD <> '#39'6'#39
      
        '               and ACCT_CD NOT IN (case ISNULL(SLP_CD,'#39#39') WHEN '#39 +
        '1'#39' THEN '#39'*'#39' else '#39'612992'#39' END,'#39'11113'#39', '#39'11114'#39')'
      '               and SUBSTRING(VENDOR,1,1) between '#39'0'#39' and '#39'9'#39
      '               and LEN(VENDOR) >= 10'
      '               and SLP_ACT_CD >= '#39'7'#39
      '             )  aa,'
      '             ('
      
        '             select TITLE, DET_REQ_NO, VENDOR, FIS_DTE, SLP_CD, ' +
        'BIL_NO, ROWNO, C_MONY, ACCT_CD'
      '              from GCSLIPFT'
      '              where FIS_DTE BETWEEN '#39'20041013'#39' AND '#39'20041113'#39
      '               and SLP_CD <> '#39'6'#39
      '               and ACCT_CD = '#39'612992'#39
      '                and SUBSTRING(VENDOR,1,1) between '#39'0'#39' and '#39'9'#39
      '                and LEN(VENDOR) >= 10'
      '                and SLP_ACT_CD >= '#39'7'#39
      '           )  bb'
      '     where aa.FIS_DTE    = bb.FIS_DTE'
      '     and aa.BIL_NO     = bb.BIL_NO'
      '     and aa.SLP_CD     = bb.SLP_CD'
      '     and ISNULL(aa.DET_REQ_NO,'#39'0'#39') = ISNULL(bb.DET_REQ_NO,'#39'0'#39')'
      '     and aa.TITLE      = bb.TITLE'
      '     and ISNULL(aa.ROWNO,0) < ISNULL(bb.ROWNO,0)'
      
        '     group by aa.VENDOR, aa.TITLE,  aa.DET_REQ_NO, aa.FIS_DTE, a' +
        'a.SLP_CD, aa.BIL_NO, bb.C_MONY'
      ') B ,'
      '('
      '   select  b.C_ACCT_CD        ACCT_CD,'
      '           a.ACCT_CD             FUNDS_CD,'
      '           MAX(ISNULL(a.FIS_DTE,'#39#39'))    FIS_DTE,'
      '           a.OG_DTE          OG_DTE,'
      '           a.OG_SCHDTE      OG_SCHDTE,'
      '           MAX(ISNULL(a.ORDER_DTE,'#39#39')) ORDER_DTE,'
      '           a.VENDOR_CD         VENDOR_CD,'
      '           a.PUTIN_NO      PUTIN_NO,'
      '           MAX(ISNULL(a.DELAY_DAYS,0))  DELAY_DAYS,'
      '           SUM(ISNULL(a.MONY,0))         MONY'
      '      from GCSLNPYT a, GCCACCTT b'
      '      where a.OG_DTE BETWEEN '#39'20041013'#39' AND '#39'20041113'#39
      '        and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' and '#39'9'#39
      '        and a.RPLC_YN = '#39'Y'#39
      '        and a.COMP_YN = '#39'M'#39
      '        and a.ACCT_CD = b.ACCT_CD'
      
        '      group by b.C_ACCT_CD, a.ACCT_CD, a.OG_DTE, a.OG_SCHDTE, a.' +
        'VENDOR_CD, a.PUTIN_NO'
      '  ) C,'
      '   ('
      
        '       select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace(b.' +
        'CODNAME,'#39#51008#54665#39','#39#39')+'#39'   '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
        '       from GEVNDIFT  a, (SELECT CCD, CODNAME FROM    CCCODEST W' +
        'HERE CODEGUBN = '#39'107'#39') b'
      '        where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '          and a.BNK_CD *= b.CCD'
      '  ) D,    GCCACCTT E'
      'where A.FIS_DTE *= B.FIS_DTE'
      'and A.SLP_CD    *= B.SLP_CD'
      'and A.BIL_NO    *= B.BIL_NO'
      'and A.ROWNO     *= B.ROWNO'
      'and A.VENDOR    *= B.VENDOR'
      'and A.ACCT_CD   = E.ACCT_CD'
      'and C.PUTIN_NO  =* A.DET_REQ_NO'
      'and C.OG_DTE    =* A.FIS_DTE'
      'and C.VENDOR_CD =* A.VENDOR'
      'and C.ACCT_CD   =* A.ACCT_CD'
      'and C.MONY     =* A.D_MONY'
      'and A.VENDOR    *= D.BIZSNO'
      'and A.VENDOR LIKE RTRIM('#39'2040644510'#39') + '#39'%'#39
      'order by ACCNO_YN, VENDOR_NM, FIS_DTE, SHEET_NO')
    Left = 640
    Top = 192
  end
end
