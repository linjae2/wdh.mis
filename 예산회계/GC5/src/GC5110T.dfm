object GC5110S: TGC5110S
  Left = 112
  Top = 222
  BorderStyle = bsSingle
  Caption = 'GC5110S '#48516#44592#50696#49328#48176#51221#51312#54924
  ClientHeight = 551
  ClientWidth = 931
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 931
    Height = 60
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 35
      Top = 12
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label5: TLabel
      Left = 63
      Top = 36
      Width = 24
      Height = 12
      Caption = #54200#49457
    end
    object Label4: TLabel
      Left = 225
      Top = 35
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Label3: TLabel
      Left = 252
      Top = 11
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object CheckBox1: TCheckBox
      Left = 615
      Top = 14
      Width = 94
      Height = 17
      Caption = #48516#44592#48176#51221#54637#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object CheckBox2: TCheckBox
      Left = 615
      Top = 34
      Width = 94
      Height = 17
      Caption = #49688#49884#48176#51221#54637#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object StaticText1: TStaticText
      Left = 818
      Top = 43
      Width = 70
      Height = 16
      Caption = '('#45800#50948':'#52380#50896')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object ed_YR: TEdit
      Left = 94
      Top = 8
      Width = 38
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 0
      Text = '1900'
      OnKeyPress = EnterKeyPress
    end
    object ed_Dept: TEdit
      Left = 281
      Top = 8
      Width = 51
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = ed_DeptChange
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_Dept: TDBLookupComboBox
      Left = 333
      Top = 8
      Width = 178
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 2
      OnClick = dblcombx_DeptClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_Bud_Cd: TDBLookupComboBox
      Left = 95
      Top = 32
      Width = 90
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS03
      TabOrder = 3
      OnKeyDown = dblcombx_Bud_CdKeyDown
    end
    object ed_Acct: TEdit
      Left = 281
      Top = 32
      Width = 51
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnChange = ed_AcctChange
    end
    object dblcombx_Acct_cd: TDBLookupComboBox
      Left = 333
      Top = 32
      Width = 178
      Height = 20
      BiDiMode = bdLeftToRight
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'BUD_ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DSACBUD
      ParentBiDiMode = False
      TabOrder = 5
      OnClick = dblcombx_Acct_cdClick
    end
    object bbt_select: TBitBtn
      Left = 824
      Top = 7
      Width = 83
      Height = 28
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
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
    object BitBtn2: TBitBtn
      Left = 510
      Top = 7
      Width = 24
      Height = 21
      TabOrder = 10
      OnClick = BitBtn2Click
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
    object BitBtn1: TBitBtn
      Left = 510
      Top = 30
      Width = 24
      Height = 21
      TabOrder = 11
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
    object up_YR: TUpDown
      Left = 132
      Top = 8
      Width = 15
      Height = 20
      Associate = ed_YR
      Min = 1900
      Max = 2100
      Position = 1900
      TabOrder = 12
      Thousands = False
    end
    object BitBtn3: TBitBtn
      Left = 740
      Top = 7
      Width = 83
      Height = 28
      Caption = #51665#44228' '#51116#44228#49328
      TabOrder = 13
      Visible = False
      OnClick = BitBtn3Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 60
    Width = 931
    Height = 449
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 6
      Top = 201
      Width = 919
      Height = 4
      Cursor = crVSplit
      Align = alBottom
      Beveled = True
    end
    object DBGrid1: TDBGrid
      Left = 6
      Top = 6
      Width = 919
      Height = 195
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGridTitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'LuBUD_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 44
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuACCT_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 166
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuCOST_UNT'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 129
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Q1'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 84
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Q2'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 73
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Q3'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Q4'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 72
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Q5'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 91
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BASE_BUD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 84
          Visible = True
        end>
    end
    object DBGrid2: TDBGrid
      Left = 6
      Top = 205
      Width = 919
      Height = 202
      Align = alBottom
      BorderStyle = bsNone
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnEnter = DBGrid2Enter
      OnTitleClick = DBGridTitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'COST_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48512#49436#53076#46300
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'LuCOST_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuBUD_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #54200#49457
          Width = 33
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 44
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuACCT_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 146
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BUD_SEQNO'
          ReadOnly = True
          Title.Caption = #54637#47785
          Visible = False
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FIS_MONTH'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #50900
          Width = 28
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BASE_BUD'
          Title.Alignment = taCenter
          Title.Caption = #48176#51221#50529
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ADD_BUD'
          Title.Alignment = taCenter
          Title.Caption = #52628#44221#50529
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TRANS_BUD'
          Title.Alignment = taCenter
          Title.Caption = #51204#50857#50529
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ESTI_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52628#49328#50529
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'caRemainderMoney'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end>
    end
    object Panel4: TPanel
      Left = 6
      Top = 407
      Width = 919
      Height = 36
      Align = alBottom
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 2
      object pl_Remainder: TPanel
        Left = 790
        Top = 6
        Width = 100
        Height = 24
        Align = alLeft
        Alignment = taRightJustify
        BorderWidth = 8
        Color = clWindow
        TabOrder = 0
      end
      object Panel5: TPanel
        Left = 6
        Top = 6
        Width = 384
        Height = 24
        Align = alLeft
        BorderWidth = 8
        Caption = #49548#44228
        TabOrder = 1
      end
      object pl_basemoney: TPanel
        Left = 390
        Top = 6
        Width = 100
        Height = 24
        Align = alLeft
        Alignment = taRightJustify
        BorderWidth = 8
        Color = clWindow
        TabOrder = 2
      end
      object pl_addmoney: TPanel
        Left = 490
        Top = 6
        Width = 100
        Height = 24
        Align = alLeft
        Alignment = taRightJustify
        BorderWidth = 8
        Color = clWindow
        TabOrder = 3
      end
      object pl_transmoney: TPanel
        Left = 590
        Top = 6
        Width = 100
        Height = 24
        Align = alLeft
        Alignment = taRightJustify
        BorderWidth = 8
        Color = clWindow
        TabOrder = 4
      end
      object pl_estimoney: TPanel
        Left = 690
        Top = 6
        Width = 100
        Height = 24
        Align = alLeft
        Alignment = taRightJustify
        BorderWidth = 8
        Color = clWindow
        TabOrder = 5
      end
      object Panel6: TPanel
        Left = 890
        Top = 6
        Width = 23
        Height = 24
        Align = alClient
        Alignment = taRightJustify
        BorderWidth = 8
        ParentColor = True
        TabOrder = 6
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 509
    Width = 931
    Height = 42
    Align = alBottom
    TabOrder = 2
    object bbt_Exit: TBitBtn
      Left = 794
      Top = 6
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      TabOrder = 0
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
    object bbt_print2: TBitBtn
      Left = 8
      Top = 6
      Width = 97
      Height = 30
      Hint = #54788#51116' '#44228#51221#44284' '#44228#51221#51032' '#49345#50948#44228#51221#44620#51648' '#51665#44228#54616#50668' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_print2Click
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
    object bbt_Excel: TBitBtn
      Left = 105
      Top = 6
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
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
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 475
    Top = 117
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 234
    Top = 393
  end
  object CDSet2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterEdit = CDSet2AfterEdit
    OnCalcFields = CDSet2CalcFields
    OnNewRecord = CDSet2NewRecord
    Parameters = <>
    SQL.Strings = (
      
        '  SELECT A.FIS_YR'#9'                               FIS_YR,        ' +
        '         '
      
        '         A.COST_UNT                               COST_UNT,     ' +
        '          '
      
        '         A.BUD_CD'#9'                               BUD_CD,        ' +
        '         '
      
        '         A.ACCT_CD'#9'                               ACCT_CD,      ' +
        '          '
      '         C.CD_YN CD_YN,'
      
        '         A.BUD_SEQNO                              BUD_SEQNO ,   ' +
        '          '
      
        '         A.FIS_MONTH'#9'                             FIS_MONTH ,   ' +
        '          '
      
        '         FLOOR(ISNULL(SUM(A.BASE_BUD ),0) /1000)  BASE_BUD,     ' +
        '          '
      
        '         FLOOR(ISNULL(SUM(A.ADD_BUD  ),0) /1000)  ADD_BUD,      ' +
        '          '
      
        '         FLOOR(ISNULL(SUM(A.TRANS_BUD),0) /1000)  TRANS_BUD,    ' +
        '          '
      
        '         FLOOR(ISNULL(SUM(A.ESTI_MONY),0) /1000)  ESTI_MONY     ' +
        '          '
      '    FROM GCBGEXTT A , GCCACCTT C'
      '   WHERE A.ACCT_CD = C.ACCT_CD'
      'AND A.FIS_YR = '#39'2005'#39
      '     AND A.COST_UNT LIKE '#39'22BB'#39
      '     AND A.BUD_CD   LIKE '#39'1'#39
      '     AND A.ACCT_CD  LIKE '#39'41120'#39
      
        '  GROUP BY A.FIS_YR,A.COST_UNT,A.BUD_CD,A.ACCT_CD,A.BUD_SEQNO,A.' +
        'FIS_MONTH , C.CD_YN'
      
        '  ORDER BY A.FIS_YR,A.COST_UNT,A.BUD_CD,A.ACCT_CD,A.FIS_MONTH   ' +
        '          ')
    Left = 200
    Top = 398
    object CDSet2FIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDSet2COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet2BUD_CD: TStringField
      FieldName = 'BUD_CD'
      Size = 1
    end
    object CDSet2ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet2BUD_SEQNO: TIntegerField
      FieldName = 'BUD_SEQNO'
    end
    object CDSet2FIS_MONTH: TStringField
      FieldName = 'FIS_MONTH'
      Size = 2
    end
    object CDSet2BASE_BUD: TBCDField
      FieldName = 'BASE_BUD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet2ADD_BUD: TBCDField
      FieldName = 'ADD_BUD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet2TRANS_BUD: TBCDField
      FieldName = 'TRANS_BUD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet2ESTI_MONY: TFloatField
      FieldName = 'ESTI_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSet2StringField: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      Lookup = True
    end
    object CDSet2StringField2: TStringField
      DisplayLabel = #54200#49457#44396#48516
      DisplayWidth = 2
      FieldKind = fkLookup
      FieldName = 'LuBUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BUD_CD'
      Lookup = True
    end
    object CDSet2StringField3: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2caRemainderMoney: TCurrencyField
      DisplayLabel = #51092#50529
      DisplayWidth = 13
      FieldKind = fkCalculated
      FieldName = 'caRemainderMoney'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet2CD_YN: TStringField
      FieldName = 'CD_YN'
      Size = 1
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT A.FIS_YR        FIS_YR,'
      '        A.COST_UNT      COST_UNT,'
      '        A.BUD_CD        BUD_CD,'
      '        A.ACCT_CD        ACCT_CD,'
      '        ISNULL(SUM(A.BASE_BUD), 0)               BASE_BUD      ,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'01'#39' THEN A.BASE_BUD /1' +
        '000'
      '                             WHEN '#39'02'#39' THEN A.BASE_BUD /1000'
      '                             WHEN '#39'03'#39' THEN A.BASE_BUD /1000'
      '                             ELSE 0 END), 0) Q1,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'04'#39' THEN A.BASE_BUD /1' +
        '000'
      '                             WHEN '#39'05'#39' THEN A.BASE_BUD /1000'
      '                             WHEN '#39'06'#39' THEN A.BASE_BUD /1000'
      '                             ELSE 0 END), 0) Q2,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'07'#39' THEN A.BASE_BUD /1' +
        '000'
      '                             WHEN '#39'08'#39' THEN A.BASE_BUD /1000'
      '                             WHEN '#39'09'#39' THEN A.BASE_BUD /1000'
      '                             ELSE 0 END), 0) Q3,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'10'#39' THEN A.BASE_BUD /1' +
        '000'
      '                             WHEN '#39'11'#39' THEN A.BASE_BUD /1000'
      '                             WHEN '#39'12'#39' THEN A.BASE_BUD /1000'
      '                             ELSE 0 END), 0) Q4,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'99'#39' THEN A.BASE_BUD /1' +
        '000'
      '                             ELSE 0 END), 0) Q5,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'01'#39' THEN A.ADD_BUD /10' +
        '00'
      '                             WHEN '#39'02'#39' THEN A.ADD_BUD /1000'
      '                             WHEN '#39'03'#39' THEN A.ADD_BUD /1000'
      '                             ELSE 0 END), 0) AQ1,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'04'#39' THEN A.ADD_BUD /10' +
        '00'
      '                             WHEN '#39'05'#39' THEN A.ADD_BUD /1000'
      '                             WHEN '#39'06'#39' THEN A.ADD_BUD /1000'
      '                             ELSE 0 END), 0) AQ2,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'07'#39' THEN A.ADD_BUD /10' +
        '00'
      '                             WHEN '#39'08'#39' THEN A.ADD_BUD /1000'
      '                             WHEN '#39'09'#39' THEN A.ADD_BUD /1000'
      '                             ELSE 0 END), 0) AQ3,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'10'#39' THEN A.ADD_BUD /10' +
        '00'
      '                             WHEN '#39'11'#39' THEN A.ADD_BUD /1000'
      '                             WHEN '#39'12'#39' THEN A.ADD_BUD /1000'
      '                             ELSE 0 END), 0) AQ4,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'01'#39' THEN A.TRANS_BUD /' +
        '1000'
      '                             WHEN '#39'02'#39' THEN A.TRANS_BUD /1000'
      '                             WHEN '#39'03'#39' THEN A.TRANS_BUD /1000'
      '                             ELSE 0 END), 0) TQ1,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'04'#39' THEN A.TRANS_BUD /' +
        '1000'
      '                             WHEN '#39'05'#39' THEN A.TRANS_BUD /1000'
      '                             WHEN '#39'06'#39' THEN A.TRANS_BUD /1000'
      '                             ELSE 0 END), 0) TQ2,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'07'#39' THEN A.TRANS_BUD /' +
        '1000'
      '                             WHEN '#39'08'#39' THEN A.TRANS_BUD /1000'
      '                             WHEN '#39'09'#39' THEN A.TRANS_BUD /1000'
      '                             ELSE 0 END), 0) TQ3,'
      
        '        ISNULL(SUM(CASE A.FIS_MONTH WHEN '#39'10'#39' THEN A.TRANS_BUD /' +
        '1000'
      '                             WHEN '#39'11'#39' THEN A.TRANS_BUD /1000'
      '                             WHEN '#39'12'#39' THEN A.TRANS_BUD /1000'
      '                             ELSE 0 END), 0) TQ4'
      '  FROM GCBGEXTT A, CCDEPART B, GCCACCTT C'
      ' WHERE A.FIS_YR = '#39'2005'#39
      '   AND A.HOSPI  LIKE '#39'3%'#39
      '   AND CONVERT(VARCHAR(10), A.BUD_SEQNO) LIKE '#39'1%'#39
      '   AND'#9'A.COST_UNT  LIKE '#39'%'#39
      '   AND A.BUD_CD    LIKE '#39'%'#39
      '   AND A.ACCT_CD   LIKE '#39'%'#39
      
        '   AND'#9'CONVERT(NUMERIC(4), A.FIS_MONTH) >  CONVERT(NUMERIC(4), C' +
        'ASE '#39'0'#39' WHEN '#39'0'#39' THEN 0  ELSE (CONVERT(NUMERIC(4), '#39'0'#39') - 1)*3 E' +
        'ND)'
      
        '   AND'#9'CONVERT(NUMERIC(4), A.FIS_MONTH) <= CONVERT(NUMERIC(4), C' +
        'ASE '#39'0'#39' WHEN '#39'0'#39' THEN 99 ELSE  CONVERT(NUMERIC(4), '#39'0'#39') * 3     ' +
        'END)'
      '   AND A.COST_UNT = B.DEPT_CD'
      '   AND C.ACCT_CD  = A.ACCT_CD'
      '   AND A.ACCT_CD IN (SELECT ACCT_CD'
      '                       FROM GCCACCTT'
      
        '                      WHERE (BUD_CALC = CASE '#39'4'#39' WHEN '#39'3'#39' THEN '#39 +
        '3'#39' WHEN '#39'1'#39' THEN '#39'1'#39' ELSE '#39'1'#39' END'
      
        '                         OR  BUD_CALC = CASE '#39'4'#39'  WHEN '#39'3'#39' THEN ' +
        #39'3'#39' WHEN '#39'1'#39' THEN '#39'2'#39' ELSE '#39'2'#39' END'
      
        '                         OR  BUD_CALC = CASE '#39'4'#39'  WHEN '#39'3'#39' THEN ' +
        #39'3'#39' WHEN '#39'1'#39' THEN '#39'1'#39' ELSE '#39'3'#39' END'
      
        '                         OR  BUD_CALC = CASE '#39'4'#39'  WHEN '#39'3'#39' THEN ' +
        #39'3'#39' WHEN '#39'1'#39' THEN '#39'4'#39' END ))'
      '   GROUP BY  A.FIS_YR,A.COST_UNT,A.BUD_CD, A.ACCT_CD')
    Left = 432
    Top = 113
    object CDSet1BUD_CD: TStringField
      DisplayLabel = #54200#49457#53076#46300
      FieldName = 'BUD_CD'
      Size = 1
    end
    object CDSet1LuBUD_CD: TStringField
      DisplayLabel = #54200#49457
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuBUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BUD_CD'
      Lookup = True
    end
    object CDSet1FIS_YR: TStringField
      DisplayLabel = #45380#46020
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      Lookup = True
    end
    object CDSet1BASE_BUD: TBCDField
      DisplayLabel = #50672#44036#48176#51221#50529
      FieldName = 'BASE_BUD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1Q1: TBCDField
      DisplayLabel = '1'#48516#44592
      FieldName = 'Q1'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1Q2: TBCDField
      DisplayLabel = '2'#48516#44592
      FieldName = 'Q2'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1Q3: TBCDField
      DisplayLabel = '3'#48516#44592
      FieldName = 'Q3'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1Q4: TBCDField
      DisplayLabel = '4'#48516#44592
      FieldName = 'Q4'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1Q5: TBCDField
      DisplayLabel = #49688#49884#48176#51221#50529
      FieldName = 'Q5'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1LuACCT_LEVL: TIntegerField
      FieldKind = fkLookup
      FieldName = 'LuACCT_LEVL'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'LEVL'
      KeyFields = 'ACCT_CD'
      Visible = False
      Lookup = True
    end
    object CDSet1CaBASE_BUD: TFloatField
      DisplayLabel = #49688#49884#48176#51221#50529
      FieldKind = fkCalculated
      FieldName = 'CaBASE_BUD'
      Visible = False
      DisplayFormat = '#,##0'
      Calculated = True
    end
  end
  object DBSumList1: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'BASE_BUD'
      end
      item
        GroupOperation = goSum
        FieldName = 'ADD_BUD'
      end
      item
        GroupOperation = goSum
        FieldName = 'TRANS_BUD'
      end
      item
        GroupOperation = goSum
        FieldName = 'ESTI_MONY'
      end
      item
        GroupOperation = goSum
        FieldName = 'caRemainderMoney'
      end>
    DataSet = CDSet2
    SumListChanged = DBSumList1SumListChanged
    Left = 478
    Top = 361
  end
  object ADOQuery1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 536
    Top = 109
  end
end
