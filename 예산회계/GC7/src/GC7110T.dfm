object GC7110S: TGC7110S
  Left = 95
  Top = 109
  Width = 900
  Height = 600
  Caption = 'GC7110S - '#48520#50857#52376#48516#46321#47197
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 892
    Height = 73
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 312
      Top = 40
      Width = 56
      Height = 13
      Caption = #44288#47532#48264#54840
    end
    object Label2: TLabel
      Left = 16
      Top = 40
      Width = 56
      Height = 13
      Caption = #50868#50857#48512#49436
    end
    object Label3: TLabel
      Left = 496
      Top = 40
      Width = 56
      Height = 13
      Caption = #52376#48516#44552#50529
      Visible = False
    end
    object Label4: TLabel
      Left = 16
      Top = 16
      Width = 56
      Height = 13
      Caption = #44288#47532#48512#49436
    end
    object Label5: TLabel
      Left = 312
      Top = 16
      Width = 56
      Height = 13
      Caption = #44592'    '#44036
    end
    object Label6: TLabel
      Left = 474
      Top = 20
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object StaticText1: TStaticText
      Left = 560
      Top = 40
      Width = 97
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '100,000'
      TabOrder = 0
      Visible = False
    end
    object Edit2: TEdit
      Left = 80
      Top = 16
      Width = 73
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 160
      Top = 16
      Width = 121
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCUFA
      TabOrder = 2
      OnClick = DBLCBoxCUFAClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object DTP1: TDateTimePicker
      Left = 376
      Top = 16
      Width = 97
      Height = 21
      Date = 36161.211183333330000000
      Time = 36161.211183333330000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnKeyPress = EnterKeyPress
    end
    object DTP2: TDateTimePicker
      Left = 496
      Top = 16
      Width = 97
      Height = 21
      Date = 36227.793687268520000000
      Time = 36227.793687268520000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 728
      Top = 8
      Width = 75
      Height = 25
      Caption = #52376#48516#51312#54924
      TabOrder = 5
      OnClick = BitBtnSelClick
    end
    object BitBtnSel1: TBitBtn
      Left = 808
      Top = 8
      Width = 75
      Height = 25
      Caption = #50836#44396#51312#54924
      TabOrder = 6
      OnClick = BitBtnSel1Click
    end
    object BitBtnPri: TBitBtn
      Left = 728
      Top = 40
      Width = 153
      Height = 25
      Caption = #54224#44592'/'#47588#44033#51312#49436#52636#47141
      TabOrder = 7
      OnClick = BitBtnPriClick
    end
    object Edit3: TEdit
      Left = 80
      Top = 40
      Width = 73
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      OnKeyPress = Edit3KeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 160
      Top = 40
      Width = 121
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 9
      OnClick = DBLCBoxCUClick
      OnKeyDown = BackKeyDown
    end
    object Edit1: TEdit
      Left = 376
      Top = 40
      Width = 97
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 8
      TabOrder = 10
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 73
    Width = 892
    Height = 439
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 890
      Height = 437
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDrawColumnCell = DBGrid1DrawColumnCell
      OnDblClick = DBGrid1DblClick
      OnKeyPress = EnterKeyPress
      Columns = <
        item
          Expanded = False
          FieldName = 'MGTNO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEQNO'
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'MODEL_NM'
          ReadOnly = True
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'SZ'
          ReadOnly = True
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'UNT'
          ReadOnly = True
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'ACQ_DTE'
          ReadOnly = True
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'ACQ_PRC'
          ReadOnly = True
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'DEPT'
          ReadOnly = True
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEAL_RQ_DTE'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEAL_DTE'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEAL_MONY'
          ReadOnly = True
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REMAINDER'
          ReadOnly = True
          Visible = True
        end>
    end
    object DTP3: TDateTimePicker
      Left = 593
      Top = 19
      Width = 94
      Height = 21
      Date = 36290.375675115740000000
      Time = 36290.375675115740000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = DTP3Change
      OnKeyDown = DTP3KeyDown
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 512
    Width = 892
    Height = 61
    Align = alBottom
    TabOrder = 2
    object BitBtnDel: TBitBtn
      Left = 640
      Top = 16
      Width = 75
      Height = 25
      Caption = #49325#51228
      TabOrder = 0
    end
    object BitBtnSav: TBitBtn
      Left = 720
      Top = 16
      Width = 75
      Height = 25
      Caption = #51200#51109
      TabOrder = 1
      OnClick = BitBtnSavClick
    end
    object BitBtnEnd: TBitBtn
      Left = 800
      Top = 16
      Width = 75
      Height = 25
      Caption = #51333#47308
      TabOrder = 2
      OnClick = BitBtnEndClick
    end
    object BitBtnNew: TBitBtn
      Left = 560
      Top = 16
      Width = 75
      Height = 25
      Caption = #52628#44032
      TabOrder = 3
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 144
    Top = 120
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    PacketRecords = 50
    Params = <>
    ProviderName = 'EP7110_1'
    OnCalcFields = CDSet1CalcFields
    Left = 112
    Top = 120
    object CDSet1MGTNO: TStringField
      DisplayLabel = #44288#47532#48264#54840
      DisplayWidth = 9
      FieldName = 'MGTNO'
    end
    object CDSet1SEQNO: TIntegerField
      DisplayLabel = #54637#47785#48264#54840
      DisplayWidth = 5
      FieldName = 'SEQNO'
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      DisplayWidth = 5
      FieldName = 'ACCT_CD'
      Visible = False
    end
    object CDSet1MODEL_NM: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MODEL_NM'
    end
    object CDSet1SZ: TStringField
      DisplayLabel = #44508#44201
      DisplayWidth = 6
      FieldName = 'SZ'
    end
    object CDSet1UNT: TStringField
      DisplayLabel = #45800#50948
      DisplayWidth = 6
      FieldName = 'UNT'
    end
    object CDSet1ACQ_DTE: TStringField
      DisplayLabel = #52712#46301#51068#51088
      DisplayWidth = 10
      FieldName = 'ACQ_DTE'
    end
    object CDSet1ACQ_PRC: TFloatField
      DisplayLabel = #52712#46301#44032#44201
      FieldName = 'ACQ_PRC'
      currency = True
    end
    object CDSet1DEPT: TStringField
      DisplayLabel = #50868#50857#48512#49436
      DisplayWidth = 5
      FieldName = 'DEPT'
    end
    object CDSet1DEAL_RQ_DTE: TStringField
      DisplayLabel = #52376#48516#50836#44396#51068#51088
      DisplayWidth = 10
      FieldName = 'DEAL_RQ_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1DEAL_YN: TStringField
      DisplayLabel = #52376#48516#50668#48512
      DisplayWidth = 8
      FieldName = 'DEAL_YN'
      Visible = False
    end
    object CDSet1DEAL_DTE: TStringField
      DisplayLabel = #52376#48516#51068#51088
      DisplayWidth = 10
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1DEAL_MONY: TFloatField
      DisplayLabel = #52376#48516#44552#50529
      FieldName = 'DEAL_MONY'
      currency = True
    end
    object CDSet1DEAL_CTNT_CD: TStringField
      DisplayLabel = #52376#48516#45236#50669
      DisplayWidth = 8
      FieldName = 'DEAL_CTNT_CD'
      Visible = False
    end
    object CDSet1REMAINDER: TFloatField
      DisplayLabel = #51092#51316#44032#50529
      FieldName = 'REMAINDER'
      currency = True
    end
  end
  object CDSet9: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP7110_9'
    Left = 112
    Top = 193
  end
  object DS9: TDataSource
    DataSet = CDSet9
    OnDataChange = DS1DataChange
    Left = 144
    Top = 193
  end
  object CDSet3: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP7110_3'
    OnCalcFields = CDSet1CalcFields
    Left = 112
    Top = 152
    object CDSet3MGTNO: TStringField
      DisplayLabel = #44288#47532#48264#54840
      DisplayWidth = 9
      FieldName = 'MGTNO'
    end
    object CDSet3SEQNO: TIntegerField
      DisplayLabel = #54637#47785#48264#54840
      DisplayWidth = 5
      FieldName = 'SEQNO'
    end
    object CDSet3ACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      DisplayWidth = 5
      FieldName = 'ACCT_CD'
      Visible = False
    end
    object CDSet3MODEL_NM: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MODEL_NM'
    end
    object CDSet3SZ: TStringField
      DisplayLabel = #44508#44201
      DisplayWidth = 6
      FieldName = 'SZ'
    end
    object CDSet3UNT: TStringField
      DisplayLabel = #45800#50948
      DisplayWidth = 6
      FieldName = 'UNT'
    end
    object CDSet3ACQ_DTE: TStringField
      DisplayLabel = #52712#46301#51068#51088
      DisplayWidth = 10
      FieldName = 'ACQ_DTE'
    end
    object CDSet3ACQ_PRC: TFloatField
      DisplayLabel = #52712#46301#44032#44201
      FieldName = 'ACQ_PRC'
      currency = True
    end
    object CDSet3DEPT: TStringField
      DisplayLabel = #50868#50857#48512#49436
      DisplayWidth = 5
      FieldName = 'DEPT'
    end
    object CDSet3DEAL_RQ_DTE: TStringField
      DisplayLabel = #52376#48516#50836#44396#51068#51088
      DisplayWidth = 10
      FieldName = 'DEAL_RQ_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet3DEAL_YN: TStringField
      DisplayLabel = #52376#48516#50668#48512
      DisplayWidth = 8
      FieldName = 'DEAL_YN'
      Visible = False
    end
    object CDSet3DEAL_DTE: TStringField
      DisplayLabel = #52376#48516#51068#51088
      DisplayWidth = 10
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet3DEAL_MONY: TFloatField
      DisplayLabel = #52376#48516#44552#50529
      FieldName = 'DEAL_MONY'
      currency = True
    end
    object CDSet3DEAL_CTNT_CD: TStringField
      DisplayLabel = #52376#48516#45236#50669
      DisplayWidth = 8
      FieldName = 'DEAL_CTNT_CD'
      Visible = False
    end
    object CDSet3REMAINDER: TFloatField
      DisplayLabel = #51092#51316#44032#50529
      FieldName = 'REMAINDER'
      currency = True
    end
  end
end
