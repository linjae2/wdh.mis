object GC9004S: TGC9004S
  Left = 351
  Top = 176
  BorderStyle = bsSingle
  Caption = 'GC9004S '#51060#51648' '#49688#49688#47308#50984' '#44288#47532
  ClientHeight = 404
  ClientWidth = 637
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poMainFormCenter
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 637
    Height = 404
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object PageControl1: TPageControl
      Left = 8
      Top = 8
      Width = 621
      Height = 335
      ActivePage = TabSheet1
      Align = alClient
      Style = tsFlatButtons
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = #44228#51221#48324' '#49688#49688#47308#50984
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 613
          Height = 305
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Panel3: TPanel
            Left = 0
            Top = 0
            Width = 613
            Height = 264
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 8
            TabOrder = 0
            object DBGrid1: TDBGrid
              Left = 10
              Top = 10
              Width = 593
              Height = 244
              Align = alClient
              BorderStyle = bsNone
              DataSource = DataSource1
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnTitleClick = DBGridTitleClick
              Columns = <
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'ACCT_CD'
                  Title.Alignment = taCenter
                  Width = 81
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'lu_acct_cd'
                  Title.Alignment = taCenter
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'RATIO'
                  Title.Alignment = taCenter
                  Width = 49
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'USE_CD'
                  PickList.Strings = (
                    'Y'
                    'N')
                  Title.Alignment = taCenter
                  Width = 57
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'REG_DTE'
                  Title.Alignment = taCenter
                  Width = 77
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'UPT_DTE'
                  Title.Alignment = taCenter
                  Width = 74
                  Visible = True
                end>
            end
          end
          object Panel8: TPanel
            Left = 0
            Top = 264
            Width = 613
            Height = 41
            Align = alBottom
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            object DBNavigator1: TDBNavigator
              Left = 6
              Top = 6
              Width = 601
              Height = 29
              DataSource = DataSource1
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbEdit, nbPost, nbCancel]
              Align = alClient
              Hints.Strings = (
                #52376#51020
                #51060#51204
                #45796#51020
                #45149
                #52628#44032
                #49325#51228
                #49688#51221
                #51200#51109
                #52712#49548
                #49352#47196#44256#52840)
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
            end
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = #44144#47000#52376#48324' '#49688#49688#47308#50984
        ImageIndex = 1
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 613
          Height = 305
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Panel7: TPanel
            Left = 0
            Top = 0
            Width = 613
            Height = 264
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 8
            TabOrder = 0
            object DBGrid2: TDBGrid
              Left = 10
              Top = 10
              Width = 593
              Height = 244
              Align = alClient
              BorderStyle = bsNone
              DataSource = DataSource2
              ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
              Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              OnTitleClick = DBGridTitleClick
              Columns = <
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'VENDOR_CD'
                  Title.Alignment = taCenter
                  Width = 87
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'lu_vendor_cd'
                  Title.Alignment = taCenter
                  Width = 175
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'RATIO'
                  Title.Alignment = taCenter
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'USE_CD'
                  PickList.Strings = (
                    'Y'
                    'N')
                  Title.Alignment = taCenter
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'REG_DTE'
                  Title.Alignment = taCenter
                  Width = 74
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'UPT_DTE'
                  Title.Alignment = taCenter
                  Width = 76
                  Visible = True
                end>
            end
          end
          object Panel9: TPanel
            Left = 0
            Top = 264
            Width = 613
            Height = 41
            Align = alBottom
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            object DBNavigator2: TDBNavigator
              Left = 6
              Top = 6
              Width = 601
              Height = 29
              DataSource = DataSource2
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbEdit, nbPost, nbCancel]
              Align = alClient
              Hints.Strings = (
                #52376#51020
                #51060#51204
                #45796#51020
                #45149
                #52628#44032
                #49325#51228
                #49688#51221
                #51200#51109
                #52712#49548
                #49352#47196#44256#52840)
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
            end
          end
        end
      end
    end
    object Panel10: TPanel
      Left = 8
      Top = 343
      Width = 621
      Height = 53
      Align = alBottom
      TabOrder = 1
      object BitBtn1: TBitBtn
        Left = 512
        Top = 9
        Width = 100
        Height = 35
        Caption = #45803#44592
        TabOrder = 0
        Kind = bkClose
      end
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT C.*'
      'FROM GCRATIOT C'
      'ORDER BY C.ACCT_CD')
    Left = 93
    Top = 145
    object ADOQuery1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#53076#46300
      DisplayWidth = 12
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object ADOQuery1RATIO: TBCDField
      DisplayLabel = #49688#49688#47308#50984
      DisplayWidth = 8
      FieldName = 'RATIO'
      Precision = 5
      Size = 3
    end
    object ADOQuery1USE_CD: TStringField
      DisplayLabel = #49324#50857#50668#48512
      DisplayWidth = 8
      FieldName = 'USE_CD'
      Size = 1
    end
    object ADOQuery1REG_DTE: TStringField
      DisplayLabel = #46321#47197#51068#51088
      DisplayWidth = 12
      FieldName = 'REG_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object ADOQuery1UPT_DTE: TStringField
      DisplayLabel = #49688#51221#51068#51088
      DisplayWidth = 11
      FieldName = 'UPT_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object ADOQuery1lu_acct_cd: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'lu_acct_cd'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Lookup = True
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 94
    Top = 204
  end
  object ADOQuery2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT C.*, '
      'SUBSTRING(C.VENDOR_CD,1,3) + '#39'-'#39' +'
      'SUBSTRING(C.VENDOR_CD,4,2) + '#39'-'#39' +'
      'SUBSTRING(C.VENDOR_CD,6,5) AS BIZSNO'
      'FROM GCRATIOX C'
      '')
    Left = 177
    Top = 144
    object ADOQuery2VENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      DisplayWidth = 10
      FieldName = 'VENDOR_CD'
      EditMask = '###-##-#####;0;'
      Size = 10
    end
    object ADOQuery2RATIO: TBCDField
      DisplayLabel = #49688#49688#47308#50984
      FieldName = 'RATIO'
      Precision = 5
      Size = 3
    end
    object ADOQuery2USE_CD: TStringField
      DisplayLabel = #49324#50857#50668#48512
      FieldName = 'USE_CD'
      Size = 1
    end
    object ADOQuery2REG_DTE: TStringField
      DisplayLabel = #46321#47197#51068#51088
      FieldName = 'REG_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object ADOQuery2UPT_DTE: TStringField
      DisplayLabel = #49688#51221#51068#51088
      FieldName = 'UPT_DTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object ADOQuery2lu_vendor_cd: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldKind = fkLookup
      FieldName = 'lu_vendor_cd'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Lookup = True
    end
    object ADOQuery2BIZSNO: TStringField
      FieldName = 'BIZSNO'
      Size = 12
    end
  end
  object DataSource2: TDataSource
    DataSet = ADOQuery2
    Left = 173
    Top = 203
  end
end
