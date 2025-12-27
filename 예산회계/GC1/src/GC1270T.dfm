object GC1270S: TGC1270S
  Left = 102
  Top = 146
  BorderStyle = bsSingle
  Caption = 'GC1270S  '#44160#49688#51077#44256' '#44228#51221#48324#51665#44228#45236#50669
  ClientHeight = 603
  ClientWidth = 973
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 973
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 45
      Top = 16
      Width = 48
      Height = 12
      Caption = #51312#54924#45380#46020
    end
    object Label2: TLabel
      Left = 160
      Top = 16
      Width = 18
      Height = 12
      Caption = #45380' '
    end
    object Label3: TLabel
      Left = 224
      Top = 16
      Width = 12
      Height = 12
      Caption = #50900
    end
    object Label4: TLabel
      Left = 347
      Top = 17
      Width = 126
      Height = 12
      Caption = '['#44160#49688#51077#44256' '#45824#52404#50900#44592#51456']'
      Visible = False
    end
    object Spe_Mon: TSpinEdit
      Left = 181
      Top = 12
      Width = 42
      Height = 21
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      TabOrder = 1
      Value = 1
      OnKeyPress = EnterKeyPress
    end
    object Spe_Year: TSpinEdit
      Left = 105
      Top = 12
      Width = 54
      Height = 21
      MaxLength = 4
      MaxValue = 2020
      MinValue = 1995
      TabOrder = 0
      Value = 1999
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 863
      Top = 6
      Width = 96
      Height = 29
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
      TabOrder = 3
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
      Left = 502
      Top = 4
      Width = 187
      Height = 31
      Columns = 2
      ItemIndex = 1
      Items.Strings = (
        #44228#51221#48324
        #48512#49436#48324)
      TabOrder = 2
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 973
    Height = 521
    Align = alClient
    TabOrder = 1
    object DBGrid2: TDBGrid
      Left = 1
      Top = 1
      Width = 971
      Height = 519
      Align = alClient
      DataSource = DS4
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'CaACCT_CD'
          Title.Alignment = taCenter
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaACCT_NM'
          Title.Alignment = taCenter
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEPT_NM'
          Title.Alignment = taCenter
          Width = 135
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IPGO_MONY'
          Title.Alignment = taCenter
          Width = 122
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IPGO_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#52404#50756#47308#44552#50529
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FINS_MONY'
          Title.Alignment = taCenter
          Width = 118
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FINS_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_MONY'
          Title.Alignment = taCenter
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end>
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 971
      Height = 519
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'CaDEPT_CD'
          Title.Alignment = taCenter
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaDEPT_NM'
          Title.Alignment = taCenter
          Width = 139
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 55
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_NM'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#47749
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IPGO_MONY'
          Title.Alignment = taCenter
          Width = 122
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IPGO_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_MONY'
          Title.Alignment = taCenter
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FINS_MONY'
          Title.Alignment = taCenter
          Width = 118
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FINS_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_MONY'
          Title.Alignment = taCenter
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_CNT'
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 562
    Width = 973
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 864
      Top = 6
      Width = 96
      Height = 30
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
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
      Top = 6
      Width = 85
      Height = 30
      Hint = #44160#49688#51077#44256#45236#50669' '#44228#51221#48324#51665#44228#54364#47484' '#52636#47141#54633#45768#45796'.'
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
    object BitBtnAllPri: TBitBtn
      Left = 92
      Top = 6
      Width = 172
      Height = 30
      Hint = #44160#49688#51077#44256#45236#50669' '#48120#51648#48520#45236#50669#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #48120#51648#48520#45236#50669' '#52636#47141'(&O)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnAllPriClick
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
      Left = 264
      Top = 6
      Width = 113
      Height = 30
      Hint = #51312#54924#46108' '#51088#47308#47484' EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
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
    object bbt_ExcelNot: TBitBtn
      Left = 377
      Top = 6
      Width = 125
      Height = 30
      Hint = #48120#51648#48520' '#45236#50669#51012' EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #48120#51648#48520#45236#50669'(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbt_ExcelNotClick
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
    object bbt_ExcelMon: TBitBtn
      Left = 502
      Top = 6
      Width = 156
      Height = 30
      Hint = #45817#50900#51060#54980#50640' '#51648#52636#46108' '#45236#50669#51012' EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #45817#50900#48120#51648#48520#45236#50669'(&M)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbt_ExcelMonClick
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
    object DTP_Date: TDateTimePicker
      Left = 667
      Top = 10
      Width = 97
      Height = 20
      Date = 36081.741415277800000000
      Time = 36081.741415277800000000
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnKeyPress = EnterKeyPress
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 221
    Top = 104
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 231
    Top = 361
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <
      item
        Name = 'iFIS_DTE'
        DataType = ftString
        Size = 1
        Value = '0'
      end>
    SQL.Strings = (
      
        '        select  a.ACCT_CD                                       ' +
        '                 ACCT_CD,'
      
        '                c.ACCT_NM                                       ' +
        '                 ACCT_NM,'
      
        '                rtrim(SUBSTRING(a.PUTIN_NO,2,5))                ' +
        '                 DEPT_CD,'
      
        '                b.DEPT_NM                                       ' +
        '                 DEPT_NM,'
      
        '                ISNULL(SUM(a.MONY),      0)                     ' +
        '                 IPGO_MONY,'
      
        '                ISNULL(COUNT(a.ACCT_CD), 0)                     ' +
        '                 IPGO_CNT,'
      
        '                ISNULL(SUM(ABS(a.MONY)), 0)                     ' +
        '                 RPLC_MONY,'
      
        '                ISNULL(COUNT(a.ACCT_CD), 0)                     ' +
        '                 RPLC_CNT,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN 0 ELSE a.MONY END), 0)   FINS_MONY,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN 0 ELSE 1 END), 0)        FINS_CNT,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN a.MONY ELSE 0 END), 0)   NON_MONY,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN 1 ELSE 0 END), 0)        NON_CNT'
      '           from GCSLNPYT a, CCDEPART b, GCCACCTT c'
      '          where a.RPLC_SLPNO LIKE :iFIS_DTE + '#39'%'#39
      '            and a.COMP_YN = '#39'M'#39
      '            and rtrim(SUBSTRING(a.PUTIN_NO,2,5)) = b.DEPT_CD'
      '            and a.ACCT_CD = c.ACCT_CD'
      
        '          group by a.ACCT_CD, c.ACCT_NM, rtrim(SUBSTRING(a.PUTIN' +
        '_NO,2,5)), b.DEPT_NM')
    Left = 149
    Top = 104
    object CDSet1CaDEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkCalculated
      FieldName = 'CaDEPT_CD'
      Calculated = True
    end
    object CDSet1CaDEPT_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkCalculated
      FieldName = 'CaDEPT_NM'
      Size = 50
      Calculated = True
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1DEPT_CD: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1DEPT_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'DEPT_NM'
    end
    object CDSet1IPGO_MONY: TBCDField
      DisplayLabel = #51077#44256#44552#50529
      FieldName = 'IPGO_MONY'
      DisplayFormat = '##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet1IPGO_CNT: TIntegerField
      DisplayLabel = #51077#44256#44148#49688
      FieldName = 'IPGO_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1RPLC_MONY: TBCDField
      DisplayLabel = #45824#52404#50756#47308#44552#50529
      FieldName = 'RPLC_MONY'
      DisplayFormat = '##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet1RPLC_CNT: TIntegerField
      DisplayLabel = #45824#52404#44148#49688
      FieldName = 'RPLC_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1FINS_MONY: TBCDField
      DisplayLabel = #51648#52636#50756#47308#44552#50529
      FieldName = 'FINS_MONY'
      DisplayFormat = '##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet1FINS_CNT: TIntegerField
      DisplayLabel = #51648#52636#44148#49688
      FieldName = 'FINS_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1NON_MONY: TBCDField
      DisplayLabel = #48120#51648#48520#51092#50529
      FieldName = 'NON_MONY'
      DisplayFormat = '##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet1NON_CNT: TIntegerField
      DisplayLabel = #48120#51648#48520#44148#49688
      FieldName = 'NON_CNT'
      DisplayFormat = '#,##0'
    end
  end
  object CDSet2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'iFIS_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      #9'select '#9'a.PUTIN_NO'#9#9#9'        PUTIN_NO,'
      #9#9'    SUBSTRING(a.PUTIN_NO,2,5)'#9'DEPT_CD, '
      #9#9'    a.FIS_DTE'#9#9#9'        FIS_DTE,'
      #9#9'    a.ORDER_DTE'#9#9#9'        ORDER_DTE,'
      ' '#9#9'    a.ROWNO'#9#9#9#9'        ROWNO,'
      ' '#9#9'    a.COST_UNT'#9#9#9'        COST_UNT,'
      ' '#9#9'    a.ACCT_CD'#9#9#9'        ACCT_CD,'
      ' '#9#9'    a.VENDOR_CD'#9#9#9'        VENDOR_CD,'
      ' '#9#9'    a.MONY'#9#9#9#9'        MONY,'#9
      ' '#9#9'    a.OG_SCHDTE'#9#9#9'        OG_SCHDTE,'
      ' '#9#9'    a.OG_DTE'#9#9#9'        OG_DTE,'
      ' '#9#9'    a.CHECK_NO'#9#9#9'        CHECK_NO,'
      ' '#9#9'    a.DELAY_DAYS'#9#9'        DELAY_DAYS,'
      ' '#9#9'    a.DELAY_MONY'#9#9'        DELAY_MONY,'
      ' '#9#9'    a.TEXT'#9#9#9#9'        TEXT,'
      ' '#9#9'    b.VENDOR_NM'#9#9#9'        VENDOR_NM,'
      ' '#9#9'    b.ACCNO'#9#9#9#9'        ACCNO,'
      #9#9'    c.DEPT_NM'#9#9#9'        DEPT_NM,'
      #9#9'    d.ACCT_NM'#9#9#9'        ACCT_NM'
      ' '#9'   from GCSLNPYT a, '
      ' '#9'       ('
      ' '#9'          select a.VENDOR_CD, '
      ' '#9'                 a.VENDOR_NM, '
      
        ' '#9'                 a.BIZSNO, Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+' +
        'a.ACCNO  ACCNO, '
      ' '#9'                 a.PRESI, '
      ' '#9'                 a.PHONE1'
      
        '                from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCOD' +
        'EST WHERE CODEGUBN = '#39'107'#39') b'
      '               where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                 and a.BNK_CD *= b.CCD              '
      '            ) b, CCDEPART c, GCCACCTT d'
      ' '#9'  where a.OG_DTE IS NULL'
      #9'    and'#9'a.RPLC_SLPNO LIKE :iFIS_DTE + '#39'%'#39
      '        and a.COMP_YN = '#39'M'#39
      '        and a.MONY <> 0'
      #9'    and a.VENDOR_CD *= b.BIZSNO'
      '        and rtrim(SUBSTRING(a.PUTIN_NO,2,5)) = c.DEPT_CD'
      #9'    and a.ACCT_CD = d.ACCT_CD'
      
        '      order by rtrim(SUBSTRING(a.PUTIN_NO,2,5)), a.ACCT_CD, CASE' +
        ' b.ACCNO WHEN NULL THEN '#39'2'#39' ELSE '#39'1'#39' END, b.VENDOR_NM')
    Left = 199
    Top = 180
    object CDSet2PUTIN_NO: TStringField
      DisplayLabel = #51077#44256#48264#54840
      FieldName = 'PUTIN_NO'
      Size = 15
    end
    object CDSet2DEPT_CD: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet2DEPT_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'DEPT_NM'
    end
    object CDSet2FIS_DTE: TStringField
      DisplayLabel = #44160#49688#51068#51088
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet2ORDER_DTE: TStringField
      DisplayLabel = #45225#54408#51068#51088
      FieldName = 'ORDER_DTE'
      Size = 8
    end
    object CDSet2ROWNO: TIntegerField
      DisplayLabel = #54665#48264#54840
      FieldName = 'ROWNO'
    end
    object CDSet2COST_UNT: TStringField
      DisplayLabel = #50896#44032#48512#49436
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet2ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet2ACCT_NM: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet2VENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'VENDOR_CD'
      Size = 10
    end
    object CDSet2VENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet2ACCNO: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'ACCNO'
      Size = 118
    end
    object CDSet2MONY: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet2OG_SCHDTE: TStringField
      DisplayLabel = #51648#52636#50696#51221#51068
      FieldName = 'OG_SCHDTE'
      Size = 8
    end
    object CDSet2OG_DTE: TStringField
      DisplayLabel = #51648#52636#51068#51088
      FieldName = 'OG_DTE'
      Size = 10
    end
    object CDSet2CHECK_NO: TStringField
      DisplayLabel = #49688#54364#48264#54840
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet2DELAY_DAYS: TIntegerField
      DisplayLabel = #51648#52404#51068#49688
      FieldName = 'DELAY_DAYS'
    end
    object CDSet2DELAY_MONY: TBCDField
      DisplayLabel = #51648#52404#49345#44552
      FieldName = 'DELAY_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet2TEXT: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'TEXT'
      Size = 70
    end
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iOG_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iFIS_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      #9'select '#9'a.PUTIN_NO'#9#9#9'        PUTIN_NO,'
      #9#9'    SUBSTRING(a.PUTIN_NO,2,5)'#9'DEPT_CD, '
      #9#9'    a.FIS_DTE'#9#9#9'        FIS_DTE,'
      #9#9'    a.ORDER_DTE'#9#9#9'        ORDER_DTE,'
      ' '#9#9'    a.ROWNO'#9#9#9#9'        ROWNO,'
      ' '#9#9'    a.COST_UNT'#9#9#9'        COST_UNT,'
      ' '#9#9'    a.ACCT_CD'#9#9#9'        ACCT_CD,'
      ' '#9#9'    a.VENDOR_CD'#9#9#9'        VENDOR_CD,'
      ' '#9#9'    a.MONY'#9#9#9#9'        MONY,'#9
      ' '#9#9'    a.OG_SCHDTE'#9#9#9'        OG_SCHDTE,'
      ' '#9#9'    a.OG_DTE'#9#9#9'        OG_DTE,'
      ' '#9#9'    a.CHECK_NO'#9#9#9'        CHECK_NO,'
      ' '#9#9'    a.DELAY_DAYS'#9#9#9'    DELAY_DAYS,'
      ' '#9#9'    a.DELAY_MONY'#9#9#9'    DELAY_MONY,'
      ' '#9#9'    a.TEXT'#9#9#9#9'        TEXT,'
      ' '#9#9'    b.VENDOR_NM'#9#9#9'        VENDOR_NM,'
      ' '#9#9'    b.ACCNO'#9#9#9#9'        ACCNO,'
      #9#9'    c.DEPT_NM'#9#9#9'        DEPT_NM,'
      #9#9'    d.ACCT_NM'#9#9#9'        ACCT_NM'
      ' '#9'   from GCSLNPYT a, '
      ' '#9'      ('
      
        '            select a.VENDOR_CD,                                 ' +
        '                                         '
      
        '                   a.VENDOR_NM,                                 ' +
        '                           '
      
        '                   a.BIZSNO, Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+' +
        'a.ACCNO  ACCNO,          '
      
        '                   a.PRESI,                                     ' +
        '                           '
      
        '                   a.PHONE1                                     ' +
        '                           '
      
        '              from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODES' +
        'T WHERE CODEGUBN = '#39'107'#39') b'
      
        '             where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39'                  ' +
        '                           '
      '               and a.BNK_CD *= b.CCD'
      '           ) b, CCDEPART c, GCCACCTT d'
      ' '#9'  where ( (a.OG_DTE IS NULL) OR ( a.OG_DTE > :iOG_DTE ) )'
      #9'    and a.RPLC_SLPNO LIKE :iFIS_DTE  +  '#39'%'#39
      '        and a.COMP_YN = '#39'M'#39
      '        and a.MONY <> 0'
      #9'    and a.VENDOR_CD *= b.BIZSNO'
      '        and rtrim(SUBSTRING(a.PUTIN_NO,2,5)) = c.DEPT_CD'
      #9'    and a.ACCT_CD = d.ACCT_CD'
      
        '      order by rtrim(SUBSTRING(a.PUTIN_NO,2,5)), a.ACCT_CD, CASE' +
        ' b.ACCNO WHEN NULL THEN '#39'2'#39' ELSE '#39'1'#39' END, b.VENDOR_NM, a.OG_DTE ')
    Left = 197
    Top = 255
    object CDSet3PUTIN_NO: TStringField
      DisplayLabel = #51077#44256#48264#54840
      FieldName = 'PUTIN_NO'
      Size = 15
    end
    object CDSet3DEPT_CD: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet3DEPT_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'DEPT_NM'
    end
    object CDSet3FIS_DTE: TStringField
      DisplayLabel = #44160#49688#51068#51088
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet3ORDER_DTE: TStringField
      DisplayLabel = #45225#54408#51068#51088
      FieldName = 'ORDER_DTE'
      Size = 8
    end
    object CDSet3ROWNO: TIntegerField
      DisplayLabel = #54665#48264#54840
      FieldName = 'ROWNO'
    end
    object CDSet3COST_UNT: TStringField
      DisplayLabel = #50896#44032#48512#49436
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet3ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet3ACCT_NM: TStringField
      DisplayLabel = #44228#51221#44284#47785#53076#46300#47749
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet3VENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'VENDOR_CD'
      Size = 10
    end
    object CDSet3VENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet3ACCNO: TStringField
      DisplayLabel = #49324#50629#51088#48264#54840
      FieldName = 'ACCNO'
      Size = 118
    end
    object CDSet3MONY: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'MONY'
      Precision = 16
      Size = 2
    end
    object CDSet3OG_SCHDTE: TStringField
      DisplayLabel = #51648#52636#50696#51221#51068#51088
      FieldName = 'OG_SCHDTE'
      Size = 8
    end
    object CDSet3OG_DTE: TStringField
      DisplayLabel = #51648#52636#51068#51088
      FieldName = 'OG_DTE'
      Size = 10
    end
    object CDSet3CHECK_NO: TStringField
      DisplayLabel = #49688#54364#48264#54840
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet3DELAY_DAYS: TIntegerField
      DisplayLabel = #51648#52404#51068#49688
      FieldName = 'DELAY_DAYS'
    end
    object CDSet3DELAY_MONY: TBCDField
      DisplayLabel = #51648#52404#49345#44552
      FieldName = 'DELAY_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet3TEXT: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'TEXT'
      Size = 70
    end
  end
  object CDSet4: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet4CalcFields
    Parameters = <
      item
        Name = 'iFIS_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      
        '        select  a.ACCT_CD                                       ' +
        '                 ACCT_CD,'
      
        '                c.ACCT_NM                                       ' +
        '                 ACCT_NM,'
      
        '                rtrim(SUBSTRING(a.PUTIN_NO,2,5))                ' +
        '                 DEPT_CD,'
      
        '                b.DEPT_NM                                       ' +
        '                 DEPT_NM,'
      
        '                ISNULL(SUM(a.MONY),      0)                     ' +
        '                 IPGO_MONY,'
      
        '                ISNULL(COUNT(a.ACCT_CD), 0)                     ' +
        '                 IPGO_CNT,'
      
        '                ISNULL(SUM(ABS(a.MONY)), 0)                     ' +
        '                 RPLC_MONY,'
      
        '                ISNULL(COUNT(a.ACCT_CD), 0)                     ' +
        '                 RPLC_CNT,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN 0 ELSE a.MONY END), 0)   FINS_MONY,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN 0 ELSE 1 END), 0)        FINS_CNT,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN a.MONY ELSE 0 END), 0)   NON_MONY,'
      
        '                ISNULL(SUM(CASE ISNULL(a.OG_DTE, '#39'*'#39') WHEN '#39'*'#39' T' +
        'HEN 1 ELSE 0 END), 0)        NON_CNT'
      '           from GCSLNPYT a, CCDEPART b, GCCACCTT c'
      '          where a.RPLC_SLPNO LIKE :iFIS_DTE + '#39'%'#39
      '            and a.COMP_YN = '#39'M'#39
      '            and rtrim(SUBSTRING(a.PUTIN_NO,2,5)) = b.DEPT_CD'
      '            and a.ACCT_CD = c.ACCT_CD'
      
        '          group by a.ACCT_CD, c.ACCT_NM, rtrim(SUBSTRING(a.PUTIN' +
        '_NO,2,5)), b.DEPT_NM')
    Left = 179
    Top = 361
    object CDSet4CaACCT_CD: TStringField
      DisplayLabel = #44228#51221
      FieldKind = fkCalculated
      FieldName = 'CaACCT_CD'
      Calculated = True
    end
    object CDSet4CaACCT_NM: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      DisplayWidth = 50
      FieldKind = fkCalculated
      FieldName = 'CaACCT_NM'
      Size = 50
      Calculated = True
    end
    object CDSet4ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet4ACCT_NM: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet4DEPT_CD: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet4DEPT_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'DEPT_NM'
    end
    object CDSet4IPGO_MONY: TBCDField
      DisplayLabel = #51077#44256#44552#50529
      FieldName = 'IPGO_MONY'
      DisplayFormat = '##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet4IPGO_CNT: TIntegerField
      FieldName = 'IPGO_CNT'
      DisplayFormat = '#,##0'
      EditFormat = #51077#44256#44148#49688
    end
    object CDSet4RPLC_MONY: TBCDField
      FieldName = 'RPLC_MONY'
      DisplayFormat = '##,##0'
      EditFormat = #45824#52404#50756#47308#44552#50529
      Precision = 32
      Size = 2
    end
    object CDSet4RPLC_CNT: TIntegerField
      DisplayLabel = #45824#52404#44148#49688
      FieldName = 'RPLC_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet4FINS_MONY: TBCDField
      DisplayLabel = #51648#52636#50756#47308#44552#50529
      FieldName = 'FINS_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet4FINS_CNT: TIntegerField
      DisplayLabel = #51648#52636#44148#49688
      FieldName = 'FINS_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet4NON_MONY: TBCDField
      DisplayLabel = #48120#51648#48520#51092#50529
      FieldName = 'NON_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet4NON_CNT: TIntegerField
      DisplayLabel = #48120#51648#48520#44148#49688
      FieldName = 'NON_CNT'
      DisplayFormat = '#,##0'
    end
  end
end
