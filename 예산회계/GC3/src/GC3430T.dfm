object GC3430S: TGC3430S
  Left = 19
  Top = 91
  BorderStyle = bsNone
  Caption = 'GC3430S  '#47532#49828#49345#54872#45236#50669#54788#54637
  ClientHeight = 602
  ClientWidth = 1004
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1004
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 611
      Top = 13
      Width = 63
      Height = 13
      Caption = #49345#54872' '#44592#44036
    end
    object Label5: TLabel
      Left = 771
      Top = 12
      Width = 11
      Height = 19
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 38
      Top = 13
      Width = 105
      Height = 13
      Caption = #47532#49828'/'#52264#51077#44552#44396#48516
    end
    object Label1: TLabel
      Left = 335
      Top = 13
      Width = 56
      Height = 13
      Caption = #44552#50997#44592#44288
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object DBLC_LeaCls: TDBLookupComboBox
      Left = 147
      Top = 10
      Width = 121
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = dsLea
      TabOrder = 0
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object DTP_SDte: TDateTimePicker
      Left = 676
      Top = 10
      Width = 97
      Height = 21
      Date = 36075.583445949070000000
      Time = 36075.583445949070000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = DTP_SDteChange
      OnKeyPress = EnterKeyPress
    end
    object DTP_EDte: TDateTimePicker
      Left = 782
      Top = 10
      Width = 95
      Height = 21
      Date = 36075.583445949070000000
      Time = 36075.583445949070000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 911
      Top = 6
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
    object DBLC_BnkCd: TDBLookupComboBox
      Left = 395
      Top = 10
      Width = 182
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS08
      TabOrder = 4
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 561
    Width = 1004
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 911
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 41
    Width = 1004
    Height = 520
    Align = alClient
    TabOrder = 2
    object PC_Lease: TPageControl
      Left = 1
      Top = 1
      Width = 1002
      Height = 518
      ActivePage = TS_All
      Align = alClient
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = PC_LeaseChange
      object TS_All: TTabSheet
        Caption = #49345#54872#45236#50669
        object DBG_All: TDBGrid
          Left = 0
          Top = 26
          Width = 994
          Height = 464
          TabStop = False
          Align = alClient
          DataSource = dsAll
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clNavy
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnKeyPress = EnterKeyPress
          Columns = <
            item
              Expanded = False
              FieldName = 'LuLEASE_CLS_CD'
              Title.Alignment = taCenter
              Title.Caption = #44396#48516
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 60
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LEASE_MGTNO'
              Title.Alignment = taCenter
              Title.Caption = #44288#47532#48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 65
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LEASE_NM'
              Title.Alignment = taCenter
              Title.Caption = #47532#49828#44148#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 155
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LEDGER_NO'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LuBNK_CD'
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 118
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'ACCNO'
              Title.Alignment = taCenter
              Title.Caption = #44228#51340#48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 119
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'MGTNO'
              Title.Alignment = taCenter
              Title.Caption = #44288#47532#48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 60
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SDTE'
              Title.Alignment = taCenter
              Title.Caption = #49884#51089#51068#51088
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 78
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EDTE'
              Title.Alignment = taCenter
              Title.Caption = #51333#47308#51068#51088
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 78
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'LuCUR_CD'
              Title.Alignment = taCenter
              Title.Caption = #54868#54224
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 31
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EXC_RAT'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#54872#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 85
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PRINCP'
              Title.Alignment = taCenter
              Title.Caption = #50896#44552
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 130
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'F_PRINCP'
              Title.Alignment = taCenter
              Title.Caption = #50808#54868#50896#44552
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 130
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IJA_RAT'
              Title.Alignment = taCenter
              Title.Caption = #51060#51088#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 77
              Visible = True
            end>
        end
        object Panel26: TPanel
          Left = 0
          Top = 0
          Width = 994
          Height = 26
          Align = alTop
          BevelOuter = bvLowered
          TabOrder = 1
          object RBT_MgtNo: TRadioButton
            Left = 56
            Top = 6
            Width = 161
            Height = 17
            Caption = #44288' '#47532' '#48264' '#54840' '#49692
            Checked = True
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            TabStop = True
            OnClick = RBT_MgtNoClick
          end
          object RBT_EndDate: TRadioButton
            Left = 312
            Top = 6
            Width = 161
            Height = 17
            Caption = #45225' '#51077' '#51068' '#51088' '#49692
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnClick = RBT_MgtNoClick
          end
          object RBT_BnkCd: TRadioButton
            Left = 568
            Top = 6
            Width = 161
            Height = 17
            Caption = #44552' '#50997' '#44592' '#44288' '#48324
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = RBT_MgtNoClick
          end
          object RBT_Mony: TRadioButton
            Left = 800
            Top = 6
            Width = 161
            Height = 17
            Caption = #48120' '#49345' '#54872' '#44552' '#50529' '#49692
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            OnClick = RBT_MgtNoClick
          end
        end
      end
      object TS_Detail: TTabSheet
        Caption = #49345#49464#45236#50669
        ImageIndex = 1
        object DBG_Detail: TDBGrid
          Left = 0
          Top = 43
          Width = 994
          Height = 356
          TabStop = False
          Align = alClient
          DataSource = dsDetail
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clNavy
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnKeyPress = EnterKeyPress
          Columns = <
            item
              Expanded = False
              FieldName = 'LEASE_MGTNO'
              Title.Alignment = taCenter
              Title.Caption = #44288#47532#48264#54840
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 68
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LEASE_NM'
              Title.Alignment = taCenter
              Title.Caption = #54408'    '#47749
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 165
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'RPY_CNT'
              Title.Alignment = taCenter
              Title.Caption = #54924#52264
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 29
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LuBNK_CD'
              Title.Alignment = taCenter
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 134
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'LuCUR_CD'
              Title.Alignment = taCenter
              Title.Caption = #54868#54224
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 33
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EXC_RAT'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#54872#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ACC_RATE'
              Title.Alignment = taCenter
              Title.Caption = #44208#49328#54872#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'APL_RATE'
              Title.Alignment = taCenter
              Title.Caption = #51201#50857#54872#50984
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 90
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PRINCP'
              Title.Alignment = taCenter
              Title.Caption = #50896#54868#50896#44552'('#44552#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'F_PRINCP'
              Title.Alignment = taCenter
              Title.Caption = #50808#54868#50896#44552'('#44552#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EXG_PRINCP'
              Title.Alignment = taCenter
              Title.Caption = #54872#52264#50896#44552'('#44552#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IJA'
              Title.Alignment = taCenter
              Title.Caption = #50896#54868#51060#51088'('#44552#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'F_IJA'
              Title.Alignment = taCenter
              Title.Caption = #50808#54868#51060#51088'('#44552#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EXG_IJA'
              Title.Alignment = taCenter
              Title.Caption = #54872#52264#51060#51088'('#44552#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IJA_CALMONY'
              Title.Alignment = taCenter
              Title.Caption = #50896#54868#51060#51088'('#51204#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'F_IJA_CALMONY'
              Title.Alignment = taCenter
              Title.Caption = #50808#54868#51060#51088'('#51204#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'F_CALMONY1'
              Title.Alignment = taCenter
              Title.Caption = #50808#54868#50896#44552#51032' '#50896#44552'('#51204#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 160
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'F_CALMONY2'
              Title.Alignment = taCenter
              Title.Caption = #50808#54868#50896#44552#51032' '#51060#51088'('#51204#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 160
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'F_CALMONY1'
              Title.Alignment = taCenter
              Title.Caption = #54872#52264#50896#44552'('#51204#54924')'
              Title.Font.Charset = HANGEUL_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = #44404#47548#52404
              Title.Font.Style = []
              Width = 160
              Visible = True
            end>
        end
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 994
          Height = 43
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Label3: TLabel
            Left = 21
            Top = 4
            Width = 91
            Height = 13
            Caption = #50896#54868#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 21
            Top = 24
            Width = 91
            Height = 13
            Caption = #50808#54868#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 390
            Top = 4
            Width = 56
            Height = 13
            Caption = #44228#50557#54872#50984
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 390
            Top = 24
            Width = 56
            Height = 13
            Caption = #51060' '#51088' '#50984
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 590
            Top = 4
            Width = 133
            Height = 13
            Caption = #48120#49345#54872#50896#54868#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 590
            Top = 24
            Width = 133
            Height = 13
            Caption = #48120#49345#54872#50808#54868#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object PnlD_MONY: TPanel
            Left = 113
            Top = 0
            Width = 135
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 0
            object DBText1: TDBText
              Left = 5
              Top = 4
              Width = 126
              Height = 14
              Alignment = taRightJustify
              DataField = 'PRINCP'
              DataSource = dsAll
            end
          end
          object Panel15: TPanel
            Left = 247
            Top = 0
            Width = 121
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 1
            object DBText2: TDBText
              Left = 5
              Top = 4
              Width = 111
              Height = 14
              Alignment = taRightJustify
              DataField = 'TOT_IJA'
              DataSource = dsRate
            end
          end
          object Panel16: TPanel
            Left = 113
            Top = 20
            Width = 135
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 2
            object DBText4: TDBText
              Left = 5
              Top = 4
              Width = 126
              Height = 14
              Alignment = taRightJustify
              DataField = 'F_PRINCP'
              DataSource = dsAll
            end
          end
          object Panel17: TPanel
            Left = 247
            Top = 20
            Width = 121
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 3
            object DBText3: TDBText
              Left = 5
              Top = 4
              Width = 111
              Height = 14
              Alignment = taRightJustify
              DataField = 'TOT_F_IJA'
              DataSource = dsRate
            end
          end
          object Panel18: TPanel
            Left = 447
            Top = 0
            Width = 121
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 4
            object DBText5: TDBText
              Left = 5
              Top = 4
              Width = 110
              Height = 14
              Alignment = taRightJustify
              DataField = 'EXC_RAT'
              DataSource = dsAll
            end
          end
          object Panel19: TPanel
            Left = 447
            Top = 20
            Width = 121
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 5
            object DBText6: TDBText
              Left = 5
              Top = 4
              Width = 110
              Height = 14
              Alignment = taRightJustify
              DataField = 'IJA_RAT'
              DataSource = dsAll
            end
          end
          object Panel20: TPanel
            Left = 724
            Top = 0
            Width = 138
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 6
            object DBText7: TDBText
              Left = 5
              Top = 4
              Width = 128
              Height = 14
              Alignment = taRightJustify
              DataField = 'RPY_PRINCP'
              DataSource = dsDetail
            end
          end
          object Panel21: TPanel
            Left = 861
            Top = 0
            Width = 121
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 7
            object DBText10: TDBText
              Left = 5
              Top = 4
              Width = 112
              Height = 14
              Alignment = taRightJustify
              DataField = 'CUR_IJA'
              DataSource = dsRate
            end
          end
          object Panel22: TPanel
            Left = 724
            Top = 20
            Width = 138
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 8
            object DBText8: TDBText
              Left = 5
              Top = 4
              Width = 128
              Height = 14
              Alignment = taRightJustify
              DataField = 'RPY_F_PRINCP'
              DataSource = dsDetail
            end
          end
          object Panel23: TPanel
            Left = 861
            Top = 20
            Width = 121
            Height = 21
            Alignment = taRightJustify
            BevelInner = bvLowered
            BevelOuter = bvLowered
            Color = 14342874
            TabOrder = 9
            object DBText9: TDBText
              Left = 4
              Top = 4
              Width = 112
              Height = 14
              Alignment = taRightJustify
              DataField = 'CUR_F_IJA'
              DataSource = dsRate
            end
          end
        end
        object Panel27: TPanel
          Left = 0
          Top = 399
          Width = 994
          Height = 91
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 2
          object Label10: TLabel
            Left = 226
            Top = 31
            Width = 91
            Height = 13
            Caption = #50896#54868#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label11: TLabel
            Left = 226
            Top = 51
            Width = 91
            Height = 13
            Caption = #50808#54868#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label12: TLabel
            Left = 21
            Top = 30
            Width = 56
            Height = 13
            Caption = #44228#50557#54872#50984
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label13: TLabel
            Left = 21
            Top = 51
            Width = 56
            Height = 13
            Caption = #44208#49328#54872#50984
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 21
            Top = 71
            Width = 56
            Height = 13
            Caption = #51201#50857#54872#50984
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 226
            Top = 71
            Width = 91
            Height = 13
            Caption = #54872#52264#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label16: TLabel
            Left = 606
            Top = 31
            Width = 91
            Height = 13
            Caption = #50896#54868'/'#50808#54868#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 606
            Top = 51
            Width = 91
            Height = 13
            Caption = #50808#54868#50896#44552'/'#51060#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label19: TLabel
            Left = 606
            Top = 71
            Width = 91
            Height = 13
            Caption = #54872#52264#49552'/'#51061#50896#44552
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object pnl_Mony: TPanel
            Left = 319
            Top = 27
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 0
          end
          object pnl_FMony: TPanel
            Left = 319
            Top = 48
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 1
          end
          object Panel30: TPanel
            Left = 222
            Top = 5
            Width = 378
            Height = 21
            Caption = #44552' '#54924' '#52264' '#54633' '#44228
            Color = clTeal
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object Panel31: TPanel
            Left = 601
            Top = 5
            Width = 378
            Height = 21
            Caption = #51204' '#54924' '#52264' '#54633' '#44228
            Color = clTeal
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object pnl_ExcRate: TPanel
            Left = 79
            Top = 27
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 4
          end
          object pnl_AccRate: TPanel
            Left = 79
            Top = 48
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 5
          end
          object pnl_AplRate: TPanel
            Left = 79
            Top = 69
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 6
          end
          object pnl_ExcMony: TPanel
            Left = 319
            Top = 69
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 7
          end
          object pnl_MonyIJa: TPanel
            Left = 699
            Top = 27
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 8
          end
          object pnl_FMonyIja: TPanel
            Left = 839
            Top = 27
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 9
          end
          object pnl_ExcMony1: TPanel
            Left = 699
            Top = 69
            Width = 280
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 10
          end
          object Panel39: TPanel
            Left = 19
            Top = 5
            Width = 202
            Height = 21
            Caption = #54633'           '#44228
            Color = clTeal
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWhite
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 11
          end
          object pnl_Ija: TPanel
            Left = 459
            Top = 27
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 12
          end
          object pnl_FIja: TPanel
            Left = 459
            Top = 48
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 13
          end
          object pnl_ExcIja: TPanel
            Left = 459
            Top = 69
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 14
          end
          object pnl_CalMony1: TPanel
            Left = 699
            Top = 48
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 15
          end
          object pnl_CalMony2: TPanel
            Left = 839
            Top = 48
            Width = 140
            Height = 21
            Alignment = taRightJustify
            Color = 56026
            TabOrder = 16
          end
        end
      end
      object TS_Schedule: TTabSheet
        Caption = #49345#54872#44228#54925
        ImageIndex = 2
        object DBGrid1: TDBGrid
          Left = 0
          Top = 0
          Width = 994
          Height = 490
          Align = alClient
          DataSource = DSSCH
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -60
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Color = 14342874
              Expanded = False
              FieldName = 'RPY_CNT'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Width = 34
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 14342874
              Expanded = False
              FieldName = 'CaPY_DTE'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Width = 107
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'RPY_F_PRINCP'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Width = 105
              Visible = True
            end
            item
              Color = clWhite
              Expanded = False
              FieldName = 'F_PRINCP'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Width = 100
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'RPY_F_IJA'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Width = 105
              Visible = True
            end
            item
              Color = clWhite
              Expanded = False
              FieldName = 'F_IJA'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Width = 100
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'RPY_PRINCP'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ReadOnly = True
              Width = 105
              Visible = True
            end
            item
              Color = clWhite
              Expanded = False
              FieldName = 'PRINCP'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Width = 100
              Visible = True
            end
            item
              Color = 14342874
              Expanded = False
              FieldName = 'RPY_IJA'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Width = 105
              Visible = True
            end
            item
              Color = clWhite
              Expanded = False
              FieldName = 'IJA'
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              Width = 99
              Visible = True
            end
            item
              Expanded = False
              Visible = False
            end>
        end
        object Panel24: TPanel
          Left = 2
          Top = 2
          Width = 34
          Height = 64
          Caption = #54924#52264
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
        object Panel25: TPanel
          Left = 37
          Top = 2
          Width = 107
          Height = 64
          Caption = #45225' '#51077' '#51068' '#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
        end
        object Panel5: TPanel
          Left = 145
          Top = 2
          Width = 413
          Height = 21
          Caption = #50808'                                           '#54868
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
        end
        object Panel8: TPanel
          Left = 145
          Top = 23
          Width = 105
          Height = 43
          Caption = #48120#49345#54872' '#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
        end
        object Panel6: TPanel
          Left = 251
          Top = 23
          Width = 100
          Height = 43
          Caption = #50896'        '#44552
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
        end
        object Panel14: TPanel
          Left = 352
          Top = 23
          Width = 105
          Height = 43
          Caption = #48120#49345#54872' '#51060#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 6
        end
        object Panel7: TPanel
          Left = 458
          Top = 23
          Width = 100
          Height = 43
          Caption = #51060'       '#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
        end
        object Panel9: TPanel
          Left = 559
          Top = 23
          Width = 105
          Height = 43
          Caption = #48120#49345#54872' '#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 8
        end
        object Panel10: TPanel
          Left = 559
          Top = 2
          Width = 412
          Height = 21
          Caption = #50896'                                           '#54868
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 9
        end
        object Panel11: TPanel
          Left = 665
          Top = 23
          Width = 100
          Height = 43
          Caption = #50896'        '#44552
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 10
        end
        object Panel12: TPanel
          Left = 766
          Top = 23
          Width = 105
          Height = 43
          Caption = #48120#49345#54872' '#51060#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 11
        end
        object Panel13: TPanel
          Left = 872
          Top = 23
          Width = 99
          Height = 43
          Caption = #51060'       '#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 12
        end
      end
    end
  end
  object dsDetail: TDataSource
    AutoEdit = False
    DataSet = CDSetDetail
    OnDataChange = dsDetailDataChange
    Left = 48
    Top = 209
  end
  object DSSCH: TDataSource
    AutoEdit = False
    DataSet = CDSetSCH
    Left = 48
    Top = 251
  end
  object dsAll: TDataSource
    AutoEdit = False
    DataSet = CDSetAll
    Left = 48
    Top = 169
  end
  object dsRate: TDataSource
    AutoEdit = False
    DataSet = CDSetRate
    Left = 48
    Top = 297
  end
  object CDSetLea: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'115'#39
      '   AND CCD < '#39'5'#39
      'ORDER BY CCD')
    Left = 264
    Top = 8
  end
  object dsLea: TDataSource
    DataSet = CDSetLea
    Left = 280
    Top = 8
  end
  object CDSetAll: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' select distinct b.LEASE_MGTNO'#9'LEASE_MGTNO,'
      '        b.REG_USR'#9#9'          REG_USR,'
      '        b.REGDTE'#9#9'            REGDTE,'
      '        b.LEASE_CLS_CD'#9#9'      LEASE_CLS_CD,'
      '        b.BNK_CD'#9#9'            BNK_CD,'
      '        b.ACCNO'#9#9#9'          ACCNO,'
      '        b.MGTNO'#9#9#9'          MGTNO,'
      #9'       b.LEDGER_NO'#9#9'        LEDGER_NO,'
      #9'       b.LEASE_NM'#9#9'          LEASE_NM,'
      #9'       b.ASSET_KND_CD'#9#9'      ASSET_KND_CD,'
      #9'       b.FXASSET_MGTNO'#9#9'    FXASSET_MGTNO,'
      #9'       b.SDTE'#9#9#9'            SDTE,'
      #9'       b.EDTE'#9#9#9'            EDTE,'
      #9'       b.RES_TERM'#9#9'          RES_TERM,'
      #9'       b.RPY_TERM'#9#9'          RPY_TERM,'
      #9'       b.RPY_PRD_CD'#9#9'        RPY_PRD_CD,'
      #9'       b.T_RET_CNT'#9#9'        T_RET_CNT,'
      #9'       b.CUR_CD'#9#9'            CUR_CD,'
      #9'       b.EXC_RAT'#9#9'          EXC_RAT,'
      #9'       b.PRINCP'#9#9'            PRINCP,'
      #9'       b.F_PRINCP'#9#9'          F_PRINCP,'
      #9'       b.IJA_RAT'#9#9'          IJA_RAT'
      '   from'
      '       (  select a.REGDTE,'
      '                 a.FIS_DTE,'
      '                 a.SLP_CD,'
      '                 a.SEQNO'
      '            from GCPSLPFT a, GCSLIPFT b'
      '           where a.SLP_CD = '#39'2'#39
      '             and a.FIS_DTE between '#39'20050131'#39' and '#39'20050131'#39
      '             and a.ROWNO  = 1'
      '             and a.REGDTE = b.REGDTE'
      '             and a.SLP_CD = b.SLP_CD'
      '             and a.SEQNO  = b.SEQNO'
      '             and a.ROWNO  = b.ROWNO'
      '             and b.SLP_ACT_CD > '#39'6'#39
      '        ) a,'
      '          GCLEAMBT b, GCLEADEM c'
      '  where b.LEASE_CLS_CD LIKE rtrim('#39'1'#39')+'#39'%'#39
      '    and b.BNK_CD LIKE rtrim('#39'AC'#39') + '#39'%'#39
      '    and c.FIS_DTE between '#39'20050131'#39' and '#39'20050131'#39
      '    and a.FIS_DTE     = c.FIS_DTE'
      '    and b.LEDGER_NO   = c.CONTACT_NO'
      '    and c.SLP_NO IS NOT NULL'
      '    and c.SLP_NO      = a.REGDTE + a.SLP_CD + a.SEQNO')
    Left = 29
    Top = 170
    object CDSetAllLEASE_MGTNO: TStringField
      FieldName = 'LEASE_MGTNO'
      Size = 8
    end
    object CDSetAllREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSetAllREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSetAllLEASE_CLS_CD: TStringField
      FieldName = 'LEASE_CLS_CD'
      Size = 2
    end
    object CDSetAllBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSetAllACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSetAllMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSetAllLEDGER_NO: TStringField
      FieldName = 'LEDGER_NO'
    end
    object CDSetAllLEASE_NM: TStringField
      FieldName = 'LEASE_NM'
    end
    object CDSetAllASSET_KND_CD: TStringField
      FieldName = 'ASSET_KND_CD'
      Size = 6
    end
    object CDSetAllFXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 8
    end
    object CDSetAllSDTE: TStringField
      FieldName = 'SDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSetAllEDTE: TStringField
      FieldName = 'EDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSetAllRES_TERM: TIntegerField
      FieldName = 'RES_TERM'
      DisplayFormat = '#,##0'
    end
    object CDSetAllRPY_TERM: TIntegerField
      FieldName = 'RPY_TERM'
      DisplayFormat = '#,##0'
    end
    object CDSetAllRPY_PRD_CD: TStringField
      FieldName = 'RPY_PRD_CD'
      Size = 2
    end
    object CDSetAllT_RET_CNT: TIntegerField
      FieldName = 'T_RET_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSetAllCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSetAllEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSetAllPRINCP: TBCDField
      FieldName = 'PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetAllF_PRINCP: TBCDField
      FieldName = 'F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetAllIJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      Precision = 7
    end
    object CDSetAllLuLEASE_CLS_CD: TStringField
      DisplayLabel = #47532#49828#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuLEASE_CLS_CD'
      LookupDataSet = GCCmnDMS.CDSet16
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'LEASE_CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetAllLuCUR_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuCUR_CD'
      LookupDataSet = GCCmnDMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetAllLuBNK_CD: TStringField
      DisplayLabel = #44552#50997#44592#44288
      FieldKind = fkLookup
      FieldName = 'LuBNK_CD'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BNK_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
  object CDSetDetail: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select a.LEASE_MGTNO      LEASE_MGTNO,'
      '        a.LEASE_NM         LEASE_NM,'
      '        b.RPY_CNT          RPY_CNT,'
      '        d.PY_DTE           PY_DTE,'
      '        a.BNK_CD           BNK_CD,'
      '        a.CUR_CD           CUR_CD,'
      '        a.EXC_RAT          EXC_RAT,'
      '        b.ACC_RATE         ACC_RATE,'
      '        b.APL_RATE         APL_RATE,'
      '        b.IJA_CALMONY      IJA_CALMONY,'
      '        b.F_IJA_CALMONY    F_IJA_CALMONY,'
      '        b.F_CALMONY1       F_CALMONY1,'
      '        b.F_CALMONY2       F_CALMONY2,'
      '        d.PRINCP           PRINCP,'
      '        d.F_PRINCP         F_PRINCP,'
      '        d.IJA              IJA,'
      '        d.F_IJA            F_IJA,'
      '        d.RPY_PRINCP       RPY_PRINCP,'
      '        d.RPY_F_PRINCP     RPY_F_PRINCP,'
      
        '        (d.F_PRINCP * b.ACC_RATE) - (d.F_PRINCP * b.APL_RATE) EX' +
        'G_PRINCP,'
      
        '        (d.F_IJA    * b.ACC_RATE) - (d.F_IJA    * b.APL_RATE) EX' +
        'G_IJA'
      '   from ('
      '          select /*+ index_asc(a PK_GCPSLPFT) */'
      '                 a.REGDTE         REGDTE,'
      '                 a.FIS_DTE        FIS_DTE,'
      '                 a.SLP_CD         SLP_CD,'
      '                 a.SEQNO          SEQNO,'
      '                 SUM(a.C_MONY)    C_MONY,'
      '                 SUM(a.D_MONY)    D_MONY'
      '            from GCPSLPFT a, GCSLIPFT b'
      '           where a.SLP_CD = '#39'2'#39
      '             and a.FIS_DTE between '#39'20050101'#39' and '#39'20050301'#39
      '             and a.ROWNO  = 1'
      '             and a.REGDTE = b.REGDTE'
      '             and a.SLP_CD = b.SLP_CD'
      '             and a.SEQNO  = b.SEQNO'
      '             and a.ROWNO  = b.ROWNO'
      '             and b.SLP_ACT_CD > '#39'6'#39
      '           group by a.REGDTE, a.FIS_DTE, a.SLP_CD, a.SEQNO'
      '        ) c,'
      '          GCLEAMBT a, GCLEADEM b, GCLERPLT d'
      '  where a.LEASE_CLS_CD LIKE rtrim('#39#39') + '#39'%'#39
      '    and a.LEASE_MGTNO  LIKE rtrim('#39#39') + '#39'%'#39
      '    and a.BNK_CD       LIKE rtrim('#39#39') + '#39'%'#39
      '    and a.LEASE_MGTNO = d.LEASE_MGTNO'
      '    and a.LEDGER_NO   = b.CONTACT_NO'
      '    and c.FIS_DTE     = b.FIS_DTE'
      '    and b.SLP_NO      = c.REGDTE + c.SLP_CD + c.SEQNO'
      '    and b.SLP_NO IS NOT NULL'
      '    and b.RPY_CNT     = d.RPY_CNT'
      '  order by a.LEASE_MGTNO, b.RPY_CNT')
    Left = 21
    Top = 210
    object CDSetDetailLEASE_MGTNO: TStringField
      FieldName = 'LEASE_MGTNO'
      Size = 8
    end
    object CDSetDetailLEASE_NM: TStringField
      FieldName = 'LEASE_NM'
    end
    object CDSetDetailBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSetDetailCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSetDetailEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSetDetailACC_RATE: TBCDField
      FieldName = 'ACC_RATE'
      Precision = 7
    end
    object CDSetDetailAPL_RATE: TBCDField
      FieldName = 'APL_RATE'
      Precision = 7
    end
    object CDSetDetailPRINCP: TBCDField
      FieldName = 'PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailF_PRINCP: TBCDField
      FieldName = 'F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailIJA: TBCDField
      FieldName = 'IJA'
      Precision = 16
      Size = 2
    end
    object CDSetDetailF_IJA: TBCDField
      FieldName = 'F_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetDetailRPY_PRINCP: TBCDField
      FieldName = 'RPY_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailRPY_F_PRINCP: TBCDField
      FieldName = 'RPY_F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailEXG_PRINCP: TBCDField
      FieldName = 'EXG_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 25
      Size = 6
    end
    object CDSetDetailEXG_IJA: TBCDField
      FieldName = 'EXG_IJA'
      Precision = 25
      Size = 6
    end
    object CDSetDetailLuCUR_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuCUR_CD'
      LookupDataSet = GCCmnDMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetDetailLuBNK_CD: TStringField
      DisplayLabel = #44552#50997#44592#44288
      FieldKind = fkLookup
      FieldName = 'LuBNK_CD'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BNK_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSetDetailRPY_CNT: TIntegerField
      FieldName = 'RPY_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSetDetailIJA_CALMONY: TBCDField
      FieldName = 'IJA_CALMONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailF_IJA_CALMONY: TBCDField
      FieldName = 'F_IJA_CALMONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailF_CALMONY1: TBCDField
      FieldName = 'F_CALMONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailF_CALMONY2: TBCDField
      FieldName = 'F_CALMONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDetailPY_DTE: TStringField
      FieldName = 'PY_DTE'
      Size = 10
    end
  end
  object CDSetSCH: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSetSCHCalcFields
    Parameters = <>
    SQL.Strings = (
      ' select b.RPY_CNT            RPY_CNT,'
      '        b.PY_DTE             PY_DTE,'
      '        SUM(b.PRINCP)        PRINCP, '
      '        SUM(b.F_PRINCP)      F_PRINCP,'
      '        SUM(b.RPY_PRINCP)    RPY_PRINCP,'
      '        SUM(b.RPY_F_PRINCP)  RPY_F_PRINCP,'
      '        SUM(b.IJA)           IJA,    '
      '        SUM(b.F_IJA)         F_IJA   '
      '   from GCLEAMBT a, GCLERPLT b'
      '  where a.LEASE_MGTNO = b.LEASE_MGTNO'
      '    and b.LEASE_MGTNO LIKE rtrim('#39#39') + '#39'%'#39
      '    and a.BNK_CD      LIKE rtrim('#39#39') + '#39'%'#39
      '    and CONVERT(VARCHAR, b.RPY_PRINCP)  LIKE rtrim('#39#39') + '#39'%'#39
      '  group by b.RPY_CNT, b.PY_DTE')
    Left = 21
    Top = 250
    object CDSetSCHCaRPY_CNT: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaRPY_CNT'
      Size = 10
      Calculated = True
    end
    object CDSetSCHCaPY_DTE: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaPY_DTE'
      Calculated = True
    end
    object CDSetSCHPY_DTE: TStringField
      FieldName = 'PY_DTE'
      Size = 10
    end
    object CDSetSCHPRINCP: TBCDField
      FieldName = 'PRINCP'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetSCHF_PRINCP: TBCDField
      FieldName = 'F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetSCHRPY_PRINCP: TBCDField
      FieldName = 'RPY_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetSCHRPY_F_PRINCP: TBCDField
      FieldName = 'RPY_F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetSCHIJA: TBCDField
      FieldName = 'IJA'
      Precision = 32
      Size = 2
    end
    object CDSetSCHF_IJA: TBCDField
      FieldName = 'F_IJA'
      Precision = 32
      Size = 2
    end
    object CDSetSCHRPY_CNT: TBCDField
      FieldName = 'RPY_CNT'
      Precision = 5
      Size = 1
    end
  end
  object CDSetRate: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      '    select SUM(IJA)     TOT_IJA,'
      '           SUM(F_IJA)   TOT_F_IJA,'
      
        '           SUM(IJA)   - SUM(CASE RPY_CNT WHEN 1 THEN 0 ELSE (CAS' +
        'E SIGN(RPY_CNT - 0) WHEN 1 THEN 0 ELSE IJA   END) END)  CUR_IJA,'
      
        '           SUM(F_IJA) - SUM(CASE RPY_CNT WHEN 1 THEN 0 ELSE (CAS' +
        'E SIGN(RPY_CNT - 0) WHEN 1 THEN 0 ELSE F_IJA END) END)  CUR_F_IJ' +
        'A'
      '      from GCLERPLT'
      '     where LEASE_MGTNO = '#39'0'#39)
    Left = 21
    Top = 298
    object CDSetRateTOT_IJA: TBCDField
      FieldName = 'TOT_IJA'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetRateTOT_F_IJA: TBCDField
      FieldName = 'TOT_F_IJA'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetRateCUR_IJA: TBCDField
      FieldName = 'CUR_IJA'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetRateCUR_F_IJA: TBCDField
      FieldName = 'CUR_F_IJA'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
end
