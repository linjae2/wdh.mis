object GA7150S: TGA7150S
  Left = 226
  Top = 156
  BorderStyle = bsSingle
  Caption = 'GA7150S '#47112#51648#45912#53944#51204#54805#44288#47532
  ClientHeight = 540
  ClientWidth = 931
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 78
    Width = 931
    Height = 462
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = 14803425
        Expanded = False
        FieldName = 'Lu_SDEPT_CLS'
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
        Color = 14803425
        Expanded = False
        FieldName = 'MIL_CLS'
        ImeMode = imSAlpha
        PickList.Strings = (
          'Y'
          'N'
          '')
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 31
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'EXMNO'
        ImeMode = imSHanguel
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
        Color = 14803425
        Expanded = False
        FieldName = 'NM'
        ImeMode = imSHanguel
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
        Color = 14803425
        Expanded = False
        FieldName = 'SSN'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 86
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'SCHOOL'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 97
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'MED_CLG_RSLT'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Caption = #52824#45824#49457#51201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 59
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'CONV_PTS'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 58
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'INTERN_RSLT'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 59
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'SUBTPTS'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 42
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'INTERN_CONV_PTS'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'EXM_PTS'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 59
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'DOC_ADDPTS'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'INTV_RSLT'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 60
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'T_PT'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 45
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'SDEPT_RKNG'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'TOTAL_RKNG'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 59
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'INTERN_HOSPI'
        ImeMode = imSHanguel
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 59
        Visible = True
      end
      item
        Color = 14803425
        Expanded = False
        FieldName = 'Lu_APPLY2'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ASSESS_RSLT'
        ImeMode = imSHanguel
        PickList.Strings = (
          'Y'
          'N')
        ReadOnly = False
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 63
        Visible = True
      end>
  end
  object pl_Wait2: TPanel
    Left = 333
    Top = 139
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 1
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 931
    Height = 58
    Align = alTop
    TabOrder = 2
    object GroupBox1: TGroupBox
      Left = 1
      Top = 1
      Width = 929
      Height = 58
      Align = alTop
      TabOrder = 0
      object Label2: TLabel
        Left = 53
        Top = 24
        Width = 38
        Height = 13
        Caption = #45380' '#46020
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object SpinEditYY: TSpinEdit
        Left = 94
        Top = 21
        Width = 57
        Height = 22
        MaxValue = 2090
        MinValue = 1980
        TabOrder = 0
        Value = 2004
      end
      object bbt_search: TBitBtn
        Left = 168
        Top = 20
        Width = 90
        Height = 25
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = bbt_searchClick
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
      object bbt_close: TBitBtn
        Left = 627
        Top = 20
        Width = 90
        Height = 25
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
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
      object bbt_save: TBitBtn
        Left = 348
        Top = 20
        Width = 90
        Height = 25
        Caption = #51200#51109'(&S)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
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
      object bbt_Preview: TBitBtn
        Tag = 1
        Left = 781
        Top = 20
        Width = 90
        Height = 25
        Caption = #48120#47532#48372#44592
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
        Visible = False
        OnClick = bbt_PreviewClick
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
        Left = 439
        Top = 20
        Width = 90
        Height = 25
        Caption = #51064#49604'(&P)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
        OnClick = bbt_PreviewClick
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
      object BitBtn1: TBitBtn
        Left = 258
        Top = 20
        Width = 90
        Height = 25
        Caption = #49437#52264#44228#49328
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = BitBtn1Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
          73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
          0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
          0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
          0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
          0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
          0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
          0333337F777777737F333308888888880333337F333333337F33330888888888
          03333373FFFFFFFF733333700000000073333337777777773333}
        NumGlyphs = 2
      end
      object btn_EXCEL: TBitBtn
        Left = 529
        Top = 20
        Width = 97
        Height = 25
        Caption = '&EXCEL'#48320#54872
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        OnClick = btn_EXCELClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
          333333333333337FF3333333333333903333333333333377FF33333333333399
          03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
          99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
          99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
          03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
          33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
          33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
          3333777777333333333333333333333333333333333333333333}
        NumGlyphs = 2
      end
    end
    object Panel2: TPanel
      Left = 2
      Top = 0
      Width = 107
      Height = 19
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 58
    Width = 931
    Height = 20
    DataSource = DS1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alTop
    Ctl3D = True
    Hints.Strings = (
      #52395#48264#51704#47196
      #51060#51204#51004#47196
      #45796#51020#51004#47196
      #47560#51648#47561#51004#47196)
    ParentCtl3D = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
  end
  object Pnl_Progress: TPanel
    Left = 347
    Top = 194
    Width = 227
    Height = 54
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 4
    Visible = False
    object PBar1: TProgressBar
      Left = 8
      Top = 27
      Width = 210
      Height = 18
      TabOrder = 0
    end
    object stic_Text: TStaticText
      Left = 5
      Top = 5
      Width = 217
      Height = 19
      Align = alTop
      Alignment = taCenter
      BorderStyle = sbsSingle
      Caption = #51088#47308#52376#47532' '#51473' '#51077#45768#45796'...'
      Color = 8421631
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 256
    Top = 288
  end
  object SaveDialog1: TSaveDialog
    Filter = 'EXCEL FILE|*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 500
    Top = 270
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 258
    Top = 346
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GARESAPT')
    Left = 208
    Top = 288
    object CDSet1YR: TStringField
      Tag = 1
      DisplayLabel = #45380#46020
      FieldName = 'YR'
    end
    object CDSet1EXMNO: TStringField
      Tag = 1
      DisplayLabel = #49688#54744#48264#54840
      FieldName = 'EXMNO'
      EditMask = '99999;0;_'
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      Tag = 1
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet1SCHOOL: TStringField
      Tag = 1
      DisplayLabel = #54617#44368#47749
      FieldName = 'SCHOOL'
    end
    object CDSet1MED_CLG_RSLT: TFloatField
      Tag = 1
      DisplayLabel = #51032#45824#49457#51201
      FieldName = 'MED_CLG_RSLT'
      DisplayFormat = '###.00'
    end
    object CDSet1CONV_PTS: TFloatField
      Tag = 1
      DisplayLabel = #54872#49328#51216#49688
      FieldName = 'CONV_PTS'
      DisplayFormat = '###.00'
    end
    object CDSet1INTERN_RSLT: TFloatField
      Tag = 1
      DisplayLabel = #51064#53556#49457#51201
      FieldName = 'INTERN_RSLT'
      DisplayFormat = '###.00'
    end
    object CDSet1SUBTPTS: TFloatField
      Tag = 1
      DisplayLabel = #44048#51216
      FieldName = 'SUBTPTS'
      DisplayFormat = '###.00'
    end
    object CDSet1INTERN_CONV_PTS: TFloatField
      Tag = 1
      DisplayLabel = #51064#53556#54872#49328#51216#49688
      FieldName = 'INTERN_CONV_PTS'
      DisplayFormat = '###.00'
    end
    object CDSet1EXM_PTS: TFloatField
      Tag = 1
      DisplayLabel = #54596#44592#51216#49688
      FieldName = 'EXM_PTS'
      DisplayFormat = '###.00'
    end
    object CDSet1DOC_ADDPTS: TFloatField
      Tag = 1
      DisplayLabel = #44277#48372#51032#44032#51216
      FieldName = 'DOC_ADDPTS'
      DisplayFormat = '###.00'
    end
    object CDSet1INTV_RSLT: TFloatField
      Tag = 1
      DisplayLabel = #47732#51217#51216#49688
      FieldName = 'INTV_RSLT'
      DisplayFormat = '###.00'
    end
    object CDSet1REAL_PTS: TFloatField
      Tag = 1
      DisplayLabel = #49892#44592#51216#49688
      FieldName = 'REAL_PTS'
      DisplayFormat = '###.00'
    end
    object CDSet1T_PT: TFloatField
      Tag = 1
      DisplayLabel = #52509#51216
      FieldName = 'T_PT'
      DisplayFormat = '###.00'
    end
    object CDSet1SDEPT_RKNG: TIntegerField
      Tag = 1
      DisplayLabel = #44284#48324#44400#48324#49437#52264
      FieldName = 'SDEPT_RKNG'
    end
    object CDSet1TOTAL_RKNG: TIntegerField
      Tag = 1
      DisplayLabel = #51204#52404#49437#52264
      FieldName = 'TOTAL_RKNG'
    end
    object CDSet1INTERN_HOSPI: TStringField
      Tag = 1
      DisplayLabel = #51064#53556#48337#50896
      FieldName = 'INTERN_HOSPI'
    end
    object CDSet1Lu_APPLY2: TStringField
      Tag = 1
      DisplayLabel = #51228'2'#51648#47576
      FieldKind = fkLookup
      FieldName = 'Lu_APPLY2'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'APPLY2'
      Lookup = True
    end
    object CDSet1ASSESS_RSLT: TStringField
      Tag = 1
      DisplayLabel = #49324#51221#44208#44284
      FieldName = 'ASSESS_RSLT'
    end
    object CDSet1SDEPT_CLS: TStringField
      FieldName = 'SDEPT_CLS'
    end
    object CDSet1Lu_SDEPT_CLS: TStringField
      Tag = 1
      DisplayLabel = #44284#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_SDEPT_CLS'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SDEPT_CLS'
      Lookup = True
    end
    object CDSet1MIL_CLS: TStringField
      Tag = 1
      DisplayLabel = #44400#48372
      FieldName = 'MIL_CLS'
    end
    object CDSet1APPLY2: TStringField
      FieldName = 'APPLY2'
    end
    object CDSet1Ca_ASSESS_RSLT: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ASSESS_RSLT'
      Size = 6
      Calculated = True
    end
    object CDSet1GRAD_YR: TStringField
      FieldName = 'GRAD_YR'
    end
    object CDSet1ADDR2: TStringField
      FieldName = 'ADDR2'
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet1HPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSet1PAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GARESAPT')
    Left = 208
    Top = 344
    object CDSet2SDEPT_CLS: TStringField
      FieldName = 'SDEPT_CLS'
    end
    object CDSet2EXMNO: TStringField
      FieldName = 'EXMNO'
    end
    object CDSet2T_PT: TBCDField
      FieldName = 'T_PT'
      Precision = 10
      Size = 2
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 759
    Top = 10
  end
end
