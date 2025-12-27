object GB6150S: TGB6150S
  Left = 273
  Top = 210
  ActiveControl = ed_ID
  BorderStyle = bsSingle
  Caption = 'GB6150S-'#44060#51064#48324' '#51473#44036#51221#49328#51088' '#51077#47141
  ClientHeight = 553
  ClientWidth = 920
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
    Top = 147
    Width = 641
    Height = 386
    Align = alLeft
    Caption = 'Panel1'
    TabOrder = 5
    object DBCtrlGrid1: TDBCtrlGrid
      Left = 1
      Top = 74
      Width = 639
      Height = 311
      Align = alClient
      AllowDelete = False
      AllowInsert = False
      Color = clWhite
      DataSource = DS2
      PanelHeight = 103
      PanelWidth = 623
      ParentColor = False
      TabOrder = 0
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
    object GroupBox2: TGroupBox
      Left = 1
      Top = 1
      Width = 639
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
    object Memo1: TMemo
      Left = 48
      Top = 248
      Width = 521
      Height = 105
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 2
      Visible = False
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 920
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
      Top = 11
      Width = 56
      Height = 13
      Caption = #44060#51064#48264#54840
    end
    object Label38: TLabel
      Left = 36
      Top = 11
      Width = 56
      Height = 13
      Caption = #51089#50629#51068#51088
    end
    object bbt_Query: TBitBtn
      Left = 454
      Top = 4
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
      Top = 7
      Width = 97
      Height = 21
      Date = 36416.659805787040000000
      Time = 36416.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object ed_ID: TEdit
      Left = 312
      Top = 7
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 1
      OnChange = ed_IDChange
      OnKeyDown = ed_IDKeyDown
    end
    object bbt_Close: TBitBtn
      Left = 832
      Top = 4
      Width = 82
      Height = 30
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
      Left = 736
      Top = 4
      Width = 82
      Height = 30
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
      Left = 640
      Top = 4
      Width = 82
      Height = 30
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
    Width = 920
    Height = 107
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
      Top = 84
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
    object Label15: TLabel
      Left = 738
      Top = 84
      Width = 56
      Height = 13
      Caption = #50672' '#46973' '#52376
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 240
      Top = 84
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
      Top = 14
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
      Left = 240
      Top = 14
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
      Top = 37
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
      Left = 240
      Top = 37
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
      Left = 456
      Top = 37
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
      Left = 738
      Top = 37
      Width = 56
      Height = 13
      Caption = #54840'    '#48393
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 240
      Top = 60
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
      Top = 60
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
    object dtp_MRet_DT: TDateTimePicker
      Left = 104
      Top = 81
      Width = 101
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
      Top = 10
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
      Left = 306
      Top = 11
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
      Left = 306
      Top = 34
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'POSRKNAME'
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
      Top = 34
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'JOBNAME'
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
      Left = 522
      Top = 34
      Width = 181
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'COSTNAME'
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
      Top = 34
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
      Left = 306
      Top = 57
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
      Top = 57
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
      Top = 80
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
      Left = 306
      Top = 80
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
    Top = 533
    Width = 920
    Height = 20
    Panels = <>
    SimplePanel = True
    SimpleText = '  F4 : '#54868#47732' Clear,  F5 : ID Focus'
  end
  object pn_Save: TPanel
    Left = 240
    Top = 276
    Width = 191
    Height = 59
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
    Left = 641
    Top = 147
    Width = 279
    Height = 386
    Align = alClient
    Caption = 'Panel7'
    TabOrder = 3
    object grbx_Gita: TGroupBox
      Left = 1
      Top = 1
      Width = 277
      Height = 79
      Align = alTop
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label50: TLabel
        Left = 18
        Top = 18
        Width = 98
        Height = 13
        Caption = #54028'  '#44204'  '#50900'  '#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 18
        Top = 54
        Width = 98
        Height = 13
        Caption = #44048'  '#50529'  '#50900'  '#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Bevel2: TBevel
        Left = 1
        Top = 42
        Width = 245
        Height = 7
        Shape = bsTopLine
      end
      object dbed_PA: TDBEdit
        Left = 126
        Top = 14
        Width = 103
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
        TabOrder = 0
      end
      object dbed_DB: TDBEdit
        Left = 126
        Top = 50
        Width = 103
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
        TabOrder = 1
      end
    end
    object grbx_Take: TGroupBox
      Left = 1
      Top = 144
      Width = 277
      Height = 217
      Align = alTop
      Caption = #44277#51228#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object Label39: TLabel
        Left = 18
        Top = 21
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
        Top = 65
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
        Top = 43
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
        Top = 87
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
        Top = 111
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
        Top = 135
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
        Top = 159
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
        Top = 183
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
        Top = 61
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
        Top = 83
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
        Top = 107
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
        Top = 131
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
        Top = 155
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
        Top = 179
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
        Top = 17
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
        Top = 39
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
      Width = 277
      Height = 64
      Align = alTop
      Caption = #51648#44553#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object Label42: TLabel
        Left = 18
        Top = 18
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
        Top = 42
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
        Top = 14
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
        Top = 38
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
    object gb_Credit: TGroupBox
      Left = 1
      Top = 346
      Width = 277
      Height = 39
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
        Top = 15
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
      object dbed_1: TDBEdit
        Left = 126
        Top = 11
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
    Left = 752
    Top = 72
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 1
    OnTimer = Timer1Timer
    Left = 354
    Top = 430
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 176
    Top = 372
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet2BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GBRETDTT')
    Left = 136
    Top = 373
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
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 136
    Top = 421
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
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 256
    Top = 379
  end
  object CDSet_NP: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'ID_IN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT  /* '#44060#51064#48264#54840'       */   A.ID              ID         ,'
      '        /* '#49457#47749'           */   B.NM              NM         ,'
      '        /* '#51452#48124#48264#54840'       */   B.SSN             SSN        ,'
      '        /* '#49548#49549'           */   B.COST_UNT_CD     COST_UNT_CD,'
      '        /* '#51649#51333#44396#48516'       */   B.JOBTYPE_CD      JOBTYPE_CD ,'
      '        /* '#53748#51649#50672#44552#48264#54840'   */   A.RET_PNO         RET_PNO    ,'
      '        /* '#54217#44512#51076#44552'       */   A.AVG_PAY         AVG_PAY    ,'
      '        /* '#52628#44228#50529'         */   A.C_MONY          C_MONY     ,'
      '        /* '#53748#51649#50672#44552#44032#51077#44552' */   A.RET_PMONY       RET_PMONY  ,'
      '        /* '#49688#51221#51068'         */   A.EDIT_DT         EDIT_DT    ,'
      '        /* '#49688#51221#51088'         */   A.EDIT_ID         EDIT_ID    ,'
      '        /* '#51221#49328#50668#48512'       */   A.SKIP_CLS        SKIP_CLS   ,'
      '        /* '#51221#49328' '#52376#47532#51068#51088'  */   A.PROC_DT         PROC_DT    ,'
      '        /* '#53748#51649#50672#44552#44032#51077#54924#49324'*/  A.RET_CP          RET_CP'
      '  FROM GBRETNPT A, GBSALBCT B'
      ' WHERE  B.ID  =     ISNULL(:ID_IN, B.ID)'
      '   AND  A.ID = B.ID')
    Left = 392
    Top = 373
    object CDSet_NPID: TStringField
      FieldName = 'ID'
    end
    object CDSet_NPRET_PMONY: TFloatField
      FieldName = 'RET_PMONY'
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      ' SELECT   A.*,B.*'
      '   FROM'
      '  '#9'( /*'#51473#44036#51221#49328#45236#50669'*/'
      '  '#9'  SELECT *  FROM  GBRETMIT'
      '  '#9'  WHERE ID   = ISNULL('#39'10360'#39', ID)'
      '  '#9'    AND ADJMT_DT LIKE ISNULL('#39'20040421'#39' ||'#39'%'#39',ADJMT_DT)) A,'
      '  '#9'( /*'#50672#47568#51221#49328' '#51452#49548'*/'
      '  '#9'  SELECT ID ,RTRIM(ADDR2)||'#39' '#39'||RTRIM(ADDR)'#9#9'ADDR'
      '  '#9'   FROM GBYRADJT'
      '  '#9'  WHERE ID    = ISNULL('#39'10360'#39', ID)'
      '  '#9'    AND ADJMT_DT LIKE ISNULL('#39'20040421'#39' ||'#39'%'#39',ADJMT_DT)) B'
      '   WHERE A.ID = B.ID')
    Left = 712
    Top = 69
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1MID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      Size = 10
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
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
    object CDSet1RINSU_MONY: TBCDField
      FieldName = 'RINSU_MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1YMVAC: TBCDField
      FieldName = 'YMVAC'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_SALARY: TBCDField
      FieldName = 'AVR_SALARY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MONY: TBCDField
      FieldName = 'RET_MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1B_OTH_PY: TBCDField
      FieldName = 'B_OTH_PY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1HOLI_PY: TBCDField
      FieldName = 'HOLI_PY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OT_PY: TBCDField
      FieldName = 'OT_PY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NGT_PY: TBCDField
      FieldName = 'NGT_PY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_BON: TBCDField
      FieldName = 'NPEN_BON'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_PA: TBCDField
      FieldName = 'NPEN_PA'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MEAL_SPRT_RET: TBCDField
      FieldName = 'MEAL_SPRT_RET'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRAF_SPRT_RET: TBCDField
      FieldName = 'TRAF_SPRT_RET'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NOREST_RET: TBCDField
      FieldName = 'NOREST_RET'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1PY_RET: TBCDField
      FieldName = 'PY_RET'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_RET: TBCDField
      FieldName = 'TAX_RET'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CREDIT_ATTMONY: TBCDField
      FieldName = 'CREDIT_ATTMONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1REAL_RET_MN: TBCDField
      FieldName = 'REAL_RET_MN'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_ACCU_MON: TIntegerField
      FieldName = 'RPT_ACCU_MON'
      DisplayFormat = '###,##0'
    end
    object CDSet1RPT_ACCU_YR: TIntegerField
      FieldName = 'RPT_ACCU_YR'
      DisplayFormat = '###,##0'
    end
    object CDSet1RPT_MON_MONY: TBCDField
      FieldName = 'RPT_MON_MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_MINUS_MONY: TBCDField
      FieldName = 'RPT_MINUS_MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_RET_ALW_APP: TIntegerField
      FieldName = 'RPT_RET_ALW_APP'
      DisplayFormat = '###,##0'
    end
    object CDSet1RPT_BORA_RET_MONY: TBCDField
      FieldName = 'RPT_BORA_RET_MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_ALW: TBCDField
      FieldName = 'RPT_BORA_RET_ALW'
      DisplayFormat = '###,##0'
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
    object CDSet1ID_1: TStringField
      FieldName = 'ID_1'
      Size = 5
    end
    object CDSet1ADDR_1: TStringField
      FieldName = 'ADDR_1'
      Size = 151
    end
    object CDSet1JOBNAME: TStringField
      FieldKind = fkLookup
      FieldName = 'JOBNAME'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1POSRKNAME: TStringField
      FieldKind = fkLookup
      FieldName = 'POSRKNAME'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1COSTNAME: TStringField
      FieldKind = fkLookup
      FieldName = 'COSTNAME'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
  end
  object CDSet_Y: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT         /*'#44060#51064#48264#54840'*/                    A.ID            ID,  ' +
        '        '
      
        '               /*'#51221#49328#51068#51088'*/                    A.ADJMT_DT      ADJMT' +
        '_DT,    '
      
        '               /*'#51649#51333#53076#46300'*/                    A.JOBTYPE_CD    JOBTY' +
        'PE_CD,  '
      
        '               /*'#49457#47749'*/                        A.NM            NM,' +
        '          '
      
        '               /*'#51452#48124#46321#47197#48264#54840'*/                A.SSN           SSN,   ' +
        '      '
      
        '               /*'#51649#51333#44396#48516'*/                    A.JOBTYPE1_CD   JOBTY' +
        'PE1_CD, '
      
        '               /*'#51649#44553#53076#46300'*/                    A.POSRK_CD      POSRK' +
        '_CD,    '
      
        '               /*'#52572#49888#54840#48393'*/                    A.NEW_PYSTEP    NEW_P' +
        'YSTEP,  '
      
        '               /*'#44396#54840#48393'*/                      A.OLD_PYSTEP    OLD_' +
        'PYSTEP,  '
      
        '               /*'#54788#51116#51649#52293#53076#46300'*/                A.CU_DUTY_CD    CU_DUTY' +
        '_CD,  '
      
        '               /*'#52293#51076#54924#44228#45800#50948#53076#46300'*/            A.COST_UNT_CD   COST_UNT_' +
        'CD, '
      
        '               /*'#51452#49548#50864#54200#48264#54840'*/                A.ADDR_ZIP      ADDR_ZI' +
        'P,    '
      
        '               /*'#51452#49548#49884#44396#46041'*/                  A.ADDR2         ADDR2,' +
        '       '
      
        '               /*'#51452#49548#48264#51648'*/                    A.ADDR          ADDR,' +
        '        '
      
        '               /*'#51077#49324#51068#51088'*/                    A.IN_HOSPI_DT   IN_HO' +
        'SPI_DT, '
      
        '               /*'#48176#50864#51088'*/                      A.SPSE          SPSE' +
        ',        '
      
        '               /*'#49464#44277#51228#48512#50577#44032#51313'*/              A.DTAX_SPRT     DTAX_SPR' +
        'T,   '
      
        '               /*'#48512#50577#44032#51313'*/                    A.SPRT          SPRT,' +
        '        '
      
        '               /*'#44221#47196#48512#50577'*/                    A.ROLD_SPRT     ROLD_' +
        'SPRT,   '
      
        '               /*'#51109#50528#51088'*/                      A.CRIPPLE       CRIP' +
        'PLE,     '
      
        '               /*'#50668#51088#49464#45824#51452'*/                  A.F_HUSEH       F_HUSE' +
        'H,     '
      
        '               /*'#51088#45376#50577#50977'*/                    A.BRNGUP        BRNGU' +
        'P,      '
      
        '               /*'#48512#45376#51088#44277#51228'*/                  A.WOMAN_D_CLS   WOMAN_' +
        'D_CLS, '
      
        '               /*'#50696#48708'1*/                       A.SPARE_1       SPA' +
        'RE_1,     '
      
        '               /*'#50696#48708'2*/                       A.SPARE_2       SPA' +
        'RE_2,     '
      
        '               /*'#54788#44540#47924#51648#44553#50668#52509#50529'*/            A.NOW_PY_SUM    NOW_PY_SU' +
        'M,  '
      
        '               /*'#54788#44540#47924#51648#49345#50668#52509#50529'*/            A.NOW_B_SUM     NOW_B_SUM' +
        ',   '
      
        '               /*'#51204#44540#47924#51648#44553#50668#52509#50529'*/            A.PRE_PY_SUM    PRE_PY_SU' +
        'M,  '
      
        '               /*'#51204#44540#47924#51648#49345#50668#52509#50529'*/            A.PRE_B_SUM     PRE_B_SUM' +
        ',   '
      
        '               /*'#51204#44540#47924#51648#44553#50668#52509#50529'*/            A.PRE_PY_SUM1   PRE_PY_SU' +
        'M1, '
      
        '               /*'#51204#44540#47924#51648#49345#50668#52509#50529'*/            A.PRE_B_SUM2    PRE_B_SUM' +
        '2,  '
      
        '               /*'#45380#50900#52264#48143#55092#51068#49688#45817'*/            A.YMVAC_ALW     YMVAC_ALW' +
        ',   '
      
        '               /*'#51221#44540#49688#45817'*/                    A.ATT_ALW       ATT_A' +
        'LW,     '
      
        '               /*'#44592#53440#48708#44284#49464'*/                  A.OTH_NTAX      OTH_NT' +
        'AX,    '
      
        '               /*'#44540#47196#49548#46301'*/                    A.WKINCM        WKINC' +
        'M,      '
      
        '               /*'#48372#54744#47308#44277#51228#50529'*/                A.INSMONY_D     INSMONY' +
        '_D,   '
      
        '               /*'#51032#47308#48708#44277#51228#50529'*/                A.MEDMONY_D     MEDMONY' +
        '_D,   '
      
        '               /*'#44368#50977#48708#44277#51228#50529'*/                A.EDUMONY_D     EDUMONY' +
        '_D,   '
      
        '               /*'#51452#53469#51088#44552'*/                    A.HOUSE_FUND    HOUSE' +
        '_FUND,  '
      
        '               /*'#44540#47196#49548#46301#44277#51228'*/                A.WKINCM_D      WKINCM_' +
        'D,    '
      
        '               /*'#44592#48512#44552'*/                      A.OUTGO_D       OUTG' +
        'O_D,     '
      
        '               /*'#44221#48708#50696#48708'2*/                   A.SPARE2_D      SPARE' +
        '2_D,    '
      
        '               /*'#44540#47196#49548#46301#44552#50529'*/                A.WKINCM_MN     WKINCM_' +
        'MN,   '
      
        '               /*'#44228#54364#51456#44277#51228'*/                  A.SUM_ST_D      SUM_ST' +
        '_D,    '
      
        '               /*'#44277#46976'*/                        A.SPACE         SPA' +
        'CE,       '
      
        '               /*'#44592#52488#44277#51228'*/                    A.BASE_D        BASE_' +
        'D,      '
      
        '               /*'#48176#50864#51088#44277#51228'*/                  A.SPSE_D        SPSE_D' +
        ',      '
      
        '               /*'#48512#50577#44032#51313#44277#51228'*/                A.FAMILY_D      FAMILY_' +
        'D,    '
      
        '               /*'#51109#50528#51088#44277#51228'*/                  A.HDC_D         HDC_D,' +
        '       '
      
        '               /*'#44277#46976'2*/                       A.SPACE2        SPA' +
        'CE2,      '
      
        '               /*'#44277#46976'3*/                       A.SPACE3        SPA' +
        'CE3,      '
      
        '               /*'#44221#47196#50864#45824#44277#51228'*/                A.ROLD_D        ROLD_D,' +
        '      '
      
        '               /*'#48512#45376#51088#44277#51228'*/                  A.WOMAN_D       WOMAN_' +
        'D,     '
      
        '               /*'#51088#45376#50577#50977#44277#51228'*/                A.BRNGUP_D      BRNGUP_' +
        'D,    '
      
        '               /*'#49548#49688#44277#51228'*/                    A.RARE_D        RARE_' +
        'D,      '
      
        '               /*'#50672#44552#51200#52629#49548#46301#44277#51228'*/            A.PEN_SVG_D     PEN_SVG_D' +
        ',   '
      
        '               /*'#52264#44048#49548#46301#44552#50529'*/                A.GAP_IC_MN     GAP_IC_' +
        'MN,   '
      
        '               /*'#44284#49464#54364#51456#44552#50529'*/                A.TAXST_MN      TAXST_M' +
        'N,    '
      
        '               /*'#49328#52636#49464#50529'*/                    A.COMPUT_TAX    COMPU' +
        'T_TAX,  '
      
        '               /*'#50808#44397#45225#48512#49464#50529'*/                A.FR_PY_TAX     FR_PY_T' +
        'AX,   '
      
        '               /*'#44540#47196#49548#46301#49464#50529#44277#51228'*/            A.WK_TAX_D      WK_TAX_D,' +
        '    '
      
        '               /*'#51200#52629#49464#50529#44277#51228#44592#44552'*/            A.SVG_TAX_DM    SVG_TAX_D' +
        'M,  '
      
        '               /*'#51452#53469#52264#51077#44552#48120#48516#50577'*/            A.HOUSE_LOAN    HOUSE_LOA' +
        'N,  '
      
        '               /*'#44397#50808#44540#47196#49548#46301#44277#51228'*/            A.FR_WK_D       FR_WK_D, ' +
        '    '
      
        '               /*'#51452#49885#51200#52629#44277#51228'*/                A.STOSVG_D      STOSVG_' +
        'D,    '
      
        '               /*'#49464#50529#44048#47732'*/                    A.TAX_DCNT      TAX_D' +
        'CNT,    '
      
        '               /*'#49464#50529#44277#51228#50696#48708#65297'*/              A.TAX_S1        TAX_S1, ' +
        '     '
      
        '               /*'#49464#50529#44277#51228#50696#48708#65298'*/              A.TAX_S2        TAX_S2, ' +
        '     '
      
        '               /*'#44592#53440#49464#50529#44277#51228'*/                A.OTH_TAX_D     OTH_TAX' +
        '_D,   '
      
        '               /*'#49464#50529#44277#51228#48143#44048#47732#44228'*/            A.TAX_D_SUM     TAX_D_SUM' +
        ',   '
      
        '               /*'#49548#46301#44208#51221#49464#50529'*/                A.INCM_DCSN     INCM_DC' +
        'SN,   '
      
        '               /*'#44208#51221#45453#50612#52492#53945#48324#49464'*/            A.DC_SPC_TAX    DC_SPC_TA' +
        'X,  '
      
        '               /*'#44208#51221#51452#48124#49464'*/                  A.DC_R_TAX      DC_R_T' +
        'AX,    '
      
        '               /*'#54788#44540#47924#51648#51669#49688#49548#46301#49464'*/          A.NOW_JITAX     NOW_JITAX,' +
        '   '
      '               /*'#54788#44540#47924#51648#51669#49688#45453#50612#52492#53945#48324#49464'*/    A.NOW_JSTAX     NOW_JSTAX,   '
      
        '               /*'#54788#44540#47924#51648#51669#49688#51452#48124#49464'*/          A.NOW_JRTAX     NOW_JRTAX,' +
        '   '
      
        '               /*'#51204#44540#47924#51648#51669#49688#49548#46301#49464'*/          A.PRE_JITAX     PRE_JITAX,' +
        '   '
      '               /*'#51204#44540#47924#51648#51669#49688#45453#50612#52492#53945#48324#49464'*/    A.PRE_JSTAX     PRE_JSTAX,   '
      
        '               /*'#51204#44540#47924#51648#51669#49688#51452#48124#49464'*/          A.PRE_JRTAX     PRE_JRTAX,' +
        '   '
      
        '               /*'#52264#44048#51669#49688#49548#46301#49464'*/              A.GAP_JITAX     GAP_JITA' +
        'X,   '
      
        '               /*'#52264#44048#51669#49688#45453#50612#52492#53945#48324#49464'*/        A.GAP_JSTAX     GAP_JSTAX, ' +
        '  '
      
        '               /*'#52264#44048#51669#49688#51452#48124#49464'*/              A.GAP_JRTAX     GAP_JRTA' +
        'X,   '
      
        '               /*'#52572#51333#50900#51221#44553#50668'*/                A.LST_SAL       LST_SAL' +
        ',     '
      
        '               /*'#50696#48708'1*/                       A.SPARE1        SPA' +
        'RE1,      '
      
        '               /*'#50696#48708'2*/                       A.SPARE2        SPA' +
        'RE2,      '
      
        '               /*'#49688#51221#51068'*/                      A.EDIT_DT       EDIT' +
        '_DT,     '
      
        '                                               A.EDIT_ID       E' +
        'DIT_ID      '
      
        ' FROM GBYRADJT A                                                ' +
        '           ')
    Left = 504
    Top = 429
    object CDSet_YID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet_YADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      Size = 10
    end
    object CDSet_YJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet_YNM: TStringField
      FieldName = 'NM'
    end
    object CDSet_YSSN: TStringField
      DisplayWidth = 20
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet_YJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet_YPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet_YNEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet_YOLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
      Size = 2
    end
    object CDSet_YCU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet_YCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet_YADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet_YADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet_YADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet_YIN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      Size = 8
    end
    object CDSet_YSPSE: TStringField
      FieldName = 'SPSE'
      Size = 3
    end
    object CDSet_YDTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet_YSPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet_YROLD_SPRT: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object CDSet_YCRIPPLE: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object CDSet_YF_HUSEH: TStringField
      FieldName = 'F_HUSEH'
      Size = 1
    end
    object CDSet_YBRNGUP: TStringField
      FieldName = 'BRNGUP'
      Size = 1
    end
    object CDSet_YWOMAN_D_CLS: TStringField
      FieldName = 'WOMAN_D_CLS'
      Size = 1
    end
    object CDSet_YSPARE_1: TBCDField
      FieldName = 'SPARE_1'
      Precision = 16
      Size = 2
    end
    object CDSet_YSPARE_2: TBCDField
      FieldName = 'SPARE_2'
      Precision = 16
      Size = 2
    end
    object CDSet_YNOW_PY_SUM: TBCDField
      FieldName = 'NOW_PY_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet_YNOW_B_SUM: TBCDField
      FieldName = 'NOW_B_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet_YPRE_PY_SUM: TBCDField
      FieldName = 'PRE_PY_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet_YPRE_B_SUM: TBCDField
      FieldName = 'PRE_B_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet_YPRE_PY_SUM1: TBCDField
      FieldName = 'PRE_PY_SUM1'
      Precision = 16
      Size = 2
    end
    object CDSet_YPRE_B_SUM2: TBCDField
      FieldName = 'PRE_B_SUM2'
      Precision = 16
      Size = 2
    end
    object CDSet_YYMVAC_ALW: TBCDField
      FieldName = 'YMVAC_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet_YATT_ALW: TBCDField
      FieldName = 'ATT_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet_YOTH_NTAX: TBCDField
      FieldName = 'OTH_NTAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YWKINCM: TBCDField
      FieldName = 'WKINCM'
      Precision = 16
      Size = 2
    end
    object CDSet_YINSMONY_D: TBCDField
      FieldName = 'INSMONY_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YMEDMONY_D: TBCDField
      FieldName = 'MEDMONY_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YEDUMONY_D: TBCDField
      FieldName = 'EDUMONY_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YHOUSE_FUND: TBCDField
      FieldName = 'HOUSE_FUND'
      Precision = 16
      Size = 2
    end
    object CDSet_YWKINCM_D: TBCDField
      FieldName = 'WKINCM_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YOUTGO_D: TBCDField
      FieldName = 'OUTGO_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YSPARE2_D: TBCDField
      FieldName = 'SPARE2_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YWKINCM_MN: TBCDField
      FieldName = 'WKINCM_MN'
      Precision = 16
      Size = 2
    end
    object CDSet_YSUM_ST_D: TBCDField
      FieldName = 'SUM_ST_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YSPACE: TBCDField
      FieldName = 'SPACE'
      Precision = 16
      Size = 2
    end
    object CDSet_YBASE_D: TBCDField
      FieldName = 'BASE_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YSPSE_D: TBCDField
      FieldName = 'SPSE_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YFAMILY_D: TBCDField
      FieldName = 'FAMILY_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YHDC_D: TBCDField
      FieldName = 'HDC_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YSPACE2: TBCDField
      FieldName = 'SPACE2'
      Precision = 12
      Size = 0
    end
    object CDSet_YSPACE3: TBCDField
      FieldName = 'SPACE3'
      Precision = 12
      Size = 0
    end
    object CDSet_YROLD_D: TBCDField
      FieldName = 'ROLD_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YWOMAN_D: TBCDField
      FieldName = 'WOMAN_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YBRNGUP_D: TBCDField
      FieldName = 'BRNGUP_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YRARE_D: TBCDField
      FieldName = 'RARE_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YPEN_SVG_D: TBCDField
      FieldName = 'PEN_SVG_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YGAP_IC_MN: TBCDField
      FieldName = 'GAP_IC_MN'
      Precision = 16
      Size = 2
    end
    object CDSet_YTAXST_MN: TBCDField
      FieldName = 'TAXST_MN'
      Precision = 16
      Size = 2
    end
    object CDSet_YCOMPUT_TAX: TBCDField
      FieldName = 'COMPUT_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YFR_PY_TAX: TBCDField
      FieldName = 'FR_PY_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YWK_TAX_D: TBCDField
      FieldName = 'WK_TAX_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YSVG_TAX_DM: TBCDField
      FieldName = 'SVG_TAX_DM'
      Precision = 16
      Size = 2
    end
    object CDSet_YHOUSE_LOAN: TBCDField
      FieldName = 'HOUSE_LOAN'
      Precision = 16
      Size = 2
    end
    object CDSet_YFR_WK_D: TBCDField
      FieldName = 'FR_WK_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YSTOSVG_D: TBCDField
      FieldName = 'STOSVG_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YTAX_DCNT: TBCDField
      FieldName = 'TAX_DCNT'
      Precision = 16
      Size = 2
    end
    object CDSet_YTAX_S1: TBCDField
      FieldName = 'TAX_S1'
      Precision = 16
      Size = 2
    end
    object CDSet_YTAX_S2: TBCDField
      FieldName = 'TAX_S2'
      Precision = 16
      Size = 2
    end
    object CDSet_YOTH_TAX_D: TBCDField
      FieldName = 'OTH_TAX_D'
      Precision = 16
      Size = 2
    end
    object CDSet_YTAX_D_SUM: TBCDField
      FieldName = 'TAX_D_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet_YINCM_DCSN: TBCDField
      FieldName = 'INCM_DCSN'
      Precision = 16
      Size = 2
    end
    object CDSet_YDC_SPC_TAX: TBCDField
      FieldName = 'DC_SPC_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YDC_R_TAX: TBCDField
      FieldName = 'DC_R_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YNOW_JITAX: TBCDField
      FieldName = 'NOW_JITAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YNOW_JSTAX: TBCDField
      FieldName = 'NOW_JSTAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YNOW_JRTAX: TBCDField
      FieldName = 'NOW_JRTAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YPRE_JITAX: TBCDField
      FieldName = 'PRE_JITAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YPRE_JSTAX: TBCDField
      FieldName = 'PRE_JSTAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YPRE_JRTAX: TBCDField
      FieldName = 'PRE_JRTAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YGAP_JITAX: TBCDField
      FieldName = 'GAP_JITAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YGAP_JSTAX: TBCDField
      FieldName = 'GAP_JSTAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YGAP_JRTAX: TBCDField
      FieldName = 'GAP_JRTAX'
      Precision = 16
      Size = 2
    end
    object CDSet_YLST_SAL: TBCDField
      FieldName = 'LST_SAL'
      Precision = 16
      Size = 2
    end
    object CDSet_YSPARE1: TBCDField
      FieldName = 'SPARE1'
      Precision = 12
      Size = 0
    end
    object CDSet_YSPARE2: TBCDField
      FieldName = 'SPARE2'
      Precision = 12
      Size = 0
    end
    object CDSet_YEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet_YEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
end
