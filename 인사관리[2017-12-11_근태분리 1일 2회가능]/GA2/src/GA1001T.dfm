object GA1001S: TGA1001S
  Left = 285
  Top = 157
  BorderStyle = bsDialog
  Caption = 'GA1001S '#51060#47492#51004#47196' '#44160#49353
  ClientHeight = 391
  ClientWidth = 772
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 772
    Height = 350
    Align = alClient
    DataSource = DSnm
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnDblClick = BitBtn1Click
    OnKeyDown = DBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Width = 115
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        Width = 122
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Width = 123
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RET_DTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Width = 92
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 772
    Height = 41
    Align = alTop
    TabOrder = 1
    object bbt_close: TBitBtn
      Left = 362
      Top = 9
      Width = 75
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = False
      OnClick = bbt_closeClick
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
    object BitBtn1: TBitBtn
      Left = 285
      Top = 9
      Width = 75
      Height = 25
      Caption = #54869#51064
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = False
      OnClick = BitBtn1Click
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
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 148
    Top = 4
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <
      item
        Name = 'IN_NM'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '    ID,'#9'    /*Y*/'#9'/*'#44060#51064#48264#54840'*/'
      '    NM,'#9#9'/*'#49457#47749'*/'
      '    ENG_NM,'#9#9'/*'#50689#47928#49457#47749'*/'
      '    HANMUN_NM,'#9'/*'#54620#47928#49457#47749'*/'
      '    SSN,'#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'
      '    BRTH,'#9#9'/*'#49373#45380#50900#51068'*/'
      '    BRTH_CLS,'
      '    SEX_CLS,'#9#9'/*'#49457#48324#44396#48516'*/'
      '    JOBTYPE_CD,'#9#9'/*'#54788#51116#51649#51333#53076#46300'*/'
      '    POSRK_CD,'#9#9'/*'#54788#51116#51649#44553#53076#46300'*/'
      '    PYSTEP,'#9#9'    /*'#54788#51116#54840#48393'*/'
      '    DUTY_CD1,'#9#9'/*'#54788#51116#51649#52293#53076#46300'1*/'
      '    POS_DTE1,'#9#9'/*'#54788#51116#51649#52293#51068#51088'1*/'
      '    POS_EDTE1,'
      '    DUTY_CD2,'#9#9'/*'#54788#51116#51649#52293#53076#46300'2*/'
      '    POS_DTE2,'#9#9'/*'#54788#51116#51649#52293#51068#51088'2*/'
      '    POS_EDTE2,'
      '    DUTY_CD3,'#9#9'/*'#54788#51116#51649#52293#53076#46300'3*/'
      '    POS_DTE3,'#9#9'/*'#54788#51116#51649#52293#51068#51088'3*/'
      '    POS_EDTE3,'
      '    DUTY_CD4,'#9#9'/*'#54788#51116#51649#52293#53076#46300'4*/'
      '    POS_DTE4,'#9#9'/*'#54788#51116#51649#52293#51068#51088'4*/'
      '    POS_EDTE4,'
      '    DUTY_CD5,'#9#9'/*'#54788#51116#51649#52293#53076#46300'5*/'
      '    POS_DTE5,'#9#9'/*'#54788#51116#51649#52293#51068#51088'5*/'
      '    POS_EDTE5,'
      '    JOB_CD,'#9#9'    /*'#54788#51116#51649#47924#53076#46300'*/'
      '    JIK_CD,'#9#9'    /*'#54788#51116#51649#47749#53076#46300'*/'
      '    BRANCH_CD,'#9#9'/*'#48512#47928#49548#49549#53076#46300'*/'
      '    COST_UNT_CD,'#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'
      '    ENTR_CLS_CD,'#9'/*'#48156#47161#44396#48516#53076#46300'*/'
      '    PYSTEP_DTE,'#9#9'/*'#54840#48393#49849#44553#44592#51456#50900'*/'
      '    IN_DTE,'#9#9'    /*'#51077#49324#51068#51088'*/'
      '    BLN_DTE,'#9#9'/*'#54788#49548#49549#48156#47161#51068#51088'*/'
      '    POSRK_DTE,'#9#9'/*'#54788#51649#44553#48156#47161#51068#51088'*/'
      '    BOHUN_CD,'#9#9'/*'#48372#54984#45824#49345#51088#46321#44553#53076#46300'*/'
      '    BOHUN_NO,'#9#9'/*'#48372#54984#48264#54840'*/'
      '    BOHUN_ORG,'#9#9'/*'#48372#54984#51648#52397'*/'
      '    HDC_CD,'#9'        /*'#51109#50528#45824#49345#51088#46321#44553#53076#46300'*/'
      '    HDC_TYPE,'#9#9'/*'#51109#50528#50976#54805'*/'
      '    RET_DTE,'#9#9'/*'#53748#51649#51068#51088'*/'
      '    ADDR1_CD,'#9#9'/*'#50896#51201#53076#46300'*/'
      '    HOUSE_HNM,'#9#9'/*'#54840#51452#49457#47749'*/'
      '    RELA_HCD,'#9#9'/*'#54840#51452#50752#51032#44288#44228#53076#46300'*/'
      '    HOUSEH_NAM,'#9#9'/*'#49464#45824#51452#49457#47749'*/'
      '    BONKWAN,'#9#9'/*'#48376#44288'*/'
      '    RLIGN_NM,'#9#9'/*'#51333#44368#53076#46300'*/'
      '    HOBBY_CD,'#9#9'/*'#52712#48120#53076#46300'*/'
      '    HOUSING_YN,'#9#9'/*'#51452#53469#49548#50976#47924'*//*'#44208#54844#50668#48512'*//*'#49888#51109'*/'
      '    MRY,'#9#9
      '    ISNULL(HGHT,0) HGHT,'
      '    ISNULL(BWT,0) BWT,'#9#9'/*'#52404#51473'*/'
      '    ABO,'#9#9'    /*'#54792#50529#54805'*/'
      '    ADDR,'#9#9'    /*'#54788#51452#49548#51648'*/'
      '    ADDR_ZIP,'#9#9'/*'#54788#51452#49548#51648#50864#54200#48264#54840'*/'
      '    HOUSE_TEL,'#9#9'/*'#44144#51452#51648#51204#54868#48264#54840'*/'
      '    DEPT_CD,'#9#9'/*'#48512#49436#53076#46300'*/'
      '    PA_DUTY_YN,'#9#9'/*'#54028#44204#44540#47924#50668#48512'*/'
      '    PA_PLACE_CD,'#9'/*'#54028#44204#51648#53076#46300'*/'
      '    PA_FROM,'#9#9'/*'#54028#44204#44540#47924'from*/'
      '    PA_TO,'#9#9'    /*'#54028#44204#44540#47924'to*/'
      '    SUSPN_YN,'#9#9'/*'#55092#51649#50668#48512'*/'
      '    SUSPN_FROM,'#9#9'/*'#55092#51649'from*/'
      '    SUSPN_TO,'#9#9'/*'#55092#51649'to*/'
      '    PPTIME_FROM,'#9'/*'#52489#53441#49884#44036#51228#44228#50557#44592#44036'from*/'
      '    PPTIME_TO,'#9#9'/*'#52489#53441#49884#44036#51228#44228#50557#44592#44036'to*/'
      '    INTEL,'#9#9'    /*'#50896#45236#51204#54868#48264#54840'*/'
      '    PAGER_NO,'#9#9'/*'#54840#52636#44592#48264#54840'*/'
      '    HPHONE_NO,'#9#9'/*'#55092#45824#54256#48264#54840'*/'
      '    ADDR2,'#9#9'    /*'#48376#51201'*/'
      '    PREV_ID,'#9#9'/*'#51204#48264#44060#51064#48264#54840'*//*'#45432#51312#44032#51077#50668#48512'*/'
      '    UNION_YN,'#9#9
      
        '    CONVERT(INTEGER, ISNULL(PTM_WKTM, 0)) PTM_WKTM,'#9#9'/*'#49884#44036#51228#44228#50557#44540#47924#49884#44036 +
        '*/'
      '    LICNO,'#9#9'/*'#47732#54728#48264#54840'*/'
      '    REGIT_NO,'
      '    EMAIL_ADDR'
      'FROM GAINSAMT'#9
      'WHERE NM LIKE :IN_NM')
    Left = 104
    object CDSetnmID2: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSetnmNM2: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetnmDEPT_CD2: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmLu_DEPT_CD2: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSetnmJOBTYPE_CD2: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD2: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmLu_JOBTYPE_CD2: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet_jobtype
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Size = 30
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD2: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Size = 30
      Lookup = True
    end
    object CDSetnmSSN2: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSetnmRET_DTE2: TStringField
      DisplayLabel = #53748#51649#51068
      FieldName = 'RET_DTE'
      EditMask = '!0000-!90-90;0;_'
    end
  end
  object EPnmv: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '        ID,'#9'    /*Y*/'#9'/*'#44060#51064#48264#54840'*/'
      '        NM,'#9#9'/*'#49457#47749'*/'
      '        SSN,'#9'/*'#51452#48124#46321#47197#48264#54840'*/'
      '        JOBTYPE_CD,'#9#9'/*'#54788#51116#51649#51333#53076#46300'*/'
      '        POSRK_CD,'#9#9'/*'#54788#51116#51649#44553#53076#46300'*/'
      '        DEPT_CD,'
      '        RET_DTE'
      'FROM GAINSAMT'
      'WHERE NM LIKE :IN_NM'
      'UNION'
      'SELECT'
      '        ID,'#9'    /*Y*/'#9'/*'#44060#51064#48264#54840'*/'
      '        NM,'#9#9'/*'#49457#47749'*/'
      '        SSN,'#9'/*'#51452#48124#46321#47197#48264#54840'*/'
      '        JOBTYPE_CD,'#9#9'/*'#54788#51116#51649#51333#53076#46300'*/'
      '        '#39#39' POSRK_CD,'#9#9'/*'#54788#51116#51649#44553#53076#46300'*/'
      '        DEPT_CD,'
      '        RET_DTE'
      'FROM GAINSABT'
      'WHERE NM LIKE :IN_MB')
    Left = 32
    Top = 8
  end
end
