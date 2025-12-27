object frmMain2: TfrmMain2
  Left = 491
  Top = 200
  BorderStyle = bsSingle
  Caption = #51116#44256'/'#45800#44032' '#44228#49328
  ClientHeight = 323
  ClientWidth = 366
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 9
    Top = 10
    Width = 337
    Height = 137
    Shape = bsFrame
  end
  object Label1: TLabel
    Left = 33
    Top = 23
    Width = 68
    Height = 13
    Caption = #51088#49328' '#48512#49436
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 31
    Top = 49
    Width = 70
    Height = 13
    Caption = #44592'     '#44036
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 220
    Top = 50
    Width = 9
    Height = 15
    Caption = '~'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 33
    Top = 120
    Width = 68
    Height = 13
    Caption = #47932#54408' '#53076#46300
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 220
    Top = 120
    Width = 9
    Height = 15
    Caption = '~'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 33
    Top = 85
    Width = 68
    Height = 13
    Caption = #44228#51221' '#44284#47785
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 220
    Top = 86
    Width = 9
    Height = 15
    Caption = '~'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object SpeedButton1: TSpeedButton
    Left = 10
    Top = 149
    Width = 169
    Height = 30
    Caption = ' '#44228' '#49328
    Flat = True
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000055
      555557777777775F55550FFFFFFFFF0555557F5555555F7FFF5F0FEEEEEE0000
      05007F555555777775770FFFFFF0BFBFB00E7F5F5557FFF557770F0EEEE000FB
      FB0E7F75FF57775555770FF00F0FBFBFBF0E7F57757FFFF555770FE0B00000FB
      FB0E7F575777775555770FFF0FBFBFBFBF0E7F5575FFFFFFF5770FEEE0000000
      FB0E7F555777777755770FFFFF0B00BFB0007F55557577FFF7770FEEEEE0B000
      05557F555557577775550FFFFFFF0B0555557FF5F5F57575F55500F0F0F0F0B0
      555577F7F7F7F7F75F5550707070700B055557F7F7F7F7757FF5507070707050
      9055575757575757775505050505055505557575757575557555}
    NumGlyphs = 2
    ParentFont = False
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 178
    Top = 149
    Width = 169
    Height = 30
    Caption = #51333' '#47308
    Flat = True
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
      03333377777777777F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F3333333F7F333301111111B10333337F333333737F33330111111111
      0333337F333333337F333301111111110333337F33FFFFF37F3333011EEEEE11
      0333337F377777F37F3333011EEEEE110333337F37FFF7F37F3333011EEEEE11
      0333337F377777337F333301111111110333337F333333337F33330111111111
      0333337FFFFFFFFF7F3333000000000003333377777777777333}
    NumGlyphs = 2
    OnClick = SpeedButton2Click
  end
  object Gauge1: TGauge
    Left = 0
    Top = 210
    Width = 366
    Height = 23
    Align = alBottom
    ForeColor = clRed
    Progress = 0
  end
  object edtDept: TEdit
    Left = 111
    Top = 19
    Width = 53
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 5
    TabOrder = 0
    OnExit = edtDeptExit
    OnKeyDown = edtDeptKeyDown
  end
  object stc_dept: TStaticText
    Left = 165
    Top = 19
    Width = 163
    Height = 22
    AutoSize = False
    BorderStyle = sbsSingle
    Color = clInfoBk
    ParentColor = False
    TabOrder = 1
  end
  object dtpFrom: TDateTimePicker
    Left = 111
    Top = 45
    Width = 101
    Height = 21
    Date = 36351.432211458330000000
    Time = 36351.432211458330000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 2
  end
  object dtpTo: TDateTimePicker
    Left = 233
    Top = 44
    Width = 98
    Height = 21
    Date = 36351.432211458330000000
    Time = 36351.432211458330000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 3
  end
  object Cbo_acct1: TComboBox
    Left = 111
    Top = 82
    Width = 101
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    Sorted = True
    TabOrder = 4
  end
  object Cbo_acct2: TComboBox
    Left = 233
    Top = 83
    Width = 98
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    Sorted = True
    TabOrder = 5
  end
  object ed_MtrCd1: TEdit
    Left = 111
    Top = 116
    Width = 101
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 7
    TabOrder = 6
  end
  object ed_MtrCd2: TEdit
    Left = 233
    Top = 117
    Width = 98
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 7
    TabOrder = 7
  end
  object pnProgress: TPanel
    Left = 10
    Top = 181
    Width = 339
    Height = 20
    Alignment = taRightJustify
    BevelOuter = bvNone
    Caption = '   '
    TabOrder = 8
  end
  object lstMsg: TListBox
    Left = 0
    Top = 233
    Width = 366
    Height = 71
    Align = alBottom
    BevelOuter = bvSpace
    Color = clWhite
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 9
  end
  object DEBUG_tx: TMemo
    Left = 160
    Top = 248
    Width = 185
    Height = 41
    ImeName = 'Microsoft IME 2003'
    Lines.Strings = (
      'DEBUG_tx')
    TabOrder = 10
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 304
    Width = 366
    Height = 19
    Panels = <>
  end
  object CheckBox1: TCheckBox
    Left = 6
    Top = 280
    Width = 147
    Height = 17
    Caption = #54217#44512#45800#44032#47564' '#44228#49328
    TabOrder = 12
    Visible = False
  end
  object DS_CC182: TDataSource
    DataSet = CDS_CC182
    Left = 202
    Top = 221
  end
  object CDS_CC182: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_CCD'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      ' Select CODEGUBN,'
      '        CCD,'
      '        CODNAME,'
      '        ETC      '
      '   from CCCODEST'
      '  where CODEGUBN = :I_CODEGUBN '
      '    and CCD      = :I_CCD')
    Left = 268
    Top = 199
    object CDS_CC182CODEGUBN: TStringField
      FieldName = 'CODEGUBN'
      Size = 3
    end
    object CDS_CC182CCD: TStringField
      FieldName = 'CCD'
    end
    object CDS_CC182CODNAME: TStringField
      FieldName = 'CODNAME'
      Size = 100
    end
    object CDS_CC182ETC: TStringField
      FieldName = 'ETC'
    end
  end
  object InOutQuery: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Prepared = True
    Left = 87
    Top = 189
  end
  object SelQuery: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Prepared = True
    Left = 143
    Top = 189
  end
  object ExeQuery: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Prepared = True
    Left = 31
    Top = 189
  end
end
