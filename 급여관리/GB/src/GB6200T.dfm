object GB6200S: TGB6200S
  Left = 223
  Top = 156
  ActiveControl = ed_ID
  BorderStyle = bsSingle
  Caption = 'GB6200S-'#44060#51064#48324' '#53748#51649#51088' '#51077#47141
  ClientHeight = 581
  ClientWidth = 933
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBText3: TDBText
    Left = 40
    Top = 16
    Width = 65
    Height = 17
  end
  object DBText4: TDBText
    Left = 40
    Top = 32
    Width = 65
    Height = 17
  end
  object Panel1: TPanel
    Left = 0
    Top = 152
    Width = 681
    Height = 409
    Align = alLeft
    TabOrder = 4
    object DBCtrlGrid1: TDBCtrlGrid
      Left = 1
      Top = 74
      Width = 679
      Height = 334
      Align = alClient
      AllowDelete = False
      AllowInsert = False
      Color = clWhite
      DataSource = DS2
      PanelHeight = 111
      PanelWidth = 663
      ParentColor = False
      TabOrder = 2
      object dbtx_Py_Dt: TDBText
        Left = 11
        Top = 3
        Width = 41
        Height = 15
        Alignment = taRightJustify
        Color = clWhite
        DataField = 'PY_YM'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object DBEdit1: TDBEdit
        Tag = 100
        Left = 83
        Top = 4
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        BevelInner = bvLowered
        Color = 13893365
        DataField = 'BASIC_PY'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Tag = 100
        Left = 83
        Top = 28
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'DNGR_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 1
      end
      object DBEdit3: TDBEdit
        Tag = 100
        Left = 83
        Top = 52
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'FXMN_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 2
      end
      object DBEdit4: TDBEdit
        Tag = 100
        Left = 83
        Top = 76
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'SPC_BNS'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 3
      end
      object DBEdit5: TDBEdit
        Tag = 100
        Left = 172
        Top = 4
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        BevelInner = bvLowered
        Color = 13893365
        DataField = 'DUTY_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 4
      end
      object DBEdit6: TDBEdit
        Tag = 100
        Left = 172
        Top = 28
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'TRAF_SPRT_M'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 5
      end
      object DBEdit7: TDBEdit
        Tag = 100
        Left = 172
        Top = 52
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'HOLI_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 6
      end
      object DBEdit8: TDBEdit
        Tag = 100
        Left = 172
        Top = 76
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'PTRAIN_MN'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 7
      end
      object DBEdit9: TDBEdit
        Tag = 100
        Left = 261
        Top = 4
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'JOB_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 8
      end
      object DBEdit10: TDBEdit
        Tag = 100
        Left = 261
        Top = 28
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'TRT_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 9
      end
      object DBEdit11: TDBEdit
        Tag = 100
        Left = 261
        Top = 51
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'OT_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 10
      end
      object DBEdit12: TDBEdit
        Tag = 100
        Left = 261
        Top = 75
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'ATT_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 11
      end
      object DBEdit13: TDBEdit
        Tag = 100
        Left = 352
        Top = 4
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'TECH_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 12
      end
      object DBEdit14: TDBEdit
        Tag = 100
        Left = 352
        Top = 28
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'PRTRT_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 13
      end
      object DBEdit15: TDBEdit
        Tag = 100
        Left = 352
        Top = 51
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'NGT_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 14
      end
      object DBEdit16: TDBEdit
        Tag = 100
        Left = 352
        Top = 75
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'TVAC_BON'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 15
      end
      object DBEdit17: TDBEdit
        Tag = 100
        Left = 442
        Top = 4
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'LTERM_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 16
      end
      object DBEdit18: TDBEdit
        Tag = 100
        Left = 442
        Top = 28
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'MEAL_SPRT_M'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 17
      end
      object DBEdit19: TDBEdit
        Tag = 100
        Left = 442
        Top = 51
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'BNS'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 18
      end
      object DBEdit20: TDBEdit
        Tag = 100
        Left = 442
        Top = 75
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'FX_EDU_S'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 19
      end
      object DBEdit21: TDBEdit
        Tag = 100
        Left = 533
        Top = 4
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'SPEC_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 20
      end
      object DBEdit22: TDBEdit
        Tag = 100
        Left = 533
        Top = 28
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'LVSPRT_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 21
      end
      object DBEdit23: TDBEdit
        Tag = 100
        Left = 533
        Top = 51
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'NOREST_ALW'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 22
      end
      object DBEdit24: TDBEdit
        Tag = 100
        Left = 533
        Top = 75
        Width = 88
        Height = 21
        Hint = 'DBCtrlGrid1'
        Color = 13893365
        DataField = 'TEXT_RSRCH'
        DataSource = DS2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 23
      end
    end
    object Memo1: TMemo
      Left = 144
      Top = 272
      Width = 377
      Height = 65
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 0
      Visible = False
    end
    object GroupBox2: TGroupBox
      Left = 1
      Top = 1
      Width = 679
      Height = 73
      Align = alTop
      Color = clGray
      Ctl3D = True
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 1
      object sbt_Py_Dt: TSpeedButton
        Left = 3
        Top = 10
        Width = 61
        Height = 18
        Cursor = crHandPoint
        AllowAllUp = True
        Caption = #51648#44553#50900
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clFuchsia
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object lb_Pymt_Hund: TLabel
        Left = 83
        Top = 9
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit1'
        Alignment = taCenter
        AutoSize = False
        Caption = #44592#48376#44553#50668
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Sec_Alw: TLabel
        Left = 83
        Top = 24
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit2'
        Alignment = taCenter
        AutoSize = False
        Caption = #50948#54744' '#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Oth1_Alw: TLabel
        Left = 83
        Top = 39
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit3'
        Alignment = taCenter
        AutoSize = False
        Caption = #51221#50529' '#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Ngt_Alw: TLabel
        Left = 83
        Top = 54
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit4'
        Alignment = taCenter
        AutoSize = False
        Caption = #53945#48324' '#49345#50668
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Pymt_Bon: TLabel
        Left = 173
        Top = 9
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit5'
        Alignment = taCenter
        AutoSize = False
        Caption = #51649#52293' '#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Ldr_Alw: TLabel
        Left = 173
        Top = 24
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit6'
        Alignment = taCenter
        AutoSize = False
        Caption = #44368#53685' '#48372#51312
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Oth2_Alw: TLabel
        Left = 173
        Top = 39
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit7'
        Alignment = taCenter
        AutoSize = False
        Caption = #55092#51068' '#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Nngt_Alw: TLabel
        Left = 173
        Top = 54
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit8'
        Alignment = taCenter
        AutoSize = False
        Caption = #52404#47141' '#45800#47144
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Duty_Alw: TLabel
        Left = 263
        Top = 9
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit9'
        Alignment = taCenter
        AutoSize = False
        Caption = #45824#50864'/'#51204#47928
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Fxmn_Alw: TLabel
        Left = 263
        Top = 24
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit10'
        Alignment = taCenter
        AutoSize = False
        Caption = #51652#47308' '#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Oth3_Alw: TLabel
        Left = 263
        Top = 39
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit11'
        Alignment = taCenter
        AutoSize = False
        Caption = #49884#44036'/'#50672#44396
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Ptm_Ptmpy: TLabel
        Left = 263
        Top = 54
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit12'
        Alignment = taCenter
        AutoSize = False
        Caption = #51221#44540' '#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Job_Alw: TLabel
        Left = 353
        Top = 9
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit13'
        Alignment = taCenter
        AutoSize = False
        Caption = #44592#49696' '#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Lterm_Alw: TLabel
        Left = 353
        Top = 24
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit14'
        Alignment = taCenter
        AutoSize = False
        Caption = #51648#51221' '#51652#47308
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Other_Py1: TLabel
        Left = 353
        Top = 39
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit15'
        Alignment = taCenter
        AutoSize = False
        Caption = #50556#44036'/'#44397#44256
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Ptm_Otpy: TLabel
        Left = 353
        Top = 54
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit16'
        Alignment = taCenter
        AutoSize = False
        Caption = #47749#51208' '#55092#44032
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Trt_Alw: TLabel
        Left = 443
        Top = 9
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit17'
        Alignment = taCenter
        AutoSize = False
        Caption = #51109#44592' '#44540#49549
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Lvsprt_Alw: TLabel
        Left = 443
        Top = 24
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit18'
        Alignment = taCenter
        AutoSize = False
        Caption = #44553#49885' '#48372#51312
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Other_Py2: TLabel
        Left = 443
        Top = 39
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit19'
        Alignment = taCenter
        AutoSize = False
        Caption = #49345' '#50668' '#44552
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Bns: TLabel
        Left = 443
        Top = 54
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit20'
        Alignment = taCenter
        AutoSize = False
        Caption = #44368#51116' '#50672#44396
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Prtrt_Alw: TLabel
        Left = 533
        Top = 9
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit21'
        Alignment = taCenter
        AutoSize = False
        Caption = #48324#51221#49688#45817
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Meal_Sprt_M: TLabel
        Left = 533
        Top = 24
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit22'
        Alignment = taCenter
        AutoSize = False
        Caption = #44032#44228' '#48372#51312
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Teen_Fee: TLabel
        Left = 533
        Top = 39
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit23'
        Alignment = taCenter
        AutoSize = False
        Caption = #50672' '#50900' '#52264
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
      object lb_Spc_Bns: TLabel
        Left = 533
        Top = 54
        Width = 88
        Height = 13
        Cursor = crHandPoint
        Hint = 'DBEdit24'
        Alignment = taCenter
        AutoSize = False
        Caption = #51221#50529' '#44368#50977
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        OnClick = lb_CommonClick
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 933
    Height = 40
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 246
      Top = 12
      Width = 56
      Height = 13
      Caption = #44060#51064#48264#54840
    end
    object Label38: TLabel
      Left = 36
      Top = 12
      Width = 56
      Height = 13
      Caption = #51089#50629#51068#51088
    end
    object bbt_Query: TBitBtn
      Left = 454
      Top = 5
      Width = 82
      Height = 30
      Caption = #51312#54924'(&F)'
      TabOrder = 2
      OnClick = bbt_QueryClick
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
    object dtp_DT: TDateTimePicker
      Left = 102
      Top = 8
      Width = 97
      Height = 21
      Date = 36416.659805787040000000
      Time = 36416.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object ed_ID: TEdit
      Left = 312
      Top = 8
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 1
      OnChange = ed_IDChange
      OnKeyDown = ed_IDKeyDown
    end
    object bbt_Close: TBitBtn
      Left = 835
      Top = 4
      Width = 90
      Height = 33
      Caption = #51333#47308'(&X)'
      TabOrder = 3
      OnClick = bbt_CloseClick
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
    object bbt_Save: TBitBtn
      Left = 739
      Top = 4
      Width = 90
      Height = 33
      Caption = #51200#51109'(&S)'
      TabOrder = 4
      OnClick = bbt_SaveClick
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
    object bbt_Delete: TBitBtn
      Left = 643
      Top = 4
      Width = 90
      Height = 33
      Caption = #49325#51228'(&D)'
      TabOrder = 5
      OnClick = bbt_DeleteClick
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
  end
  object grbx_Basic: TGroupBox
    Left = 0
    Top = 40
    Width = 933
    Height = 112
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label9: TLabel
      Left = 24
      Top = 87
      Width = 56
      Height = 13
      Caption = #53748' '#51649' '#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 726
      Top = 87
      Width = 70
      Height = 13
      Caption = #50672'  '#46973'  '#52376
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 234
      Top = 87
      Width = 56
      Height = 13
      Caption = #53748#51649#49324#50976
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label81: TLabel
      Left = 24
      Top = 15
      Width = 56
      Height = 13
      Caption = #49457'    '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label84: TLabel
      Left = 234
      Top = 15
      Width = 56
      Height = 13
      Caption = #51452#48124#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 24
      Top = 39
      Width = 56
      Height = 13
      Caption = #51649'    '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 234
      Top = 39
      Width = 56
      Height = 13
      Caption = #51649'    '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 444
      Top = 39
      Width = 56
      Height = 13
      Caption = #48512'    '#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 726
      Top = 39
      Width = 70
      Height = 13
      Caption = #54840'      '#48393
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 234
      Top = 63
      Width = 56
      Height = 13
      Caption = #51452'    '#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 24
      Top = 63
      Width = 56
      Height = 13
      Caption = #51077#49324#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 726
      Top = 64
      Width = 70
      Height = 13
      Caption = #51473#44036#51221#49328#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dbed_Mid_Ret: TDBEdit
      Left = 804
      Top = 60
      Width = 109
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'MID_RET_DT'
      DataSource = DS_MRET
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
    end
    object dtp_Ret_DT: TDateTimePicker
      Left = 90
      Top = 84
      Width = 97
      Height = 21
      Date = 36416.659805787040000000
      Time = 36416.659805787040000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object dbed_NM: TDBEdit
      Left = 90
      Top = 12
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'NM'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object dbed_SSN: TDBEdit
      Left = 300
      Top = 12
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_Posrk: TDBEdit
      Left = 300
      Top = 36
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'POSRK_CD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_Jobtype: TDBEdit
      Left = 90
      Top = 36
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'JOBTYPE_CD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object dbed_CostUnt: TDBEdit
      Left = 510
      Top = 36
      Width = 187
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'COST_UNT_CD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object dbed_Pystep: TDBEdit
      Left = 804
      Top = 36
      Width = 109
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'PYSTEP'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object dbed_ADDR: TDBEdit
      Left = 300
      Top = 60
      Width = 397
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'ADDR'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object dbed_Indate: TDBEdit
      Left = 90
      Top = 60
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'IN_HOSPI_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
    end
    object dbed_Phone: TDBEdit
      Left = 804
      Top = 83
      Width = 109
      Height = 21
      DataField = 'TELEPHONE'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 17
      ParentFont = False
      TabOrder = 2
    end
    object dbed_Ret_Rsn: TDBEdit
      Left = 300
      Top = 83
      Width = 397
      Height = 21
      DataField = 'RET_RSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 561
    Width = 933
    Height = 20
    Panels = <>
    SimplePanel = True
    SimpleText = '  F4 : '#54868#47732' Clear,  F5 : ID Focus,  F8 : '#51200#51109
  end
  object pn_Save: TPanel
    Left = 240
    Top = 284
    Width = 191
    Height = 57
    BevelInner = bvLowered
    Caption = #51200#51109' '#54616#50688#49845#45768#45796
    Color = clTeal
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object Panel7: TPanel
    Left = 681
    Top = 152
    Width = 252
    Height = 409
    Align = alClient
    Caption = 'Panel7'
    TabOrder = 5
    object grbx_Take: TGroupBox
      Left = 1
      Top = 153
      Width = 250
      Height = 206
      Align = alClient
      Caption = #44277#51228#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label39: TLabel
        Left = 18
        Top = 18
        Width = 98
        Height = 13
        Caption = #51204#54872#44552#65293#48376'  '#50896
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label40: TLabel
        Left = 18
        Top = 66
        Width = 98
        Height = 13
        Caption = #44553' '#49885' '#48708' '#54872' '#51077
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label44: TLabel
        Left = 18
        Top = 42
        Width = 98
        Height = 13
        Caption = #51204#54872#44552#65293#54028#44204#51648
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label45: TLabel
        Left = 18
        Top = 90
        Width = 98
        Height = 13
        Caption = #44368' '#53685' '#48708' '#54872' '#51077
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label46: TLabel
        Left = 18
        Top = 114
        Width = 98
        Height = 13
        Caption = #50900#52264' '#49688#45817' '#54872#51077
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label47: TLabel
        Left = 18
        Top = 138
        Width = 98
        Height = 13
        Caption = #51032' '#47308' '#48372' '#54744' '#47308
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label48: TLabel
        Left = 18
        Top = 162
        Width = 98
        Height = 13
        Caption = #44553'  '#50668'  '#54872'  '#51077
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label49: TLabel
        Left = 18
        Top = 186
        Width = 98
        Height = 13
        Caption = #49464'  '#50529'  '#44277'  '#51228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dbed_B3: TDBEdit
        Left = 126
        Top = 62
        Width = 103
        Height = 21
        DataField = 'MEAL_SPRT_RET'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 2
      end
      object dbed_B4: TDBEdit
        Left = 126
        Top = 86
        Width = 103
        Height = 21
        DataField = 'TRAF_SPRT_RET'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 3
      end
      object dbed_B5: TDBEdit
        Left = 126
        Top = 110
        Width = 103
        Height = 21
        DataField = 'NOREST_RET'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 4
      end
      object dbed_B6: TDBEdit
        Left = 126
        Top = 134
        Width = 103
        Height = 21
        DataField = 'CAREINS_MN'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 5
      end
      object dbed_B7: TDBEdit
        Left = 126
        Top = 158
        Width = 103
        Height = 21
        DataField = 'PY_RET'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 6
      end
      object dbed_B8: TDBEdit
        Left = 126
        Top = 182
        Width = 103
        Height = 21
        DataField = 'TAX_RET'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 7
        OnKeyDown = dbed_B8KeyDown
      end
      object dbed_B1: TDBEdit
        Left = 126
        Top = 14
        Width = 103
        Height = 21
        DataField = 'NPEN_BON'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 0
      end
      object dbed_B2: TDBEdit
        Left = 126
        Top = 38
        Width = 103
        Height = 21
        DataField = 'NPEN_PA'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 1
      end
    end
    object grbx_Give: TGroupBox
      Left = 1
      Top = 80
      Width = 250
      Height = 73
      Align = alTop
      Caption = #51648#44553#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object Label42: TLabel
        Left = 18
        Top = 21
        Width = 98
        Height = 13
        Caption = #50900'  '#52264'  '#49688'  '#45817
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label43: TLabel
        Left = 18
        Top = 45
        Width = 98
        Height = 13
        Caption = #49345'    '#50668'    '#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dbed_A1: TDBEdit
        Left = 126
        Top = 17
        Width = 103
        Height = 21
        DataField = 'YMVAC'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 0
      end
      object dbed_A2: TDBEdit
        Left = 126
        Top = 41
        Width = 103
        Height = 21
        DataField = 'B_OTH_PY'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 1
      end
    end
    object grbx_Gita: TGroupBox
      Left = 1
      Top = 1
      Width = 250
      Height = 79
      Align = alTop
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object Label50: TLabel
        Left = 132
        Top = 18
        Width = 56
        Height = 13
        Caption = #54028#44204#50900#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 132
        Top = 54
        Width = 56
        Height = 13
        Caption = #44048#50529#50900#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Bevel1: TBevel
        Left = 114
        Top = 6
        Width = 7
        Height = 72
        Shape = bsLeftLine
      end
      object Bevel2: TBevel
        Left = 1
        Top = 42
        Width = 245
        Height = 7
        Shape = bsTopLine
      end
      object dbed_PA: TDBEdit
        Left = 198
        Top = 14
        Width = 31
        Height = 21
        DataField = 'PA_MON_CNT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 3
        ParentFont = False
        TabOrder = 2
      end
      object chk_HYN: TCheckBox
        Left = 18
        Top = 17
        Width = 79
        Height = 17
        Caption = #47749#50696#53748#51649
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object chk_YEAR: TCheckBox
        Left = 18
        Top = 52
        Width = 79
        Height = 17
        Caption = #65297#45380#44228#49328
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object dbed_DB: TDBEdit
        Left = 198
        Top = 50
        Width = 31
        Height = 21
        DataField = 'DB_MON_CNT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 3
        ParentFont = False
        TabOrder = 3
      end
    end
    object gb_Credit: TGroupBox
      Left = 1
      Top = 359
      Width = 250
      Height = 49
      Align = alBottom
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object Label51: TLabel
        Left = 18
        Top = 20
        Width = 98
        Height = 13
        Caption = #52292' '#44428' '#50517' '#47448' '#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dbed_C1: TDBEdit
        Left = 126
        Top = 16
        Width = 103
        Height = 21
        DataField = 'CREDIT_ATTMONY'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 11
        ParentFont = False
        TabOrder = 0
        OnKeyDown = dbed_B8KeyDown
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 472
    Top = 374
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 144
    Top = 370
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 1
    OnTimer = Timer1Timer
    Left = 618
    Top = 364
  end
  object DS_MRET: TDataSource
    DataSet = CDSet_MRET
    Left = 612
    Top = 448
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet2BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GBRETDTT')
    Left = 104
    Top = 368
    object CDSet2ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet2RET_DT: TStringField
      FieldName = 'RET_DT'
      Size = 8
    end
    object CDSet2ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      Size = 10
    end
    object CDSet2PY_YM: TStringField
      FieldName = 'PY_YM'
      Size = 6
    end
    object CDSet2BASIC_PY: TBCDField
      FieldName = 'BASIC_PY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2DUTY_ALW: TBCDField
      FieldName = 'DUTY_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2JOB_ALW: TBCDField
      FieldName = 'JOB_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2TECH_ALW: TBCDField
      FieldName = 'TECH_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2LTERM_ALW: TBCDField
      FieldName = 'LTERM_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2SPEC_ALW: TBCDField
      FieldName = 'SPEC_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2DNGR_ALW: TBCDField
      FieldName = 'DNGR_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2TRAF_SPRT_M: TBCDField
      FieldName = 'TRAF_SPRT_M'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2TRT_ALW: TBCDField
      FieldName = 'TRT_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2PRTRT_ALW: TBCDField
      FieldName = 'PRTRT_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2MEAL_SPRT_M: TBCDField
      FieldName = 'MEAL_SPRT_M'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2LVSPRT_ALW: TBCDField
      FieldName = 'LVSPRT_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2FXMN_ALW: TBCDField
      FieldName = 'FXMN_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2HOLI_ALW: TBCDField
      FieldName = 'HOLI_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2OT_ALW: TBCDField
      FieldName = 'OT_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2NGT_ALW: TBCDField
      FieldName = 'NGT_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2BNS: TBCDField
      FieldName = 'BNS'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2NOREST_ALW: TBCDField
      FieldName = 'NOREST_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2SPC_BNS: TBCDField
      FieldName = 'SPC_BNS'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2PTRAIN_MN: TBCDField
      FieldName = 'PTRAIN_MN'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2ATT_ALW: TBCDField
      FieldName = 'ATT_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2TVAC_BON: TBCDField
      FieldName = 'TVAC_BON'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2FX_EDU_S: TBCDField
      FieldName = 'FX_EDU_S'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2TEXT_RSRCH: TBCDField
      FieldName = 'TEXT_RSRCH'
      Precision = 16
      Size = 2
    end
    object CDSet2EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet2EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
  object CDSet_PY: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 104
    Top = 416
    object CDSet_PYID: TStringField
      FieldName = 'ID'
    end
    object CDSet_PYPY_YM: TStringField
      FieldName = 'PY_YM'
    end
    object CDSet_PYPYMT_BON: TFloatField
      FieldName = 'PYMT_BON'
    end
    object CDSet_PYDUTY_ALW: TFloatField
      FieldName = 'DUTY_ALW'
    end
    object CDSet_PYJOB_ALW: TFloatField
      FieldName = 'JOB_ALW'
    end
    object CDSet_PYTRT_ALW: TFloatField
      FieldName = 'TRT_ALW'
    end
    object CDSet_PYPRTRT_ALW: TFloatField
      FieldName = 'PRTRT_ALW'
    end
    object CDSet_PYTECH_ALW: TFloatField
      FieldName = 'TECH_ALW'
    end
    object CDSet_PYSPEC_ALW: TFloatField
      FieldName = 'SPEC_ALW'
    end
    object CDSet_PYFXMN_ALW: TFloatField
      FieldName = 'FXMN_ALW'
    end
    object CDSet_PYLTERM_ALW: TFloatField
      FieldName = 'LTERM_ALW'
    end
    object CDSet_PYLVSPRT_ALW: TFloatField
      FieldName = 'LVSPRT_ALW'
    end
    object CDSet_PYMEAL_SPRT_M: TFloatField
      FieldName = 'MEAL_SPRT_M'
    end
    object CDSet_PYTRAF_SPRT_M: TFloatField
      FieldName = 'TRAF_SPRT_M'
    end
    object CDSet_PYDNGR_ALW: TFloatField
      FieldName = 'DNGR_ALW'
    end
    object CDSet_PYDWOO_ALW: TFloatField
      FieldName = 'DWOO_ALW'
    end
    object CDSet_PYHOLI_ALW: TFloatField
      FieldName = 'HOLI_ALW'
    end
    object CDSet_PYOT_ALW: TFloatField
      FieldName = 'OT_ALW'
    end
    object CDSet_PYNGT_ALW: TFloatField
      FieldName = 'NGT_ALW'
    end
    object CDSet_PYPTM_OTPY: TFloatField
      FieldName = 'PTM_OTPY'
    end
    object CDSet_PYBNS: TFloatField
      FieldName = 'BNS'
    end
    object CDSet_PYSPC_BNS: TFloatField
      FieldName = 'SPC_BNS'
    end
    object CDSet_PYPTRAIN_MN: TFloatField
      FieldName = 'PTRAIN_MN'
    end
    object CDSet_PYATT_ALW: TFloatField
      FieldName = 'ATT_ALW'
    end
    object CDSet_PYINCNTIV: TFloatField
      FieldName = 'INCNTIV'
    end
    object CDSet_PYNOREST_ALW: TFloatField
      FieldName = 'NOREST_ALW'
    end
    object CDSet_PYTVAC_BON: TFloatField
      FieldName = 'TVAC_BON'
    end
    object CDSet_PYRSRCH_ALW: TFloatField
      FieldName = 'RSRCH_ALW'
    end
    object CDSet_PYNT_TEACH_S: TFloatField
      FieldName = 'NT_TEACH_S'
    end
    object CDSet_PYFX_EDU_S: TFloatField
      FieldName = 'FX_EDU_S'
    end
    object CDSet_PYTEXT_RSRCH: TFloatField
      FieldName = 'TEXT_RSRCH'
    end
    object CDSet_PYTVAC_WKALW: TFloatField
      FieldName = 'TVAC_WKALW'
    end
  end
  object CDSet22: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 200
    Top = 368
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT  A.*,B.*'
      '         FROM                                                   '
      '        '#9'(/*'#53748#51649#45236#50669'*/                                       '
      '        '#9'   SELECT * FROM  GBRETIRT                          '
      '             WHERE ID          = ISNULL('#39#39', ID)'
      
        '        '#9'    AND ADJMT_DT LIKE ISNULL('#39#39' ||'#39'%'#39',ADJMT_DT)        ' +
        #9'   ) A,'
      '        '#9'(/*'#50672#47568#51221#49328' '#51452#49548'*/'
      '        '#9'  SELECT '#9'ID,'
      '        '#9#9'RTRIM(ADDR2)||'#39' '#39'||RTRIM(ADDR)'#9#9'ADDR'
      '        '#9'  FROM GBYRADJT'
      '        '#9'  WHERE ID          = ISNULL('#39#39', ID)'
      '        '#9'    AND ADJMT_DT LIKE ISNULL('#39#39' ||'#39'%'#39',ADJMT_DT)) B'
      '         WHERE A.ID = B.ID')
    Left = 432
    Top = 376
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      Size = 8
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      Size = 10
    end
    object CDSet1MID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      Size = 10
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1PYSTEP: TStringField
      FieldName = 'PYSTEP'
      Size = 2
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!9999-!99-!99;0;_'
      Size = 8
    end
    object CDSet1TELEPHONE: TStringField
      FieldName = 'TELEPHONE'
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet1RET_RSN: TStringField
      FieldName = 'RET_RSN'
      Size = 100
    end
    object CDSet1T_WK_DAYS: TIntegerField
      FieldName = 'T_WK_DAYS'
    end
    object CDSet1RET_ALW: TBCDField
      FieldName = 'RET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_D: TBCDField
      FieldName = 'RET_INCM_D'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_T: TBCDField
      FieldName = 'RET_INCM_T'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_TAXST: TBCDField
      FieldName = 'AVR_TAXST'
      Precision = 16
      Size = 2
    end
    object CDSet1EXP_WORKAT: TBCDField
      FieldName = 'EXP_WORKAT'
      Precision = 16
      Size = 2
    end
    object CDSet1COMPUT_TAX: TBCDField
      FieldName = 'COMPUT_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1TAXD: TBCDField
      FieldName = 'TAXD'
      Precision = 16
      Size = 2
    end
    object CDSet1GATAX: TBCDField
      FieldName = 'GATAX'
      Precision = 16
      Size = 2
    end
    object CDSet1RES_TAX: TBCDField
      FieldName = 'RES_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1DB_MON_CNT: TBCDField
      FieldName = 'DB_MON_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1PA_MON_CNT: TIntegerField
      FieldName = 'PA_MON_CNT'
    end
    object CDSet1ACCU_MON: TIntegerField
      FieldName = 'ACCU_MON'
    end
    object CDSet1ACCU_YR: TIntegerField
      FieldName = 'ACCU_YR'
    end
    object CDSet1RETMN_APP: TBCDField
      FieldName = 'RETMN_APP'
      Precision = 16
      Size = 2
    end
    object CDSet1YEAR_YN: TStringField
      FieldName = 'YEAR_YN'
      Size = 1
    end
    object CDSet1HRET_YN: TStringField
      FieldName = 'HRET_YN'
      Size = 1
    end
    object CDSet1HRET_ALW: TBCDField
      FieldName = 'HRET_ALW'
      EditFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RINSU_MONY: TBCDField
      FieldName = 'RINSU_MONY'
      EditFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1YMVAC: TBCDField
      FieldName = 'YMVAC'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_SALARY: TBCDField
      FieldName = 'AVR_SALARY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MONY: TBCDField
      FieldName = 'RET_MONY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1B_OTH_PY: TBCDField
      FieldName = 'B_OTH_PY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1HOLI_PY: TBCDField
      FieldName = 'HOLI_PY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OT_PY: TBCDField
      FieldName = 'OT_PY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NGT_PY: TBCDField
      FieldName = 'NGT_PY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_BON: TBCDField
      FieldName = 'NPEN_BON'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_PA: TBCDField
      FieldName = 'NPEN_PA'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MEAL_SPRT_RET: TBCDField
      FieldName = 'MEAL_SPRT_RET'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRAF_SPRT_RET: TBCDField
      FieldName = 'TRAF_SPRT_RET'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NOREST_RET: TBCDField
      FieldName = 'NOREST_RET'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1PY_RET: TBCDField
      FieldName = 'PY_RET'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_RET: TBCDField
      FieldName = 'TAX_RET'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CREDIT_ATTMONY: TBCDField
      FieldName = 'CREDIT_ATTMONY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1REAL_RET_MN: TBCDField
      FieldName = 'REAL_RET_MN'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_ACCU_MON: TIntegerField
      FieldName = 'RPT_ACCU_MON'
      DisplayFormat = '##,##0'
    end
    object CDSet1RPT_ACCU_YR: TIntegerField
      FieldName = 'RPT_ACCU_YR'
      DisplayFormat = '##,##0'
    end
    object CDSet1RPT_MON_MONY: TBCDField
      FieldName = 'RPT_MON_MONY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_MINUS_MONY: TBCDField
      FieldName = 'RPT_MINUS_MONY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_96_TERM: TIntegerField
      FieldName = 'RPT_96_TERM'
      DisplayFormat = '##,##0'
    end
    object CDSet1RPT_HRET_RMD_MON: TIntegerField
      FieldName = 'RPT_HRET_RMD_MON'
      DisplayFormat = '##,##0'
    end
    object CDSet1RPT_RET_ALW_APP: TIntegerField
      FieldName = 'RPT_RET_ALW_APP'
      DisplayFormat = '##,##0'
    end
    object CDSet1RPT_BORA_RET_MONY: TBCDField
      FieldName = 'RPT_BORA_RET_MONY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_ALW: TBCDField
      FieldName = 'RPT_BORA_RET_ALW'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_HRET_ALW: TBCDField
      FieldName = 'RPT_BORA_HRET_ALW'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1SPC_YN: TStringField
      FieldName = 'SPC_YN'
      Size = 1
    end
    object CDSet1RET_MONY1: TBCDField
      FieldName = 'RET_MONY1'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_ALW1: TBCDField
      FieldName = 'RET_ALW1'
      Precision = 16
      Size = 2
    end
    object CDSet1SPC_MONY: TBCDField
      FieldName = 'SPC_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1MID_RET_DT2: TStringField
      FieldName = 'MID_RET_DT2'
    end
    object CDSet1ACCU_RET_M1_YR: TIntegerField
      FieldName = 'ACCU_RET_M1_YR'
    end
    object CDSet1ACCU_RET_M1_MON: TBCDField
      FieldName = 'ACCU_RET_M1_MON'
      Precision = 10
      Size = 0
    end
    object CDSet1ACCU_RET_M2_YR: TBCDField
      FieldName = 'ACCU_RET_M2_YR'
      Precision = 10
      Size = 0
    end
    object CDSet1ACCU_RET_M2_MON: TBCDField
      FieldName = 'ACCU_RET_M2_MON'
      Precision = 18
      Size = 0
    end
    object CDSet1ACCU_RET_M3_YR: TBCDField
      FieldName = 'ACCU_RET_M3_YR'
      Precision = 10
      Size = 0
    end
    object CDSet1ACCU_RET_M3_MON: TBCDField
      FieldName = 'ACCU_RET_M3_MON'
      Precision = 10
      Size = 0
    end
    object CDSet1RETNOT_ALW: TBCDField
      FieldName = 'RETNOT_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1ID_1: TStringField
      FieldName = 'ID_1'
      Size = 5
    end
    object CDSet1ADDR_1: TStringField
      FieldName = 'ADDR_1'
      Size = 151
    end
  end
  object CDSet_Y: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 376
    Top = 384
    object CDSet_YID: TStringField
      FieldName = 'ID'
    end
    object CDSet_YADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
    end
    object CDSet_YADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet_YADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet_YSSN: TStringField
      FieldName = 'SSN'
    end
  end
  object CDSet_NP: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 528
    Top = 368
    object CDSet_NPID: TStringField
      FieldName = 'ID'
    end
    object CDSet_NPRET_PMONY: TFloatField
      FieldName = 'RET_PMONY'
    end
  end
  object CDSet_MRET: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 570
    Top = 449
    object CDSet_MRETID: TStringField
      FieldName = 'ID'
    end
    object CDSet_MRETMID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      EditMask = '9999-99-99;0;_'
    end
  end
end
