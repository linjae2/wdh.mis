object GBDMS: TGBDMS
  OldCreateOrder = True
  OnCreate = GBDMSCreate
  Left = 321
  Top = 145
  Height = 628
  Width = 788
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Password="";User ID=sa;Extend' +
      'ed Properties="";Persist Security Info=True;Server Name=ocs;Netw' +
      'ork Protocol=Winsock;Server Port Address=5000;HA Server Name="";' +
      'HA Server Port Address="";Character Set="";Language="";Applicati' +
      'on Name="";Optimize Prepare=Partial;Select Method=Direct;Raise E' +
      'rror Behavior=MS Compatible;Print Statement Behavior=MS Compatib' +
      'le;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement' +
      ' Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifi' +
      'ers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseL' +
      'DAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer=' +
      '"";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interf' +
      'aces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTy' +
      'peFractions=1'
    DefaultDatabase = 'sdh_mis'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    AfterConnect = ADOConnection1AfterConnect
    Left = 32
    Top = 8
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select get_date()')
    Left = 32
    Top = 56
  end
  object DS_Bank1: TDataSource
    DataSet = CDSet_Bank1
    Left = 208
    Top = 194
  end
  object DS_Svg_Cls: TDataSource
    DataSet = CDSet_Svg_Cls
    Left = 208
    Top = 239
  end
  object DS_Py_Cd: TDataSource
    DataSet = CDSet_Py_Cd
    Left = 208
    Top = 283
  end
  object DS_Pw_Pla: TDataSource
    DataSet = CDSet_Pw_Pla
    Left = 208
    Top = 327
  end
  object DS_Largrp_Unit: TDataSource
    DataSet = CDSet_Largrp_Unit
    Left = 208
    Top = 61
  end
  object DS_Pyitm: TDataSource
    DataSet = CDSet_Pyitm
    Left = 517
    Top = 67
  end
  object DS_Middle: TDataSource
    DataSet = CDSet_Middle
    Left = 517
    Top = 113
  end
  object DS_Pyitm_Sudang: TDataSource
    DataSet = CDSet_Pyitm_Sudang
    Left = 517
    Top = 214
  end
  object DS_Lg_Job: TDataSource
    DataSet = CDSet_Lg_Job
    Left = 208
    Top = 372
  end
  object DS_Su_Nm: TDataSource
    DataSet = CDSet_Su_Nm
    Left = 208
    Top = 106
  end
  object DS_Ded_Nm: TDataSource
    DataSet = CDSet_Ded_Nm
    Left = 208
    Top = 150
  end
  object DS_Pyitm_Gongje: TDataSource
    DataSet = CDSet_Pyitm_Gongje
    Left = 533
    Top = 265
  end
  object DS_JobNm: TDataSource
    DataSet = CDSet_JobNm
    Left = 688
    Top = 5
  end
  object DS_High: TDataSource
    DataSet = CDSet_High
    Left = 517
    Top = 163
  end
  object DS_Py_Kind: TDataSource
    DataSet = CDSet_Py_Kind
    Left = 368
    Top = 8
  end
  object DS_Comm: TDataSource
    DataSet = CDSet_Comm
    Left = 698
    Top = 110
  end
  object DS_Debt1: TDataSource
    DataSet = CDSet_Debt1
    Left = 360
    Top = 68
  end
  object DS_Debt2: TDataSource
    DataSet = CDSet_Debt2
    Left = 360
    Top = 120
  end
  object DS_Job1: TDataSource
    DataSet = CDSet_Job1
    Left = 698
    Top = 158
  end
  object DS_Kjo: TDataSource
    DataSet = CDSet_Kjo
    Left = 516
    Top = 327
  end
  object DS_Zip: TDataSource
    Left = 506
    Top = 376
  end
  object DS_Teach: TDataSource
    DataSet = CDSet_Teach
    Left = 368
    Top = 166
  end
  object DS_Print: TDataSource
    DataSet = CDSet_Print
    Left = 368
    Top = 213
  end
  object DS_Yrmn: TDataSource
    DataSet = CDSet_Yrmn
    Left = 368
    Top = 260
  end
  object CDSet_Largrp_Unit: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'0'#39)
    Left = 128
    Top = 56
  end
  object CDSet_Su_Nm: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'S'#39)
    Left = 129
    Top = 104
  end
  object CDSet_Ded_Nm: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'T'#39)
    Left = 129
    Top = 152
  end
  object CDSet_Bank1: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'C'#39)
    Left = 129
    Top = 208
  end
  object CDSet_Svg_Cls: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'D'#39)
    Left = 129
    Top = 248
  end
  object CDSet_Py_Cd: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'F'#39)
    Left = 137
    Top = 288
  end
  object CDSet_Pw_Pla: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'G'#39
      'ORDER BY  KOR_NM')
    Left = 137
    Top = 328
  end
  object CDSet_Lg_Job: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'H'#39)
    Left = 137
    Top = 376
  end
  object CDSet_Py_Kind: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'B'#39)
    Left = 312
    Top = 8
  end
  object CDSet_Debt1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'I1'#39)
    Left = 312
    Top = 72
  end
  object CDSet_Debt2: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'I2'#39)
    Left = 312
    Top = 120
  end
  object CDSet_Teach: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'I3'#39)
    Left = 312
    Top = 168
  end
  object CDSet_Print: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'P'#39)
    Left = 312
    Top = 216
  end
  object CDSet_Yrmn: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'J2'#39
      'ORDER BY SORT1')
    Left = 312
    Top = 264
  end
  object CDSet_Middle: TADOQuery
    Connection = ADOConnection1
    OnCalcFields = CDSet_MiddleCalcFields
    Parameters = <>
    SQL.Strings = (
      
        'SELECT  /* Y */ /*'#44553#50668#54637#47785#45824#48516#53076#46300'*/    ITM_LAR_CD            ITM_LAR_CD' +
        ','
      
        '        /* Y */ /*'#44553#50668#54637#47785#49464#48516#53076#46300'*/    ITM_SMA_CD            ITM_SMA_CD' +
        ','
      '                /*'#44553#50668#54637#47785#44552#50529'*/        ISNULL(ITM_MN,0)    ITM_MN,'
      '                /*'#44553#50668#54637#47785#44552#50529'(OLD)*/   ISNULL(ITM_OLDMN,0) ITM_OLDMN,'
      '                /*'#44553#50668#54637#47785#47749'*/          ITM_NM                ITM_NM,'
      
        '                /*'#49688#51221#51068'*/              EDIT_DT               EDIT_' +
        'DT,'
      
        '                /*'#49688#51221#51088'*/              EDIT_ID               EDIT_' +
        'ID'
      'FROM GBPYNMMT'
      'WHERE  ITM_LAR_CD = '#39'EG'#39' and ITM_SMA_CD LIKE '#39'M%'#39)
    Left = 456
    Top = 120
    object CDSet_MiddleITM_LAR_CD: TStringField
      FieldName = 'ITM_LAR_CD'
    end
    object CDSet_MiddleITM_SMA_CD: TStringField
      FieldName = 'ITM_SMA_CD'
    end
    object CDSet_MiddleITM_MN: TFloatField
      FieldName = 'ITM_MN'
    end
    object CDSet_MiddleITM_OLDMN: TFloatField
      FieldName = 'ITM_OLDMN'
    end
    object CDSet_MiddleITM_NM: TStringField
      FieldName = 'ITM_NM'
      Size = 100
    end
    object CDSet_MiddleEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet_MiddleEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet_MiddleCa_Display: TStringField
      DisplayWidth = 35
      FieldKind = fkCalculated
      FieldName = 'Ca_Display'
      Size = 50
      Calculated = True
    end
  end
  object CDSet_High: TADOQuery
    Connection = ADOConnection1
    OnCalcFields = CDSet_HighCalcFields
    Parameters = <>
    SQL.Strings = (
      
        'SELECT  /* Y */ /*'#44553#50668#54637#47785#45824#48516#53076#46300'*/    ITM_LAR_CD            ITM_LAR_CD' +
        ','
      
        '        /* Y */ /*'#44553#50668#54637#47785#49464#48516#53076#46300'*/    ITM_SMA_CD            ITM_SMA_CD' +
        ','
      '                /*'#44553#50668#54637#47785#44552#50529'*/        ISNULL(ITM_MN,0)    ITM_MN,'
      '                /*'#44553#50668#54637#47785#44552#50529'(OLD)*/   ISNULL(ITM_OLDMN,0) ITM_OLDMN,'
      '                /*'#44553#50668#54637#47785#47749'*/          ITM_NM                ITM_NM,'
      
        '                /*'#49688#51221#51068'*/              EDIT_DT               EDIT_' +
        'DT,'
      
        '                /*'#49688#51221#51088'*/              EDIT_ID               EDIT_' +
        'ID'
      'FROM GBPYNMMT'
      'WHERE  ITM_LAR_CD = '#39'EG'#39' and ITM_SMA_CD LIKE '#39'H%'#39)
    Left = 456
    Top = 168
    object CDSet_HighITM_LAR_CD: TStringField
      FieldName = 'ITM_LAR_CD'
    end
    object CDSet_HighITM_SMA_CD: TStringField
      FieldName = 'ITM_SMA_CD'
    end
    object CDSet_HighITM_MN: TFloatField
      FieldName = 'ITM_MN'
    end
    object CDSet_HighITM_OLDMN: TFloatField
      FieldName = 'ITM_OLDMN'
    end
    object CDSet_HighITM_NM: TStringField
      FieldName = 'ITM_NM'
      Size = 100
    end
    object CDSet_HighEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet_HighEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet_HighCa_Display: TStringField
      DisplayWidth = 35
      FieldKind = fkCalculated
      FieldName = 'Ca_Display'
      Size = 50
      Calculated = True
    end
  end
  object CDSet_Pyitm_Sudang: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet_Pyitm_SudangCalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '        /* Y */ /*'#44553#50668#54637#47785#45824#48516#53076#46300'*/    ITM_LAR_CD,'
      '        /* Y */ /*'#44553#50668#54637#47785#49464#48516#53076#46300'*/    ITM_SMA_CD,'
      '                        /*'#44553#50668#54637#47785#44552#50529'*/        ITM_MN,'
      '                        /*'#44553#50668#54637#47785#44552#50529'(OLD)*/   ITM_OLDMN,'
      '                /*'#44553#50668#54637#47785#47749'    */      ITM_NM,'
      '                /*'#49688#51221#51068'*/              EDIT_DT,'
      '                /*'#49688#51221#51088'*/              EDIT_ID'
      'FROM GBPYNMMT'
      'where ITM_LAR_CD like '#39'S%'#39)
    Left = 456
    Top = 216
    object CDSet_Pyitm_SudangITM_LAR_CD: TStringField
      FieldName = 'ITM_LAR_CD'
    end
    object CDSet_Pyitm_SudangITM_SMA_CD: TStringField
      FieldName = 'ITM_SMA_CD'
    end
    object CDSet_Pyitm_SudangITM_MN: TFloatField
      FieldName = 'ITM_MN'
    end
    object CDSet_Pyitm_SudangITM_OLDMN: TFloatField
      FieldName = 'ITM_OLDMN'
    end
    object CDSet_Pyitm_SudangITM_NM: TStringField
      FieldName = 'ITM_NM'
      Size = 100
    end
    object CDSet_Pyitm_SudangEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet_Pyitm_SudangEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet_Pyitm_SudangCa_Display: TStringField
      DisplayWidth = 35
      FieldKind = fkCalculated
      FieldName = 'Ca_Display'
      Size = 50
      Calculated = True
    end
  end
  object CDSet_Kjo: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        'SELECT  /* Y */ /*'#44553#50668#54637#47785#45824#48516#53076#46300'*/    ITM_LAR_CD            ITM_LAR_CD' +
        ','
      
        '        /* Y */ /*'#44553#50668#54637#47785#49464#48516#53076#46300'*/    ITM_SMA_CD            ITM_SMA_CD' +
        ','
      '                /*'#44553#50668#54637#47785#44552#50529'*/        ISNULL(ITM_MN,0)    ITM_MN,'
      '                /*'#44553#50668#54637#47785#44552#50529'(OLD)*/   ISNULL(ITM_OLDMN,0) ITM_OLDMN,'
      '                /*'#44553#50668#54637#47785#47749'*/          ITM_NM                ITM_NM,'
      
        '                /*'#49688#51221#51068'*/              EDIT_DT               EDIT_' +
        'DT,'
      
        '                /*'#49688#51221#51088'*/              EDIT_ID               EDIT_' +
        'ID'
      'FROM GBPYNMMT'
      'WHERE  ITM_LAR_CD = '#39'E3'#39)
    Left = 456
    Top = 328
  end
  object CDSet_Pyitm: TADOQuery
    Connection = ADOConnection1
    OnCalcFields = CDSet_PyitmCalcFields
    Parameters = <>
    SQL.Strings = (
      
        'SELECT  /* Y */ /*'#44553#50668#54637#47785#45824#48516#53076#46300'*/    ITM_LAR_CD            ITM_LAR_CD' +
        ','
      
        '        /* Y */ /*'#44553#50668#54637#47785#49464#48516#53076#46300'*/    ITM_SMA_CD            ITM_SMA_CD' +
        ','
      '                /*'#44553#50668#54637#47785#44552#50529'*/        ISNULL(ITM_MN,0)    ITM_MN,'
      '                /*'#44553#50668#54637#47785#44552#50529'(OLD)*/   ISNULL(ITM_OLDMN,0) ITM_OLDMN,'
      '                /*'#44553#50668#54637#47785#47749'*/          ITM_NM                ITM_NM,'
      
        '                /*'#49688#51221#51068'*/              EDIT_DT               EDIT_' +
        'DT,'
      
        '                /*'#49688#51221#51088'*/              EDIT_ID               EDIT_' +
        'ID'
      'FROM GBPYNMMT')
    Left = 456
    Top = 64
    object CDSet_PyitmITM_LAR_CD: TStringField
      FieldName = 'ITM_LAR_CD'
    end
    object CDSet_PyitmITM_SMA_CD: TStringField
      FieldName = 'ITM_SMA_CD'
    end
    object CDSet_PyitmITM_MN: TFloatField
      FieldName = 'ITM_MN'
    end
    object CDSet_PyitmITM_OLDMN: TFloatField
      FieldName = 'ITM_OLDMN'
    end
    object CDSet_PyitmITM_NM: TStringField
      FieldName = 'ITM_NM'
      Size = 100
    end
    object CDSet_PyitmEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet_PyitmEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet_PyitmCa_Display: TStringField
      DisplayWidth = 35
      FieldKind = fkCalculated
      FieldName = 'Ca_Display'
      Size = 50
      Calculated = True
    end
  end
  object CDSet_JobNm: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT  SMAGRP_CD, KOR_NM  FROM  GBCCODET'
      ' WHERE  LARGRP_CD = '#39'H'#39'         /*'#51649#51333#47749#51032' '#45824#48516#53076#46300#45716' '#39'H'#39#51076'.*/'
      '')
    Left = 632
    Top = 8
  end
  object CDSet_Code: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '          /* Y */ /*'#45824#48516#47448#53076#46300'*/  LARGRP_CD,'
      '          /* Y */ /*'#49464#48516#47448#53076#46300'*/  SMAGRP_CD,'
      '                  /*'#54620#44544#47749'*/      KOR_NM,'
      '                  /*'#48708#44256'*/        REM,'
      '                                  EDIT_DT,'
      '                                  EDIT_ID'
      'FROM GBCCODET')
    Left = 136
    Top = 16
    object CDSet_CodeLARGRP_CD: TStringField
      FieldName = 'LARGRP_CD'
    end
    object CDSet_CodeSMAGRP_CD: TStringField
      FieldName = 'SMAGRP_CD'
    end
    object CDSet_CodeKOR_NM: TStringField
      DisplayWidth = 40
      FieldName = 'KOR_NM'
      Size = 40
    end
    object CDSet_CodeREM: TStringField
      FieldName = 'REM'
    end
    object CDSet_CodeEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet_CodeEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object DS_Code: TDataSource
    DataSet = CDSet_Code
    Left = 208
    Top = 17
  end
  object CDSet098: TADOQuery
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'DEPT_CD'#9'CCD, '#9#9'/* '#48512#49436#53076#46300' */'
      #9#9'DEPT_NM'#9'CODNAME,'
      #9#9'ISNULL(GAR_DTE,'#39'Y'#39') YN'
      'FROM CCDEPART'
      'ORDER BY YN DESC, CODNAME')
    Left = 312
    Top = 360
  end
  object DataSource098: TDataSource
    DataSet = CDSet098
    Left = 376
    Top = 360
  end
  object CDSet008: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'CCD,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300'*/'
      #9#9'CODEGUBN,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300#44396#48516'*//*'#44277#53685#53076#46300#47749#52845'*/'
      #9#9'CODNAME,'
      #9#9'ETC,'
      #9'  ISNULL(SORT,0) SORT,'
      #9#9'YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'008'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT,  CODEGUBN,CODNAME')
    Left = 632
    Top = 386
  end
  object DataSource008: TDataSource
    DataSet = CDSet008
    Left = 704
    Top = 386
  end
  object DataSource507: TDataSource
    DataSet = CDSet0507
    Left = 381
    Top = 410
  end
  object CDSet0507: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'JOBTYPE_CD,'#9'/*Y*/'
      #9#9'POSRK_CD,'#9'/*Y*/'
      #9#9'NM'
      'FROM GAJOBPOT'
      'ORDER BY POSRK_CD')
    Left = 309
    Top = 410
  end
  object CDSet_Comm: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'ID_IN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      #9#9'/*'#44060#51064#48264#54840'        */'#9'A.ID'#9#9'ID,'
      #9#9'/*'#51649#51333#53076#46300'        */'#9'A.JOBTYPE_CD'#9'JOBTYPE_CD,'
      #9#9'/*'#49457#47749'            */'#9'B.NM'#9#9'NM,'
      #9#9'/*'#49457#47749'('#50689#47928')      */'#9'B.ENG_NM'#9'ENG_NM,'
      #9#9'/*'#51452#48124#46321#47197#48264#54840'    */'#9'B.SSN'#9#9'SSN,'
      #9#9'/*'#51649#51333#44396#48516'        */'#9'A.JOBTYPE1_CD'#9'JOBTYPE1_CD,'
      #9#9'/*'#51649#44553#53076#46300'        */'#9'A.POSRK_CD'#9'POSRK_CD,'
      #9#9'/*'#52572#49888#54840#48393'        */'#9'A.NEW_PYSTEP'#9'NEW_PYSTEP,'
      #9#9'/*'#44396#54840#48393'          */'#9'A.OLD_PYSTEP'#9'OLD_PYSTEP,'
      #9#9'/*'#54788#51116#51649#52293#53076#46300'    */'#9'A.CU_DUTY_CD'#9'CU_DUTY_CD,'
      #9#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9'A.COST_UNT_CD'#9'COST_UNT_CD,'
      #9#9'/*'#51077#49324#51068#51088'        */'#9'A.IN_HOSPI_DT'#9'IN_HOSPI_DT,'
      #9#9'/*'#53748#51649#51068#51088'        */'#9'A.RET_DT'#9'RET_DT,'
      #9#9'/*'#48176#50864#51088'          */'#9'A.SPSE'#9#9'SPSE,'
      #9'  /*'#49464#44277#51228#48512#50577#44032#51313'  */'#9'A.DTAX_SPRT'#9'DTAX_SPRT,'
      #9'  /*'#48512#50577#44032#51313'        */'#9'A.SPRT'#9#9'SPRT,'
      #9'  /*'#44221#47196#48512#50577'        */'#9'A.ROLD_SPRT'#9'ROLD_SPRT,'
      #9'  /*'#51109#50528#51088'          */'#9'A.CRIPPLE'#9'CRIPPLE,'
      #9#9'/*'#50668#51088#49464#45824#51452'      */'#9'A.F_HUSEH'#9'F_HUSEH,'
      #9#9'/*'#47924#51452#53469'          */'#9'A.NO_HOUSE'#9'NO_HOUSE,'
      #9#9'/*'#47582#48268#51060'          */'#9'A.DINCME_D'#9'DINCME_D,'
      #9#9'/*'#51008#54665#53076#46300'1       */'#9'A.PY_BNK_CD1'#9'PY_BNK_CD1,'
      #9#9'/*'#53685#51109#48264#54840'1       */'#9'A.PY_BOOK_1'#9'PY_BOOK_1,'
      #9#9'/*'#50864#54200#48264#54840'        */'#9'B.ADDR_ZIP'#9'ADDR_ZIP,'
      #9#9'/*'#51452#49548'('#49884#44396#46041')    */'#9'C.ZIPNM'#9#9'ADDR2,'
      #9#9'/*'#51452#49548'('#48264#51648')      */'#9'B.ADDR'#9#9'ADDR,'
      ' '#9#9'/*'#51008#54665#47749'          */'#9'D.KOR_NM'#9#9'KOR_NM    '
      ' FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C,'
      
        '(SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBC' +
        'CODET'
      '         where LARGRP_CD = '#39'C'#39') D'
      'WHERE A.ID       = :ID_IN'
      '  AND A.ID       *= B.ID'
      '  AND B.ADDR_ZIP *= C.ZIPCODE'
      '  AND A.PY_BNK_CD1 *= D.SMAGRP_CD')
    Left = 640
    Top = 112
    object CDSet_CommID: TStringField
      FieldName = 'ID'
    end
    object CDSet_CommJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_CommNM: TStringField
      FieldName = 'NM'
    end
    object CDSet_CommENG_NM: TStringField
      FieldName = 'ENG_NM'
      Size = 50
    end
    object CDSet_CommSSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet_CommJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_CommPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_CommNEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_CommOLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
    end
    object CDSet_CommCU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
    end
    object CDSet_CommCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet_CommIN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
    end
    object CDSet_CommSPSE: TStringField
      FieldName = 'SPSE'
    end
    object CDSet_CommDTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet_CommSPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet_CommROLD_SPRT: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object CDSet_CommCRIPPLE: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object CDSet_CommF_HUSEH: TStringField
      FieldName = 'F_HUSEH'
    end
    object CDSet_CommNO_HOUSE: TStringField
      FieldName = 'NO_HOUSE'
    end
    object CDSet_CommDINCME_D: TStringField
      FieldName = 'DINCME_D'
    end
    object CDSet_CommPY_BNK_CD1: TStringField
      FieldName = 'PY_BNK_CD1'
    end
    object CDSet_CommPY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object CDSet_CommADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet_CommADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet_CommADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet_CommRET_DT: TStringField
      FieldName = 'RET_DT'
    end
    object CDSet_CommLu_CostUntNm: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet_CommLu_JikGub: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet_CommLu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet_CommKOR_NM: TStringField
      FieldName = 'KOR_NM'
    end
  end
  object CDSet_Job1: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'ID_IN'
        Size = -1
        Value = Null
      end
      item
        Name = 'JOBTYPE1_CD_IN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '          /*'#44060#51064#48264#54840'        */            ID,'
      '          /*'#51649#51333#53076#46300'        */            JOBTYPE_CD,'
      '          /*'#49457#47749'            */            NM,'
      '          /*'#51452#48124#46321#47197#48264#54840'    */            SSN,'
      '          /*'#51649#51333#44396#48516'        */            JOBTYPE1_CD,'
      '          /*'#51649#44553#53076#46300'        */            POSRK_CD,'
      '          /*'#52572#49888#54840#48393'        */            NEW_PYSTEP,'
      '          /*'#52293#51076#54924#44228#45800#50948#53076#46300'*/            COST_UNT_CD,'
      '          /*'#51077#49324#51068#51088'        */            IN_HOSPI_DT'
      ' FROM GBSALBCT'
      'WHERE ID =:ID_IN'
      '  AND JOBTYPE1_CD = ISNULL(:JOBTYPE1_CD_IN, JOBTYPE1_CD )')
    Left = 640
    Top = 160
    object CDSet_Job1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet_Job1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_Job1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet_Job1SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet_Job1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_Job1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_Job1NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_Job1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet_Job1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
    end
    object CDSet_Job1Lu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet_Job1Lu_JikGub: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet_Job1Lu_CostUntNm: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      ReadOnly = True
      Lookup = True
    end
  end
  object CDSet007: TADOQuery
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'CCD,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300'*/'
      #9#9'CODEGUBN,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300#44396#48516'*//*'#44277#53685#53076#46300#47749#52845'*/'
      #9#9'CODNAME,'
      #9#9'ETC,'
      #9'  ISNULL(SORT,0) SORT,'
      #9#9'YN'
      'FROM CCCODEST'
      'WHERE 1 = 1'
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'AND CODEGUBN = '#39'007'#39
      'ORDER BY SORT, CODNAME')
    Left = 632
    Top = 338
  end
  object DataSource007: TDataSource
    DataSet = CDSet007
    Left = 704
    Top = 338
  end
  object CDSet005: TADOQuery
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'CCD,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300'*/'
      #9#9'CODEGUBN,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300#44396#48516'*//*'#44277#53685#53076#46300#47749#52845'*/'
      #9#9'CODNAME,'
      #9#9'ETC,'
      #9'  ISNULL(SORT,0) SORT,'
      #9#9'YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'005'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT, CODNAME')
    Left = 632
    Top = 274
  end
  object DataSource005: TDataSource
    DataSet = CDSet005
    Left = 704
    Top = 274
  end
  object CDSet_Zip: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'ZIPNM_IN'
        Size = -1
        Value = Null
      end
      item
        Name = 'ZIPCODE_IN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      #9#9'ZIPCODE,'
      #9#9'ZIPNM '
      ' FROM GAZIPNOT'
      'WHERE ZIPNM LIKE ISNULL('#39'%'#39'|| :ZIPNM_IN ||'#39'%'#39',ZIPNM)'
      '  AND ZIPCODE  = ISNULL(:ZIPCODE_IN,ZIPCODE)'
      'ORDER BY ZIPCODE, ZIPNM')
    Left = 456
    Top = 376
    object CDSet_ZipZIPCODE: TStringField
      FieldName = 'ZIPCODE'
      EditMask = '999-999;0;_'
      Size = 100
    end
    object CDSet_ZipZIPNM: TStringField
      FieldName = 'ZIPNM'
      Size = 100
    end
  end
  object CDSet_List: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'PY_DT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      
        'SELECT DISTINCT PY_DT, JOBTYPE1_CD, PY_CD,  HOSPI_CLS,   END_CLS' +
        ' FROM    GBMOSALT'
      'WHERE   PY_DT like :PY_DT + '#39'%'#39
      'ORDER  BY 1,2,3,4')
    Left = 624
    Top = 216
    object CDSet_ListPY_DT: TStringField
      FieldName = 'PY_DT'
    end
    object CDSet_ListJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_ListPY_CD: TStringField
      FieldName = 'PY_CD'
    end
    object CDSet_ListHOSPI_CLS: TStringField
      FieldName = 'HOSPI_CLS'
    end
    object CDSet_ListLu_PY_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_PY_CD'
      LookupDataSet = CDSet_Py_Kind
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'PY_CD'
      Lookup = True
    end
    object CDSet_ListLu_HOSPI_CLS: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_HOSPI_CLS'
      LookupDataSet = CDSet101
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI_CLS'
      Lookup = True
    end
    object CDSet_ListEND_CLS: TStringField
      FieldName = 'END_CLS'
    end
  end
  object CDSet_SasoList: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'PY_DT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      
        'SELECT DISTINCT PY_DT, JOBTYPE1_CD, PY_CD,  HOSPI_CLS,   END_CLS' +
        ' FROM    GBSASOCT'
      'WHERE   PY_DT like :PY_DT + '#39'%'#39
      'ORDER  BY 1,2,3,4')
    Left = 704
    Top = 216
    object CDSet_SasoListPY_DT: TStringField
      FieldName = 'PY_DT'
    end
    object CDSet_SasoListJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_SasoListPY_CD: TStringField
      FieldName = 'PY_CD'
    end
    object CDSet_SasoListHOSPI_CLS: TStringField
      FieldName = 'HOSPI_CLS'
    end
    object CDSet_SasoListLu_PY_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_PY_CD'
      LookupDataSet = CDSet_Py_Kind
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'PY_CD'
      Lookup = True
    end
    object CDSet_SasoListLu_HOSPI_CLS: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_HOSPI_CLS'
      LookupDataSet = CDSet101
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI_CLS'
      Lookup = True
    end
    object CDSet_SasoListEND_CLS: TStringField
      FieldName = 'END_CLS'
    end
  end
  object CDSET_ACCT: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT  *  FROM  GCCACCTT'
      ' ')
    Left = 634
    Top = 55
    object CDSET_ACCTACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 5
    end
    object CDSET_ACCTACCT_BLN: TIntegerField
      FieldName = 'ACCT_BLN'
    end
    object CDSET_ACCTACCT1: TStringField
      FieldName = 'ACCT1'
      Size = 5
    end
    object CDSET_ACCTACCT2: TStringField
      FieldName = 'ACCT2'
      Size = 5
    end
    object CDSET_ACCTACCT3: TStringField
      FieldName = 'ACCT3'
      Size = 5
    end
    object CDSET_ACCTACCT4: TStringField
      FieldName = 'ACCT4'
      Size = 5
    end
    object CDSET_ACCTACCT5: TStringField
      FieldName = 'ACCT5'
      Size = 5
    end
    object CDSET_ACCTACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSET_ACCTVALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSET_ACCTREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSET_ACCTREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSET_ACCTUPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSET_ACCTUPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSET_ACCTOLD_CD: TStringField
      FieldName = 'OLD_CD'
      Size = 5
    end
    object CDSET_ACCTCD_YN: TStringField
      FieldName = 'CD_YN'
      Size = 1
    end
    object CDSET_ACCTLEVL: TIntegerField
      FieldName = 'LEVL'
    end
    object CDSET_ACCTD_MONY_CD: TStringField
      FieldName = 'D_MONY_CD'
      Size = 4
    end
    object CDSET_ACCTC_MONY_CD: TStringField
      FieldName = 'C_MONY_CD'
      Size = 4
    end
    object CDSET_ACCTBIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSET_ACCTSUP_ACCT_CD: TStringField
      FieldName = 'SUP_ACCT_CD'
      Size = 9
    end
    object CDSET_ACCTIN_ACCT_YN: TStringField
      FieldName = 'IN_ACCT_YN'
      Size = 1
    end
    object CDSET_ACCTBS_YN: TStringField
      FieldName = 'BS_YN'
      Size = 1
    end
    object CDSET_ACCTPL_YN: TStringField
      FieldName = 'PL_YN'
      Size = 1
    end
    object CDSET_ACCTCFLOW_YN: TStringField
      FieldName = 'CFLOW_YN'
      Size = 1
    end
    object CDSET_ACCTTB_YN: TStringField
      FieldName = 'TB_YN'
      Size = 1
    end
    object CDSET_ACCTBUD_CD: TStringField
      FieldName = 'BUD_CD'
      Size = 1
    end
    object CDSET_ACCTBUD_AGRE_YN: TStringField
      FieldName = 'BUD_AGRE_YN'
      Size = 1
    end
    object CDSET_ACCTVENDOR_YN: TStringField
      FieldName = 'VENDOR_YN'
      Size = 1
    end
    object CDSET_ACCTBNK_YN: TStringField
      FieldName = 'BNK_YN'
      Size = 1
    end
    object CDSET_ACCTACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
      Size = 1
    end
    object CDSET_ACCTMGTNO_YN: TStringField
      FieldName = 'MGTNO_YN'
      Size = 1
    end
    object CDSET_ACCTEXC_RAT_YN: TStringField
      FieldName = 'EXC_RAT_YN'
      Size = 1
    end
    object CDSET_ACCTNOFX_ACCT_YN: TStringField
      FieldName = 'NOFX_ACCT_YN'
      Size = 1
    end
    object CDSET_ACCTSDTE_YN: TStringField
      FieldName = 'SDTE_YN'
      Size = 1
    end
    object CDSET_ACCTEDTE_YN: TStringField
      FieldName = 'EDTE_YN'
      Size = 1
    end
    object CDSET_ACCTMGTITEM1_NM: TStringField
      FieldName = 'MGTITEM1_NM'
      Size = 22
    end
    object CDSET_ACCTMGTITEM2_NM: TStringField
      FieldName = 'MGTITEM2_NM'
      Size = 22
    end
    object CDSET_ACCTMGTITEM3_NM: TStringField
      FieldName = 'MGTITEM3_NM'
      Size = 22
    end
    object CDSET_ACCTD_ACCT_CD: TStringField
      FieldName = 'D_ACCT_CD'
      Size = 5
    end
    object CDSET_ACCTC_ACCT_CD: TStringField
      FieldName = 'C_ACCT_CD'
      Size = 5
    end
    object CDSET_ACCTDPRC_YN: TStringField
      FieldName = 'DPRC_YN'
      Size = 1
    end
    object CDSET_ACCTBUD_CALC: TStringField
      FieldName = 'BUD_CALC'
      Size = 1
    end
    object CDSET_ACCTMSTER_CD: TStringField
      FieldName = 'MSTER_CD'
      Size = 5
    end
    object CDSET_ACCTPASS_YN: TStringField
      FieldName = 'PASS_YN'
      Size = 1
    end
    object CDSET_ACCTLEASE_YN: TStringField
      FieldName = 'LEASE_YN'
      Size = 1
    end
    object CDSET_ACCTRENT_YN: TStringField
      FieldName = 'RENT_YN'
      Size = 1
    end
    object CDSET_ACCTBUD_YN: TStringField
      FieldName = 'BUD_YN'
      Size = 1
    end
    object CDSET_ACCTBUD_ACCT_CD: TStringField
      FieldName = 'BUD_ACCT_CD'
      Size = 5
    end
  end
  object DS_ACCT: TDataSource
    DataSet = CDSET_ACCT
    Left = 690
    Top = 52
  end
  object CDSet_Pyitm_Gongje: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet_Pyitm_GongjeCalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '        /* Y */ /*'#44553#50668#54637#47785#45824#48516#53076#46300'*/    ITM_LAR_CD,'
      '        /* Y */ /*'#44553#50668#54637#47785#49464#48516#53076#46300'*/    ITM_SMA_CD,'
      '                        /*'#44553#50668#54637#47785#44552#50529'*/        ITM_MN,'
      '                        /*'#44553#50668#54637#47785#44552#50529'(OLD)*/   ITM_OLDMN,'
      '                /*'#44553#50668#54637#47785#47749'    */      ITM_NM,'
      '                /*'#49688#51221#51068'*/              EDIT_DT,'
      '                /*'#49688#51221#51088'*/              EDIT_ID'
      'FROM GBPYNMMT'
      'where ITM_LAR_CD like '#39'T%'#39)
    Left = 464
    Top = 264
    object CDSet_Pyitm_GongjeITM_LAR_CD: TStringField
      FieldName = 'ITM_LAR_CD'
    end
    object CDSet_Pyitm_GongjeITM_SMA_CD: TStringField
      FieldName = 'ITM_SMA_CD'
    end
    object CDSet_Pyitm_GongjeITM_MN: TFloatField
      FieldName = 'ITM_MN'
    end
    object CDSet_Pyitm_GongjeITM_OLDMN: TFloatField
      FieldName = 'ITM_OLDMN'
    end
    object CDSet_Pyitm_GongjeITM_NM: TStringField
      FieldName = 'ITM_NM'
      Size = 100
    end
    object CDSet_Pyitm_GongjeEDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet_Pyitm_GongjeEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet_Pyitm_GongjeCa_Display: TStringField
      DisplayWidth = 35
      FieldKind = fkCalculated
      FieldName = 'Ca_Display'
      Size = 50
      Calculated = True
    end
  end
  object Lockup_Query: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT_VIEW')
    Left = 32
    Top = 128
    object Lockup_QueryID: TStringField
      FieldName = 'ID'
      Size = 7
    end
    object Lockup_QueryNM: TStringField
      FieldName = 'NM'
    end
    object Lockup_QuerySSN: TStringField
      FieldName = 'SSN'
      Size = 15
    end
    object Lockup_QueryENG_NM: TStringField
      FieldName = 'ENG_NM'
    end
    object Lockup_QueryHANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object Lockup_QueryJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 5
    end
    object Lockup_QueryJOBTYPE_NAME: TStringField
      FieldName = 'JOBTYPE_NAME'
    end
    object Lockup_QueryPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 5
    end
    object Lockup_QueryPOSRK_NAME: TStringField
      FieldName = 'POSRK_NAME'
    end
    object Lockup_QueryDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 50
    end
    object Lockup_QueryDEPT_NAME: TStringField
      FieldName = 'DEPT_NAME'
    end
    object Lockup_QueryCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object Lockup_QueryCOST_UNT_NAME: TStringField
      FieldName = 'COST_UNT_NAME'
    end
    object Lockup_QueryZIPCODE: TStringField
      FieldName = 'ZIPCODE'
      Size = 6
    end
    object Lockup_QueryZIPNAME: TStringField
      FieldName = 'ZIPNAME'
      Size = 50
    end
  end
  object CDSet101: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'CCD,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300'*/'
      #9#9'CODEGUBN,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300#44396#48516'*//*'#44277#53685#53076#46300#47749#52845'*/'
      #9#9'CODNAME,'
      #9#9'ETC,'
      #9'  ISNULL(SORT,0) SORT,'
      #9#9'YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'101'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT,  CODEGUBN,CODNAME')
    Left = 448
    Top = 426
  end
  object DataSource101: TDataSource
    DataSet = CDSet101
    Left = 520
    Top = 426
  end
  object CDSet_Sysdate: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    CONVERT(CHAR(8), GETDATE(), 112) SYS_DATE,'
      '    SUBSTRING(CONVERT(CHAR(8), GETDATE(), 112), 1,4) SYS_Y,'
      '    SUBSTRING(CONVERT(CHAR(8), GETDATE(), 112), 5,2) SYS_M,'
      '    SUBSTRING(CONVERT(CHAR(8), GETDATE(), 112), 7,2) SYS_D')
    Left = 128
    Top = 449
    object CDSet_SysdateSYS_DATE: TStringField
      FieldName = 'SYS_DATE'
    end
    object CDSet_SysdateSYS_Y: TStringField
      FieldName = 'SYS_Y'
    end
    object CDSet_SysdateSYS_M: TStringField
      FieldName = 'SYS_M'
    end
    object CDSet_SysdateSYS_D: TStringField
      FieldName = 'SYS_D'
    end
  end
  object DS_Sysdate: TDataSource
    DataSet = CDSet_Sysdate
    Left = 183
    Top = 448
  end
  object CDSetLogDept: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '    ID,'
      '    NM,'
      '    DEPT_CD,'
      '    PWD,'
      '    INSA_CLS,'
      '    JOBTYPE_CD'
      'FROM GAINSAMT'
      'WHERE ID  = :IN_ID')
    Left = 31
    Top = 182
    object CDSetLogDeptNM: TStringField
      FieldName = 'NM'
    end
    object CDSetLogDeptDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetLogDeptPWD: TStringField
      FieldName = 'PWD'
    end
    object CDSetLogDeptINSA_CLS: TStringField
      FieldName = 'INSA_CLS'
    end
    object CDSetLogDeptID: TStringField
      FieldName = 'ID'
    end
    object CDSetLogDeptLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
  end
  object CDSet012: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'CCD,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300'*/'
      #9#9'CODEGUBN,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300#44396#48516'*//*'#44277#53685#53076#46300#47749#52845'*/'
      #9#9'CODNAME,'
      #9#9'ETC,'
      #9'  ISNULL(SORT,0) SORT,'
      #9#9'YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'012'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY CCD,CODNAME')
    Left = 632
    Top = 505
  end
  object DataSource012: TDataSource
    DataSet = CDSet012
    Left = 704
    Top = 505
  end
  object CDSet_ChaList: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'PY_DT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      
        'SELECT DISTINCT PY_DT, JOBTYPE1_CD, PY_CD,  HOSPI_CLS,   END_CLS' +
        ' FROM    GBCAMOSALT'
      'WHERE   PY_DT like :PY_DT + '#39'%'#39
      'ORDER  BY 1,2,3,4')
    Left = 744
    Top = 216
    object StringField1: TStringField
      FieldName = 'PY_DT'
    end
    object StringField2: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object StringField3: TStringField
      FieldName = 'PY_CD'
    end
    object StringField4: TStringField
      FieldName = 'HOSPI_CLS'
    end
    object StringField5: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_PY_CD'
      LookupDataSet = CDSet_Py_Kind
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'PY_CD'
      Lookup = True
    end
    object StringField6: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_HOSPI_CLS'
      LookupDataSet = CDSet101
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI_CLS'
      Lookup = True
    end
    object StringField7: TStringField
      FieldName = 'END_CLS'
    end
  end
  object CDSet009: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'CCD,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300'*/'
      #9#9'CODEGUBN,'#9'/*Y*/'#9'/*'#44277#53685#53076#46300#44396#48516'*//*'#44277#53685#53076#46300#47749#52845'*/'
      #9#9'CODNAME,'
      #9#9'ETC,'
      #9'  ISNULL(SORT,0) SORT,'
      #9#9'YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'009'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT,  CODEGUBN,CODNAME')
    Left = 632
    Top = 442
  end
  object DataSource009: TDataSource
    DataSet = CDSet009
    Left = 704
    Top = 442
  end
end
