object GC7120SO: TGC7120SO
  Left = 360
  Top = 194
  AutoScroll = False
  Caption = #51088#49328#51060#46041#46321#47197'('#49324#50857#48512#49436#50857') (GC7120SO)'
  ClientHeight = 605
  ClientWidth = 981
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 981
    Height = 82
    Align = alTop
    TabOrder = 0
    object Label13: TLabel
      Left = 10
      Top = 16
      Width = 52
      Height = 12
      Caption = #49324#50857#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = Label13Click
    end
    object BitBtnSel: TBitBtn
      Left = 778
      Top = 43
      Width = 100
      Height = 35
      Caption = #51312#54924
      TabOrder = 0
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
    object Edit3: TEdit
      Left = 75
      Top = 13
      Width = 67
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnExit = DBGrid5ColExit
      OnKeyDown = Edit3KeyDown
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 144
      Top = 13
      Width = 164
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU2
      TabOrder = 2
      OnClick = DBLCBoxCUClick
      OnKeyDown = DBLCBoxCUKeyDown
    end
    object RadioGroup1: TRadioGroup
      Left = 5
      Top = 40
      Width = 414
      Height = 38
      Caption = #51221#47148#49692#49436
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        #44288#47532#48264#54840
        #44228#51221'/'#54408#47749'/'#44508#44201
        #54408#47749'/'#44508#44201)
      TabOrder = 3
    end
    object BitBtnEnd: TBitBtn
      Left = 877
      Top = 43
      Width = 100
      Height = 35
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
    object Btn_Prn: TBitBtn
      Left = 483
      Top = 43
      Width = 150
      Height = 35
      Caption = #51088#49328#51060#46041#48372#44256#49436
      TabOrder = 5
      OnClick = Btn_PrnClick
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
  object Panel2: TPanel
    Left = 0
    Top = 130
    Width = 981
    Height = 475
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 0
      Top = 0
      Width = 981
      Height = 475
      ActivePage = TabSheet1
      Align = alClient
      TabOrder = 0
      OnChange = PageControl1Change
      object TabSheet1: TTabSheet
        Caption = #51088#49328#51312#54924#48143' '#51060#46041#50836#52397
        object DBGrid5: TDBGridEH
          Left = 0
          Top = 0
          Width = 973
          Height = 401
          Align = alClient
          BorderStyle = bsNone
          DataSource = DS12
          FixedColor = 11184727
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnColExit = DBGrid5ColExit
          OnEditButtonClick = DBGrid5EditButtonClick
          OnKeyDown = DBGrid5KeyDown
          OnTitleClick = DBGrid5TitleClick
          FooterRowCount = 0
          FrozenCols = 6
          TitleHeight = 0
          TitleLines = 0
          RowsHeight = 0
          RowLines = 0
          DrawMemoText = False
          Columns = <
            item
              Color = 15263976
              FieldName = 'MGTNO'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 74
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'MODEL_NM'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 230
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'SZ'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 90
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'ACCT_CD'
              Title.Alignment = taCenter
              Title.Caption = #44228#51221
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 44
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'ACQ_DTE'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 78
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'ENDUYR'
              Title.Alignment = taCenter
              Title.Caption = #45380#49688
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 28
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'ACQ_PRC'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 80
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              ButtonStyle = cbsEllipsis
              FieldName = 'ASSET_OPER_DEPT'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 57
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'lu_newdeptcd'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 100
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'lu_bldg'
              Title.Alignment = taCenter
              Title.Caption = #44148#47932
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 50
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'FLOOR'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 20
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              FieldName = 'POS'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 60
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'PART'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 35
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'ROOM'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 35
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'ROOM_NM'
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 100
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end
            item
              Color = 15263976
              FieldName = 'ETC_IP'
              ReadOnly = True
              Title.Alignment = taCenter
              Title.TitleButton = False
              Title.SortMarker = smNoneEh
              Title.EndEllipsis = False
              Width = 120
              AlwaysShowEditButton = False
              EndEllipsis = False
              DropDownWidth = 0
              AutoDropDown = False
            end>
        end
        object Panel3: TPanel
          Left = 0
          Top = 401
          Width = 973
          Height = 47
          Align = alBottom
          TabOrder = 1
          object BtnExcel: TBitBtn
            Left = 765
            Top = 7
            Width = 100
            Height = 35
            Caption = 'Excel'
            TabOrder = 0
            OnClick = BtnExcelClick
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
          object BtnSve1: TBitBtn
            Left = 868
            Top = 7
            Width = 100
            Height = 35
            Caption = #51060#46041#50836#52397
            TabOrder = 1
            OnClick = BtnSve1Click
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
        end
      end
      object TabSheet3: TTabSheet
        Caption = #44288#47532#48264#54840#48324' '#51312#54924
        ImageIndex = 2
        object Splitter1: TSplitter
          Left = 0
          Top = 200
          Width = 973
          Height = 5
          Cursor = crVSplit
          Align = alBottom
          Beveled = True
          Visible = False
        end
        object Panel4: TPanel
          Left = 0
          Top = 401
          Width = 973
          Height = 47
          Align = alBottom
          TabOrder = 0
          object BitBtn1: TBitBtn
            Left = 769
            Top = 7
            Width = 100
            Height = 35
            Caption = #50836#52397#49325#51228
            TabOrder = 1
            OnClick = BitBtn1Click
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
          object BtnSve2: TBitBtn
            Left = 868
            Top = 7
            Width = 100
            Height = 35
            Caption = #51060#46041#50836#52397
            TabOrder = 0
            OnClick = BtnSve2Click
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
        end
        object pl_movedata: TPanel
          Left = 0
          Top = 205
          Width = 973
          Height = 196
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          Visible = False
          object Panel9: TPanel
            Left = 0
            Top = 0
            Width = 973
            Height = 36
            Align = alTop
            BorderWidth = 8
            Caption = #50836#52397' '#49849#51064#44148#51473' '#49849#51064#51068#51088#44032' '#44221#44284#46104#51648' '#50500#45768#54620' '#51060#46041' '#50836#52397#51088#49328' '#47785#47197'  (Title'#51012' '#53364#47533#54616#49884#47732' '#51221#47148#46121#45768#45796'.)'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = 4227072
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object DBGrid2: TDBGrid
            Left = 0
            Top = 36
            Width = 973
            Height = 160
            Align = alClient
            BorderStyle = bsNone
            DataSource = DS23
            FixedColor = 11184727
            ImeName = #54620#44397#50612'('#54620#44544')'
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ReadOnly = True
            TabOrder = 1
            TitleFont.Charset = HANGEUL_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnTitleClick = GridTitleSortToggle
            Columns = <
              item
                Alignment = taCenter
                Color = 12902911
                Expanded = False
                FieldName = 'MV_DTE'
                Title.Alignment = taCenter
                Width = 75
                Visible = True
              end
              item
                Color = clInfoBk
                Expanded = False
                FieldName = 'MGTNO'
                Title.Alignment = taCenter
                Title.Caption = #44288#47532#48264#54840
                Width = 63
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'MODEL_NM'
                Title.Alignment = taCenter
                Title.Caption = #47932#54408#47749
                Width = 224
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'SZ'
                Title.Alignment = taCenter
                Title.Caption = #44508#44201
                Width = 80
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'ACCT_CD'
                Title.Alignment = taCenter
                Title.Caption = #44228#51221
                Width = 61
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'ACQ_DTE'
                Title.Alignment = taCenter
                Title.Caption = #52712#46301#51068
                Width = 80
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Color = clInfoBk
                Expanded = False
                FieldName = 'NEW_DEPT_CD'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436
                Width = 79
                Visible = True
              end
              item
                Color = clInfoBk
                Expanded = False
                FieldName = 'lu_newdeptnm'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                Width = 95
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NEW_USEDEPT_CD'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'lu_new_usedept_nm'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'NEW_POS'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#51116#47932#50948#52824
                Width = 152
                Visible = True
              end>
          end
        end
        object Panel10: TPanel
          Left = 0
          Top = 0
          Width = 973
          Height = 200
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 2
          object DBGrid3: TDBGrid
            Left = 0
            Top = 0
            Width = 973
            Height = 200
            Align = alClient
            BorderStyle = bsNone
            DataSource = DS22
            FixedColor = 11184727
            ImeName = #54620#44397#50612'('#54620#44544')'
            Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 0
            TitleFont.Charset = HANGEUL_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -12
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnColExit = DBGrid3ColExit
            OnEditButtonClick = DBGrid3EditButtonClick
            OnKeyDown = DBGrid3KeyDown
            OnTitleClick = GridTitleSortToggle
            Columns = <
              item
                Color = clInfoBk
                Expanded = False
                FieldName = 'MGTNO'
                Title.Alignment = taCenter
                Title.Caption = #44288#47532#48264#54840
                Width = 70
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'MODEL_NM'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #47932#54408#47749
                Width = 283
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'SZ'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #44508#44201
                Width = 80
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'ACCT_CD'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #44228#51221
                Width = 61
                Visible = True
              end
              item
                Color = 15263976
                Expanded = False
                FieldName = 'ACQ_DTE'
                ReadOnly = True
                Title.Alignment = taCenter
                Title.Caption = #52712#46301#51068
                Width = 80
                Visible = True
              end
              item
                ButtonStyle = cbsEllipsis
                Color = clInfoBk
                Expanded = False
                FieldName = 'NEW_DEPT_CD'
                Title.Caption = #51064#49688#49324#50857#48512#49436
                Width = 98
                Visible = True
              end
              item
                Color = clInfoBk
                Expanded = False
                FieldName = 'lu_newdeptnm'
                Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                Width = 107
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NEW_USEDEPT_CD'
                Title.Caption = #51064#49688#49324#50857#48512#49436
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'lu_new_usedept_nm'
                Title.Caption = #51064#49688#49324#50857#48512#49436#47749
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'NEW_POS'
                Title.Alignment = taCenter
                Title.Caption = #51064#49688#51116#47932#50948#52824
                Width = 152
                Visible = True
              end>
          end
        end
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 82
    Width = 981
    Height = 48
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 2
    object me_mvReason: TMemo
      Left = 321
      Top = 6
      Width = 654
      Height = 36
      Align = alClient
      BorderStyle = bsNone
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object Panel6: TPanel
      Left = 234
      Top = 6
      Width = 87
      Height = 36
      Align = alLeft
      Caption = #51060#46041#49324#50976
      TabOrder = 1
    end
    object Panel7: TPanel
      Left = 6
      Top = 6
      Width = 228
      Height = 36
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 2
      object Label3: TLabel
        Left = 14
        Top = 10
        Width = 48
        Height = 12
        Caption = #44288#47532#48264#54840
        Transparent = False
      end
      object SpeedButton1: TSpeedButton
        Left = 195
        Top = 6
        Width = 23
        Height = 22
        Flat = True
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
        OnClick = SpeedButton1Click
      end
      object ed_mgtno: TEdit
        Left = 71
        Top = 6
        Width = 121
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnKeyDown = ed_mgtnoKeyDown
      end
    end
  end
  object DS31: TDataSource
    DataSet = CDSET31
    OnDataChange = DS31DataChange
    Left = 70
    Top = 230
  end
  object DS32: TDataSource
    DataSet = CDSET32
    Left = 69
    Top = 266
  end
  object DS22: TDataSource
    DataSet = CDSET22
    Left = 345
    Top = 307
  end
  object DS12: TDataSource
    DataSet = CDSET12
    Left = 335
    Top = 180
  end
  object DSRepNameTr: TDataSource
    DataSet = CDSetRepNameTr
    Left = 72
    Top = 194
  end
  object CDSetRepNameTr: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 32
    Top = 194
    object CDSetRepNameTrDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetRepNameTrDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSetRepNameTrSUP_DEPT_CD: TStringField
      FieldName = 'SUP_DEPT_CD'
    end
    object CDSetRepNameTrCOST_YN: TStringField
      FieldName = 'COST_YN'
    end
    object CDSetRepNameTrDEPT_LEVEL: TIntegerField
      FieldName = 'DEPT_LEVEL'
    end
    object CDSetRepNameTrT_LEVEL: TIntegerField
      FieldName = 'T_LEVEL'
    end
    object CDSetRepNameTrS_NO: TIntegerField
      FieldName = 'S_NO'
    end
  end
  object CDSET31: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 32
    Top = 234
    object CDSET31OLD_DEPT_CD: TStringField
      FieldName = 'OLD_DEPT_CD'
    end
    object CDSET31DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 60
    end
  end
  object CDSET12: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    BeforePost = CDSET12BeforePost
    ParamCheck = False
    Parameters = <>
    Prepared = True
    Left = 279
    Top = 181
    object CDSET12MGTNO: TStringField
      DisplayLabel = #44288#47532#48264#54840
      FieldName = 'MGTNO'
      ReadOnly = True
    end
    object CDSET12MODEL_NM: TStringField
      DisplayLabel = #47932#54408#47749
      DisplayWidth = 60
      FieldName = 'MODEL_NM'
      ReadOnly = True
      Size = 50
    end
    object CDSET12SZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      ReadOnly = True
    end
    object CDSET12ACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      ReadOnly = True
    end
    object CDSET12ACCT_NM: TStringField
      DisplayLabel = #44228#51221#47749
      FieldName = 'ACCT_NM'
      ReadOnly = True
    end
    object CDSET12ACQ_DTE: TStringField
      DisplayLabel = #52712#46301#51068#51088
      FieldName = 'ACQ_DTE'
      ReadOnly = True
      EditMask = '####/##/##;0;'
    end
    object CDSET12ACQ_PRC: TFloatField
      DisplayLabel = #52712#46301#44552#50529
      FieldName = 'ACQ_PRC'
      ReadOnly = True
      DisplayFormat = '#,##0'
    end
    object CDSET12ENDUYR: TIntegerField
      DisplayLabel = #45236#50857#45380#49688
      FieldName = 'ENDUYR'
    end
    object CDSET12ASSET_OPER_DEPT: TStringField
      DisplayLabel = #49324#50857#48512#49436
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET12lu_newdeptcd: TStringField
      DisplayLabel = #49324#50857#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'lu_newdeptcd'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_OPER_DEPT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET12lu_bldg: TStringField
      DisplayLabel = #44148#47932#47749
      FieldKind = fkLookup
      FieldName = 'lu_bldg'
      LookupDataSet = GC7DMS.CDSetRoom
      LookupKeyFields = 'mst_cd'
      LookupResultField = 'mst_nm'
      KeyFields = 'BLDG'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSET12FLOOR: TStringField
      DisplayLabel = #52789
      FieldName = 'FLOOR'
    end
    object CDSET12PART: TStringField
      FieldName = 'PART'
    end
    object CDSET12HOSPI: TStringField
      DisplayLabel = #49324#50629#51109
      FieldName = 'HOSPI'
    end
    object CDSET12ROOM: TStringField
      FieldName = 'ROOM'
    end
    object CDSET12ROOM_NM: TStringField
      DisplayLabel = #49892#48169#47749
      FieldName = 'ROOM_NM'
      ReadOnly = True
    end
    object CDSET12POS: TStringField
      DisplayLabel = #51116#47932#50948#52824
      FieldName = 'POS'
    end
    object CDSET12ETC_IP: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'ETC_IP'
    end
    object CDSET12BLDG: TStringField
      DisplayLabel = #44148#47932#53076#46300
      FieldName = 'BLDG'
    end
    object CDSET12NEW_DEPT_CD: TStringField
      DisplayLabel = '  '
      FieldName = 'NEW_DEPT_CD'
    end
  end
  object CDSET32: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 36
    Top = 267
    object CDSET32lu_newdeptcd: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_newdeptcd'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSET32MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSET32MODEL_NM: TStringField
      DisplayWidth = 60
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSET32SZ: TStringField
      FieldName = 'SZ'
    end
    object CDSET32ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSET32ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
    end
    object CDSET32NEW_DEPT_CD: TStringField
      FieldName = 'NEW_DEPT_CD'
    end
    object CDSET32MV_DTE: TStringField
      FieldName = 'MV_DTE'
    end
    object CDSET32REGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object CDSET32CHK_YN: TStringField
      FieldName = 'CHK_YN'
    end
    object CDSET32HOSPI: TStringField
      FieldName = 'HOSPI'
    end
  end
  object CDSET22: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = CDSET22AfterInsert
    BeforePost = CDSET22BeforePost
    AfterScroll = CDSET22AfterScroll
    Parameters = <>
    SQL.Strings = (
      '  SELECT'
      '        A.MGTNO                        MGTNO,'
      '        C.REGDTE                       REGDTE,'
      '        C.MV_DTE                       MV_DTE,'
      '        B.MODEL_NM                     MODEL_NM,'
      '        ISNULL(B.SZ, '#39' '#39')            SZ,'
      '        B.ACQ_DTE                      ACQ_DTE,'
      '        B.ACQ_PRC                      ACQ_PRC,'
      '        A.ACCT_CD                      ACCT_CD,'
      '        A.ASSET_OPER_DEPT              ASSET_OPER_DEPT,'
      '        ISNULL(C.NEW_COST_UNT, '#39' '#39')  NEW_DEPT_CD,'
      '        ISNULL(C.NEW_POS, '#39' '#39')       NEW_POS,'
      '        ISNULL(C.OLD_POS, '#39' '#39')       POS'
      '  FROM GCFXASTT A, GCFXASDT B, GCFXMVDT C'
      '  WHERE 1=0')
    Left = 278
    Top = 311
    object CDSET22MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSET22MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSET22SZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSET22ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      Size = 10
    end
    object CDSET22ACQ_PRC: TBCDField
      FieldName = 'ACQ_PRC'
      Precision = 16
      Size = 2
    end
    object CDSET22ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSET22ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSET22POS: TStringField
      FieldName = 'POS'
      Size = 10
    end
    object CDSET22NEW_DEPT_CD: TStringField
      FieldName = 'NEW_DEPT_CD'
      Size = 5
    end
    object CDSET22NEW_POS: TStringField
      FieldName = 'NEW_POS'
      Size = 10
    end
    object CDSET22lu_newdeptnm: TStringField
      DisplayWidth = 80
      FieldKind = fkLookup
      FieldName = 'lu_newdeptnm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      LookupCache = True
      Size = 80
      Lookup = True
    end
    object CDSET22REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSET22MV_DTE: TStringField
      FieldName = 'MV_DTE'
      Size = 10
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    BeforePost = CDSET22BeforePost
    Parameters = <>
    Left = 36
    Top = 299
    object StringField1: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object StringField2: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object StringField3: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object StringField4: TStringField
      FieldName = 'ACQ_DTE'
      Size = 10
    end
    object BCDField1: TBCDField
      FieldName = 'ACQ_PRC'
      Precision = 16
      Size = 2
    end
    object StringField5: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField6: TStringField
      FieldName = 'ASSET_USE_DEPT'
      Size = 5
    end
    object StringField7: TStringField
      DisplayWidth = 20
      FieldName = 'NEW_DEPT_CD'
    end
    object StringField8: TStringField
      DisplayWidth = 20
      FieldName = 'NEW_USEDEPT_CD'
    end
    object StringField9: TStringField
      DisplayWidth = 20
      FieldName = 'NEW_POS'
    end
    object StringField10: TStringField
      FieldName = 'POS'
      Size = 10
    end
    object StringField11: TStringField
      DisplayWidth = 80
      FieldKind = fkLookup
      FieldName = 'lu_newdeptnm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      Size = 80
      Lookup = True
    end
    object StringField12: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_new_usedept_nm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_USEDEPT_CD'
      Size = 80
      Lookup = True
    end
  end
  object DS23: TDataSource
    DataSet = CDSET23
    Left = 331
    Top = 488
  end
  object CDSET23: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterInsert = CDSET22AfterInsert
    BeforePost = CDSET22BeforePost
    AfterScroll = CDSET22AfterScroll
    Parameters = <>
    SQL.Strings = (
      '  SELECT'
      '        A.MGTNO                        MGTNO,'
      '        C.REGDTE                       REGDTE,'
      '        C.MV_DTE                       MV_DTE,'
      '        B.MODEL_NM                     MODEL_NM,'
      '        ISNULL(B.SZ, '#39' '#39')            SZ,'
      '        B.ACQ_DTE                      ACQ_DTE,'
      '        B.ACQ_PRC                      ACQ_PRC,'
      '        A.ACCT_CD                      ACCT_CD,'
      '        A.ASSET_OPER_DEPT              ASSET_OPER_DEPT,'
      '        ISNULL(C.NEW_COST_UNT, '#39' '#39')  NEW_DEPT_CD,'
      '        ISNULL(C.NEW_POS, '#39' '#39')       NEW_POS,'
      '        ISNULL(C.OLD_POS, '#39' '#39')       POS    '
      '  FROM GCFXASTT A, GCFXASDT B, GCFXMVDT C'
      '  WHERE 1=0')
    Left = 267
    Top = 486
    object StringField13: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object StringField14: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object StringField15: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object StringField16: TStringField
      FieldName = 'ACQ_DTE'
      Size = 10
    end
    object BCDField2: TBCDField
      FieldName = 'ACQ_PRC'
      Precision = 16
      Size = 2
    end
    object StringField17: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField18: TStringField
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object StringField19: TStringField
      FieldName = 'POS'
      Size = 10
    end
    object StringField20: TStringField
      FieldName = 'NEW_DEPT_CD'
      Size = 5
    end
    object StringField21: TStringField
      FieldName = 'NEW_POS'
      Size = 10
    end
    object StringField22: TStringField
      DisplayWidth = 80
      FieldKind = fkLookup
      FieldName = 'lu_newdeptnm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      LookupCache = True
      Size = 80
      Lookup = True
    end
    object StringField23: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object StringField24: TStringField
      DisplayLabel = #51060#46041' '#49849#51064#51068
      FieldName = 'MV_DTE'
      EditMask = '####-##-##;0;'
      Size = 10
    end
  end
end
