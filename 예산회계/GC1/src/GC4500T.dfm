object GC4500S: TGC4500S
  Left = 142
  Top = 82
  BorderStyle = bsSingle
  Caption = 'GC4500S  '#49464#44552#44228#49328#49436#54633#44228#54364
  ClientHeight = 597
  ClientWidth = 1001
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
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1001
    Height = 52
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 78
      Top = 20
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object Label2: TLabel
      Left = 479
      Top = 20
      Width = 24
      Height = 12
      Caption = #48516#44592
    end
    object Label5: TLabel
      Left = 336
      Top = 20
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label3: TLabel
      Left = 562
      Top = 20
      Width = 60
      Height = 12
      Caption = #49324#50629#51088#44396#48516
    end
    object UpDown1: TUpDown
      Left = 461
      Top = 17
      Width = 12
      Height = 20
      Associate = Med_Quarter
      Min = 1
      Max = 4
      Position = 1
      TabOrder = 0
      OnChanging = UpDown1Changing
    end
    object DBCHospi: TDBLookupComboBox
      Left = 124
      Top = 17
      Width = 150
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 1
      OnKeyDown = EnterKeyDown
    end
    object Med_FisYr: TMaskEdit
      Left = 395
      Top = 17
      Width = 41
      Height = 20
      EditMask = '9999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 2
      OnKeyDown = EnterKeyDown
    end
    object Med_Quarter: TEdit
      Left = 436
      Top = 17
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 3
      Text = '1'
      OnKeyDown = EnterKeyDown
    end
    object BitBtnSel: TBitBtn
      Left = 855
      Top = 13
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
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
    object rgBizType: TRadioGroup
      Left = 635
      Top = 8
      Width = 160
      Height = 31
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #49324#50629#51088
        #44060#51064)
      TabOrder = 4
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 52
    Width = 1001
    Height = 464
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 999
      Height = 462
      TabStop = False
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDrawColumnCell = DBGrid1DrawColumnCell
      OnKeyDown = EnterKeyDown
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'CaRowNo'
          Title.Alignment = taCenter
          Title.Caption = 'No'
          Width = 29
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BUY_YN'
          Title.Alignment = taCenter
          Title.Caption = #44228#49328#49436#44396#48516
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'VENDOR_CD'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51088#46321#47197#48264#54840
          Width = 109
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_NM'
          Title.Alignment = taCenter
          Title.Caption = #49345#54840
          Width = 144
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRESI'
          Title.Alignment = taCenter
          Title.Caption = #49457#47749
          Width = 67
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BIZ_CLS'
          Title.Alignment = taCenter
          Title.Caption = #50629#53468
          Width = 85
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BIZ_TYPE'
          Title.Alignment = taCenter
          Title.Caption = #51333#47785
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SUP_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44277#44553#44032#50529
          Width = 113
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TAX'
          Title.Alignment = taCenter
          Title.Caption = #49464#50529
          Width = 107
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 124
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 556
    Width = 1001
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnSumPri: TBitBtn
      Left = 6
      Top = 5
      Width = 138
      Height = 30
      Hint = #49464#44552#44228#49328#49436' '#51665#44228#54364#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #51665#44228#54364#52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnSumPriClick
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
    object BitBtnEnd: TBitBtn
      Left = 909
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
    object BitBtnTextPri: TBitBtn
      Left = 537
      Top = 5
      Width = 138
      Height = 30
      Hint = #49464#44552#44228#49328#49436' '#46356#49828#53011#51228#52636#50857#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #46356#49828#53011#51228#52636#50857'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      Visible = False
      OnClick = BitBtnTextPriClick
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
      Left = 145
      Top = 5
      Width = 113
      Height = 30
      Hint = #49464#44552#44228#49328#49436' '#54633#44228#54364#47484' '#53581#49828#53944' Excel'#47196' '#51200#51109#54633#45768#45796'.'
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
    object BB_Printing: TBitBtn
      Left = 259
      Top = 5
      Width = 133
      Height = 30
      Hint = #54633#44228#54364' '#51088#47308' '#54868#51068#51200#51109
      Caption = ' '#54868#51068#51200#51109
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = BB_PrintingClick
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
      Style = bsNew
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 516
    Width = 1001
    Height = 40
    Align = alBottom
    Caption = 'Panel4'
    TabOrder = 3
    object Label4: TLabel
      Left = 28
      Top = 13
      Width = 39
      Height = 12
      Caption = #52509#44148#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 394
      Top = 13
      Width = 52
      Height = 12
      Caption = #44277#44553#44032#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 614
      Top = 13
      Width = 26
      Height = 12
      Caption = #49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 806
      Top = 13
      Width = 26
      Height = 12
      Caption = #54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 166
      Top = 13
      Width = 39
      Height = 12
      Caption = #50629#52404#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object st_TotCnt: TStaticText
      Left = 77
      Top = 11
      Width = 68
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 0
    end
    object st_SupMony: TStaticText
      Left = 454
      Top = 11
      Width = 151
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 1
    end
    object st_Tax: TStaticText
      Left = 646
      Top = 11
      Width = 152
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 2
    end
    object st_Mony: TStaticText
      Left = 838
      Top = 11
      Width = 156
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 3
    end
    object st_VendorCnt: TStaticText
      Left = 215
      Top = 11
      Width = 68
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      ParentColor = False
      TabOrder = 4
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 165
    Top = 151
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT (CASE A.BUY_YN WHEN '#39'1'#39' THEN '#39#47588#52636#39' WHEN '#39'2'#39' THEN '#39#47588#51077#39' ELS' +
        'E NULL END)     BUY_YN,'
      '        A.VENDOR_CD                       VENDOR_CD,'
      '        B.VENDOR_NM                       VENDOR_NM,'
      '        COUNT(*)                          COUNTS,'
      
        '        MAX(14 - LEN(CONVERT(VARCHAR, A.SUP_MONY)))     SPACE_CN' +
        'T,'
      '        ISNULL(SUM(A.SUP_MONY),0)         SUP_MONY,'
      '        B.PRESI                           PRESI,'
      '        ISNULL(SUM(A.TAX),0)              TAX,'
      '        ISNULL(SUM(A.MONY),0)             MONY,'
      '        B.BIZ_CLS                         BIZ_CLS,'
      '        B.BIZ_TYPE                        BIZ_TYPE'
      '   FROM GCTAXBLT A,'
      '       ('
      
        '          SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHO' +
        'NE1, BIZ_TYPE, BIZ_CLS'
      '            FROM GEVNDIFT'
      '           WHERE ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '       ) B'
      '  WHERE A.HOSPI      = '#39'1'#39
      '    AND A.FIS_YR     = '#39'2004'#39
      '    AND A.QUARTER    = '#39'3'#39
      '    AND A.VENDOR_CD *= B.BIZSNO'
      '    AND A.BOOK_NO > 0'
      '    AND A.SEQNO > 0'
      
        '  GROUP BY A.BUY_YN, A.VENDOR_CD, B.VENDOR_NM, B.PRESI, B.BIZ_CL' +
        'S, B.BIZ_TYPE')
    Left = 123
    Top = 151
    object CDSet1CaRowNo: TIntegerField
      DisplayLabel = #48264#54840
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      Calculated = True
    end
    object CDSet1BUY_YN: TStringField
      FieldName = 'BUY_YN'
      Size = 4
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      EditMask = '9999999999999;0;_'
      Size = 13
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1COUNTS: TIntegerField
      FieldName = 'COUNTS'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPACE_CNT: TIntegerField
      FieldName = 'SPACE_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1SUP_MONY: TBCDField
      FieldName = 'SUP_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1PRESI: TStringField
      FieldName = 'PRESI'
    end
    object CDSet1TAX: TBCDField
      FieldName = 'TAX'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1BIZ_CLS: TStringField
      FieldName = 'BIZ_CLS'
      Size = 40
    end
    object CDSet1BIZ_TYPE: TStringField
      FieldName = 'BIZ_TYPE'
      Size = 40
    end
  end
  object CDSetSUM: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select SUM(a.OUT_COUNT)               OUT_COUNT,'
      '        SUM(a.OUT_VENDOR_CNT)          OUT_VENDOR_CNT,'
      '        SUM(a.OUT_SUP_MONY)            OUT_SUP_MONY,'
      '        SUM(a.OUT_TAX)                 OUT_TAX,'
      '        SUM(a.IN_COUNT)                IN_COUNT,'
      '        SUM(a.IN_VENDOR_CNT)           IN_VENDOR_CNT,'
      '        SUM(a.IN_SUP_MONY)             IN_SUP_MONY,'
      '        SUM(a.IN_TAX)                  IN_TAX'
      '   from ('
      '         select 1                           TITLE,'
      '                COUNT(*)                    OUT_COUNT,'
      '                COUNT(distinct VENDOR_CD)   OUT_VENDOR_CNT,'
      '                SUM(SUP_MONY)               OUT_SUP_MONY,'
      '                SUM(TAX)                    OUT_TAX,'
      '                0                           IN_COUNT,'
      '                0                           IN_VENDOR_CNT,'
      '                0                           IN_SUP_MONY,'
      '                0                           IN_TAX'
      '           from GCTAXBLT'
      '          where HOSPI     = '#39'1'#39
      '            and FIS_YR    = '#39'2004'#39
      '            and QUARTER   = '#39'1'#39
      '            and BUY_YN    = '#39'1'#39
      '            and MTR_CLS_CD IS NOT NULL'
      '            and BOOK_NO > 0'
      '            and SEQNO > 0'
      '            and MTR_CLS_CD < '#39'4'#39
      '          union'
      '         select 1                           TITLE,'
      '                0                           OUT_COUNT,'
      '                0                           OUT_VENDOR_CNT,'
      '                0                           OUT_SUP_MONY,'
      '                0                           OUT_TAX,'
      '                COUNT(*)                    IN_COUNT,'
      '                COUNT(distinct VENDOR_CD)   IN_VENDOR_CNT,'
      '                SUM(SUP_MONY)               IN_SUP_MONY,'
      '                SUM(TAX)                    IN_TAX'
      '           from GCTAXBLT'
      '          where HOSPI     = '#39'1'#39
      '            and FIS_YR    = '#39'2004'#39
      '            and QUARTER   = '#39'1'#39
      '            and BUY_YN    = '#39'2'#39
      '            and MTR_CLS_CD IS NOT NULL'
      '            and MTR_CLS_CD < '#39'4'#39
      '            and BOOK_NO > 0'
      '            and SEQNO > 0'
      '          union'
      '         select 2                            TITLE,'
      '                COUNT(*)                     OUT_COUNT,'
      '                COUNT(distinct VENDOR_CD)    OUT_VENDOR_CNT,'
      '                SUM(SUP_MONY)                OUT_SUP_MONY,'
      '                SUM(TAX)                     OUT_TAX,'
      '                0                            IN_COUNT,'
      '                0                            IN_VENDOR_CNT,'
      '                0                            IN_SUP_MONY,'
      '                0                            IN_TAX'
      '           from GCTAXBLT'
      '          where HOSPI     = '#39'1'#39
      '            and FIS_YR    = '#39'2004'#39
      '            and QUARTER   = '#39'1'#39
      '            and BUY_YN    = '#39'1'#39
      '            and MTR_CLS_CD IS NOT NULL'
      '            and MTR_CLS_CD = '#39'7'#39
      '            and BOOK_NO > 0'
      '            and SEQNO > 0'
      '          union'
      '         select 2                           TITLE,'
      '                0                           OUT_COUNT,'
      '                0                           OUT_VENDOR_CNT,'
      '                0                           OUT_SUP_MONY,'
      '                0                           OUT_TAX,'
      '                COUNT(*)                    IN_COUNT,'
      '                COUNT(distinct VENDOR_CD)   IN_VENDOR_CNT,'
      '                SUM(SUP_MONY)               IN_SUP_MONY,'
      '                SUM(TAX)                    IN_TAX'
      '           from GCTAXBLT'
      '          where HOSPI     = '#39'1'#39
      '            and FIS_YR    = '#39'2004'#39
      '            and QUARTER   = '#39'2'#39
      '            and BUY_YN    = '#39'2'#39
      '            and MTR_CLS_CD IS NOT NULL'
      '            and MTR_CLS_CD = '#39'7'#39
      '            and BOOK_NO > 0'
      '            and SEQNO > 0'
      '        ) a')
    Left = 24
    Top = 177
    object CDSetSUMOUT_COUNT: TIntegerField
      FieldName = 'OUT_COUNT'
      DisplayFormat = '#,##0'
    end
    object CDSetSUMOUT_VENDOR_CNT: TIntegerField
      FieldName = 'OUT_VENDOR_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSetSUMOUT_SUP_MONY: TBCDField
      FieldName = 'OUT_SUP_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetSUMOUT_TAX: TBCDField
      FieldName = 'OUT_TAX'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetSUMIN_COUNT: TIntegerField
      FieldName = 'IN_COUNT'
      DisplayFormat = '#,##0'
    end
    object CDSetSUMIN_VENDOR_CNT: TIntegerField
      FieldName = 'IN_VENDOR_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSetSUMIN_SUP_MONY: TBCDField
      FieldName = 'IN_SUP_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetSUMIN_TAX: TBCDField
      FieldName = 'IN_TAX'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
  object CDSetVendor: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 24
    Top = 273
  end
  object SD_FormSave: TSaveDialog
    InitialDir = 'C:\'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofCreatePrompt]
    Title = #49464#44552#44228#49328#49436#51088#47308#47484' '#54868#51068#47196' '#51200#51109#54633#45768#45796'.'
    Left = 202
    Top = 95
  end
end
