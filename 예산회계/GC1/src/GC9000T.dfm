object GC9000S: TGC9000S
  Left = 320
  Top = 198
  BorderStyle = bsNone
  Caption = 'GC9000S  '#44228#51221#44284#47785#44288#47532
  ClientHeight = 641
  ClientWidth = 951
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
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 456
    Top = 48
    Width = 8
    Height = 546
    Align = alRight
    Beveled = True
  end
  object Panel6: TPanel
    Left = 0
    Top = 48
    Width = 456
    Height = 546
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 8
    TabOrder = 3
    object TreeView1: TTreeView
      Left = 10
      Top = 10
      Width = 436
      Height = 526
      Align = alClient
      BorderStyle = bsNone
      Indent = 19
      TabOrder = 0
      OnChange = TreeView1Change
      OnChanging = TreeView1Changing
      OnClick = TreeView1Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 951
    Height = 48
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 19
      Top = 17
      Width = 60
      Height = 12
      Caption = #49888#44228#51221#53076#46300
    end
    object Label3: TLabel
      Left = 293
      Top = 17
      Width = 60
      Height = 12
      Caption = #44396#44228#51221#53076#46300
    end
    object Edit1: TEdit
      Left = 92
      Top = 14
      Width = 142
      Height = 20
      Hint = #44228#51221#44284#47785' '#53076#46300#46608#45716' '#44228#51221#47749#52845#51012' '#51077#47141#54980' '#51312#54924#54616#49901#49884#50724'.'
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnKeyPress = Edit1KeyPress
    end
    object Edit2: TEdit
      Left = 365
      Top = 14
      Width = 65
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 1
    end
    object BitBtnSel: TBitBtn
      Left = 845
      Top = 6
      Width = 100
      Height = 35
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
  end
  object pnl_Data: TPanel
    Left = 464
    Top = 48
    Width = 487
    Height = 546
    Align = alRight
    BevelInner = bvLowered
    BorderWidth = 8
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object pl_acc1: TPanel
      Left = 10
      Top = 10
      Width = 467
      Height = 187
      Align = alTop
      ParentColor = True
      TabOrder = 0
      object Label10: TLabel
        Left = 9
        Top = 62
        Width = 48
        Height = 12
        Caption = #52264#48320#51088#44552
      end
      object Label4: TLabel
        Left = 9
        Top = 11
        Width = 52
        Height = 12
        Caption = #44228#51221#47749#52845
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label23: TLabel
        Left = 237
        Top = 36
        Width = 48
        Height = 12
        Caption = #44396' '#53076' '#46300
      end
      object Label24: TLabel
        Left = 237
        Top = 62
        Width = 54
        Height = 12
        Caption = #45824#48320#51088#44552' '
      end
      object Label13: TLabel
        Left = 9
        Top = 114
        Width = 78
        Height = 12
        Caption = #44208#49328#44288#47144#54637#47785
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 9
        Top = 85
        Width = 52
        Height = 12
        Caption = #52264#45824#50976#47924
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 9
        Top = 36
        Width = 52
        Height = 12
        Caption = #44228#51221#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 237
        Top = 85
        Width = 54
        Height = 12
        AutoSize = False
        Caption = #49324#50857#50668#48512' '
      end
      object DBEdit2: TDBEdit
        Left = 70
        Top = 8
        Width = 383
        Height = 20
        Color = clWhite
        DataField = 'ACCT_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnExit = DBEdit2Exit
      end
      object DBEdit3: TDBEdit
        Left = 295
        Top = 33
        Width = 159
        Height = 20
        Color = clWhite
        DataField = 'OLD_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
      end
      object DBLookupComboBox1: TDBLookupComboBox
        Left = 70
        Top = 58
        Width = 159
        Height = 20
        Color = clWhite
        DataField = 'D_MONY_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS23
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnKeyDown = BackKeyDown
      end
      object DBLookupComboBox2: TDBLookupComboBox
        Left = 295
        Top = 58
        Width = 159
        Height = 20
        Color = clWhite
        DataField = 'C_MONY_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS23
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnKeyDown = BackKeyDown
      end
      object DBCheckBox1: TDBCheckBox
        Left = 9
        Top = 137
        Width = 105
        Height = 17
        Hint = #54788#51116' '#44228#51221#44284#47785#53076#46300#47196' '#44208#51032#49436#48143' '#44208#51032#50836#52397#49436#47484' '#51077#47141#54624' '#49688' '#51080#45716#51648' '#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #51077#47141#44228#51221#50668#48512
        DataField = 'IN_ACCT_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
        OnClick = DBCheckBox1Click
      end
      object DBCheckBox8: TDBCheckBox
        Left = 128
        Top = 137
        Width = 105
        Height = 17
        Hint = #44048#44032#49345#44033#51060' '#54596#50836#54620' '#44228#51221#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #44048#44032#49345#44033#50668#48512
        DataField = 'DPRC_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox14: TDBCheckBox
        Left = 247
        Top = 137
        Width = 121
        Height = 17
        Caption = #48120#51221#49328#44228#51221#50668#48512
        DataField = 'NOFX_ACCT_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 6
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox2: TDBCheckBox
        Left = 9
        Top = 157
        Width = 97
        Height = 17
        Hint = #45824#52264#45824#51312#54364' '#44228#51221' '#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #45824#52264#45824#51312#54364
        DataField = 'BS_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox3: TDBCheckBox
        Left = 128
        Top = 157
        Width = 97
        Height = 17
        Hint = #49552#51061#44228#49328#49436' '#44228#51221#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #49552#51061#44228#49328#49436
        DataField = 'PL_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 8
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox4: TDBCheckBox
        Left = 247
        Top = 157
        Width = 97
        Height = 17
        Hint = #54788#44552#55120#47492#54364#50640' '#54364#49884#46104#45716' '#44228#51221#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #54788#44552#55120#47492#54364
        DataField = 'CFLOW_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 9
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox5: TDBCheckBox
        Left = 363
        Top = 157
        Width = 90
        Height = 17
        Hint = #51092#50529#49884#49328#54364#50640' '#54364#49884#46104#45716' '#44228#51221#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #51092#50529#49884#49328#54364
        DataField = 'TB_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 10
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBC_CdYn: TDBComboBox
        Left = 70
        Top = 81
        Width = 159
        Height = 20
        Style = csDropDownList
        Color = clWhite
        DataField = 'CD_YN'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        Items.Strings = (
          'C'
          'D')
        ParentShowHint = False
        ShowHint = True
        Sorted = True
        TabOrder = 11
      end
      object DBEdit1: TDBEdit
        Left = 70
        Top = 33
        Width = 159
        Height = 20
        Color = clWhite
        DataField = 'ACCT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 12
        OnExit = DBEdit1Exit
      end
      object DBCheckBox20: TDBCheckBox
        Left = 295
        Top = 82
        Width = 18
        Height = 17
        DataField = 'VALID'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 13
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
    end
    object pl_bud: TPanel
      Left = 10
      Top = 197
      Width = 467
      Height = 84
      Align = alTop
      TabOrder = 1
      object Label12: TLabel
        Left = 15
        Top = 9
        Width = 78
        Height = 12
        Caption = #50696#49328#44288#47144#54637#47785
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
      end
      object Label16: TLabel
        Left = 15
        Top = 31
        Width = 48
        Height = 12
        Caption = #54200#49457#44396#48516
      end
      object Label17: TLabel
        Left = 253
        Top = 31
        Width = 48
        Height = 12
        Caption = #48176#51221#48169#48277
      end
      object DBLCBox03: TDBLookupComboBox
        Left = 74
        Top = 28
        Width = 155
        Height = 20
        Hint = #50696#49328#54200#49457#44396#48516'('#49688#51061', '#48708#50857', '#44396#47588', '#51088#48376' )'#51012' '#51648#51221#54633#45768#45796'.'
        Color = clWhite
        DataField = 'BUD_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS03
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
      end
      object DBLookupComboBox3: TDBLookupComboBox
        Left = 314
        Top = 28
        Width = 143
        Height = 20
        Hint = #50696#49328' '#48176#51221#48169#48277#51012' '#51648#51221#54633#45768#45796'.'
        Color = clWhite
        DataField = 'BUD_CALC'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS20
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
      end
      object DBCheckBox7: TDBCheckBox
        Left = 74
        Top = 55
        Width = 105
        Height = 14
        Hint = #50696#49328#54633#51032#44032' '#54596#50836#54620' '#44228#51221#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #50696#49328#54633#51032#50668#48512
        DataField = 'BUD_AGRE_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox6: TDBCheckBox
        Left = 198
        Top = 55
        Width = 255
        Height = 14
        Hint = #51116#47924#54924#44228#49884#49828#53596#50640#49436' '#49688#51221#44032#45733#54620' '#44228#51221#44284#47785#51064#51648' '#50668#48512#47484' '#51648#51221#54633#45768#45796'.'
        Caption = #54924#44228#49884#49828#53596' '#50696#49328#54633#51032#44228#51221' '#49688#51221#54728#44032' '#50668#48512
        DataField = 'ACCMODIFY'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 30444
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
    end
    object pl_acc2: TPanel
      Left = 10
      Top = 281
      Width = 467
      Height = 255
      Align = alClient
      TabOrder = 2
      object Label2: TLabel
        Left = 15
        Top = 12
        Width = 52
        Height = 12
        Caption = #51077#47141#54637#47785
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 15
        Top = 90
        Width = 52
        Height = 12
        Caption = #44288#47532#54637#47785
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
      end
      object Label14: TLabel
        Left = 15
        Top = 138
        Width = 72
        Height = 12
        Caption = #52264#48320#45824#52404#44228#51221
      end
      object Label15: TLabel
        Left = 15
        Top = 162
        Width = 72
        Height = 12
        Caption = #45824#48320#45824#52404#44228#51221
      end
      object Label18: TLabel
        Left = 15
        Top = 210
        Width = 54
        Height = 12
        Caption = #44592'    '#53440
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 15
        Top = 186
        Width = 72
        Height = 12
        Caption = #52264#44048#45824#49345#44228#51221
      end
      object Panel4: TPanel
        Left = 163
        Top = 135
        Width = 293
        Height = 20
        BevelOuter = bvLowered
        Color = 14342874
        TabOrder = 0
        object DBText1: TDBText
          Left = 6
          Top = 4
          Width = 42
          Height = 12
          AutoSize = True
          Color = 14342874
          DataField = 'LuD_ACCT_CD'
          DataSource = DS1
          ParentColor = False
          ParentShowHint = False
          ShowHint = True
        end
      end
      object Panel5: TPanel
        Left = 163
        Top = 159
        Width = 293
        Height = 20
        BevelOuter = bvLowered
        Color = 14342874
        TabOrder = 1
        object DBText2: TDBText
          Left = 6
          Top = 4
          Width = 42
          Height = 12
          AutoSize = True
          Color = 14342874
          DataField = 'LuC_ACCT_CD'
          DataSource = DS1
          ParentColor = False
          ParentShowHint = False
          ShowHint = True
        end
      end
      object DBCheckBox9: TDBCheckBox
        Left = 15
        Top = 32
        Width = 100
        Height = 17
        Hint = #44208#51032#49436#48143' '#44208#51032#50836#52397#49436' '#51089#49457#49884' '#54596#49688' '#51077#47141#54637#47785#51012' '#51648#51221#54633#45768#45796'.'
        Caption = #49345' '#45824' '#52376
        DataField = 'VENDOR_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox10: TDBCheckBox
        Left = 134
        Top = 32
        Width = 100
        Height = 17
        Hint = #44208#51032#49436#48143' '#44208#51032#50836#52397#49436' '#51089#49457#49884' '#54596#49688' '#51077#47141#54637#47785#51012' '#51648#51221#54633#45768#45796'.'
        Caption = #51008'    '#54665
        DataField = 'BNK_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox11: TDBCheckBox
        Left = 253
        Top = 32
        Width = 100
        Height = 17
        Hint = #44208#51032#49436#48143' '#44208#51032#50836#52397#49436' '#51089#49457#49884' '#54596#49688' '#51077#47141#54637#47785#51012' '#51648#51221#54633#45768#45796'.'
        Caption = #44228#51340#48264#54840
        DataField = 'ACCNO_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox12: TDBCheckBox
        Left = 369
        Top = 32
        Width = 85
        Height = 17
        Hint = #44208#51032#49436#48143' '#44208#51032#50836#52397#49436' '#51089#49457#49884' '#54596#49688' '#51077#47141#54637#47785#51012' '#51648#51221#54633#45768#45796'.'
        Caption = #44288#47532#48264#54840
        DataField = 'MGTNO_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox13: TDBCheckBox
        Left = 15
        Top = 51
        Width = 100
        Height = 17
        Hint = #44208#51032#49436#48143' '#44208#51032#50836#52397#49436' '#51089#49457#49884' '#54596#49688' '#51077#47141#54637#47785#51012' '#51648#51221#54633#45768#45796'.'
        Caption = #54872'    '#50984
        DataField = 'EXC_RAT_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 6
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox15: TDBCheckBox
        Left = 134
        Top = 51
        Width = 100
        Height = 17
        Hint = #44208#51032#49436#48143' '#44208#51032#50836#52397#49436' '#51089#49457#49884' '#54596#49688' '#51077#47141#54637#47785#51012' '#51648#51221#54633#45768#45796'.'
        Caption = #49884#51089#51068#51088
        DataField = 'SDTE_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox16: TDBCheckBox
        Left = 253
        Top = 51
        Width = 100
        Height = 17
        Hint = #44208#51032#49436#48143' '#44208#51032#50836#52397#49436' '#51089#49457#49884' '#54596#49688' '#51077#47141#54637#47785#51012' '#51648#51221#54633#45768#45796'.'
        Caption = #51333#47308#51068#51088
        DataField = 'EDTE_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 8
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBLCBox22: TDBLookupComboBox
        Left = 15
        Top = 109
        Width = 147
        Height = 20
        Color = clWhite
        DataField = 'MGTITEM1_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS22
        ParentShowHint = False
        ShowHint = True
        TabOrder = 9
        OnKeyDown = DBLCBox22KeyDown
      end
      object DBLCBox221: TDBLookupComboBox
        Left = 163
        Top = 109
        Width = 147
        Height = 20
        Color = clWhite
        DataField = 'MGTITEM2_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS22
        ParentShowHint = False
        ShowHint = True
        TabOrder = 10
        OnKeyDown = DBLCBox22KeyDown
      end
      object DBLCBox222: TDBLookupComboBox
        Left = 310
        Top = 109
        Width = 147
        Height = 20
        Color = clWhite
        DataField = 'MGTITEM3_NM'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS22
        ParentShowHint = False
        ShowHint = True
        TabOrder = 11
        OnKeyDown = DBLCBox22KeyDown
      end
      object DBEdit4: TDBEdit
        Left = 103
        Top = 135
        Width = 59
        Height = 20
        Color = clWhite
        DataField = 'D_ACCT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 12
      end
      object DBEdit5: TDBEdit
        Left = 103
        Top = 159
        Width = 59
        Height = 20
        Color = clWhite
        DataField = 'C_ACCT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 13
      end
      object DBCheckBox17: TDBCheckBox
        Left = 15
        Top = 230
        Width = 100
        Height = 17
        Caption = #48708#50857#44228#51221#50668#48512
        DataField = 'PASS_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 14
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox18: TDBCheckBox
        Left = 181
        Top = 230
        Width = 100
        Height = 17
        Caption = #47532#49828#44228#51221#50668#48512
        DataField = 'LEASE_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 15
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBCheckBox19: TDBCheckBox
        Left = 325
        Top = 230
        Width = 123
        Height = 17
        Caption = #52264#51077#44552#44228#51221#50668#48512
        DataField = 'RENT_YN'
        DataSource = DS1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 16
        ValueChecked = 'Y'
        ValueUnchecked = 'N'
      end
      object DBEdit7: TDBEdit
        Left = 103
        Top = 183
        Width = 59
        Height = 20
        Color = clWhite
        DataField = 'MSTER_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 17
      end
      object Panel2: TPanel
        Left = 163
        Top = 183
        Width = 293
        Height = 20
        BevelOuter = bvLowered
        Color = 14342874
        TabOrder = 18
        object DBText3: TDBText
          Left = 6
          Top = 4
          Width = 42
          Height = 12
          AutoSize = True
          Color = 14342874
          DataField = 'LuMSTER_CD'
          DataSource = DS1
          ParentColor = False
          ParentShowHint = False
          ShowHint = True
        end
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 594
    Width = 951
    Height = 47
    Align = alBottom
    TabOrder = 2
    object BitBtnNew: TBitBtn
      Left = 449
      Top = 6
      Width = 100
      Height = 35
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnNewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtnDel: TBitBtn
      Left = 548
      Top = 6
      Width = 100
      Height = 35
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnDelClick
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
    object BB_Print: TBitBtn
      Left = 9
      Top = 6
      Width = 100
      Height = 35
      Hint = #44228#51221#53076#46300#51032' '#45236#50669#51012' '#52636#47141#54616#49901#49884#50724'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = False
      TabOrder = 5
      OnClick = BB_PrintClick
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
      Style = bsNew
    end
    object BitBtnUndo: TBitBtn
      Left = 647
      Top = 6
      Width = 100
      Height = 35
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #52712#49548'(&C)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnUndoClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333333333333333333FFF33FF333FFF339993370733
        999333777FF37FF377733339993000399933333777F777F77733333399970799
        93333333777F7377733333333999399933333333377737773333333333990993
        3333333333737F73333333333331013333333333333777FF3333333333910193
        333333333337773FF3333333399000993333333337377737FF33333399900099
        93333333773777377FF333399930003999333337773777F777FF339993370733
        9993337773337333777333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtnSav: TBitBtn
      Left = 746
      Top = 6
      Width = 100
      Height = 35
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnSavClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
    end
    object BitBtnEnd: TBitBtn
      Left = 845
      Top = 6
      Width = 100
      Height = 35
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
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
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 86
    Top = 185
  end
  object CDSetReport: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CASE ACCT_BLN WHEN 1 THEN '#39'1.'#51088#49328#39
      '                     WHEN 2 THEN '#39'2.'#48512#52292#39
      '                     WHEN 3 THEN '#39'3.'#51088#48376#39
      '                     WHEN 4 THEN '#39'4.'#49688#51061#39
      '                     WHEN 5 THEN '#39'5.'#48708#50857#39
      '                     WHEN 6 THEN '#39'6.'#48277#51064#49464#39
      '                     ELSE '#39#39' END GUBUN,'
      '              CASE LEVL WHEN 1 THEN ACCT_NM ELSE '#39#39' END LEVL1,'
      '       '#9'      CASE LEVL WHEN 2 THEN ACCT_NM ELSE '#39#39' END LEVL2,'
      '       '#9'      CASE LEVL WHEN 3 THEN ACCT_NM ELSE '#39#39' END LEVL3,'
      '       '#9'      CASE LEVL WHEN 4 THEN ACCT_NM ELSE '#39#39' END LEVL4,'
      '       '#9'      CASE LEVL WHEN 5 THEN ACCT_NM ELSE '#39#39' END LEVL5,'
      '              ACCT_CD,'
      '              OLD_CD'
      '  FROM GCCACCTT'
      ' ORDER BY ACCT_BLN, ACCT_CD')
    Left = 29
    Top = 232
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT    a.ACCT_CD     ,'
      '  a.ACCT_BLN    ,'
      '  a.ACCT1       ,'
      '  a.ACCT2       ,'
      '  a.ACCT3       ,'
      '  a.ACCT4       ,'
      '  a.ACCT5       ,'
      '  a.ACCT_NM     ,'
      '  a.VALID       ,'
      '  a.REGDTE      ,'
      '  a.REG_USR     ,'
      '  a.UPDT_DTE    ,'
      '  a.UPDTPS      ,'
      '  a.OLD_CD      ,'
      '  a.CD_YN       ,'
      '  a.LEVL        ,'
      '  a.D_MONY_CD   ,'
      '  a.C_MONY_CD   ,'
      '  a.BIL_CD      ,'
      '  a.SUP_ACCT_CD ,'
      '  ISNULL(a.IN_ACCT_YN  , '#39'N'#39') IN_ACCT_YN  ,'
      '  ISNULL(a.BS_YN       , '#39'N'#39') BS_YN       , '
      '  ISNULL(a.PL_YN       , '#39'N'#39') PL_YN       ,'
      '  ISNULL(a.CFLOW_YN    , '#39'N'#39') CFLOW_YN    ,'
      '  ISNULL(a.TB_YN       , '#39'N'#39') TB_YN       ,'
      '  a.BUD_CD      ,'
      '  ISNULL(a.BUD_AGRE_YN , '#39'N'#39') BUD_AGRE_YN ,'
      '  ISNULL(a.VENDOR_YN   , '#39'N'#39') VENDOR_YN   ,'
      '  ISNULL(a.BNK_YN      , '#39'N'#39') BNK_YN      ,'
      '  ISNULL(a.ACCNO_YN    , '#39'N'#39') ACCNO_YN    ,'
      '  ISNULL(a.MGTNO_YN    , '#39'N'#39') MGTNO_YN    ,'
      '  ISNULL(a.EXC_RAT_YN  , '#39'N'#39') EXC_RAT_YN  ,'
      '  ISNULL(a.NOFX_ACCT_YN, '#39'N'#39') NOFX_ACCT_YN,'
      '  ISNULL(a.SDTE_YN     , '#39'N'#39') SDTE_YN     ,'
      '  ISNULL(a.EDTE_YN     , '#39'N'#39') EDTE_YN     ,'
      '  a.MGTITEM1_NM ,'
      '  a.MGTITEM2_NM ,'
      '  a.MGTITEM3_NM ,'
      '  a.D_ACCT_CD   ,'
      '  a.C_ACCT_CD   ,'
      '  ISNULL(a.DPRC_YN     , '#39'N'#39') DPRC_YN   ,'
      '  a.BUD_CALC    ,'
      '  a.MSTER_CD    ,'
      '  ISNULL(a.PASS_YN     , '#39'N'#39') PASS_YN,'
      '  ISNULL(a.LEASE_YN    , '#39'N'#39') LEASE_YN,'
      '  ISNULL(a.RENT_YN     , '#39'N'#39') RENT_YN,'
      '  a.BUD_YN      ,'
      '  a.BUD_ACCT_CD,'
      '  a.ACCMODIFY,'
      '  '#39' '#39' FLAG '
      '  FROM GCCACCTT a, GCCACCTT_CON b'
      'WHERE a.ACCT_CD = b.ACCT_CD'
      '    AND b.NO > 0'
      'ORDER BY b.FUL_ACCT_CD')
    Left = 29
    Top = 180
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_BLN: TIntegerField
      FieldName = 'ACCT_BLN'
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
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
    object CDSet1UPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSet1UPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSet1OLD_CD: TStringField
      DisplayWidth = 80
      FieldName = 'OLD_CD'
      Size = 80
    end
    object CDSet1CD_YN: TStringField
      FieldName = 'CD_YN'
      Size = 1
    end
    object CDSet1LEVL: TIntegerField
      FieldName = 'LEVL'
    end
    object CDSet1D_MONY_CD: TStringField
      DisplayWidth = 9
      FieldName = 'D_MONY_CD'
      Size = 9
    end
    object CDSet1C_MONY_CD: TStringField
      DisplayWidth = 9
      FieldName = 'C_MONY_CD'
      Size = 9
    end
    object CDSet1BIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSet1SUP_ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'SUP_ACCT_CD'
      Size = 9
    end
    object CDSet1IN_ACCT_YN: TStringField
      FieldName = 'IN_ACCT_YN'
      Size = 1
    end
    object CDSet1BS_YN: TStringField
      FieldName = 'BS_YN'
      Size = 1
    end
    object CDSet1PL_YN: TStringField
      FieldName = 'PL_YN'
      Size = 1
    end
    object CDSet1CFLOW_YN: TStringField
      FieldName = 'CFLOW_YN'
      Size = 1
    end
    object CDSet1TB_YN: TStringField
      FieldName = 'TB_YN'
      Size = 1
    end
    object CDSet1BUD_CD: TStringField
      FieldName = 'BUD_CD'
      Size = 1
    end
    object CDSet1BUD_AGRE_YN: TStringField
      FieldName = 'BUD_AGRE_YN'
      Size = 1
    end
    object CDSet1VENDOR_YN: TStringField
      FieldName = 'VENDOR_YN'
      Size = 1
    end
    object CDSet1BNK_YN: TStringField
      FieldName = 'BNK_YN'
      Size = 1
    end
    object CDSet1ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
      Size = 1
    end
    object CDSet1MGTNO_YN: TStringField
      FieldName = 'MGTNO_YN'
      Size = 1
    end
    object CDSet1EXC_RAT_YN: TStringField
      FieldName = 'EXC_RAT_YN'
      Size = 1
    end
    object CDSet1NOFX_ACCT_YN: TStringField
      FieldName = 'NOFX_ACCT_YN'
      Size = 1
    end
    object CDSet1SDTE_YN: TStringField
      FieldName = 'SDTE_YN'
      Size = 1
    end
    object CDSet1EDTE_YN: TStringField
      FieldName = 'EDTE_YN'
      Size = 1
    end
    object CDSet1MGTITEM1_NM: TStringField
      FieldName = 'MGTITEM1_NM'
      Size = 22
    end
    object CDSet1MGTITEM2_NM: TStringField
      FieldName = 'MGTITEM2_NM'
      Size = 22
    end
    object CDSet1MGTITEM3_NM: TStringField
      FieldName = 'MGTITEM3_NM'
      Size = 22
    end
    object CDSet1D_ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'D_ACCT_CD'
      Size = 9
    end
    object CDSet1C_ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'C_ACCT_CD'
      Size = 9
    end
    object CDSet1DPRC_YN: TStringField
      FieldName = 'DPRC_YN'
      Size = 1
    end
    object CDSet1BUD_CALC: TStringField
      FieldName = 'BUD_CALC'
      LookupCache = True
      Size = 1
    end
    object CDSet1MSTER_CD: TStringField
      DisplayWidth = 9
      FieldName = 'MSTER_CD'
      Size = 9
    end
    object CDSet1LuLEVEL: TStringField
      FieldKind = fkLookup
      FieldName = 'LuLEVEL'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'LEVL'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSet1PASS_YN: TStringField
      FieldName = 'PASS_YN'
      Size = 1
    end
    object CDSet1LEASE_YN: TStringField
      FieldName = 'LEASE_YN'
      Size = 1
    end
    object CDSet1RENT_YN: TStringField
      FieldName = 'RENT_YN'
      Size = 1
    end
    object CDSet1BUD_YN: TStringField
      FieldName = 'BUD_YN'
      Size = 1
    end
    object CDSet1BUD_ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'BUD_ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT1: TStringField
      FieldName = 'ACCT1'
      Size = 5
    end
    object CDSet1ACCT2: TStringField
      FieldName = 'ACCT2'
      Size = 5
    end
    object CDSet1ACCT3: TStringField
      FieldName = 'ACCT3'
      Size = 5
    end
    object CDSet1ACCT4: TStringField
      FieldName = 'ACCT4'
      Size = 5
    end
    object CDSet1ACCT5: TStringField
      FieldName = 'ACCT5'
      Size = 5
    end
    object CDSet1LuMSTER_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuMSTER_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'MSTER_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'MSTER_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1LuD_ACCT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuD_ACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'D_ACCT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuC_ACCT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuC_ACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'C_ACCT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1ACCMODIFY: TStringField
      FieldName = 'ACCMODIFY'
      Size = 1
    end
  end
  object CDSet9: TADOQuery
    Parameters = <>
    Left = 29
    Top = 128
  end
  object ADOStoredProc1: TADOStoredProc
    Connection = GCCmnDMS.ADOConnection1
    ProcedureName = 'SP_GCCACCTT'
    Parameters = <>
    Left = 34
    Top = 282
  end
end
