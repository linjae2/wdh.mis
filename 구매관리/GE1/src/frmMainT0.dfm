object frmMain: TfrmMain
  Left = 387
  Top = 174
  BorderStyle = bsSingle
  Caption = #51116#44256'/'#45800#44032' '#44228#49328
  ClientHeight = 397
  ClientWidth = 366
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 15
    Top = 7
    Width = 337
    Height = 96
    Shape = bsFrame
  end
  object SpeedButton1: TSpeedButton
    Left = 18
    Top = 115
    Width = 167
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
    Left = 186
    Top = 115
    Width = 167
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
  end
  object Label1: TLabel
    Left = 26
    Top = 23
    Width = 76
    Height = 13
    Caption = #51088#49328' '#48512#49436':'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 27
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
    Left = 224
    Top = 49
    Width = 8
    Height = 13
    Caption = '~'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 28
    Top = 75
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
  object edtDept: TEdit
    Left = 117
    Top = 19
    Width = 53
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 5
    TabOrder = 0
    Text = 'PHM'
  end
  object dtpFrom: TDateTimePicker
    Left = 117
    Top = 45
    Width = 97
    Height = 21
    Date = 36351.432211458330000000
    Time = 36351.432211458330000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 1
  end
  object lstMsg: TListBox
    Left = 16
    Top = 153
    Width = 338
    Height = 238
    Color = clWhite
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 2
  end
  object dtpTo: TDateTimePicker
    Left = 238
    Top = 44
    Width = 97
    Height = 21
    Date = 36351.432211458330000000
    Time = 36351.432211458330000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 3
  end
  object ed_MtrCd: TEdit
    Left = 117
    Top = 71
    Width = 98
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 7
    TabOrder = 4
  end
  object Memo1: TMemo
    Left = 64
    Top = 200
    Width = 185
    Height = 89
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 5
  end
  object DS_CC182: TDataSource
    DataSet = CDS_CC182
    Left = 272
    Top = 196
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
    Left = 248
    Top = 80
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
  object ADOQuery1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 312
    Top = 88
  end
end
