object GC8107S: TGC8107S
  Left = 218
  Top = 122
  Width = 934
  Height = 518
  Caption = 'GC8107S '#44032#47609#51216' '#44288#47532
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  PrintScale = poPrintToFit
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 50
    Width = 926
    Height = 394
    Align = alClient
    BorderWidth = 6
    TabOrder = 0
    object Panel4: TPanel
      Left = 588
      Top = 7
      Width = 331
      Height = 380
      Align = alRight
      TabOrder = 0
      object Label2: TLabel
        Left = 12
        Top = 67
        Width = 106
        Height = 14
        AutoSize = False
        Caption = #44032' '#47609' '#51216' '#48264' '#54840
      end
      object Label3: TLabel
        Left = 12
        Top = 42
        Width = 106
        Height = 14
        AutoSize = False
        Caption = #49884'    '#51089'    '#51068
      end
      object Label7: TLabel
        Left = 12
        Top = 14
        Width = 106
        Height = 14
        AutoSize = False
        Caption = #49324#50629#51088#46321#47197#48264#54840
      end
      object Label1: TLabel
        Left = 12
        Top = 144
        Width = 106
        Height = 14
        AutoSize = False
        Caption = #51333'    '#47308'    '#51068
      end
      object Label4: TLabel
        Left = 12
        Top = 93
        Width = 106
        Height = 14
        AutoSize = False
        Caption = #52572#52488'  '#46321#47197#51068#51088
      end
      object Label5: TLabel
        Left = 12
        Top = 119
        Width = 106
        Height = 14
        AutoSize = False
        Caption = #51008#54665'  '#46321#47197#51068#51088
      end
      object Label6: TLabel
        Left = 12
        Top = 169
        Width = 106
        Height = 14
        AutoSize = False
        Caption = #51473#49548' '#44592#50629' '#50668#48512
      end
      object cb_SMALLYN: TComboBox
        Left = 122
        Top = 167
        Width = 151
        Height = 20
        Style = csDropDownList
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 12
        TabOrder = 5
        TabStop = False
        OnChange = cb_SMALLYNChange
        Items.Strings = (
          'Yes'
          'No')
      end
      object DateTimePicker1: TDateTimePicker
        Left = 122
        Top = 90
        Width = 151
        Height = 20
        Hint = 'FSTDTE'
        Date = 37377.425363541700000000
        Time = 37377.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        TabStop = False
        OnChange = DateTimeChange
      end
      object DateTimePicker3: TDateTimePicker
        Left = 122
        Top = 116
        Width = 151
        Height = 20
        Hint = 'REGDTE'
        Date = 37377.425363541700000000
        Time = 37377.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        TabStop = False
        OnChange = DateTimeChange
      end
      object DateTimePicker2: TDateTimePicker
        Left = 122
        Top = 142
        Width = 151
        Height = 20
        Hint = 'ENDDTE'
        Date = 37377.425363541700000000
        Time = 37377.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
        TabStop = False
        OnChange = DateTimeChange
      end
      object DTP_Start: TDateTimePicker
        Left = 122
        Top = 38
        Width = 151
        Height = 20
        Hint = 'STRDTE'
        Date = 37377.425363541700000000
        Time = 37377.425363541700000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        TabStop = False
        OnChange = DateTimeChange
      end
      object bbt_Mbr: TBitBtn
        Left = 255
        Top = 64
        Width = 19
        Height = 19
        Hint = #51312#54924
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = bbt_MbrClick
        Glyph.Data = {
          6E040000424D6E04000000000000360000002800000013000000120000000100
          1800000000003804000000000000000000000000000000000000BFBFBFBFBFBF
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
      object Med_VendorNo: TDBEdit
        Left = 122
        Top = 8
        Width = 133
        Height = 20
        TabStop = False
        Color = clInfoBk
        DataField = 'BIZSNO'
        DataSource = DS_Member
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ReadOnly = True
        TabOrder = 6
      end
      object MED_STRDTE: TDBEdit
        Left = 122
        Top = 38
        Width = 133
        Height = 20
        DataField = 'STRDTE'
        DataSource = DS_Member
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 7
        OnExit = DateValidCheck
      end
      object edt_MbrNo: TDBEdit
        Left = 122
        Top = 64
        Width = 133
        Height = 20
        Hint = #44032#47609#51216#48264#54840' 12'#51088#47532#47484' '#51077#47141#54616#49901#49884#50724'.'
        DataField = 'MBRNO'
        DataSource = DS_Member
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 8
        OnChange = edt_MbrNoChange
        OnKeyPress = edt_MbrNoKeyPress
      end
      object MED_FDte: TDBEdit
        Left = 122
        Top = 90
        Width = 133
        Height = 20
        DataField = 'FSTDTE'
        DataSource = DS_Member
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 9
        OnExit = DateValidCheck
      end
      object Med_RegDTe: TDBEdit
        Left = 122
        Top = 116
        Width = 133
        Height = 20
        DataField = 'REGDTE'
        DataSource = DS_Member
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 10
        OnExit = DateValidCheck
      end
      object Med_EDte: TDBEdit
        Left = 122
        Top = 142
        Width = 133
        Height = 20
        DataField = 'ENDDTE'
        DataSource = DS_Member
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 11
        OnExit = DateValidCheck
      end
      object DBE_SMALLYN: TDBEdit
        Left = 122
        Top = 167
        Width = 133
        Height = 20
        CharCase = ecUpperCase
        DataField = 'SMALLYN'
        DataSource = DS_Member
        ImeMode = imAlpha
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 12
      end
    end
    object PageControl1: TPageControl
      Left = 7
      Top = 7
      Width = 581
      Height = 380
      Align = alClient
      MultiLine = True
      Style = tsFlatButtons
      TabOrder = 1
    end
    object Panel5: TPanel
      Left = 7
      Top = 7
      Width = 581
      Height = 380
      Align = alClient
      BorderWidth = 8
      TabOrder = 2
      object DBG_Member: TDBGrid
        Left = 9
        Top = 33
        Width = 563
        Height = 338
        TabStop = False
        Align = alClient
        DataSource = DS_Member
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = DBG_MemberTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'BIZSNO'
            Title.Alignment = taCenter
            Width = 92
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'VENDOR_NM'
            Title.Alignment = taCenter
            Width = 208
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRESI'
            Title.Alignment = taCenter
            Width = 74
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STRDTE'
            Title.Alignment = taCenter
            Width = 78
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'MBRNO'
            Title.Alignment = taCenter
            Width = 96
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SMALLYN'
            Title.Alignment = taCenter
            Title.Caption = #51473#49548#44592#50629
            Width = 57
            Visible = True
          end>
      end
      object TabControl1: TTabControl
        Left = 9
        Top = 9
        Width = 563
        Height = 24
        Align = alTop
        Style = tsFlatButtons
        TabOrder = 1
        Tabs.Strings = (
          #44032#47609#51216' '#52404#44208#44144#47000#52376
          #51204#52404' '#44144#47000#52376)
        TabIndex = 0
        OnChange = TabControl1Change
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 444
    Width = 926
    Height = 47
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object bbtClose: TBitBtn
      Left = 752
      Top = 7
      Width = 104
      Height = 32
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbtCloseClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        1800000000003804000000000000000000000000000000000000BFBFBFBFBFBF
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
    object bbtSave: TBitBtn
      Left = 648
      Top = 7
      Width = 104
      Height = 32
      Hint = #52628#44032', '#49325#51228', '#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbtSaveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 926
    Height = 50
    Align = alTop
    TabOrder = 2
    object rg_gbn: TRadioGroup
      Left = 17
      Top = 5
      Width = 623
      Height = 36
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        #44032#47609#51216#48264#54840
        #49324#50629#51088#46321#47197#48264#54840
        #44144#47000#52376#47749)
      TabOrder = 0
      OnClick = rg_gbnClick
    end
    object BitBtnSel: TBitBtn
      Left = 802
      Top = 9
      Width = 92
      Height = 32
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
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
    object edt_Key: TMaskEdit
      Left = 646
      Top = 17
      Width = 148
      Height = 20
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      MaxLength = 13
      TabOrder = 2
      OnKeyPress = edt_KeyKeyPress
    end
  end
  object DS_Member: TDataSource
    DataSet = CDSet1
    Left = 110
    Top = 109
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT A.BIZSNO      BIZSNO,'
      '       A.VENDOR_NM   VENDOR_NM,'
      '       A.PRESI       PRESI,'
      '       B.STRDTE      STRDTE,'
      '       B.STRDTE      oldSTRDTE,'
      '       B.MBRNO       MBRNO,'
      '       B.ENDDTE      ENDDTE,'
      '       B.REGDTE      REGDTE,'
      '       B.FSTDTE      FSTDTE,'
      '       B.ID          ID,'
      '       B.USER_DTE    USER_DTE,'
      '       ISNULL(B.SMALLYN,'#39'N'#39')     SMALLYN,'
      
        '       (CASE ISNULL(B.MBRNO,'#39#39') WHEN '#39#39' THEN '#39' '#39' ELSE '#39'*'#39' END)  ' +
        'FLAG'
      '  FROM GEVNDIFT A,'
      '(  SELECT'
      '       C.BIZSNO      BIZSNO,'
      '       C.STRDTE      STRDTE,'
      
        '       (CASE C.ENDDTE WHEN '#39'9999-99-99'#39' THEN '#39#39' ELSE ENDDTE END)' +
        ' ENDDTE,'
      '       C.MBRNO       MBRNO,'
      '       C.REGDTE      REGDTE,'
      '       C.FSTDTE      FSTDTE,'
      '       C.ID          ID,'
      '       C.USER_DTE    USER_DTE,'
      '       C.SMALLYN    SMALLYN'
      '  FROM GEMEMBRT C'
      
        ' WHERE  C.ENDDTE = ( SELECT MAX(ENDDTE) FROM GEMEMBRT WHERE BIZS' +
        'NO = C.BIZSNO   )'
      ' ) B'
      ' WHERE A.BIZSNO *= B.BIZSNO'
      '   AND (A.VALID = '#39'Y'#39' or A.VALID is null)'
      ' ORDER BY 1, 2, 3')
    Left = 40
    Top = 110
    object CDSet1BIZSNO: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840
      FieldName = 'BIZSNO'
      EditMask = '###-##-##;0;'
      Size = 13
    end
    object CDSet1VENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'VENDOR_NM'
      Size = 60
    end
    object CDSet1PRESI: TStringField
      DisplayLabel = #45824#54364#51088#47749
      FieldName = 'PRESI'
    end
    object CDSet1STRDTE: TStringField
      DisplayLabel = #49884#51089#51068#51088
      FieldName = 'STRDTE'
      EditMask = '####-##-##;0;'
      Size = 10
    end
    object CDSet1MBRNO: TStringField
      DisplayLabel = #44032#47609#51216#48264#54840
      FieldName = 'MBRNO'
      Size = 12
    end
    object CDSet1ENDDTE: TStringField
      DisplayLabel = #51333#47308#51068#51088
      FieldName = 'ENDDTE'
      EditMask = '####-##-##;0;'
      Size = 10
    end
    object CDSet1REGDTE: TStringField
      DisplayLabel = #46321#47197#51068#51088
      FieldName = 'REGDTE'
      EditMask = '####-##-##;0;'
      Size = 10
    end
    object CDSet1FSTDTE: TStringField
      DisplayLabel = #52572#52488#46321#47197#51068#51088
      FieldName = 'FSTDTE'
      EditMask = '####-##-##;0;'
      Size = 10
    end
    object CDSet1FLAG: TStringField
      DisplayLabel = #49688#51221
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1ID: TStringField
      DisplayLabel = #49324#50857#51088
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1USER_DTE: TStringField
      DisplayLabel = #49688#51221#51068#51088
      FieldName = 'USER_DTE'
      EditMask = '####-##-##;0;'
      Size = 10
    end
    object CDSet1SMALLYN: TStringField
      DisplayLabel = #51473#49548#44592#50629#50668#48512
      FieldName = 'SMALLYN'
      Size = 1
    end
    object CDSet1oldSTRDTE: TStringField
      FieldName = 'oldSTRDTE'
      Size = 10
    end
  end
  object CDS_V: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'i_MBRNO'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_BIZSNO'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'select  BIZSNO, MBRNO'
      'from GEMEMBRT A'
      'Where MBRNO = :i_MBRNO'
      '  and BIZSNO   = :i_BIZSNO'
      
        '  and ENDDTE = ( SELECT MAX(ENDDTE) FROM GEMEMBRT WHERE BIZSNO =' +
        ' A.BIZSNO )')
    Left = 36
    Top = 166
  end
  object CDSetVendor: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 32
    Top = 222
  end
end
