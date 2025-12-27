object GC7110SM: TGC7110SM
  Left = 155
  Top = 239
  Width = 1056
  Height = 623
  Caption = #48520#50857#52376#48516#44288#47532'('#44288#47532#48512#49436#50857') (GC7110SM)'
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
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1040
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label3: TLabel
      Left = 417
      Top = 17
      Width = 96
      Height = 12
      Caption = #52376#48516#51068#51088#51068#44292' SET'
    end
    object Label4: TLabel
      Left = 159
      Top = 17
      Width = 52
      Height = 12
      Caption = #44288#47532#48512#49436
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label7: TLabel
      Left = 24
      Top = 17
      Width = 52
      Height = 12
      Caption = #54924#44228#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ed_dept: TEdit
      Left = 216
      Top = 13
      Width = 57
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnExit = ed_deptExit
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 275
      Top = 13
      Width = 118
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DS_DEPT
      TabOrder = 1
      OnClick = DBLCBoxCUFAClick
      OnKeyPress = EnterKeyPress
    end
    object BitBtnPri: TBitBtn
      Left = 675
      Top = 9
      Width = 155
      Height = 30
      Caption = #54224#44592'/'#47588#44033#51312#49436#52636#47141
      TabOrder = 2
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
    object BitBtnSel: TBitBtn
      Left = 831
      Top = 9
      Width = 90
      Height = 30
      Caption = #51312#54924
      ParentShowHint = False
      ShowHint = False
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
    object BitBtnEnd: TBitBtn
      Left = 922
      Top = 9
      Width = 90
      Height = 30
      Caption = #51333#47308
      TabOrder = 4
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
    object med_mdte: TMaskEdit
      Left = 519
      Top = 13
      Width = 79
      Height = 20
      EditMask = '!####/##/##;1;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 5
      Text = '    -  -  '
      OnChange = med_mdteChange
    end
    object DTP1: TDateTimePicker
      Left = 599
      Top = 13
      Width = 21
      Height = 20
      Date = 36446.803543981480000000
      Time = 36446.803543981480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnChange = DTP1Change
    end
    object BitBtn1: TBitBtn
      Left = 624
      Top = 11
      Width = 25
      Height = 25
      TabOrder = 7
      Visible = False
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
        000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
        00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
        F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
        0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
        FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
        FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
        0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
        00333377737FFFFF773333303300000003333337337777777333}
      NumGlyphs = 2
    end
    object st_fisyr: TEdit
      Left = 81
      Top = 13
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      Text = '2004'
    end
    object UpDown2: TUpDown
      Left = 122
      Top = 13
      Width = 15
      Height = 20
      Associate = st_fisyr
      Min = 1900
      Max = 2100
      Position = 2004
      TabOrder = 9
      Thousands = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 48
    Width = 1040
    Height = 537
    Align = alClient
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 1038
      Height = 535
      ActivePage = TabSheet3
      Align = alClient
      TabOrder = 0
      OnChange = PageControl1Change
      object TabSheet1: TTabSheet
        Caption = #48520#50857#52376#48516#46321#47197
        object DBGrid3: TDBGrid
          Left = 0
          Top = 0
          Width = 1030
          Height = 459
          Align = alClient
          DataSource = DS1
          FixedColor = 11184727
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          PopupMenu = PopupMenu1
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = DBGrid3ColExit
          OnEditButtonClick = DBGrid3EditButtonClick
          OnKeyDown = DBGrid3KeyDown
          OnTitleClick = DBGrid3TitleClick
          Columns = <
            item
              Alignment = taCenter
              ButtonStyle = cbsEllipsis
              Expanded = False
              FieldName = 'MGTNO'
              Title.Alignment = taCenter
              Title.Caption = #44288#47532#48264#54840
              Width = 82
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'SEQNO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #48264#54840
              Width = 34
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'MODEL_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Width = 158
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'SZ'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44508#44201
              Width = 81
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'lu_deptnm'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49324#50857#48512#49436#47749
              Width = 79
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'ACQ_DTE'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #52712#46301#51068#51088
              Width = 85
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ACQ_PRC'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #52712#46301#44032#50529
              Width = 110
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ca_remain'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51092#51316#44032#50529
              Width = 70
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ENDUYR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45380#49688
              Width = 36
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEAL_DTE'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#51068#51088
              Width = 83
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'lu_ctnt'
              Title.Alignment = taCenter
              Title.Caption = #45236#50669
              Width = 51
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEAL_MONY'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#44552#50529
              Width = 100
              Visible = True
            end>
        end
        object Panel6: TPanel
          Left = 0
          Top = 459
          Width = 1030
          Height = 49
          Align = alBottom
          BevelOuter = bvNone
          BorderWidth = 8
          TabOrder = 1
          object BitBtnNew: TBitBtn
            Left = 547
            Top = 10
            Width = 90
            Height = 30
            Caption = 'Clear'
            TabOrder = 0
            OnClick = BitBtnNewClick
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
          object BitBtnSav1: TBitBtn
            Left = 729
            Top = 10
            Width = 90
            Height = 30
            Caption = #52376#48516
            TabOrder = 1
            OnClick = BitBtnSav1Click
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
          object BitbtnCal1: TBitBtn
            Left = 820
            Top = 10
            Width = 182
            Height = 30
            Caption = #52376#48516#50696#51221#51088#49328#51204#52404#52712#49548
            TabOrder = 2
            OnClick = BitbtnCal1Click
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
          object BitBtnPSve1: TBitBtn
            Left = 638
            Top = 10
            Width = 90
            Height = 30
            Caption = #52376#48516#50696#51221
            TabOrder = 3
            OnClick = BitBtnPSve1Click
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
              000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
              00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
              F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
              0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
              FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
              FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
              0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
              00333377737FFFFF773333303300000003333337337777777333}
            NumGlyphs = 2
          end
          object DBNavigator2: TDBNavigator
            Left = 8
            Top = 8
            Width = 308
            Height = 33
            DataSource = DS1
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
            Align = alLeft
            TabOrder = 4
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = #49324#50857#48512#49436' '#52376#48516#50836#52397' '#49849#51064
        ImageIndex = 1
        object DBGrid2: TDBGrid
          Left = 0
          Top = 0
          Width = 217
          Height = 458
          Align = alLeft
          DataSource = DS_D
          FixedColor = 11184727
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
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
              FieldName = 'ASSET_OPER_DEPT'
              Title.Alignment = taCenter
              Title.Caption = #48512#49436#53076#46300
              Width = 62
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DEPT_NM'
              Title.Alignment = taCenter
              Title.Caption = #48512#49436#47749
              Width = 112
              Visible = True
            end>
        end
        object DBGrid1: TDBGrid
          Left = 217
          Top = 0
          Width = 813
          Height = 458
          Align = alClient
          Color = clWhite
          DataSource = DS2
          FixedColor = 11184727
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 1
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = DBGrid1ColExit
          OnDrawColumnCell = DBGrid1DrawColumnCell
          OnKeyPress = EnterKeyPress
          OnTitleClick = DBGrid1TitleClick
          Columns = <
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'MGTNO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44288#47532#48264#54840
              Width = 69
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'MODEL_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'SZ'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44508#44201
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ACQ_DTE'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #52712#46301#51068#51088
              Width = 79
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ACQ_PRC'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #52712#46301#44032#50529
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ca_remain'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51092#51316#44032#50529
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'ENDUYR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45236#50857#45380#49688
              Width = 63
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEAL_DTE'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#51068#51088
              Width = 85
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'lu_ctnt'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#45236#50669
              Width = 62
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEAL_MONY'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#44552#50529
              Width = 80
              Visible = True
            end>
        end
        object Panel3: TPanel
          Left = 0
          Top = 458
          Width = 1030
          Height = 50
          Align = alBottom
          BevelOuter = bvNone
          BorderWidth = 8
          TabOrder = 2
          object DBNavigator1: TDBNavigator
            Left = 8
            Top = 8
            Width = 308
            Height = 34
            DataSource = DS2
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
            Align = alLeft
            TabOrder = 0
          end
          object BitBtnPSve2: TBitBtn
            Left = 614
            Top = 11
            Width = 90
            Height = 30
            Caption = #52376#48516#50696#51221
            TabOrder = 1
            Visible = False
            OnClick = BitBtnPSve2Click
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
              000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
              00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
              F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
              0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
              FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
              FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
              0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
              00333377737FFFFF773333303300000003333337337777777333}
            NumGlyphs = 2
          end
          object BitBtnSve2: TBitBtn
            Left = 705
            Top = 11
            Width = 90
            Height = 30
            Caption = #52376#48516
            TabOrder = 2
            OnClick = BitBtnSve2Click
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
          object BitBtnCal2: TBitBtn
            Left = 796
            Top = 11
            Width = 205
            Height = 30
            Caption = #49324#50857#48512#49436' '#52376#48516#50836#52397' '#51204#52404#52712#49548
            TabOrder = 3
            OnClick = BitBtnCal2Click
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
        end
      end
      object TabSheet3: TTabSheet
        Caption = #48520#50857#52376#48516#51312#54924'('#49688#51221')'
        ImageIndex = 2
        object DBGrid4: TDBGrid
          Left = 0
          Top = 44
          Width = 1030
          Height = 414
          Align = alClient
          DataSource = DS3
          FixedColor = 11184727
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = DBGrid4ColExit
          OnKeyPress = DBGrid4KeyPress
          OnTitleClick = DBGrid4TitleClick
          Columns = <
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'MGTNO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44288#47532#48264#54840
              Width = 80
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'SEQNO'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #48264#54840
              Width = 40
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'MODEL_NM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Width = 151
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'SZ'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #44508#44201
              Width = 118
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'lu_deptnm'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #49324#50857#48512#49436#47749
              Width = 90
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'ACQ_DTE'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #52712#46301#51068#51088
              Width = 85
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ACQ_PRC'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #52712#46301#44552#50529
              Visible = True
            end
            item
              Color = 15263976
              Expanded = False
              FieldName = 'ca_remain'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #51092#51316#44032#50529
              Width = 86
              Visible = True
            end
            item
              Alignment = taCenter
              Color = 15263976
              Expanded = False
              FieldName = 'ENDUYR'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.Caption = #45380#49688
              Width = 36
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEAL_DTE'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#51068#51088
              Width = 80
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              DropDownRows = 10
              Expanded = False
              FieldName = 'lu_ctnt'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#45236#50669
              Width = 61
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEAL_MONY'
              Title.Alignment = taCenter
              Title.Caption = #52376#48516#44552#50529
              Width = 69
              Visible = True
            end>
        end
        object Panel4: TPanel
          Left = 0
          Top = 458
          Width = 1030
          Height = 50
          Align = alBottom
          BevelOuter = bvNone
          BorderWidth = 8
          TabOrder = 1
          object BitBtnSve3: TBitBtn
            Left = 794
            Top = 11
            Width = 90
            Height = 30
            Caption = #51200#51109
            TabOrder = 0
            OnClick = BitBtnSve3Click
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
          object BitBtnCal3: TBitBtn
            Left = 886
            Top = 11
            Width = 115
            Height = 30
            Caption = #52376#48516#51204#52404#52712#49548
            TabOrder = 1
            OnClick = BitBtnCal3Click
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
          object DBNavigator3: TDBNavigator
            Left = 8
            Top = 8
            Width = 308
            Height = 34
            DataSource = DS3
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbCancel]
            Align = alLeft
            TabOrder = 2
          end
        end
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 1030
          Height = 44
          Align = alTop
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 2
          object Label1: TLabel
            Left = 9
            Top = 16
            Width = 48
            Height = 12
            Caption = #52376#48516#51068#51088
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 151
            Top = 15
            Width = 6
            Height = 12
            Caption = '~'
          end
          object Label5: TLabel
            Left = 346
            Top = 16
            Width = 48
            Height = 12
            Caption = #51221#47148#49692#49436
          end
          object rg1: TRadioGroup
            Left = 400
            Top = 2
            Width = 560
            Height = 36
            Columns = 4
            ItemIndex = 0
            Items.Strings = (
              #52376#48516#51068'/'#44288#47532#48264#54840'       '
              #44288#47532#48264#54840
              #49324#50857#48512#49436'/'#44288#47532#48264#54840
              #54408#47749'/'#44508#44201)
            TabOrder = 0
          end
          object dtp_f: TDateTimePicker
            Left = 62
            Top = 12
            Width = 87
            Height = 20
            Date = 36452.419035069450000000
            Time = 36452.419035069450000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 1
          end
          object dtp_t: TDateTimePicker
            Left = 162
            Top = 12
            Width = 87
            Height = 20
            Date = 36452.419270949070000000
            Time = 36452.419270949070000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 2
          end
          object bbtnDateSelector: TBitBtn
            Left = 251
            Top = 12
            Width = 20
            Height = 20
            Hint = '   getSearchDateRange(dtp_f, dtp_t);'
            Caption = #9679#9679#9679
            Font.Charset = HANGEUL_CHARSET
            Font.Color = 4227327
            Font.Height = -4
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnClick = bbtnDateSelectorClick
          end
        end
      end
    end
  end
  object DS9: TDataSource
    DataSet = CDSet9
    Left = 117
    Top = 321
  end
  object DS_D: TDataSource
    DataSet = CDSET_D
    OnDataChange = DS_DDataChange
    Left = 117
    Top = 288
  end
  object DS2: TDataSource
    DataSet = CDSET2
    Left = 117
    Top = 208
  end
  object DS1: TDataSource
    DataSet = CDSET1
    Left = 117
    Top = 176
  end
  object DS3: TDataSource
    DataSet = CDSET3
    Left = 117
    Top = 250
  end
  object PopupMenu1: TPopupMenu
    Left = 77
    Top = 408
    object N1: TMenuItem
      Caption = #44536#47532#46300#47196' '#51088#47308#51204#49569
      OnClick = N1Click
    end
  end
  object CDSET_CTNT: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 77
    Top = 360
  end
  object CDSET2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterInsert = CDSET2AfterInsert
    BeforeDelete = CDSET2BeforeDelete
    OnCalcFields = CDSET2CalcFields
    Parameters = <>
    Left = 77
    Top = 208
    object CDSET2ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET2lu_ctnt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_ctnt'
      LookupDataSet = CDSET_CTNT
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEAL_CTNT_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSET2MGTNO: TStringField
      DisplayWidth = 9
      FieldName = 'MGTNO'
    end
    object CDSET2SEQNO: TIntegerField
      DisplayWidth = 4
      FieldName = 'SEQNO'
    end
    object CDSET2ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSET2MODEL_NM: TStringField
      DisplayWidth = 16
      FieldName = 'MODEL_NM'
    end
    object CDSET2SZ: TStringField
      DisplayWidth = 8
      FieldName = 'SZ'
    end
    object CDSET2UNT: TStringField
      DisplayWidth = 5
      FieldName = 'UNT'
    end
    object CDSET2ACQ_DTE: TStringField
      DisplayWidth = 10
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSET2ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET2DEAL_RQ_DTE: TStringField
      DisplayWidth = 12
      FieldName = 'DEAL_RQ_DTE'
    end
    object CDSET2DEAL_YN1: TStringField
      DisplayWidth = 5
      FieldName = 'DEAL_YN1'
    end
    object CDSET2DEAL_YN2: TStringField
      DisplayWidth = 5
      FieldName = 'DEAL_YN2'
    end
    object CDSET2DEAL_YN3: TStringField
      DisplayWidth = 5
      FieldName = 'DEAL_YN3'
    end
    object CDSET2DEAL_DTE: TStringField
      DisplayWidth = 13
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;'
    end
    object CDSET2DEAL_MONY: TFloatField
      DisplayWidth = 13
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSET2DEAL_CTNT_CD: TStringField
      DisplayWidth = 10
      FieldName = 'DEAL_CTNT_CD'
      OnChange = CDSET2DEAL_CTNT_CDChange
    end
    object CDSET2REMAINDER: TFloatField
      FieldName = 'REMAINDER'
      DisplayFormat = '#,##0'
    end
    object CDSET2ASSET_OPER_DEPT: TStringField
      DisplayWidth = 4
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET2PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
    end
    object CDSET2DPRC01: TFloatField
      FieldName = 'DPRC01'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC02: TFloatField
      FieldName = 'DPRC02'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC03: TFloatField
      FieldName = 'DPRC03'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC04: TFloatField
      FieldName = 'DPRC04'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC05: TFloatField
      FieldName = 'DPRC05'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC06: TFloatField
      FieldName = 'DPRC06'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC07: TFloatField
      FieldName = 'DPRC07'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC08: TFloatField
      FieldName = 'DPRC08'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC09: TFloatField
      FieldName = 'DPRC09'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC10: TFloatField
      FieldName = 'DPRC10'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC11: TFloatField
      FieldName = 'DPRC11'
      DisplayFormat = '#,##0'
    end
    object CDSET2DPRC12: TFloatField
      FieldName = 'DPRC12'
      DisplayFormat = '#,##0'
    end
    object CDSET2ENDUYR: TIntegerField
      FieldName = 'ENDUYR'
    end
  end
  object CDSET2_1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 117
    Top = 368
  end
  object CDSET3: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterInsert = CDSET3AfterInsert
    BeforeDelete = CDSET3BeforeDelete
    OnCalcFields = CDSET3CalcFields
    Parameters = <>
    Left = 77
    Top = 248
    object CDSET3MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET3SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSET3MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
    end
    object CDSET3SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSET3ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '9999-99-99;0;'
    end
    object CDSET3ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET3ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSET3ASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
    end
    object CDSET3ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET3DEAL_YN1: TStringField
      FieldName = 'DEAL_YN1'
    end
    object CDSET3DEAL_YN2: TStringField
      FieldName = 'DEAL_YN2'
    end
    object CDSET3DEAL_YN3: TStringField
      FieldName = 'DEAL_YN3'
    end
    object CDSET3DEAL_DTE: TStringField
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;'
    end
    object CDSET3DEAL_CTNT_CD: TStringField
      FieldName = 'DEAL_CTNT_CD'
      OnChange = CDSET3DEAL_CTNT_CDChange
    end
    object CDSET3PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
    end
    object CDSET3DPRC01: TFloatField
      FieldName = 'DPRC01'
    end
    object CDSET3DPRC02: TFloatField
      FieldName = 'DPRC02'
    end
    object CDSET3DPRC03: TFloatField
      FieldName = 'DPRC03'
    end
    object CDSET3DPRC04: TFloatField
      FieldName = 'DPRC04'
    end
    object CDSET3DPRC05: TFloatField
      FieldName = 'DPRC05'
    end
    object CDSET3DPRC06: TFloatField
      FieldName = 'DPRC06'
    end
    object CDSET3DPRC07: TFloatField
      FieldName = 'DPRC07'
    end
    object CDSET3DPRC08: TFloatField
      FieldName = 'DPRC08'
    end
    object CDSET3DPRC09: TFloatField
      FieldName = 'DPRC09'
    end
    object CDSET3DPRC10: TFloatField
      FieldName = 'DPRC10'
    end
    object CDSET3DPRC11: TFloatField
      FieldName = 'DPRC11'
    end
    object CDSET3DPRC12: TFloatField
      FieldName = 'DPRC12'
    end
    object CDSET3lu_ctnt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_ctnt'
      LookupDataSet = CDSET_CTNT
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEAL_CTNT_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSET3ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET3lu_deptnm: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_deptnm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_OPER_DEPT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET3UNT: TStringField
      FieldName = 'UNT'
    end
    object CDSET3QTY: TStringField
      FieldName = 'QTY'
    end
    object CDSET3REMAIN: TFloatField
      FieldName = 'REMAIN'
    end
    object CDSET3SSUM: TFloatField
      FieldName = 'SSUM'
    end
    object CDSET3BENEFIT: TFloatField
      FieldName = 'BENEFIT'
    end
    object CDSET3DEAL_MONY: TFloatField
      FieldName = 'DEAL_MONY'
    end
    object CDSET3ENDUYR: TIntegerField
      FieldName = 'ENDUYR'
    end
  end
  object CDSet9: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 77
    Top = 316
    object CDSet9ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      Calculated = True
    end
    object CDSet9MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSet9SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet9MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
    end
    object CDSet9SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSet9ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
    end
    object CDSet9ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
    end
    object CDSet9ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet9ASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
    end
    object CDSet9ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSet9DEAL_YN1: TStringField
      FieldName = 'DEAL_YN1'
    end
    object CDSet9DEAL_YN2: TStringField
      FieldName = 'DEAL_YN2'
    end
    object CDSet9DEAL_YN3: TStringField
      FieldName = 'DEAL_YN3'
    end
    object CDSet9DEAL_DTE: TStringField
      FieldName = 'DEAL_DTE'
    end
    object CDSet9DEAL_CTNT_CD: TStringField
      FieldName = 'DEAL_CTNT_CD'
    end
    object CDSet9PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
    end
    object CDSet9DPRC01: TFloatField
      FieldName = 'DPRC01'
    end
    object CDSet9DPRC02: TFloatField
      FieldName = 'DPRC02'
    end
    object CDSet9DPRC03: TFloatField
      FieldName = 'DPRC03'
    end
    object CDSet9DPRC04: TFloatField
      FieldName = 'DPRC04'
    end
    object CDSet9DPRC05: TFloatField
      FieldName = 'DPRC05'
    end
    object CDSet9DPRC06: TFloatField
      FieldName = 'DPRC06'
    end
    object CDSet9DPRC07: TFloatField
      FieldName = 'DPRC07'
    end
    object CDSet9DPRC08: TFloatField
      FieldName = 'DPRC08'
    end
    object CDSet9DPRC09: TFloatField
      FieldName = 'DPRC09'
    end
    object CDSet9DPRC10: TFloatField
      FieldName = 'DPRC10'
    end
    object CDSet9DPRC11: TFloatField
      FieldName = 'DPRC11'
    end
    object CDSet9DPRC12: TFloatField
      FieldName = 'DPRC12'
    end
    object CDSet9DEAL_MONY: TFloatField
      FieldName = 'DEAL_MONY'
    end
    object CDSet9ENDUYR: TIntegerField
      FieldName = 'ENDUYR'
    end
  end
  object CDSET1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    BeforePost = CDSET1MoveChk
    BeforeDelete = CDSET1BeforeDelete
    AfterScroll = CDSET1AfterScroll
    OnCalcFields = CDSET2CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT  A.MGTNO            MGTNO,            '
      '        A.SEQNO            SEQNO,            '
      '        A.ACCT_CD          ACCT_CD,'
      '        A.MODEL_NM         MODEL_NM,'
      '        A.SZ               SZ,'#9'         '
      '        A.UNT              UNT,              '
      '        '#39'1'#39'              QTY,              '
      '        A.ACQ_DTE          ACQ_DTE,'#9'         '
      '        A.ACQ_PRC          ACQ_PRC,          '
      '        B.ASSET_OPER_DEPT  ASSET_OPER_DEPT,  '
      '        B.ASSET_USE_DEPT   ASSET_USE_DEPT,   '
      '        B.ENDUYR           ENDUYR,           '
      '        D.DEPT_NM          DEPT_NM,          '
      '        A.DEAL_YN1         DEAL_YN1,         '
      '        A.DEAL_YN2         DEAL_YN2,         '
      '        A.DEAL_YN3         DEAL_YN3,         '
      '        A.DEAL_DTE         DEAL_DTE,         '
      '        A.DEAL_MONY        DEAL_MONY,        '
      '        '#39'1'#39'              DEAL_CTNT_CD,     '
      '        C.PRE_DPRC_SUM     PRE_DPRC_SUM,     '
      '        C.DPRC01           DPRC01,           '
      '        C.DPRC02           DPRC02,           '
      '        C.DPRC03           DPRC03,           '
      '        C.DPRC04           DPRC04,           '
      '        C.DPRC05           DPRC05,           '
      '        C.DPRC06           DPRC06,           '
      '        C.DPRC07           DPRC07,           '
      '        C.DPRC08           DPRC08,           '
      '        C.DPRC09           DPRC09,           '
      '        C.DPRC10           DPRC10,           '
      '        C.DPRC11           DPRC11,           '
      '        C.DPRC12           DPRC12,           '
      '        0.0                REMAIN,           '
      '        0.0                SSUM,             '
      '        0.0                BENEFIT           '
      '   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, CCDEPART D '
      '  WHERE A.MGTNO = B.MGTNO                              '
      '    AND A.MGTNO *= C.MGTNO                             '
      '    AND A.SEQNO *= C.SEQNO                             '
      '    AND B.ASSET_USE_DEPT *= D.DEPT_CD                  '
      '    AND A.DEAL_YN3 = '#39'N'#39'                      '
      '    AND C.FIS_YR   = '#39'2004'#39'                         '
      
        '    AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_U' +
        'NT = '#39'BE'#39') '
      '    ORDER BY  A.MGTNO, C.SEQNO')
    Left = 77
    Top = 176
    object CDSET1MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSET1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSET1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSET1MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSET1SZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSET1UNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSET1QTY: TStringField
      FieldName = 'QTY'
      Size = 1
    end
    object CDSET1ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;_'
      Size = 10
    end
    object CDSET1ACQ_PRC: TBCDField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSET1ASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
      Size = 5
    end
    object CDSET1ENDUYR: TIntegerField
      FieldName = 'ENDUYR'
    end
    object CDSET1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSET1DEAL_YN1: TStringField
      FieldName = 'DEAL_YN1'
      Size = 1
    end
    object CDSET1DEAL_YN2: TStringField
      FieldName = 'DEAL_YN2'
      Size = 1
    end
    object CDSET1DEAL_YN3: TStringField
      FieldName = 'DEAL_YN3'
      Size = 1
    end
    object CDSET1DEAL_DTE: TStringField
      Alignment = taCenter
      FieldName = 'DEAL_DTE'
      EditMask = '####/##/##;0;_'
      Size = 10
    end
    object CDSET1DEAL_MONY: TBCDField
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DEAL_CTNT_CD: TStringField
      FieldName = 'DEAL_CTNT_CD'
      OnChange = CDSET1DEAL_CTNT_CDChange
      Size = 1
    end
    object CDSET1PRE_DPRC_SUM: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC01: TBCDField
      FieldName = 'DPRC01'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC02: TBCDField
      FieldName = 'DPRC02'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC03: TBCDField
      FieldName = 'DPRC03'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC04: TBCDField
      FieldName = 'DPRC04'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC05: TBCDField
      FieldName = 'DPRC05'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC06: TBCDField
      FieldName = 'DPRC06'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC07: TBCDField
      FieldName = 'DPRC07'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC08: TBCDField
      FieldName = 'DPRC08'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC09: TBCDField
      FieldName = 'DPRC09'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC10: TBCDField
      FieldName = 'DPRC10'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC11: TBCDField
      FieldName = 'DPRC11'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1DPRC12: TBCDField
      FieldName = 'DPRC12'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSET1REMAIN: TBCDField
      FieldName = 'REMAIN'
      DisplayFormat = '#,##0'
      Precision = 2
      Size = 1
    end
    object CDSET1SSUM: TBCDField
      FieldName = 'SSUM'
      Precision = 2
      Size = 1
    end
    object CDSET1BENEFIT: TBCDField
      FieldName = 'BENEFIT'
      Precision = 2
      Size = 1
    end
    object CDSET1lu_deptnm: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_deptnm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_OPER_DEPT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET1lu_ctnt: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_ctnt'
      LookupDataSet = CDSET_CTNT
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEAL_CTNT_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSET1ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object CDSET_D: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT  DISTINCT B.ASSET_OPER_DEPT ASSET_OPER_DEPT,  C.DEPT_NM D' +
        'EPT_NM'
      '   FROM GCFXASDT A, GCFXASTT B, CCDEPART C'
      ' WHERE B.ASSET_OPER_DEPT *=  C.DEPT_CD'
      '   AND A.MGTNO            =  B.MGTNO'
      '   AND A.DEAL_YN2         =  '#39'N'#39
      
        '   AND A.ACCT_CD          IN (SELECT ACCT_CD FROM GCFXMGDT  WHER' +
        'E COST_UNT = '#39'AC'#39')')
    Left = 77
    Top = 288
    object CDSET_DASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSET_DDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
  end
end
