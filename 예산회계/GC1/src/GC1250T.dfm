object GC1250S: TGC1250S
  Left = 153
  Top = 294
  BorderStyle = bsSingle
  Caption = 'GC1250S  '#44160#49688#51077#44256#48516#45824#52404#44288#47532
  ClientHeight = 563
  ClientWidth = 1004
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
  object Label11: TLabel
    Left = 401
    Top = 27
    Width = 48
    Height = 12
    Caption = #51077#44256#51068#51088
  end
  object Panel2: TPanel
    Left = 0
    Top = 85
    Width = 1004
    Height = 437
    Align = alClient
    Caption = 'Panel2'
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1002
      Height = 435
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColEnter = DBGrid1ColEnter
      OnColExit = DBGrid1ColExit
      OnDrawColumnCell = DBGrid1DrawColumnCell
      OnKeyPress = EnterKeyPress
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#51068#51088
          Width = 79
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clWhite
          Expanded = False
          FieldName = 'PUTIN_CLS'
          Title.Alignment = taCenter
          Title.Caption = #44396#48516
          Width = 31
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'DEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436
          Width = 47
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clWhite
          Expanded = False
          FieldName = 'YR'
          Title.Alignment = taCenter
          Title.Caption = #45380#46020
          Width = 38
          Visible = True
        end
        item
          Alignment = taRightJustify
          Color = clWhite
          Expanded = False
          FieldName = 'SEQ'
          Title.Alignment = taCenter
          Title.Caption = #51068#47144#48264#54840
          Width = 58
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'HOSPI'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'LuHOSPI'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109#47749
          Visible = False
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#53076#46300
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuACCT_CD'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'VENDOR_CD'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51088#48264#54840
          Width = 104
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuVENDOR_CD'
          Title.Alignment = taCenter
          Title.Caption = #44144#47000#52376#47749
          Width = 159
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#44552#50529
          Width = 127
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DELAY_DAYS'
          Title.Alignment = taCenter
          Title.Caption = #51648#52404#51068#49688
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DELAY_MONY'
          Title.Alignment = taCenter
          Title.Caption = #51648#52404#49345#44552
          Width = 97
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ORDER_DTE'
          Title.Alignment = taCenter
          Title.Caption = #45225#54408#51648#49884#51068
          Width = 76
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TEXT'
          Title.Alignment = taCenter
          Title.Caption = #54408#47749
          Width = 337
          Visible = True
        end>
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1004
    Height = 85
    Align = alTop
    TabOrder = 0
    object Label6: TLabel
      Left = 337
      Top = 38
      Width = 84
      Height = 12
      Caption = #51077#44256' '#44552#50529' '#54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 619
      Top = 38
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
    object Label1: TLabel
      Left = 14
      Top = 16
      Width = 48
      Height = 12
      Caption = #51077#44256#51068#51088
    end
    object Label3: TLabel
      Left = 156
      Top = 15
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label2: TLabel
      Left = 20
      Top = 38
      Width = 42
      Height = 12
      Caption = #48512'   '#49436
    end
    object Label4: TLabel
      Left = 397
      Top = 16
      Width = 24
      Height = 12
      Caption = #44228#51221
    end
    object Label5: TLabel
      Left = 337
      Top = 60
      Width = 84
      Height = 12
      Caption = #49324#50629#51088#46321#47197#48264#54840
    end
    object Label10: TLabel
      Left = 640
      Top = 15
      Width = 6
      Height = 12
      Caption = '~'
    end
    object StaticText1: TStaticText
      Left = 427
      Top = 34
      Width = 170
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 12
    end
    object StaticText2: TStaticText
      Left = 698
      Top = 34
      Width = 160
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 13
    end
    object DTP1: TDateTimePicker
      Left = 69
      Top = 12
      Width = 88
      Height = 20
      Date = 36081.560772685200000000
      Time = 36081.560772685200000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = DTP1Change
      OnKeyPress = EnterKeyPress
    end
    object DTP2: TDateTimePicker
      Left = 173
      Top = 12
      Width = 88
      Height = 20
      Date = 36081.560868055600000000
      Time = 36081.560868055600000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object edt_DEPT: TEdit
      Left = 69
      Top = 35
      Width = 45
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 7
      OnChange = edt_DEPTChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 114
      Top = 35
      Width = 171
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 8
      OnClick = DBLCBoxCUClick
      OnKeyDown = DBLCBoxCUKeyDown
      OnKeyPress = EnterKeyPress
    end
    object edt_ACCTCD: TEdit
      Left = 427
      Top = 12
      Width = 52
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 6
      TabOrder = 3
      OnChange = edt_ACCTCDChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox_ACCT: TDBLookupComboBox
      Left = 479
      Top = 12
      Width = 155
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GCCmnDMS.DSAC
      TabOrder = 4
      OnClick = DBLCBox_ACCTClick
      OnKeyDown = DBLCBoxCUKeyDown
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 909
      Top = 13
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Default = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 11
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
    object med_Vendor: TMaskEdit
      Left = 427
      Top = 56
      Width = 92
      Height = 20
      EditMask = '999-99-99999;0;_'
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 12
      TabOrder = 9
      OnKeyPress = EnterKeyPress
    end
    object edt_Vendor: TEdit
      Left = 519
      Top = 56
      Width = 211
      Height = 20
      TabStop = False
      CharCase = ecUpperCase
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 30
      TabOrder = 14
      OnKeyPress = EnterKeyPress
    end
    object bbtnDateSelector: TBitBtn
      Left = 264
      Top = 12
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbtnDateSelectorClick
    end
    object cbx_All: TCheckBox
      Left = 15
      Top = 60
      Width = 238
      Height = 17
      Caption = #51204#52404#51312#54924'('#48512#49436', '#44228#51221' '#44396#48516#50630#51060' '#51312#54924')'
      TabOrder = 10
    end
    object edt_ACCTCD_1: TEdit
      Left = 652
      Top = 12
      Width = 52
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 6
      TabOrder = 5
      OnChange = edt_ACCTCD_1Change
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox_ACCT_1: TDBLookupComboBox
      Left = 704
      Top = 12
      Width = 155
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GCCmnDMS.DSAC
      TabOrder = 6
      OnClick = DBLCBox_ACCT_1Click
      OnKeyDown = DBLCBoxCUKeyDown
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 522
    Width = 1004
    Height = 41
    Align = alBottom
    TabOrder = 1
    object Label8: TLabel
      Left = 496
      Top = 15
      Width = 49
      Height = 13
      Caption = #52509' '#44148#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 144
      Top = 15
      Width = 39
      Height = 12
      Caption = #45824#52404#50900
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtnSav: TBitBtn
      Left = 823
      Top = 6
      Width = 85
      Height = 30
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnSavClick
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
    object BitBtnEnd: TBitBtn
      Left = 909
      Top = 6
      Width = 85
      Height = 30
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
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
    object BitBtnNew: TBitBtn
      Left = 651
      Top = 6
      Width = 85
      Height = 30
      Hint = #49888#44508' '#51088#47308#47484' '#52628#44032#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnNewClick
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
    end
    object BitBtnDel: TBitBtn
      Left = 737
      Top = 6
      Width = 85
      Height = 30
      Hint = #49440#53469#54620' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnDelClick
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
    object bbt_RPC: TBitBtn
      Left = 6
      Top = 6
      Width = 122
      Height = 30
      Hint = #51312#54924#46108' '#51088#47308#47484' '#51204#54364#47196' '#45824#52404#52376#47532' '#54633#45768#45796'.'
      Caption = #45824#52404#52376#47532'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbt_RPCClick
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
    object stxt_count: TStaticText
      Left = 547
      Top = 13
      Width = 86
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 5
    end
    object dtp_RplcDate: TDateTimePicker
      Left = 192
      Top = 12
      Width = 73
      Height = 20
      Date = 36081.560772685200000000
      Format = 'yyyy-MM'
      Time = 36081.560772685200000000
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnKeyPress = EnterKeyPress
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 48
    Top = 176
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39' '
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 16
    Top = 261
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'select '#9'SUBSTRING(a.PUTIN_NO, 1, 1)  PUTIN_CLS, '
      '        SUBSTRING(a.PUTIN_NO, 2, 5)  DEPT_CD,'
      '        SUBSTRING(a.PUTIN_NO, 7, 4)  YR,'
      '        SUBSTRING(a.PUTIN_NO,11, 5)  SEQ,'
      '        a.PUTIN_NO'#9'                 PUTIN_NO,'
      #9'    a.COMP_YN'#9'                 COMP_YN,'
      #9#9'a.FIS_DTE'#9'                 FIS_DTE,'
      #9#9'a.REGDTE'#9'                 REGDTE,'
      ' '#9#9'a.SLP_CD'#9'                 SLP_CD,'
      #9#9'a.SEQNO'#9#9'                 SEQNO,'#9
      ' '#9#9'a.ROWNO'#9#9'                 ROWNO,'
      ' '#9#9'a.COST_UNT'#9'                 COST_UNT,'
      ' '#9#9'a.ACCT_CD'#9'                 ACCT_CD,'
      ' '#9#9'a.VENDOR_CD'#9'                 VENDOR_CD,'
      ' '#9#9'a.ID'#9#9'                 ID,'
      ' '#9#9'ISNULL(a.MONY,0)'#9#9'     MONY,'#9
      '        ISNULL(a.DELAY_DAYS,0)       DELAY_DAYS,'
      ' '#9#9'ISNULL(a.DELAY_MONY,0)'#9'     DELAY_MONY,'
      ' '#9#9'a.TEXT'#9#9'                 TEXT,'
      '        a.ORDER_DTE'#9'                 ORDER_DTE,'
      ' '#9#9'a.RPLC_YN'#9'                 RPLC_YN,'
      ' '#9#9'a.HOSPI                      HOSPI,'
      ' '#9#9'b.VENDOR_NM'#9'                 VENDOR_NM,'
      '                       a.GCBGAGRT_NO'#9'               GCBGAGRT_NO,'
      ' '#9#9#39#39#9#9'                     FLAG'
      '   from GCSLNPYT a, '
      ' '#9'   ( select a.VENDOR_CD, '
      ' '#9'            a.VENDOR_NM, '
      ' '#9'            a.BIZSNO, '
      ' '#9'            Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO ACCNO, '
      ' '#9'            a.PRESI, '
      ' '#9'            a.PHONE1'
      
        '           from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST W' +
        'HERE CODEGUBN = '#39'107'#39') b'
      '          where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '            and  a.BNK_CD *= b.CCD            '
      '       ) b'
      '  where SUBSTRING(a.PUTIN_NO,2,5) LIKE rtrim('#39#39') + '#39'%'#39
      '    and a.OG_DTE IS NULL'
      '    and'#9'a.FIS_DTE between '#39'0'#39' AND '#39'9'#39
      '    and a.ACCT_CD like '#39'%'#39' + rtrim('#39#39')'
      '    and a.MONY <> 0'
      '    and a.RPLC_YN = '#39'N'#39
      '    and a.COMP_YN = '#39'M'#39
      '    and a.VENDOR_CD *= b.BIZSNO'
      '  order by a.FIS_DTE, a.PUTIN_NO, a.ACCT_CD')
    Left = 16
    Top = 173
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Visible = False
      Lookup = True
    end
    object CDSet1LuVENDOR_CD: TStringField
      DisplayLabel = #49324#50629#51088#47749
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_CD'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuHOSPI: TStringField
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet1PUTIN_CLS: TStringField
      FieldName = 'PUTIN_CLS'
      Size = 1
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1YR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1SEQ: TStringField
      FieldName = 'SEQ'
      Size = 5
    end
    object CDSet1PUTIN_NO: TStringField
      FieldName = 'PUTIN_NO'
      Size = 15
    end
    object CDSet1COMP_YN: TStringField
      FieldName = 'COMP_YN'
      Size = 1
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0'
      Size = 8
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      EditMask = '999-99-99999;0;'
      Size = 10
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 10
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1DELAY_DAYS: TIntegerField
      FieldName = 'DELAY_DAYS'
      DisplayFormat = '##,##0'
    end
    object CDSet1DELAY_MONY: TBCDField
      FieldName = 'DELAY_MONY'
      DisplayFormat = '\##,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 70
    end
    object CDSet1ORDER_DTE: TStringField
      FieldName = 'ORDER_DTE'
      EditMask = '9999-99-99;0'
      Size = 8
    end
    object CDSet1RPLC_YN: TStringField
      FieldName = 'RPLC_YN'
      Size = 1
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1GCBGAGRT_NO: TStringField
      FieldName = 'GCBGAGRT_NO'
      Size = 30
    end
  end
end
