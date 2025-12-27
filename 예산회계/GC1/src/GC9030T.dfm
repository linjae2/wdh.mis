object GC9030S: TGC9030S
  Left = 403
  Top = 149
  BorderStyle = bsSingle
  Caption = 'GC9030S'
  ClientHeight = 660
  ClientWidth = 879
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PrintScale = poPrintToFit
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label7: TLabel
    Left = 16
    Top = 19
    Width = 84
    Height = 12
    Caption = #44032' '#50517' '#47448' '#50668' '#48512
    Color = clWhite
    Font.Charset = HANGEUL_CHARSET
    Font.Color = 2386943
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 879
    Height = 660
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 5
    TabOrder = 0
    object RzPageControl1: TRzPageControl
      Left = 5
      Top = 5
      Width = 869
      Height = 650
      ActivePage = TabSheet1
      Align = alClient
      TabIndex = 0
      TabOrder = 0
      OnPageChange = RzPageControl1PageChange
      FixedDimension = 18
      object TabSheet1: TRzTabSheet
        Caption = #44144#47000#52376#44288#47532
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 361
          Height = 587
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 0
          object Panel9: TPanel
            Left = 0
            Top = 71
            Width = 361
            Height = 516
            Align = alLeft
            BevelInner = bvLowered
            BorderWidth = 4
            Caption = 'Panel7'
            TabOrder = 0
            object dbgd_Vendor: TDBGrid
              Left = 6
              Top = 6
              Width = 349
              Height = 504
              Hint = #53076#46300' '#46608#45716' '#51228#51312#54924#49324#47484' '#49440#53469#54980' '#51089#50629' '#54616#49464#50836'!'
              Align = alClient
              DataSource = DS_Vendor
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
              ParentFont = False
              TabOrder = 0
              TitleFont.Charset = HANGEUL_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -13
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              Columns = <
                item
                  Color = clSilver
                  Expanded = False
                  FieldName = 'VENDOR_CD'
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = clNavy
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #53076#46300
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clWindowText
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 51
                  Visible = True
                end
                item
                  Color = clSilver
                  Expanded = False
                  FieldName = 'VENDOR_NM'
                  ReadOnly = True
                  Title.Alignment = taCenter
                  Title.Caption = #44144' '#47000' '#52376' '#47749
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clWindowText
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 125
                  Visible = True
                end
                item
                  Color = clSilver
                  Expanded = False
                  FieldName = 'BIZSNO'
                  Title.Alignment = taCenter
                  Title.Caption = #49324#50629#51088#46321#47197#48264#54840
                  Title.Font.Charset = HANGEUL_CHARSET
                  Title.Font.Color = clWindowText
                  Title.Font.Height = -12
                  Title.Font.Name = #44404#47548#52404
                  Title.Font.Style = []
                  Width = 95
                  Visible = True
                end
                item
                  Color = clSilver
                  Expanded = False
                  FieldName = 'PRESI'
                  Title.Alignment = taCenter
                  Title.Caption = #45824#54364#51088
                  Visible = True
                end>
            end
          end
          object Panel10: TPanel
            Left = 0
            Top = 0
            Width = 361
            Height = 71
            Align = alTop
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            object sbFindBizNo: TSpeedButton
              Left = 267
              Top = 15
              Width = 64
              Height = 22
              Hint = #53076#46300', '#53076#46300#47749#51004#47196' '#44160#49353
              Caption = #51312#54924
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000130B0000130B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
                300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
                330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
                333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
                339977FF777777773377000BFB03333333337773FF733333333F333000333333
                3300333777333333337733333333333333003333333333333377333333333333
                333333333333333333FF33333333333330003333333333333777333333333333
                3000333333333333377733333333333333333333333333333333}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = sbFindBizNoClick
            end
            object edtBizNo: TEdit
              Left = 10
              Top = 17
              Width = 247
              Height = 20
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 0
              OnKeyPress = edtBizNoKeyPress
            end
            object rgKbn: TRadioGroup
              Left = 12
              Top = 37
              Width = 327
              Height = 30
              Columns = 4
              Font.Charset = HANGEUL_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = #44404#47548#52404
              Font.Style = []
              ItemIndex = 1
              Items.Strings = (
                #44144#47000#52376#53076#46300
                #44144#47000#52376#47749
                #49324#50629#51088#48264#54840
                #45824#54364#51088)
              ParentFont = False
              TabOrder = 1
              OnClick = rgKbnClick
            end
          end
        end
        object Panel3: TPanel
          Left = 361
          Top = 0
          Width = 504
          Height = 587
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 504
            Height = 587
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            ParentShowHint = False
            ShowHint = False
            TabOrder = 0
            TabStop = True
            object Label14: TLabel
              Left = 18
              Top = 24
              Width = 84
              Height = 12
              Caption = #44144'    '#47000'    '#52376
            end
            object Label15: TLabel
              Left = 18
              Top = 47
              Width = 84
              Height = 12
              Caption = #49324#50629#51088#46321#47197#48264#54840
            end
            object Label17: TLabel
              Left = 18
              Top = 70
              Width = 84
              Height = 12
              Caption = #45824'    '#54364'    '#51088
            end
            object Label18: TLabel
              Left = 18
              Top = 162
              Width = 84
              Height = 12
              Caption = #51452'          '#49548
            end
            object Label19: TLabel
              Left = 18
              Top = 93
              Width = 84
              Height = 12
              Caption = #50629'          '#51333
            end
            object Label20: TLabel
              Left = 18
              Top = 116
              Width = 84
              Height = 12
              Caption = #50629'          '#53468
            end
            object Label22: TLabel
              Left = 18
              Top = 185
              Width = 84
              Height = 12
              Caption = 'F  A  X  '#48264' '#54840
            end
            object Label1: TLabel
              Left = 18
              Top = 206
              Width = 84
              Height = 12
              Caption = 'E-Mail   '#51452' '#49548
            end
            object Label3: TLabel
              Left = 18
              Top = 140
              Width = 84
              Height = 12
              Caption = #50864'  '#54200'  '#48264'  '#54840
            end
            object Label4: TLabel
              Left = 18
              Top = 229
              Width = 84
              Height = 12
              Caption = #50976'  '#54952'  '#50668'  '#48512
            end
            object Label6: TLabel
              Left = 274
              Top = 229
              Width = 84
              Height = 12
              Caption = #51025'  '#52272'  '#50668'  '#48512
            end
            object Panel6: TPanel
              Left = 6
              Top = 436
              Width = 492
              Height = 145
              Align = alBottom
              BevelInner = bvLowered
              BorderWidth = 4
              TabOrder = 0
              object DBGrid1: TDBGrid
                Left = 6
                Top = 6
                Width = 480
                Height = 133
                TabStop = False
                Align = alClient
                BorderStyle = bsNone
                DataSource = DS1
                ImeName = #54620#44397#50612'('#54620#44544')'
                Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
                ReadOnly = True
                TabOrder = 0
                TitleFont.Charset = ANSI_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -12
                TitleFont.Name = #44404#47548#52404
                TitleFont.Style = []
                Columns = <
                  item
                    Alignment = taCenter
                    Expanded = False
                    FieldName = 'CHA_DTETM'
                    Title.Alignment = taCenter
                    Title.Caption = #48320#44221#51068#51088
                    Width = 87
                    Visible = True
                  end
                  item
                    Alignment = taCenter
                    Expanded = False
                    FieldName = 'BNK_CD'
                    Title.Alignment = taCenter
                    Title.Caption = #53076#46300
                    Visible = True
                  end
                  item
                    Alignment = taCenter
                    Expanded = False
                    FieldName = 'LuBNK_CD'
                    Title.Alignment = taCenter
                    Title.Caption = #44552#50997#44592#44288
                    Width = 121
                    Visible = True
                  end
                  item
                    Alignment = taCenter
                    Expanded = False
                    FieldName = 'SVG_OWNR'
                    Title.Alignment = taCenter
                    Title.Caption = #50696#44552#51452
                    Width = 74
                    Visible = True
                  end
                  item
                    Alignment = taCenter
                    Expanded = False
                    FieldName = 'ACCNO'
                    Title.Alignment = taCenter
                    Title.Caption = #44228#51340#48264#54840
                    Width = 145
                    Visible = True
                  end>
              end
            end
            object Panel7: TPanel
              Left = 6
              Top = 324
              Width = 492
              Height = 112
              Align = alBottom
              BevelInner = bvLowered
              BorderWidth = 4
              TabOrder = 1
              TabStop = True
              object Label10: TLabel
                Left = 16
                Top = 82
                Width = 84
                Height = 12
                Caption = #44228'  '#51340'  '#48264'  '#54840
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clNavy
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ParentFont = False
              end
              object Label11: TLabel
                Left = 16
                Top = 38
                Width = 84
                Height = 12
                Caption = #44552'  '#50997'  '#44592'  '#44288
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clNavy
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ParentFont = False
              end
              object Label12: TLabel
                Left = 16
                Top = 61
                Width = 84
                Height = 12
                Caption = #50696'    '#44552'    '#51452
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clNavy
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ParentFont = False
              end
              object Label21: TLabel
                Left = 16
                Top = 17
                Width = 84
                Height = 12
                Caption = #51204'  '#54868'  '#48264'  '#54840
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clNavy
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ParentFont = False
              end
              object dbed_Phone1: TDBEdit
                Left = 116
                Top = 13
                Width = 181
                Height = 20
                TabStop = False
                Color = clInfoBk
                DataField = 'PHONE1'
                DataSource = DS_Vendor
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ParentFont = False
                TabOrder = 0
              end
              object dbed_Phone2: TDBEdit
                Left = 297
                Top = 13
                Width = 181
                Height = 20
                TabStop = False
                Color = clInfoBk
                DataField = 'PHONE2'
                DataSource = DS_Vendor
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ParentFont = False
                TabOrder = 1
              end
              object DBEdit4: TDBEdit
                Left = 116
                Top = 35
                Width = 35
                Height = 20
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'BNK_CD'
                DataSource = DS_Vendor
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ParentFont = False
                TabOrder = 2
              end
              object DBLookupComboBox1: TDBLookupComboBox
                Left = 151
                Top = 35
                Width = 147
                Height = 20
                Color = clInfoBk
                DataField = 'BNK_NAME'
                DataSource = DS_Vendor
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ParentFont = False
                TabOrder = 3
              end
              object DBC_Ownr: TDBComboBox
                Left = 116
                Top = 57
                Width = 181
                Height = 20
                Color = clInfoBk
                DataField = 'SVG_OWNR'
                DataSource = DS_Vendor
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ItemHeight = 12
                ParentFont = False
                Sorted = True
                TabOrder = 4
              end
              object DBEdit3: TDBEdit
                Left = 116
                Top = 79
                Width = 181
                Height = 20
                Color = clInfoBk
                DataField = 'ACCNO'
                DataSource = DS_Vendor
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612'('#54620#44544')'
                ParentFont = False
                TabOrder = 5
              end
            end
            object Panel8: TPanel
              Left = 6
              Top = 253
              Width = 492
              Height = 71
              Align = alBottom
              BevelInner = bvLowered
              BorderWidth = 4
              TabOrder = 2
              TabStop = True
              object Label8: TLabel
                Left = 16
                Top = 19
                Width = 84
                Height = 12
                Caption = #44032' '#50517' '#47448' '#50668' '#48512
                Color = clWhite
                Font.Charset = HANGEUL_CHARSET
                Font.Color = 2386943
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ParentColor = False
                ParentFont = False
                Transparent = True
              end
              object DBComboBox1: TDBComboBox
                Left = 116
                Top = 14
                Width = 125
                Height = 20
                DataField = 'SEIZURE'
                DataSource = DS_Vendor
                Font.Charset = HANGEUL_CHARSET
                Font.Color = 2386943
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                ItemHeight = 12
                Items.Strings = (
                  'Y'
                  'N')
                ParentFont = False
                TabOrder = 0
              end
              object pl_seizure: TPanel
                Left = 6
                Top = 32
                Width = 480
                Height = 33
                Align = alBottom
                BevelOuter = bvNone
                TabOrder = 1
                object Label9: TLabel
                  Left = 10
                  Top = 11
                  Width = 84
                  Height = 12
                  Caption = #44032' '#50517' '#47448' '#51068' '#51088
                  Color = clWhite
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = 2386943
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                  Transparent = True
                end
                object Label16: TLabel
                  Left = 279
                  Top = 11
                  Width = 66
                  Height = 12
                  Caption = #54644' '#51228' '#51068' '#51088
                  Color = clWhite
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = 2386943
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                  Transparent = True
                end
                object dtp_SeizureEDte: TDateTimePicker
                  Left = 354
                  Top = 7
                  Width = 125
                  Height = 20
                  Date = 38488.540993055550000000
                  Time = 38488.540993055550000000
                  Color = clWhite
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = 2386943
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                  ParentFont = False
                  TabOrder = 3
                  OnChange = dtp_SeizureSDteChange
                end
                object dtp_SeizureSDte: TDateTimePicker
                  Left = 110
                  Top = 7
                  Width = 125
                  Height = 20
                  Date = 38488.540993055550000000
                  Time = 38488.540993055550000000
                  Color = clWhite
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = 2386943
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                  ParentFont = False
                  TabOrder = 1
                  OnChange = dtp_SeizureSDteChange
                end
                object dbe_SeizureSDte: TDBEdit
                  Left = 110
                  Top = 7
                  Width = 107
                  Height = 20
                  CharCase = ecUpperCase
                  Color = clWhite
                  DataField = 'SEIZURE_SDTE'
                  DataSource = DS_Vendor
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = 2386943
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ImeName = #54620#44397#50612'('#54620#44544')'
                  ParentFont = False
                  TabOrder = 0
                end
                object dbe_SeizureEDte: TDBEdit
                  Left = 354
                  Top = 7
                  Width = 107
                  Height = 20
                  CharCase = ecUpperCase
                  Color = clWhite
                  DataField = 'SEIZURE_EDTE'
                  DataSource = DS_Vendor
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = 2386943
                  Font.Height = -12
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  ImeName = #54620#44397#50612'('#54620#44544')'
                  ParentFont = False
                  TabOrder = 2
                end
              end
            end
            object dbed_Vendor: TDBEdit
              Left = 118
              Top = 21
              Width = 43
              Height = 20
              DataField = 'VENDOR_CD'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 3
            end
            object dbed_VendorNm: TDBEdit
              Left = 161
              Top = 21
              Width = 280
              Height = 20
              DataField = 'VENDOR_NM'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 4
            end
            object dbed_Presi: TDBEdit
              Left = 118
              Top = 67
              Width = 181
              Height = 20
              DataField = 'PRESI'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 6
            end
            object dbed_BizNo: TDBEdit
              Left = 118
              Top = 44
              Width = 181
              Height = 20
              DataField = 'BIZSNO'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 5
            end
            object dbed_Addr: TDBEdit
              Left = 118
              Top = 159
              Width = 361
              Height = 20
              DataField = 'ADDR'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 10
            end
            object dbed_BizCls: TDBEdit
              Left = 118
              Top = 90
              Width = 260
              Height = 20
              DataField = 'BIZ_CLS'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 7
            end
            object dbed_BizType: TDBEdit
              Left = 118
              Top = 113
              Width = 260
              Height = 20
              DataField = 'BIZ_TYPE'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 8
            end
            object dbed_Email: TDBEdit
              Left = 118
              Top = 203
              Width = 309
              Height = 20
              DataField = 'EMAIL'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 13
            end
            object dbed_Fax1: TDBEdit
              Left = 118
              Top = 181
              Width = 181
              Height = 20
              DataField = 'FAX1'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 11
            end
            object dbed_Fax2: TDBEdit
              Left = 299
              Top = 181
              Width = 181
              Height = 20
              DataField = 'FAX2'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 12
            end
            object dbed_ZipCode: TDBEdit
              Left = 118
              Top = 136
              Width = 69
              Height = 20
              DataField = 'ZIPCODE'
              DataSource = DS_Vendor
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 9
            end
            object dbchbx_Valid: TDBCheckBox
              Left = 119
              Top = 227
              Width = 65
              Height = 17
              Caption = 'Yes'
              DataField = 'VALID'
              DataSource = DS_Vendor
              TabOrder = 14
              ValueChecked = 'Y'
              ValueUnchecked = 'N'
            end
            object dbcbx_VendorClsCd: TDBCheckBox
              Left = 378
              Top = 227
              Width = 43
              Height = 17
              Caption = 'Yes'
              DataField = 'VENDOR_CLS_CD'
              DataSource = DS_Vendor
              TabOrder = 15
              ValueChecked = 'Y'
              ValueUnchecked = ' '
            end
          end
        end
        object Panel4: TPanel
          Left = 0
          Top = 587
          Width = 865
          Height = 41
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 2
          object Label24: TLabel
            Left = 160
            Top = 16
            Width = 308
            Height = 12
            Caption = #8251' '#49888#50857#52852#46300' '#44144#47000#52376' '#48320#44221' '#49884' '#51204#49328' '#45812#45817#51088#50640#44172' '#48152#46300#49884' '#47928#51032
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548
            Font.Style = []
            ParentFont = False
          end
          object Bbt_append: TBitBtn
            Left = 480
            Top = 7
            Width = 90
            Height = 25
            Hint = #51228#51312#54924#49324#47484' '#52628#44032' '#49884' Click'#54616#49464#50836'!'
            Caption = #52628#44032'(&N)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = Bbt_appendClick
            Glyph.Data = {
              6E040000424D6E04000000000000360000002800000013000000120000000100
              18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
              7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
              7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
              BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
              BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
              BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
              0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
              BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
              BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
              BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
              BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
              BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
              0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
              BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
              00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
              BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
          end
          object Bbt_Delete: TBitBtn
            Left = 672
            Top = 7
            Width = 90
            Height = 25
            Hint = #51340#52769#51032' '#49440#53469#46108' '#45236#50857#51012' '#49325#51228' '#54633#45768#45796'.'
            Caption = #49325#51228'(&D)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = Bbt_DeleteClick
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
          object Bbt_Save: TBitBtn
            Left = 571
            Top = 7
            Width = 90
            Height = 25
            Hint = #52628#44032', '#49325#51228', '#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
            Caption = #51200#51109'(&S)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = Bbt_SaveClick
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
          object Bbt_Close: TBitBtn
            Left = 770
            Top = 7
            Width = 90
            Height = 25
            Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
            Caption = #51333#47308'(&X)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
            OnClick = Bbt_CloseClick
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
          object BitBtn7: TBitBtn
            Left = 1
            Top = 5
            Width = 152
            Height = 30
            Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
            Caption = #44228#51340#48264#54840#48320#44221#51060#47141#51312#54924
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 4
            Visible = False
            OnClick = BitBtn7Click
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              0400000000000001000000000000000000001000000010000000000000000000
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
        end
      end
      object TabSheet2: TRzTabSheet
        TabVisible = False
        Caption = #44144#47000#52376#50896#51109#53076#46300#44288#47532
        object Panel11: TPanel
          Left = 0
          Top = 0
          Width = 361
          Height = 587
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 0
          object Panel12: TPanel
            Left = 0
            Top = 71
            Width = 361
            Height = 516
            Align = alLeft
            BevelInner = bvLowered
            BorderWidth = 4
            Caption = 'Panel7'
            TabOrder = 0
            object DBGrid2: TDBGrid
              Left = 6
              Top = 6
              Width = 349
              Height = 504
              Hint = #53076#46300' '#46608#45716' '#51228#51312#54924#49324#47484' '#49440#53469#54980' '#51089#50629' '#54616#49464#50836'!'
              TabStop = False
              Align = alClient
              BorderStyle = bsNone
              DataSource = DS_VendorP
              ImeName = #54620#44397#50612'('#54620#44544')'
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
              ReadOnly = True
              TabOrder = 0
              TitleFont.Charset = ANSI_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = #44404#47548#52404
              TitleFont.Style = []
              Columns = <
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'VENDOR_CD'
                  Font.Charset = HANGEUL_CHARSET
                  Font.Color = clNavy
                  Font.Height = -13
                  Font.Name = #44404#47548#52404
                  Font.Style = []
                  Title.Alignment = taCenter
                  Title.Caption = #44144#47000#52376#53076#46300
                  Width = 113
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'VENDOR_NM'
                  Title.Alignment = taCenter
                  Title.Caption = #44144' '#47000' '#52376' '#47749
                  Width = 221
                  Visible = True
                end>
            end
          end
          object Panel13: TPanel
            Left = 0
            Top = 0
            Width = 361
            Height = 71
            Align = alTop
            BevelInner = bvLowered
            BorderWidth = 4
            TabOrder = 1
            object Label5: TLabel
              Left = 13
              Top = 30
              Width = 90
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #44144#47000#52376#53076#46300
            end
            object sbCompCD: TSpeedButton
              Left = 259
              Top = 26
              Width = 64
              Height = 22
              Hint = #53076#46300', '#53076#46300#47749#51004#47196' '#44160#49353
              Caption = #51312#54924
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000130B0000130B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
                300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
                330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
                333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
                339977FF777777773377000BFB03333333337773FF733333333F333000333333
                3300333777333333337733333333333333003333333333333377333333333333
                333333333333333333FF33333333333330003333333333333777333333333333
                3000333333333333377733333333333333333333333333333333}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = sbCompCDClick
            end
            object edtCompCD: TEdit
              Left = 106
              Top = 27
              Width = 151
              Height = 20
              ImeMode = imSHanguel
              ImeName = #54620#44397#50612'('#54620#44544')'
              MaxLength = 5
              TabOrder = 0
              OnKeyPress = edtBizNoKeyPress
            end
          end
        end
        object Panel14: TPanel
          Left = 361
          Top = 0
          Width = 504
          Height = 587
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
          object Panel15: TPanel
            Left = 0
            Top = 0
            Width = 504
            Height = 587
            Align = alClient
            BevelInner = bvLowered
            BorderWidth = 4
            ParentShowHint = False
            ShowHint = False
            TabOrder = 0
            TabStop = True
            object Label13: TLabel
              Left = 29
              Top = 95
              Width = 85
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #44144#47000#52376#53076#46300
            end
            object Label23: TLabel
              Left = 29
              Top = 141
              Width = 85
              Height = 12
              Alignment = taRightJustify
              AutoSize = False
              Caption = #44144#47000#52376#47749
            end
            object DBEdit1: TDBEdit
              Left = 118
              Top = 92
              Width = 43
              Height = 20
              DataField = 'VENDOR_CD'
              DataSource = DS_VendorP
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 0
            end
            object DBEdit5: TDBEdit
              Left = 118
              Top = 138
              Width = 181
              Height = 20
              DataField = 'VENDOR_NM'
              DataSource = DS_VendorP
              ImeName = #54620#44397#50612'('#54620#44544')'
              TabOrder = 1
            end
          end
        end
        object Panel20: TPanel
          Left = 0
          Top = 587
          Width = 865
          Height = 41
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 2
          object BitBtn3: TBitBtn
            Left = 480
            Top = 7
            Width = 90
            Height = 25
            Hint = #51228#51312#54924#49324#47484' '#52628#44032' '#49884' Click'#54616#49464#50836'!'
            Caption = #52628#44032'(&N)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = BitBtn3Click
            Glyph.Data = {
              6E040000424D6E04000000000000360000002800000013000000120000000100
              18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
              7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
              7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
              BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
              BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
              BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
              0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
              BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
              BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
              BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
              BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
              BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
              0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
              BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
              00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
              BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
          end
          object BitBtn4: TBitBtn
            Left = 672
            Top = 7
            Width = 90
            Height = 25
            Hint = #51340#52769#51032' '#49440#53469#46108' '#45236#50857#51012' '#49325#51228' '#54633#45768#45796'.'
            Caption = #49325#51228'(&D)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = BitBtn4Click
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
          object BitBtn5: TBitBtn
            Left = 571
            Top = 7
            Width = 90
            Height = 25
            Hint = #52628#44032', '#49325#51228', '#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
            Caption = #51200#51109'(&S)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = BitBtn5Click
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
          object BitBtn6: TBitBtn
            Left = 770
            Top = 7
            Width = 90
            Height = 25
            Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
            Caption = #51333#47308'(&X)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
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
        end
      end
    end
  end
  object CDSet_Vendor: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet_VendorBeforePost
    OnNewRecord = CDSet_VendorNewRecord
    Parameters = <>
    SQL.Strings = (
      ' SELECT VENDOR_CD,    '#9'VENDOR_NM,  '#9'REG_DEPT_CD,   '#9'REG_USR,'
      #9'REGDTE REGDTE,'#9'VALID,     '#9'BIZSNO,  '#9'PRESI,'
      #9'ADDR,   '#9'ZIPCODE,'#9'PHONE1,   '#9'PHONE2,'
      #9'FAX1,  '#9'        FAX2,   '#9'BIZ_CLS,'#9'BIZ_TYPE,'
      #9'EMAIL,  '#9'VENDOR_CLS_CD,'#9'ACCNO,  '#9'BNK_CD,  '#9
      #9'CHK2_YN,'#9'SVG_OWNR, '
      '            SEIZURE,       SEIZURE_SDTE,      SEIZURE_EDTE'
      '   FROM'#9'GEVNDIFT'
      '  WHERE ( VALID = '#39'Y'#39' OR VALID IS NULL )'
      'ORDER BY VENDOR_CD')
    Left = 172
    Top = 137
    object CDSet_VendorVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSet_VendorVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet_VendorREG_DEPT_CD: TStringField
      FieldName = 'REG_DEPT_CD'
      Size = 5
    end
    object CDSet_VendorREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet_VendorREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet_VendorVALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSet_VendorBIZSNO: TStringField
      FieldName = 'BIZSNO'
      EditMask = '999-99-99999;0;_'
      Size = 13
    end
    object CDSet_VendorPRESI: TStringField
      FieldName = 'PRESI'
    end
    object CDSet_VendorADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet_VendorZIPCODE: TStringField
      FieldName = 'ZIPCODE'
      Size = 10
    end
    object CDSet_VendorPHONE1: TStringField
      FieldName = 'PHONE1'
    end
    object CDSet_VendorPHONE2: TStringField
      FieldName = 'PHONE2'
    end
    object CDSet_VendorFAX1: TStringField
      FieldName = 'FAX1'
    end
    object CDSet_VendorFAX2: TStringField
      FieldName = 'FAX2'
    end
    object CDSet_VendorBIZ_CLS: TStringField
      FieldName = 'BIZ_CLS'
      Size = 40
    end
    object CDSet_VendorBIZ_TYPE: TStringField
      FieldName = 'BIZ_TYPE'
      Size = 40
    end
    object CDSet_VendorEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 30
    end
    object CDSet_VendorVENDOR_CLS_CD: TStringField
      FieldName = 'VENDOR_CLS_CD'
      Size = 1
    end
    object CDSet_VendorACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 17
    end
    object CDSet_VendorBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 4
    end
    object CDSet_VendorCHK2_YN: TStringField
      FieldName = 'CHK2_YN'
      Size = 1
    end
    object CDSet_VendorSVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
    object CDSet_VendorBNK_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'BNK_NAME'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BNK_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet_VendorSEIZURE: TStringField
      FieldName = 'SEIZURE'
      Size = 1
    end
    object CDSet_VendorSEIZURE_SDTE: TStringField
      FieldName = 'SEIZURE_SDTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object CDSet_VendorSEIZURE_EDTE: TStringField
      FieldName = 'SEIZURE_EDTE'
      EditMask = '####-##-##;0;'
      Size = 8
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select distinct   VENDOR_CD,    '
      '          CONVERT(VARCHAR(10), CHA_DTETM, 112)  CHA_DTETM,    '
      '          ACCNO,        '
      '         BNK_CD,       '
      '         SVG_OWNR, '
      '         '#39' '#39'   FLAG     '
      '   from GEVENCLT              ')
    Left = 172
    Top = 173
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSet1CHA_DTETM: TStringField
      FieldName = 'CHA_DTETM'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 17
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 4
    end
    object CDSet1SVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
    object CDSet1LuBNK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuBNK_CD'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BNK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 208
    Top = 175
  end
  object DS_Vendor: TDataSource
    DataSet = CDSet_Vendor
    OnDataChange = DS_VendorDataChange
    Left = 208
    Top = 136
  end
  object ADOQuery1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select distinct   VENDOR_CD,    '
      '          CONVERT(VARCHAR(10), CHA_DTETM, 112)  CHA_DTETM,    '
      '          ACCNO,        '
      '         BNK_CD,       '
      '         SVG_OWNR, '
      '         '#39' '#39'   FLAG     '
      '   from GEVENCLT              ')
    Left = 132
    Top = 301
  end
  object CDSet_VendorP: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' SELECT VENDOR_CD,    '#9
      '               VENDOR_NM,  '#9
      '               REG_USR,  '
      '               REGDTE'
      '   FROM'#9'GEVNDIFTP')
    Left = 172
    Top = 209
    object CDSet_VendorPVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSet_VendorPVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
  end
  object DS_VendorP: TDataSource
    DataSet = CDSet_VendorP
    OnDataChange = DS_VendorDataChange
    Left = 208
    Top = 208
  end
end
