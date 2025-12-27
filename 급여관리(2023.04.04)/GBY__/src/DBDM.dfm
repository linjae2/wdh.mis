object GDBM: TGDBM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 537
  Top = 191
  Height = 775
  Width = 744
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
      Size = 5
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
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis1;Password' +
      '=mis123;User ID=mis;Data Source=MIS1;Persist Security Info=True'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 32
    Top = 8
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
    Left = 88
    Top = 145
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
    Left = 143
    Top = 144
  end
  object CDSet_Pw_Pla: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCC' +
        'ODET'
      'where LARGRP_CD = '#39'G'#39)
    Left = 97
    Top = 24
  end
  object DS_Pw_Pla: TDataSource
    DataSet = CDSet_Pw_Pla
    Left = 168
    Top = 23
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
    Left = 224
    Top = 25
  end
  object DataSource012: TDataSource
    DataSet = CDSet012
    Left = 296
    Top = 25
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
      #9#9'/*'#51452#49548'('#48264#51648')      */'#9'B.ADDR'#9#9'ADDR'
      ' FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C'
      'WHERE A.ID       = :ID_IN'
      '  AND A.ID       *= B.ID'
      '  AND B.ADDR_ZIP *= C.ZIPCODE')
    Left = 224
    Top = 96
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
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      ReadOnly = True
      Lookup = True
    end
  end
  object DS_Comm: TDataSource
    DataSet = CDSet_Comm
    Left = 282
    Top = 94
  end
  object CDSet005: TADOQuery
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
    Left = 184
    Top = 218
  end
  object CDSet007: TADOQuery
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
    Left = 184
    Top = 282
  end
  object DataSource005: TDataSource
    DataSet = CDSet005
    Left = 256
    Top = 218
  end
  object DataSource007: TDataSource
    DataSet = CDSet007
    Left = 256
    Top = 282
  end
  object CDSet098: TADOQuery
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
end
