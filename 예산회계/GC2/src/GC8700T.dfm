object GC8700S: TGC8700S
  Left = 240
  Top = 198
  BorderStyle = bsSingle
  Caption = 'GC8700S  '#47932#54408' '#47749#49464#49436#44288#47532
  ClientHeight = 646
  ClientWidth = 997
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label2: TLabel
    Left = 0
    Top = 261
    Width = 997
    Height = 5
    Align = alTop
    Alignment = taCenter
    AutoSize = False
  end
  object Label3: TLabel
    Left = 0
    Top = 266
    Width = 997
    Height = 17
    Align = alTop
    AutoSize = False
    Caption = '  '#8251' '#54408#47749#51077#47141#49884' 8'#44544#51088#47484' '#52488#44284#54616#45716' '#54408#47749#51008' '#52636#47141#49884' '#51088#46041#51460#48148#45000#51012' '#50948#54644#49436' '#46916#50612#50416#44592#47484' '#54644#51452#49884#44592' '#48148#46989#45768#45796'. '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 151775
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
  end
  object Panel4: TPanel
    Left = 0
    Top = 576
    Width = 997
    Height = 27
    Align = alBottom
    TabOrder = 4
    object pnl_qty: TPanel
      Left = 739
      Top = 3
      Width = 101
      Height = 21
      Alignment = taRightJustify
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object Pnl_amt: TPanel
      Left = 840
      Top = 3
      Width = 141
      Height = 21
      Alignment = taRightJustify
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object DBE_COMMEMT: TDBEdit
      Left = 3
      Top = 2
      Width = 682
      Height = 20
      DataField = 'COMMEMT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 997
    Height = 223
    Align = alTop
    TabOrder = 0
    object Label24: TLabel
      Left = 752
      Top = 15
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label30: TLabel
      Left = 237
      Top = 14
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label4: TLabel
      Left = 360
      Top = 13
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object Label1: TLabel
      Left = 89
      Top = 13
      Width = 48
      Height = 12
      Alignment = taCenter
      Caption = #46321#47197#51068#51088
    end
    object Label10: TLabel
      Left = 672
      Top = 13
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object dblcombx_Hospi: TDBLookupComboBox
      Left = 627
      Top = 9
      Width = 43
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'HSP_CLS'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 10
      Visible = False
      OnKeyPress = EnterKeyPress
    end
    object Pn_Dept: TPanel
      Left = 415
      Top = 1
      Width = 210
      Height = 33
      BevelOuter = bvNone
      TabOrder = 12
    end
    object DBGrid3: TDBGrid
      Left = 1
      Top = 41
      Width = 995
      Height = 181
      Align = alBottom
      DataSource = DS3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Caption = #51204#54364#51068#51088
          Width = 99
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'SLP_CD'
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #51068#47144#48264#54840
          Width = 73
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'CaSAC'
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'SLP_ACT_CD'
          Title.Alignment = taCenter
          Title.Caption = #52376#47532#45800#44228
          Visible = False
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'HOSPI'
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'DEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #51089#49457#48512#49436
          Width = 104
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'TITLE'
          Title.Alignment = taCenter
          Title.Caption = #54408#47749
          Width = 520
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'AMT'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 161
          Visible = True
        end>
    end
    object BitBtnAllDel: TBitBtn
      Left = 914
      Top = 7
      Width = 80
      Height = 27
      Hint = #49440#53469#46108' '#51648#52636#51204#54364#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&A)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnAllDelClick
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
    object Med_StNo: TMaskEdit
      Left = 727
      Top = 10
      Width = 34
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object Med_EdNo: TMaskEdit
      Left = 769
      Top = 10
      Width = 35
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 3
      OnKeyPress = EnterKeyPress
    end
    object Dtp_Start: TDateTimePicker
      Left = 148
      Top = 10
      Width = 97
      Height = 20
      Date = 36311.398309606480000000
      Time = 36311.398309606480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnChange = Dtp_StartChange
      OnKeyPress = EnterKeyPress
    end
    object Dtp_End: TDateTimePicker
      Left = 253
      Top = 10
      Width = 97
      Height = 20
      Date = 36311.400886805550000000
      Time = 36311.400886805550000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 834
      Top = 7
      Width = 80
      Height = 27
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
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
    object Edt_Dept: TEdit
      Left = 420
      Top = 9
      Width = 42
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 7
      Text = 'EDT_DEPT'
      OnChange = Edt_DeptChange
      OnKeyPress = EnterKeyPress
    end
    object pnl_Hospi: TPanel
      Left = 716
      Top = 62
      Width = 78
      Height = 17
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Visible = False
    end
    object pnl_Dept: TPanel
      Left = 794
      Top = 62
      Width = 185
      Height = 17
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      Visible = False
    end
    object dblcombx_Dept: TDBLookupComboBox
      Left = 463
      Top = 9
      Width = 151
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 11
      OnClick = dblcombx_DeptClick
      OnKeyPress = EnterKeyPress
    end
    object Panel6: TPanel
      Left = 6
      Top = 3
      Width = 74
      Height = 36
      BevelInner = bvRaised
      Caption = #51312' '#54924
      Color = clAqua
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 13
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 603
    Width = 997
    Height = 43
    Align = alBottom
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 910
      Top = 5
      Width = 85
      Height = 32
      Hint = #47932#54408#47749#49464#49436#47484' '#46321#47197#54616#49884#44256' '#54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
    object BitBtnPri: TBitBtn
      Left = 7
      Top = 5
      Width = 85
      Height = 32
      Hint = #44208#51032#49436#47484' '#45233#51109#51004#47196' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnPriClick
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
    object BitBtnSav: TBitBtn
      Left = 824
      Top = 5
      Width = 85
      Height = 32
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object BitBtnNew: TBitBtn
      Left = 652
      Top = 5
      Width = 85
      Height = 32
      Hint = #51088#47308#47484' '#52628#44032' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
      Left = 738
      Top = 5
      Width = 85
      Height = 32
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
    object BitBtnReg: TBitBtn
      Left = 535
      Top = 5
      Width = 117
      Height = 32
      Hint = #49888#44508#47196' '#51204#54364#47484' '#46321#47197#54633#45768#45796'.'
      Caption = #49888#44508#46321#47197
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = BitBtnRegClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
        333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
        0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
        0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
        33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
        B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
        3BB33773333773333773B333333B3333333B7333333733333337}
      NumGlyphs = 2
    end
    object Edit2: TEdit
      Left = 208
      Top = 8
      Width = 121
      Height = 20
      TabOrder = 6
      Text = 'Edit1'
      Visible = False
    end
    object Button1: TButton
      Left = 120
      Top = 8
      Width = 64
      Height = 25
      Caption = 'Button1'
      TabOrder = 7
      Visible = False
      OnClick = Button1Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 223
    Width = 997
    Height = 38
    Align = alTop
    TabOrder = 2
    object Label31: TLabel
      Left = 532
      Top = 12
      Width = 52
      Height = 12
      Alignment = taCenter
      Caption = #51068#47144#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 701
      Top = 12
      Width = 39
      Height = 12
      Alignment = taCenter
      Caption = #49324#50629#51109
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label25: TLabel
      Left = 226
      Top = 12
      Width = 52
      Height = 12
      Alignment = taCenter
      Caption = #49888#52397#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label29: TLabel
      Left = 27
      Top = 12
      Width = 52
      Height = 12
      Alignment = taCenter
      Caption = #46321#47197#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PnlSEQNO: TPanel
      Left = 595
      Top = 9
      Width = 52
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object DBLC_IHospi: TDBLookupComboBox
      Left = 750
      Top = 9
      Width = 119
      Height = 20
      Color = 14342874
      DataField = 'HOSPI'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 3
      OnKeyPress = EnterKeyPress
    end
    object Edt_IDept: TDBEdit
      Left = 290
      Top = 9
      Width = 50
      Height = 20
      CharCase = ecUpperCase
      Color = 14342874
      DataField = 'DEPT_CD'
      DataSource = DS1
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnChange = Edt_IDeptChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU0: TDBLookupComboBox
      Left = 340
      Top = 9
      Width = 149
      Height = 20
      Color = 14342874
      DataField = 'DEPT_CD'
      DataSource = DS1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = DSCU
      ParentFont = False
      TabOrder = 1
      OnClick = DBLCBoxCU0Click
      OnKeyPress = EnterKeyPress
    end
    object Dtp_FisDte: TDateTimePicker
      Left = 90
      Top = 9
      Width = 94
      Height = 20
      Date = 36304.452002430550000000
      Time = 36304.452002430550000000
      Color = 14342874
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnKeyPress = EnterKeyPress
    end
    object BitBtn2: TBitBtn
      Left = 872
      Top = 4
      Width = 122
      Height = 29
      Hint = #44228#51221#44284#47785#53076#46300#47484' '#47784#47476#49892' '#44221#50864' '#49440#53469#54644#51452#49901#49884#50836
      Caption = #44228#51221#44284#47785#51312#54924
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      Visible = False
      OnClick = BitBtn1Click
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
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 283
    Width = 997
    Height = 293
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnCellClick = DBGrid1CellClick
    OnColExit = DBGrid1ColExit
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnEditButtonClick = DBGrid1EditButtonClick
    OnKeyPress = DBGrid1KeyPress
    Columns = <
      item
        Color = 14342874
        Expanded = False
        FieldName = 'caRowNo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clPurple
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #54665
        Width = 32
        Visible = True
      end
      item
        Alignment = taCenter
        Color = 14342874
        Expanded = False
        FieldName = 'LuHOSPI'
        Title.Alignment = taCenter
        Title.Caption = #49324#50629#51109
        Width = 59
        Visible = True
      end
      item
        ButtonStyle = cbsEllipsis
        Expanded = False
        FieldName = 'ACCT_CD'
        Title.Alignment = taCenter
        Title.Caption = #44228#51221
        Width = 49
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuACCT_CD'
        Title.Alignment = taCenter
        Width = 133
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TITLE'
        Title.Alignment = taCenter
        Title.Caption = #54408#47749
        Width = 306
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Width = 49
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688#47049
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRICE'
        Title.Alignment = taCenter
        Title.Caption = #45800#44032
        Width = 86
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'AMT'
        Title.Alignment = taCenter
        Title.Caption = #44552#50529
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'COMMEMT'
        Visible = False
      end>
  end
  object DS3: TDataSource
    DataSet = CDSet3
    OnDataChange = DS3DataChange
    Left = 40
    Top = 96
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 32
    Top = 328
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 8
    Top = 506
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      'select FIS_DTE'#9'         FIS_DTE,'
      ' '#9'  SLP_CD'#9'         SLP_CD,'
      ' '#9'  SEQNO'#9#9'         SEQNO,'
      ' '#9'  HOSPI  '#9'         HOSPI,'
      #9#9'  DEPT_CD'#9'         DEPT_CD,'
      #9#9'  max(TITLE)  '#9'     TITLE,'
      #9#9'  max(SLP_ACT_CD)    SLP_ACT_CD,'
      #9#9'  sum(ISNULL(AMT,0)) AMT'
      '  from GCGOODES'
      ' Where FIS_DTE BETWEEN '#39'0'#39' and '#39'9'#39
      '   and SLP_CD = '#39'1'#39
      '   and SEQNO between  '#39'0'#39' and '#39'9'#39
      '   and DEPT_CD  like  rtrim('#39#39') + '#39'%'#39
      '   and HOSPI like rtrim('#39#39') + '#39'%'#39
      '   and SLP_ACT_CD < '#39'3'#39
      ' group by FIS_DTE, SLP_CD, SEQNO, HOSPI, DEPT_CD'
      ' order by FIS_DTE, SLP_CD, SEQNO')
    Left = 16
    Top = 96
    object CDSet3LuSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuSAC'
      LookupDataSet = GCCmnDMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_ACT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3CaSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'CaSAC'
      Calculated = True
    end
    object CDSet3LuSLP_CD: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuSLP_CD'
      LookupDataSet = GCCmnDMS.CDSet06
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_CD'
      LookupCache = True
      ReadOnly = True
      FixedChar = True
      Lookup = True
    end
    object CDSet3FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;'
      Size = 8
    end
    object CDSet3SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet3SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet3HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet3TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet3SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet3AMT: TBCDField
      FieldName = 'AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      ''
      ' select FIS_DTE'#9'            FIS_DTE,'
      ' '#9#9'SLP_CD'#9'            SLP_CD,'
      ' '#9#9'SEQNO               SEQNO,'
      ' '#9#9'ROWNO               ROWNO,'
      ' '#9#9'HOSPI               HOSPI,'
      ' '#9#9'ACCT_CD             ACCT_CD,'
      #9#9'DEPT_CD'#9'            DEPT_CD,'
      ' '#9#9'TITLE               TITLE,'
      ' '#9#9'SZ'#9'                SZ,'
      ' '#9#9'UNT                 UNT,'
      ' '#9#9'USERID'#9'            USERID,'
      ' '#9#9'UPD_DTE             UPD_DTE,'
      ' '#9#9'ISNULL(QTY,0)       QTY,'
      ' '#9#9'ISNULL(PRICE,0)     PRICE,'
      ' '#9#9'ISNULL(AMT,0)       AMT,'
      ' '#9#9'COMMEMT             COMMEMT,'
      ' '#9#9'SLP_ACT_CD          SLP_ACT_CD,'
      ' '#9#9#39#39'                  FLAG'
      '   from GCGOODES'
      '  where FIS_DTE like rtrim('#39#39') + '#39'%'#39
      '    and'#9'SLP_CD = '#39'1'#39
      '    and'#9'SEQNO like rtrim('#39#39') + '#39'%'#39
      '    and'#9'DEPT_CD  LIKE rtrim('#39#39') + '#39'%'#39
      '  order by FIS_DTE,SLP_CD,SEQNO,ROWNO')
    Left = 8
    Top = 328
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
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
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet1SZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSet1UNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet1USERID: TStringField
      FieldName = 'USERID'
      Size = 5
    end
    object CDSet1UPD_DTE: TStringField
      FieldName = 'UPD_DTE'
    end
    object CDSet1QTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 0
    end
    object CDSet1PRICE: TBCDField
      FieldName = 'PRICE'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1AMT: TBCDField
      FieldName = 'AMT'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1COMMEMT: TStringField
      FieldName = 'COMMEMT'
      Size = 100
    end
    object CDSet1SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1LuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuHOSPI12: TStringField
      FieldKind = fkLookup
      FieldName = 'LuHOSPI1'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'HSP_CLS'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuACCT_CD2: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Visible = False
      Size = 50
      Lookup = True
    end
    object CDSet1caRowNo: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'caRowNo'
      Calculated = True
    end
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'AND ISNULL(PASS_YN,'#39'N'#39') <> '#39'Y'#39
      'AND ISNULL(LEASE_YN, '#39'N'#39') <> '#39'Y'#39
      'AND ISNULL(RENT_YN, '#39'N'#39') <> '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 8
    Top = 393
  end
  object CDSetDelta: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 32
    Top = 393
  end
  object CDSetCU: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 8
    Top = 425
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 32
    Top = 423
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 32
    Top = 464
  end
  object CDSetVC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 8
    Top = 465
  end
end
