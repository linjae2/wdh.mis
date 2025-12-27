object GA0700S: TGA0700S
  Left = 404
  Top = 183
  BorderStyle = bsDialog
  Caption = 'GA0700S '#48512#49436#51312#54924
  ClientHeight = 461
  ClientWidth = 333
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 333
    Height = 72
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 30
      Width = 45
      Height = 13
      Caption = #48512#49436#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ed_DEPT: TEdit
      Left = 66
      Top = 25
      Width = 140
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = ed_DEPTChange
      OnKeyPress = ed_DEPTKeyPress
    end
    object bbt_OK: TBitBtn
      Left = 228
      Top = 9
      Width = 90
      Height = 25
      Caption = #54869' '#51064
      TabOrder = 1
      OnClick = bbt_OKClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
    end
    object bbt_Cancel: TBitBtn
      Left = 228
      Top = 37
      Width = 90
      Height = 25
      Caption = #52712' '#49548
      TabOrder = 2
      OnClick = bbt_CancelClick
      Kind = bkCancel
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 72
    Width = 333
    Height = 389
    Align = alClient
    DataSource = DS_DEPT
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'DEPT_CD'
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DEPT_NM'
        Width = 230
        Visible = True
      end>
  end
  object DS_DEPT: TDataSource
    DataSet = CDSet_DEPT
    Left = 176
    Top = 144
  end
  object CDSet_DEPT: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <
      item
        Name = 'DEPT_NM'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT '#9'DEPT_CD,DEPT_NM FROM CCDEPART'
      'where  DEPT_NM LIKE '#39'%'#39' + :DEPT_NM + '#39'%'#39)
    Left = 112
    Top = 144
    object CDSet_DEPTDEPT_CD: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'DEPT_CD'
    end
    object CDSet_DEPTDEPT_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'DEPT_NM'
    end
  end
end
