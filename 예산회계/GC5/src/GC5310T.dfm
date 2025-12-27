object GC5310S: TGC5310S
  Left = 67
  Top = 68
  BorderStyle = bsSingle
  Caption = 'GC5310S '#51032#47308#44592#44592#50696#49328' '#49888#52397#45236#50669' '#51312#54924
  ClientHeight = 589
  ClientWidth = 915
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
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object pn_cond: TPanel
    Left = 0
    Top = 0
    Width = 915
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 27
      Top = 13
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label3: TLabel
      Left = 184
      Top = 13
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label4: TLabel
      Left = 561
      Top = 13
      Width = 24
      Height = 12
      Caption = #45824#49345
    end
    object UpDown1: TUpDown
      Left = 123
      Top = 10
      Width = 15
      Height = 20
      Associate = ed_YR
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 0
      Thousands = False
    end
    object ed_YR: TEdit
      Left = 85
      Top = 10
      Width = 38
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 1
      Text = '1999'
      OnChange = ed_YRChange
    end
    object ed_Dept: TEdit
      Left = 215
      Top = 10
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_dept: TDBLookupComboBox
      Left = 265
      Top = 10
      Width = 171
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_deptClick
    end
    object combx_kbn: TComboBox
      Left = 591
      Top = 10
      Width = 114
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ItemIndex = 1
      TabOrder = 4
      Text = #50864#49440#44160#53664#45824#49345
      OnChange = combx_kbnChange
      Items.Strings = (
        #51204#52404
        #50864#49440#44160#53664#45824#49345)
    end
    object bbt_select: TBitBtn
      Left = 815
      Top = 6
      Width = 92
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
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
      OnClick = bbt_selectClick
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
    object BitBtn1: TBitBtn
      Left = 436
      Top = 10
      Width = 24
      Height = 21
      TabOrder = 6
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
    end
  end
  object pn_job: TPanel
    Left = 0
    Top = 548
    Width = 915
    Height = 41
    Align = alBottom
    TabOrder = 1
    object Label27: TLabel
      Left = 246
      Top = 14
      Width = 60
      Height = 13
      Caption = #52509#49888#52397#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label28: TLabel
      Left = 437
      Top = 14
      Width = 30
      Height = 13
      Caption = #52380#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object bbt_print1: TBitBtn
      Left = 9
      Top = 5
      Width = 85
      Height = 30
      Caption = ' '#52636#47141'(&P)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_print1Click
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
    object bbt_Exit: TBitBtn
      Left = 821
      Top = 5
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_ExitClick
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
    object bbt_Excel: TBitBtn
      Left = 95
      Top = 5
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object sttxt_TotReq: TStaticText
      Left = 307
      Top = 12
      Width = 126
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 915
    Height = 364
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGrid1TitleClick
    Columns = <
      item
        Expanded = False
        FieldName = 'COST_UNT'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuCOST_UNT'
        Title.Alignment = taCenter
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HOSPI_NM'
        Title.Alignment = taCenter
        Title.Caption = #49324#50629#51109#47749
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MED_EQUIP_NM'
        Title.Alignment = taCenter
        Title.Caption = #51032#47308#44592#44592#47749#52845
        Width = 237
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688#47049
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuREQ_CD'
        Title.Alignment = taCenter
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIOR_SEQ'
        Title.Alignment = taCenter
        Title.Caption = #49888#52397#46321#44553
        Width = 56
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RNK'
        PickList.Strings = (
          'A'
          'B'
          'C'
          'D'
          'E')
        Title.Alignment = taCenter
        Title.Caption = #51032#44553#46321#44553
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'CHK_YN'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44160#53664#50668#48512
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuCUR_CD'
        Title.Alignment = taCenter
        Width = 31
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REQ_MONY'
        Title.Alignment = taCenter
        Title.Caption = #49888#52397#50529
        Width = 90
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 405
    Width = 915
    Height = 143
    Align = alBottom
    TabOrder = 3
    object Label16: TLabel
      Left = 9
      Top = 6
      Width = 48
      Height = 12
      Caption = #49888#52397#49324#50976
      WordWrap = True
    end
    object Label14: TLabel
      Left = 37
      Top = 79
      Width = 24
      Height = 12
      Caption = #50857#46020
    end
    object Label15: TLabel
      Left = 37
      Top = 123
      Width = 24
      Height = 12
      Caption = #48708#44256
    end
    object dbme_Reason: TDBMemo
      Left = 68
      Top = 2
      Width = 843
      Height = 71
      Color = 14342874
      DataField = 'REASON'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 800
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object dbme_Purpose: TDBMemo
      Left = 68
      Top = 74
      Width = 843
      Height = 46
      Color = 14342874
      DataField = 'PURPOSE'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 600
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 1
    end
    object dbed_Comments: TDBEdit
      Left = 68
      Top = 121
      Width = 843
      Height = 20
      Color = 14342874
      DataField = 'COMMENTS'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 100
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 296
    Top = 136
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT  A.FIS_YR                                            FIS' +
        '_YR,       '
      
        '  '#9'      A.HOSPI                                             HOS' +
        'PI,        '
      
        ' '#9'      A.COST_UNT                                          COST' +
        '_UNT,     '
      
        ' '#9'      A.SEQNO                                             SEQN' +
        'O,        '
      
        ' '#9'      A.PRIOR_SEQ                                         PRIO' +
        'R_SEQ,    '
      
        ' '#9'      A.RQDTE                                             RQDT' +
        'E,        '
      
        '      '#9'  A.VALID                                             VAL' +
        'ID,        '
      
        '      '#9'  A.REGDTE                                            REG' +
        'DTE,       '
      
        '      '#9'  A.REG_USR                                           REG' +
        '_USR,      '
      
        ' '#9'      A.BUD_IN_YN                                         BUD_' +
        'IN_YN,    '
      
        ' '#9'      A.CHK_YN                                            CHK_' +
        'YN,       '
      
        ' '#9'      A.EQUIP_FRCT_CD                                     EQUI' +
        'P_FRCT_CD,'
      
        ' '#9'      A.MED_EQUIP_NM                                      MED_' +
        'EQUIP_NM ,'
      
        ' '#9'      CONVERT(NUMERIC(10), ISNULL(A.QTY,0))               QTY,' +
        '          '
      
        '         ISNULL(A.ALLO_MONY, 0)                              ALL' +
        'O_MONY,    '
      
        ' '#9'      A.CUR_CD                                            CUR_' +
        'CD'#9',     '
      
        '         A.REQ_MONY/1000                                     REQ' +
        '_MONY,        '
      
        '         A.FORIN_AMT                                         FOR' +
        'IN_AMT,       '
      
        ' '#9'      A.REQ_CD                                            REQ_' +
        'CD,           '
      
        ' '#9'      A.FUNDS_KND_CD                                      FUND' +
        'S_KND_CD,     '
      
        ' '#9'      A.CONT_CD                                           CONT' +
        '_CD ,         '
      
        '     '#9'  A.PURPOSE                                           PURP' +
        'OSE ,         '
      
        ' '#9'      A.BUD_AGRE_NO                                       BUD_' +
        'AGRE_NO ,     '
      
        '     '#9'  A.CONT_NO                                           CONT' +
        '_NO ,         '
      
        ' '#9'      A.FXASSET_MGTNO                                     FXAS' +
        'SET_MGTNO,    '
      
        '     '#9'  A.CONT_KND_CD                                       CONT' +
        '_KND_CD  ,    '
      
        ' '#9'      A.RNK                                               RNK'#9 +
        '   ,    '
      
        ' '#9'      A.COMMENTS                                          COMM' +
        'ENTS     ,    '
      
        ' '#9'      A.REASON                                            REAS' +
        'ON       ,    '
      
        '      '#9'  A.SINGLE_YN                                         SIN' +
        'GLE_YN    ,    '
      
        '      '#9'  A.RPLC_FXASSET_NO                                   RPL' +
        'C_FXASSET_NO,  '
      
        ' '#9'      B.DEPT_NM                                           COST' +
        '_NM      ,    '
      
        ' '#9'      C.CODNAME                                           HOSP' +
        'I_NM     ,    '
      
        ' '#9'      A.BUY_REQ_NO                                        BUY_' +
        'REQ_NO        '
      '    FROM GCBMBADT A, CCDEPART B, CCCODEST C, CCDEPART_CON D   '
      '   WHERE A.FIS_YR = '#39'2004'#39'  '
      '     AND A.HOSPI  = '#39'3'#39' '
      '     AND A.COST_UNT = D.DEPT_CD '
      
        '     AND '#39'AC'#39' IN (D.DEPT1, D.DEPT2, D.DEPT3, D.DEPT4, D.DEPT5, D' +
        '.DEPT6) '
      '     AND A.COST_UNT LIKE '#39'AC'#39' '
      '     AND B.DEPT_CD  = A.COST_UNT              '
      '     AND C.CODEGUBN = '#39'101'#39'                   '
      '     AND C.CCD      = A.HOSPI '
      '     ORDER BY A.COST_UNT, A.PRIOR_SEQ'#9)
    Left = 248
    Top = 136
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet1PRIOR_SEQ: TIntegerField
      FieldName = 'PRIOR_SEQ'
    end
    object CDSet1RQDTE: TStringField
      FieldName = 'RQDTE'
      Size = 8
    end
    object CDSet1VALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1BUD_IN_YN: TStringField
      FieldName = 'BUD_IN_YN'
      Size = 1
    end
    object CDSet1CHK_YN: TStringField
      FieldName = 'CHK_YN'
      Size = 1
    end
    object CDSet1EQUIP_FRCT_CD: TStringField
      FieldName = 'EQUIP_FRCT_CD'
      Size = 6
    end
    object CDSet1MED_EQUIP_NM: TStringField
      FieldName = 'MED_EQUIP_NM'
      Size = 100
    end
    object CDSet1QTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1ALLO_MONY: TBCDField
      FieldName = 'ALLO_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSet1REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      DisplayFormat = '#,##0'
      Precision = 27
      Size = 13
    end
    object CDSet1REQ_CD: TStringField
      FieldName = 'REQ_CD'
      Size = 2
    end
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1CONT_CD: TStringField
      FieldName = 'CONT_CD'
      Size = 2
    end
    object CDSet1PURPOSE: TStringField
      FieldName = 'PURPOSE'
      Size = 600
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSet1CONT_NO: TStringField
      FieldName = 'CONT_NO'
      Size = 19
    end
    object CDSet1FXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 8
    end
    object CDSet1CONT_KND_CD: TIntegerField
      FieldName = 'CONT_KND_CD'
    end
    object CDSet1RNK: TStringField
      FieldName = 'RNK'
      Size = 1
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1REASON: TStringField
      FieldName = 'REASON'
      Size = 800
    end
    object CDSet1SINGLE_YN: TStringField
      FieldName = 'SINGLE_YN'
      Size = 1
    end
    object CDSet1RPLC_FXASSET_NO: TStringField
      FieldName = 'RPLC_FXASSET_NO'
      Size = 50
    end
    object CDSet1COST_NM: TStringField
      FieldName = 'COST_NM'
    end
    object CDSet1HOSPI_NM: TStringField
      FieldName = 'HOSPI_NM'
      Size = 100
    end
    object CDSet1BUY_REQ_NO: TStringField
      FieldName = 'BUY_REQ_NO'
      Size = 15
    end
    object CDSet1StringField: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1StringField2: TStringField
      DisplayLabel = #46020#51077#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuREQ_CD'
      LookupDataSet = GC7DMS.CDSet21
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'REQ_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1StringField3: TStringField
      DisplayLabel = #54872#50984
      FieldKind = fkLookup
      FieldName = 'LuCUR_EXCRAT'
      LookupDataSet = GC7DMS.CDSet12
      LookupKeyFields = 'CCD'
      LookupResultField = 'ETC'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1StringField4: TStringField
      DisplayLabel = #54924#44228#51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuFUNDS_KND_CD'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_KND_CD'
      LookupCache = True
      Visible = False
      Lookup = True
    end
    object CDSet1StringField5: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuCONT_CD'
      LookupDataSet = GC7DMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CONT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1StringField6: TStringField
      DisplayLabel = #54868#54224
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuCUR_CD'
      LookupDataSet = GC7DMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1FIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDSet1FORIN_AMT: TBCDField
      FieldName = 'FORIN_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
  end
end
