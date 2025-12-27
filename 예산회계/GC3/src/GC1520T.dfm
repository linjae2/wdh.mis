object GC1520S: TGC1520S
  Left = 57
  Top = 111
  BorderStyle = bsNone
  Caption = 'GC1520S  '#44553#50668' '#51088#46041#44208#51032#44288#47532
  ClientHeight = 578
  ClientWidth = 981
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 981
    Height = 41
    Align = alTop
    Caption = '  '
    TabOrder = 0
    object Label7: TLabel
      Left = 694
      Top = 14
      Width = 48
      Height = 12
      Caption = #49888#52397#48512#49436
      Visible = False
    end
    object Label1: TLabel
      Left = 11
      Top = 14
      Width = 72
      Height = 12
      Caption = #44553#50668#51221#49328#51068#51088
    end
    object Label2: TLabel
      Left = 232
      Top = 14
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object Label9: TLabel
      Left = 516
      Top = 14
      Width = 24
      Height = 12
      Caption = #51649#51333
      WordWrap = True
    end
    object dtp_PyDt: TDateTimePicker
      Left = 98
      Top = 10
      Width = 103
      Height = 20
      Date = 36474.879042361110000000
      Time = 36474.879042361110000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_PyDtChange
    end
    object ed_hospi: TEdit
      Left = 276
      Top = 10
      Width = 27
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 1
      OnChange = ed_hospiChange
    end
    object dblcombx_hospi: TDBLookupComboBox
      Left = 303
      Top = 10
      Width = 178
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS18
      TabOrder = 2
      OnClick = dblcombx_hospiClick
    end
    object combx_JobType: TComboBox
      Left = 547
      Top = 10
      Width = 113
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 3
      Items.Strings = (
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
    end
    object DBLCBoxCU1: TDBLookupComboBox
      Left = 748
      Top = 10
      Width = 83
      Height = 20
      DropDownRows = 0
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      ReadOnly = True
      TabOrder = 4
      Visible = False
    end
    object bbt_select: TBitBtn
      Left = 887
      Top = 5
      Width = 85
      Height = 30
      Caption = #51312#54924'(&F)'
      TabOrder = 5
      OnClick = bbt_SelectClick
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
    object bbtnDateSelector: TBitBtn
      Left = 201
      Top = 10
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
      TabOrder = 6
      OnClick = bbtnDateSelectorClick
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 41
    Width = 981
    Height = 496
    ActivePage = ts_PayList
    Align = alClient
    TabOrder = 1
    object ts_PayList: TTabSheet
      Caption = #44553#50668#51221#49328#45236#50669
      object DBGrid1: TDBGrid
        Left = 0
        Top = 0
        Width = 973
        Height = 438
        Align = alClient
        DataSource = DS_Pay
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Alignment = taCenter
            Color = 14342874
            Expanded = False
            FieldName = 'HOSPI'
            Title.Alignment = taCenter
            Visible = True
          end
          item
            Alignment = taCenter
            Color = 14342874
            Expanded = False
            FieldName = 'PART'
            Title.Alignment = taCenter
            Width = 63
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'ACCT_CD'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 56
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'LuAcct_cd'
            Title.Alignment = taCenter
            Width = 160
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'TITLE'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #51201#50836
            Width = 309
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'INWON'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44553#50668#51221#49328#50529
            Visible = False
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'PY_AMT'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #44553#50668#51221#49328#44552#50529
            Width = 139
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AC_AMT'
            Title.Alignment = taCenter
            Title.Caption = #54924#44228#52376#47532#44552#50529
            Width = 134
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CD_YN'
            Title.Caption = #52264#45824#44396#48516
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'DD_ACCT'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Visible = False
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'DD_ROW'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'LuDD_Acct'
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'DD_AMT'
            Title.Alignment = taCenter
            Title.Caption = #52264#48320#44552#50529
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'CC_ACCT'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Visible = False
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'CC_ROW'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'LuCC_Acct'
            Title.Alignment = taCenter
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'CC_AMT'
            Title.Alignment = taCenter
            Title.Caption = #45824#48320#44552#50529
            Visible = False
          end>
      end
      object Panel3: TPanel
        Left = 0
        Top = 438
        Width = 973
        Height = 31
        Align = alBottom
        BevelOuter = bvNone
        Caption = '    '
        TabOrder = 1
        object Label5: TLabel
          Left = 269
          Top = 10
          Width = 52
          Height = 12
          Caption = #44553#50668#51221#49328
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 708
          Top = 10
          Width = 52
          Height = 12
          Caption = #48372#53685#50696#44552
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 16
          Top = 10
          Width = 52
          Height = 12
          Caption = #54924#44228#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sttxt_totInWon: TStaticText
          Left = 335
          Top = 7
          Width = 85
          Height = 19
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object sttxt_CheckAmt: TStaticText
          Left = 772
          Top = 7
          Width = 180
          Height = 19
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object dtp_FisDte: TDateTimePicker
          Left = 79
          Top = 6
          Width = 102
          Height = 20
          Date = 36474.879042361110000000
          Time = 36474.879042361110000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
        end
        object sttxt_totPyAmt: TStaticText
          Left = 422
          Top = 7
          Width = 180
          Height = 19
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object sttxt_CheckRow: TStaticText
          Left = 906
          Top = 7
          Width = 50
          Height = 19
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 4
          Visible = False
        end
      end
    end
    object ts_TrsList: TTabSheet
      Caption = #48516#44060#45236#50669
      ImageIndex = 1
      object DBGrid2: TDBGrid
        Left = 0
        Top = 23
        Width = 973
        Height = 417
        Align = alClient
        DataSource = DS1
        DragCursor = crDefault
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'CaRowNo'
            Title.Alignment = taCenter
            Width = 28
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuHOSPI'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49324#50629#51109
            Width = 104
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 48
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuACCT_CD'
            Title.Alignment = taCenter
            Width = 138
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TITLE'
            Title.Alignment = taCenter
            Title.Caption = #54408#47749
            Width = 253
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'D_MONY'
            Title.Alignment = taCenter
            Title.Caption = #52264#48320#44552#50529
            Width = 151
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_MONY'
            Title.Alignment = taCenter
            Title.Caption = #45824#48320#44552#50529
            Width = 149
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuSAC'
            Title.Alignment = taCenter
            Width = 62
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 0
        Top = 440
        Width = 973
        Height = 29
        Align = alBottom
        Caption = '   '
        TabOrder = 1
        object Label3: TLabel
          Left = 520
          Top = 8
          Width = 52
          Height = 12
          Caption = #54633#44228#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label29: TLabel
          Left = 42
          Top = 8
          Width = 52
          Height = 12
          Caption = #46321#47197#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object PnlD_MONY: TPanel
          Left = 584
          Top = 5
          Width = 153
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object PnlC_MONY: TPanel
          Left = 737
          Top = 5
          Width = 153
          Height = 21
          Alignment = taRightJustify
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object sttxt_regdte: TPanel
          Left = 106
          Top = 5
          Width = 112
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
      end
      object pn_SlpNo: TPanel
        Left = 0
        Top = 0
        Width = 973
        Height = 23
        Align = alTop
        BorderWidth = 4
        Caption = #51204' '#54364' '#48264' '#54840' ->'
        Color = 14343645
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        Visible = False
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 537
    Width = 981
    Height = 41
    Align = alBottom
    Caption = '   '
    TabOrder = 2
    object bbt_trs: TBitBtn
      Left = 692
      Top = 6
      Width = 85
      Height = 30
      Hint = #44553#50668#45236#50669#51012' '#44208#51032#49436#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_trsClick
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
    object bbt_Delete: TBitBtn
      Left = 778
      Top = 6
      Width = 108
      Height = 30
      Cursor = crHandPoint
      Hint = #44553#50668#44208#51032#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #51204#54364#49325#51228'(&D)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_DeleteClick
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
    object bbt_exit: TBitBtn
      Left = 887
      Top = 6
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      TabOrder = 2
      OnClick = bbt_exitClick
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
    object BitBtn1: TBitBtn
      Left = 98
      Top = 6
      Width = 106
      Height = 30
      Caption = #50641#49472#51200#51109
      TabOrder = 3
      OnClick = BitBtn1Click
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
    object BitBtnPri: TBitBtn
      Left = 12
      Top = 6
      Width = 85
      Height = 30
      Hint = #44208#51032#49436#47484' '#45233#51109#51004#47196' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
  end
  object Panel5: TPanel
    Left = 199
    Top = 30
    Width = 250
    Height = 207
    BevelInner = bvLowered
    BorderWidth = 8
    TabOrder = 3
    Visible = False
    object DBGrid3: TDBGrid
      Left = 10
      Top = 40
      Width = 230
      Height = 157
      Align = alClient
      BorderStyle = bsNone
      DataSource = DataSource1
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGrid3DblClick
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'PY_DT'
          Title.Alignment = taCenter
          Width = 74
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'JOBTYPE1_NM'
          Title.Alignment = taCenter
          Width = 77
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'HOSPI'
          Title.Alignment = taCenter
          Width = 42
          Visible = True
        end>
    end
    object Panel6: TPanel
      Left = 10
      Top = 10
      Width = 230
      Height = 30
      Align = alTop
      Caption = #9664'                          '#9654
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 33023
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object SpeedButton1: TSpeedButton
        Tag = -1
        Left = 9
        Top = 4
        Width = 65
        Height = 22
        Caption = #9665' '#51060#51204
        Flat = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 23479
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        OnClick = PayDateReload
      end
      object SpeedButton2: TSpeedButton
        Tag = 1
        Left = 155
        Top = 4
        Width = 65
        Height = 22
        Caption = #45796#51020' '#9655
        Flat = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 23479
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        OnClick = PayDateReload
      end
    end
  end
  object DS_Pay: TDataSource
    DataSet = CDSetPay
    Left = 108
    Top = 153
  end
  object DS1: TDataSource
    DataSet = CDSetTrs
    Left = 121
    Top = 224
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 28
    Top = 293
  end
  object CDSetPay: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSetPayAfterOpen
    AfterClose = CDSetPayAfterClose
    BeforeInsert = CDSetPayBeforeInsert
    BeforePost = CDSetPayBeforePost
    OnCalcFields = CDSetPayCalcFields
    Parameters = <>
    SQL.Strings = (
      '  SELECT A.PY_DT                             PY_DT   ,'
      '         A.PY_YYMM                           PY_YYMM ,'
      '         A.ACCT_CD                           ACCT_CD ,'
      
        '         (case A.ACCT_CD WHEN '#39'1112'#39' THEN '#39'C'#39' else MAX(B.CD_YN) ' +
        'END)  CD_YN,'
      
        '         (case (SIGN(SUM(A.INWON)-1)) WHEN 1 THEN MIN(A.TITLE) +' +
        ' '#39#50808#39' + CONVERT(VARCHAR, SUM(A.INWON)-1) + '#39#44148#39
      
        '                                            else MIN(A.TITLE) EN' +
        'D) TITLE ,'
      '         SUM(A.INWON)                        INWON   ,'
      '         ISNULL(SUM(A.PY_AMT), 0)            PY_AMT  ,'
      '         ISNULL(SUM(A.AC_AMT), 0)            AC_AMT  ,'
      '         MAX(A.AC_ROW    )                   AC_ROW  ,'
      '         MAX(A.CC_ACCT   )                   CC_ACCT ,'
      '         ISNULL(SUM(A.CC_AMT), 0)            CC_AMT  ,'
      '         MAX(A.CC_ROW)                       CC_ROW  ,'
      '         MAX(A.DD_ACCT)                      DD_ACCT ,'
      '         ISNULL(SUM(A.DD_AMT), 0)            DD_AMT  ,'
      '         MAX(A.DD_ROW)                       DD_ROW  ,'
      '         MAX(A.SLPNO)                        SLPNO   ,'
      '         MAX(A.SLP_REGDTE)                   SLP_REGDTE,'
      '         MAX(A.HOSPI)                        HOSPI,'
      '         (case MAX(A.PART) WHEN '#39'1'#39' THEN '#39#51068#48152#51649#39
      
        '                                                   WHEN '#39'2'#39' THEN' +
        ' '#39#51204#44277#51649#39
      
        '                                                   WHEN '#39'3'#39' THEN' +
        ' '#39#44368#49688#51649#39
      
        '                                                   WHEN '#39'4'#39' THEN' +
        ' '#39#45800#49884#44036#39' END) PART'
      '    FROM GCSLPAYT A, GCCACCTT B'
      '   WHERE A.PY_DT  LIKE rtrim('#39#39') + '#39'%'#39
      '     AND A.HOSPI  LIKE rtrim('#39#39') + '#39'%'#39
      '     AND A.PART   LIKE rtrim('#39#39')  + '#39'%'#39
      
        '     AND ISNULL(A.SLPNO, '#39'0'#39') > (case '#39#39' WHEN '#39#39' THEN '#39'0'#39' else '#39 +
        ' '#39' END)  /* '#49324#50629#51109#51204#52404#45716' '#51204#54364#48264#54840#51080#45716#44163#47564' */'
      '     AND B.ACCT_CD  = A.ACCT_CD'
      '   GROUP BY A.PY_DT, A.PY_YYMM, A.ACCT_CD')
    Left = 34
    Top = 149
    object CDSetPayPY_DT: TStringField
      FieldName = 'PY_DT'
      Size = 8
    end
    object CDSetPayPY_YYMM: TStringField
      FieldName = 'PY_YYMM'
      Size = 6
    end
    object CDSetPayACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetPayCD_YN: TStringField
      FieldName = 'CD_YN'
      Size = 1
    end
    object CDSetPayTITLE: TStringField
      FieldName = 'TITLE'
      Size = 134
    end
    object CDSetPayINWON: TBCDField
      FieldName = 'INWON'
      Precision = 32
      Size = 0
    end
    object CDSetPayPY_AMT: TBCDField
      FieldName = 'PY_AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPayAC_AMT: TBCDField
      FieldName = 'AC_AMT'
      DisplayFormat = '\#,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSetPayAC_ROW: TIntegerField
      FieldName = 'AC_ROW'
    end
    object CDSetPayCC_ACCT: TStringField
      FieldName = 'CC_ACCT'
      Size = 9
    end
    object CDSetPayCC_AMT: TBCDField
      FieldName = 'CC_AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPayCC_ROW: TIntegerField
      FieldName = 'CC_ROW'
    end
    object CDSetPayDD_ACCT: TStringField
      FieldName = 'DD_ACCT'
      Size = 9
    end
    object CDSetPayDD_AMT: TBCDField
      FieldName = 'DD_AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPayDD_ROW: TIntegerField
      FieldName = 'DD_ROW'
    end
    object CDSetPaySLPNO: TStringField
      FieldName = 'SLPNO'
      Size = 13
    end
    object CDSetPaySLP_REGDTE: TStringField
      FieldName = 'SLP_REGDTE'
      Size = 8
    end
    object CDSetPayHOSPI: TStringField
      DisplayLabel = #49324#50629#51109
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSetPayPART: TStringField
      DisplayLabel = #51649#51333
      FieldName = 'PART'
      Size = 6
    end
    object CDSetPaycahospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'cahospi'
      Size = 50
      Calculated = True
    end
    object CDSetPayLuhospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkLookup
      FieldName = 'Luhospi'
      LookupDataSet = GCCmnDMS.CDSet18
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'hospi'
      LookupCache = True
      Visible = False
      Size = 50
      Lookup = True
    end
    object CDSetPayLuCC_Acct: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuCC_Acct'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'cc_acct'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSetPayLuAcct_cd: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetPayLuDD_Acct: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuDD_Acct'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'dd_acct'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
  object CDSetTrs: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSetTrsAfterOpen
    OnCalcFields = CDSetTrsCalcFields
    Parameters = <>
    SQL.Strings = (
      'select '#9'FIS_DTE'#9','#9#9
      ' '#9#9'SLP_CD'#9','#9
      ' '#9#9'SEQNO,'#9
      ' '#9#9'ROWNO,'#9#9
      ' '#9#9'HOSPI,'
      ' '#9#9'VALID,'
      ' '#9#9'DET_REQ_NO'#9','#9
      ' '#9#9'BUD_AGRE_NO'#9','#9
      ' '#9#9'ACCT_CD'#9','#9
      #9#9'DEPT_CD'#9','
      ' '#9#9'COST_UNT,'#9
      ' '#9#9'OCC_DTE'#9','#9
      ' '#9#9'REGDTE'#9','#9
      ' '#9#9'REG_USR'#9','#9
      ' '#9#9'UPDT_DTE'#9','#9
      ' '#9#9'UPDTPS'#9','#9
      ' '#9#9'FUNDS_KND_CD'#9','#9
      ' '#9#9'ISNULL(D_MONY,0)  D_MONY,'#9
      ' '#9#9'ISNULL(C_MONY,0)  C_MONY,'#9
      ' '#9#9'FUNDS_CD,'
      ' '#9#9'RPLC_SLPNO'#9','#9
      ' '#9#9'SLP_ACT_CD'#9','
      ' '#9#9'TITLE'#9','
      ' '#9#9'VENDOR'#9','
      ' '#9#9'BNK_CD'#9','
      ' '#9#9'ACCNO'#9','
      ' '#9#9'MGTNO'#9','
      ' '#9#9'BIL_CD'#9','
      ' '#9#9'BIL_NO'#9','
      ' '#9#9'CUR_CD'#9','
      ' '#9#9'EXC_RAT'#9','
      ' '#9#9'SDTE'#9','
      ' '#9#9'EDTE'#9','
      ' '#9#9'COMMENTS,'
      ' '#9#9'SVG_TRS_CD,'
      ' '#9#9'MGTITEM1,'#9
      ' '#9#9'MGTITEM2,'
      ' '#9#9'MGTITEM3,'
      '        CHECK_NO,'
      ' '#9#9#39' '#39' '#9'FLAG'
      '   from GCPSLPFT'
      '  where FIS_DTE = '#39'20040420'#39
      '    and REGDTE  = '#39'20040420'#39
      #9'and'#9'SLP_CD  = '#39'2'#39
      #9'and'#9'SEQNO   = '#39'1'#39
      #9'and'#9'DEPT_CD LIKE '#39'%'#39
      '  order by FIS_DTE, SLP_CD, HOSPI, SEQNO, ROWNO'
      '')
    Left = 32
    Top = 237
    object CDSetTrsFIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSetTrsSLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSetTrsSEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSetTrsROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSetTrsHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSetTrsVALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSetTrsDET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSetTrsBUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSetTrsACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetTrsDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSetTrsCOST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSetTrsOCC_DTE: TStringField
      FieldName = 'OCC_DTE'
      Size = 10
    end
    object CDSetTrsREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSetTrsREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSetTrsUPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSetTrsUPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSetTrsFUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSetTrsD_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSetTrsC_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSetTrsFUNDS_CD: TStringField
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSetTrsRPLC_SLPNO: TStringField
      FieldName = 'RPLC_SLPNO'
      Size = 13
    end
    object CDSetTrsSLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSetTrsTITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSetTrsVENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSetTrsBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSetTrsACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSetTrsMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSetTrsBIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSetTrsBIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object CDSetTrsCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSetTrsEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSetTrsSDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSetTrsEDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSetTrsCOMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSetTrsSVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSetTrsMGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSetTrsMGTITEM2: TStringField
      FieldName = 'MGTITEM2'
      Size = 22
    end
    object CDSetTrsMGTITEM3: TStringField
      FieldName = 'MGTITEM3'
      Size = 22
    end
    object CDSetTrsCHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSetTrsFLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSetTrsLuACCT_CD: TStringField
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
    object CDSetTrsLuHOSPI: TStringField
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
    object CDSetTrsLuSAC: TStringField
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
    object CDSetTrsLuDEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      FixedChar = True
      Lookup = True
    end
    object CDSetTrsCaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      ReadOnly = True
      Calculated = True
    end
  end
  object CDSetPayDays: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT A.PY_DT, '
      #39'0. '#51649'  '#51333#39' JOBTYPE1_NM,'
      'A.JOBTYPE1_CD, '#39'1'#39' HOSPI'
      'FROM GBMOSALT A'
      'WHERE 1=0')
    Left = 67
    Top = 367
    object CDSetPayDaysPY_DT: TStringField
      DisplayLabel = #44553#50668#51648#44553#51068
      DisplayWidth = 15
      FieldName = 'PY_DT'
      EditMask = '####-##-##;0;'
      Size = 15
    end
    object CDSetPayDaysJOBTYPE1_CD: TStringField
      DisplayLabel = #51649#51333
      FieldName = 'JOBTYPE1_CD'
      Size = 10
    end
    object CDSetPayDaysHOSPI: TStringField
      DisplayLabel = #49324#50629#51109
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSetPayDaysJOBTYPE1_NM: TStringField
      DisplayLabel = #51649#51333
      FieldName = 'JOBTYPE1_NM'
      Size = 9
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSetPayDays
    Left = 149
    Top = 368
  end
end
