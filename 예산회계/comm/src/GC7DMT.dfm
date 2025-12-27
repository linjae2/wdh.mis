object GC7DMS: TGC7DMS
  OldCreateOrder = False
  OnCreate = GC7DMSCREATE
  OnDestroy = DataModuleDestroy
  Left = 309
  Top = 293
  Height = 570
  Width = 896
  object DS01: TDataSource
    DataSet = CDSet01
    Left = 81
    Top = 131
  end
  object DS02: TDataSource
    DataSet = CDSet02
    Left = 81
    Top = 179
  end
  object DS03: TDataSource
    DataSet = CDSet03
    Left = 81
    Top = 227
  end
  object DS04: TDataSource
    DataSet = CDSet04
    Left = 81
    Top = 275
  end
  object DS05: TDataSource
    DataSet = CDSet05
    Left = 81
    Top = 323
  end
  object DS06: TDataSource
    DataSet = CDSet06
    Left = 81
    Top = 371
  end
  object DS07: TDataSource
    DataSet = CDSet07
    Left = 81
    Top = 419
  end
  object DS08: TDataSource
    DataSet = CDSet08
    Left = 81
    Top = 467
  end
  object DS09: TDataSource
    DataSet = CDSet09
    Left = 81
    Top = 515
  end
  object DS10: TDataSource
    DataSet = CDSet10
    Left = 81
    Top = 563
  end
  object DS11: TDataSource
    DataSet = CDSet11
    Left = 81
    Top = 611
  end
  object DS12: TDataSource
    DataSet = CDSet12
    Left = 81
    Top = 659
  end
  object DS13: TDataSource
    DataSet = CDSet13
    Left = 203
    Top = 179
  end
  object DS14: TDataSource
    DataSet = CDSet14
    Left = 203
    Top = 227
  end
  object DS15: TDataSource
    DataSet = CDSet15
    Left = 203
    Top = 275
  end
  object DS16: TDataSource
    DataSet = CDSet16
    Left = 203
    Top = 323
  end
  object DS17: TDataSource
    DataSet = CDSet17
    Left = 203
    Top = 371
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 382
    Top = 155
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 390
    Top = 659
  end
  object DSCUFA: TDataSource
    DataSet = CDSetCUFA
    Left = 390
    Top = 483
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 390
    Top = 379
  end
  object DSACNF: TDataSource
    DataSet = CDSetACNF
    Left = 382
    Top = 211
  end
  object DS19: TDataSource
    DataSet = CDSet19
    Left = 203
    Top = 467
  end
  object DSMK: TDataSource
    DataSet = CDSetMK
    Left = 390
    Top = 435
  end
  object DS18: TDataSource
    DataSet = CDSet18
    Left = 203
    Top = 419
  end
  object DS20: TDataSource
    DataSet = CDSet20
    Left = 203
    Top = 515
  end
  object DS21: TDataSource
    DataSet = CDSet21
    Left = 203
    Top = 563
  end
  object DSUser: TDataSource
    DataSet = CDSetUser
    Left = 398
    Top = 595
  end
  object DSFXAC: TDataSource
    DataSet = CDSetFXAC
    Left = 390
    Top = 547
  end
  object DS22: TDataSource
    DataSet = CDSet22
    Left = 203
    Top = 611
  end
  object DSRoom: TDataSource
    DataSet = CDSetRoom
    Left = 382
    Top = 267
  end
  object DSID: TDataSource
    DataSet = CDSetID
    Left = 390
    Top = 315
  end
  object DS23: TDataSource
    DataSet = CDSet23
    Left = 203
    Top = 659
  end
  object CDSetCDM: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT '#9'CODEGUBN, CODNAME, CLASS  GUBUN, JOBID'
      '   FROM CCCODELT')
    Left = 318
    Top = 117
  end
  object ADOConnection1: TADOConnection
    CommandTimeout = 90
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
    KeepConnection = False
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 55
    Top = 44
  end
  object CDSetCDD: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT '#9'CODEGUBN, CODNAME, CLASS  GUBUN, JOBID'
      '   FROM CCCODELT')
    Left = 382
    Top = 107
  end
  object CDSet01: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'106'#39
      'ORDER BY CCD')
    Left = 38
    Top = 132
  end
  object CDSet02: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'157'#39
      'ORDER BY CCD')
    Left = 38
    Top = 179
  end
  object CDSet03: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'111'#39
      'ORDER BY CCD')
    Left = 38
    Top = 227
  end
  object CDSet04: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'103'#39
      'ORDER BY CCD')
    Left = 38
    Top = 275
  end
  object CDSet05: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'118'#39
      'ORDER BY CCD')
    Left = 38
    Top = 323
  end
  object CDSet06: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'102'#39
      '    AND (CCD in ('#39'1'#39', '#39'2'#39', '#39'3'#39'))'
      'ORDER BY CCD')
    Left = 38
    Top = 371
  end
  object CDSet07: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'101'#39
      'ORDER BY CCD')
    Left = 38
    Top = 419
  end
  object CDSet08: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'107'#39
      'ORDER BY CCD')
    Left = 38
    Top = 467
  end
  object CDSet09: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'108'#39
      'ORDER BY CCD')
    Left = 38
    Top = 515
  end
  object CDSet10: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'109'#39
      'ORDER BY CCD')
    Left = 38
    Top = 563
  end
  object CDSet11: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'110'#39
      'ORDER BY CCD')
    Left = 38
    Top = 611
  end
  object CDSet12: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'117'#39
      'ORDER BY CCD')
    Left = 38
    Top = 659
  end
  object CDSet13: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'116'#39
      'ORDER BY CCD')
    Left = 163
    Top = 179
  end
  object CDSet14: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'112'#39
      'ORDER BY CCD')
    Left = 163
    Top = 227
  end
  object CDSet15: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'104'#39
      'ORDER BY CCD')
    Left = 163
    Top = 275
  end
  object CDSet16: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'115'#39
      'ORDER BY CCD')
    Left = 163
    Top = 323
  end
  object CDSet17: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'113'#39
      'ORDER BY CCD')
    Left = 163
    Top = 371
  end
  object CDSet18: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'101'#39
      'ORDER BY CCD')
    Left = 163
    Top = 419
  end
  object CDSet19: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'119'#39
      'ORDER BY CCD')
    Left = 163
    Top = 467
  end
  object CDSet20: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'120'#39
      'ORDER BY CCD')
    Left = 163
    Top = 515
  end
  object CDSet23: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'123'#39
      'ORDER BY CCD')
    Left = 163
    Top = 659
  end
  object CDSet22: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'122'#39
      'ORDER BY CCD')
    Left = 163
    Top = 611
  end
  object CDSet21: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'121'#39
      'ORDER BY CCD')
    Left = 163
    Top = 563
  end
  object CDSetAC: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 323
    Top = 155
  end
  object CDSetACNF: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'104'#39
      'ORDER BY CCD')
    Left = 323
    Top = 211
  end
  object CDSetRoom: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT MST_CD, MST_NM'
      '   FROM GDCLASST'
      'WHERE MST_TYPE = '#39'BLD'#39
      'ORDER BY MST_NM')
    Left = 323
    Top = 267
  end
  object CDSetID: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'WKPERS'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'SELECT a.ID, a.NM, a.DEPT_CD, b.HSP_CLS'
      '  FROM GAINSAMV a, CCDEPART b'
      'WHERE a.ID = :WKPERS'
      '     AND b.DEPT_CD = a.DEPT_CD'
      '     AND a.RET_DTE IS NULL'
      '     AND a.GUBUN = '#39'M'#39)
    Left = 323
    Top = 323
    object CDSetIDID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSetIDNM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSetIDDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSetIDHSP_CLS: TStringField
      FieldName = 'HSP_CLS'
    end
  end
  object CDSetVC: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT VENDOR_CD, VENDOR_NM, BIZSNO,'
      ' '#9'ACCNO, BNK_CD, PRESI'#9
      '   FROM GEVNDIFT'
      'WHERE NULLIF(VALID, '#39'Y'#39') <> '#39'N'#39' '
      'ORDER BY 2')
    Left = 323
    Top = 379
  end
  object CDSetMK: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT MAKER_CD,'
      ' '#9'MAKER_NM,'
      ' '#9'NAT_YN'#9','
      ' '#9'BIZNO,'#9
      ' '#9'PHONE1'#9','
      ' '#9'PHONE2'#9#9
      '  FROM GEMANCOT')
    Left = 323
    Top = 435
  end
  object CDSetCUFA: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT a.COST_UNT,'
      '           -- a.ACCT_CD,'
      ' '#9'b.DEPT_NM'
      '  FROM GCFXMGDT a, CCDEPART b '
      'WHERE  ( VALID is null ) '
      '    AND  ( a.COST_UNT = b.DEPT_CD )')
    Left = 323
    Top = 491
  end
  object CDSetCU: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DEPT_CD,'
      #9'DEPT_NM    ,'
      #9'DEPT_ENGNM ,'
      #9'HSP_CLS    ,'
      #9'DEPT_RNK   ,'
      #9'DEPT_PLACE ,'
      #9'SUP_DEPT_CD,'
      #9'DEPT_LEVEL ,'
      #9'ACT_UNT_YN ,'
      #9'DP_YN      ,'
      #9'DPCD       ,'
      #9'PRSGWCD    ,'
      #9'TRND_YN    ,'
      #9'AS_DPCD    ,'
      #9'AS_DP_SEQ  ,'
      #9'AS_FC_CL   ,'
      #9'PRTH_SEQ   ,'
      #9'PHONE      ,'
      #9'CHA_DEPT_CD,'
      #9'CHA_DTE    ,'
      #9'FACOM_CD   ,'
      #9'GA_YN      ,'
      #9'GC_YN      ,'
      #9'GE_YN      ,'
      #9'REGDTE     ,'
      #9'REG_USR    ,'
      #9'EDIT_DT    ,'
      #9'EDIT_ID    ,'
      #9'ARTICLE_YN ,'
      #9'GAR_DTE     '
      '  FROM CCDEPART'
      'ORDER BY  DEPT_NM  ')
    Left = 322
    Top = 661
  end
  object CDSetUser: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'WKPERS'
        DataType = ftString
        Size = 2
        Value = Null
      end>
    SQL.Strings = (
      'SELECT WKPERS, DEPT_CD, TRT_DEPT'
      '   FROM CCUSERMT'
      ' WHERE WKPERS = :WKPERS')
    Left = 323
    Top = 603
  end
  object CDSetFXAC: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT a.COST_UNT,'
      ' '#9'a.ACCT_CD,'
      ' '#9'c.ACCT_NM'
      '  FROM GCFXMGDT a, CCDEPART b, GCCACCTT c'
      'WHERE a.ACCT_CD = c.ACCT_CD')
    Left = 323
    Top = 547
  end
  object CDSET_DEPT: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 582
    Top = 139
    object CDSET_DEPTCOST_UNT: TStringField
      FieldName = 'COST_UNT'
    end
    object CDSET_DEPTDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
  end
  object DS_DEPT: TDataSource
    DataSet = CDSET_DEPT
    Left = 673
    Top = 139
  end
  object CDSET_ACCT: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 582
    Top = 195
    object StringField1: TStringField
      FieldName = 'COST_UNT'
    end
    object StringField2: TStringField
      FieldName = 'DEPT_NM'
    end
  end
  object DS_ACCT: TDataSource
    DataSet = CDSET_ACCT
    Left = 674
    Top = 195
  end
  object CDSET_ACC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 582
    Top = 259
    object CDSET_ACCACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
  end
  object DS_ACC: TDataSource
    DataSet = CDSET_ACC
    Left = 674
    Top = 253
  end
  object CDSet_Eqal: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 582
    Top = 323
  end
  object DS_Eqal: TDataSource
    DataSet = CDSet_Eqal
    Left = 666
    Top = 323
  end
  object CDSET_HSP: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 582
    Top = 387
  end
  object CDSET_FIS: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 582
    Top = 443
    object CDSET_FISFIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
  end
  object DS_OD: TDataSource
    DataSet = CDS_OD
    Left = 673
    Top = 491
  end
  object CDS_OD: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 590
    Top = 499
    object CDS_ODASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
  end
  object DS_FIS: TDataSource
    DataSet = CDSET_FIS
    Left = 674
    Top = 435
  end
  object DS_HSP: TDataSource
    DataSet = CDSET_HSP
    Left = 666
    Top = 379
  end
  object DsComm: TDataSource
    DataSet = CdComm
    Left = 217
    Top = 75
  end
  object CdComm: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'106'#39
      'ORDER BY CCD')
    Left = 158
    Top = 75
  end
  object CDSET_ACBUD: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT A.ACCT_CD       BUD_ACCT_CD,'
      '          A.ACCT_CD       ACCT_CD,  '
      '          B.LEVL          LEVL,  '
      '          B.BUD_CD        BUD_CD,  '
      '          B.ACCT_NM       ACCT_NM  '
      '     FROM GCBGACCT A, GCCACCTT B'
      '    WHERE A.ACCT_CD = B.ACCT_CD'
      '   AND B.BUD_YN = '#39'Y'#39'   '
      '   AND B.BUD_CD LIKE '#39'%'#39
      '   ORDER BY B.ACCT_BLN, B.ACCT_CD, LEVL, B.IN_ACCT_YN')
    Left = 571
    Top = 580
  end
  object DSACBUD: TDataSource
    DataSet = CDSET_ACBUD
    Left = 658
    Top = 579
  end
  object CDSET_GEdept: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 571
    Top = 638
    object CDSET_GEdeptMGT_DEPT_CD: TStringField
      FieldName = 'MGT_DEPT_CD'
      Size = 10
    end
    object CDSET_GEdeptDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 60
    end
  end
  object DS_GEdept: TDataSource
    DataSet = CDSET_GEdept
    Left = 665
    Top = 631
  end
  object CDSET_GEAcct: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 574
    Top = 691
    object CDSET_GEAcctACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 10
    end
    object CDSET_GEAcctACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 70
    end
  end
  object DS_GEAcct: TDataSource
    DataSet = CDSET_GEAcct
    Left = 669
    Top = 689
  end
  object CDSetJunkNo: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      '     SELECT B.JUNK_NO AS JUNK_NO                          '
      '       FROM GCFXASTT A, GCFXASDT B                        '
      '     WHERE A.ASSET_OPER_DEPT = :I_DEPT_CD   '
      '          AND A.MGTNO = B.MGTNO                             '
      '          AND B.DEAL_YN1 = '#39'Y'#39'                            '
      '          AND B.DEAL_YN3 <> '#39'Y'#39'                            '
      'GROUP BY B.JUNK_NO                                     '
      'ORDER BY B.JUNK_NO                                     ')
    Left = 317
    Top = 69
  end
  object DSJunkNo: TDataSource
    DataSet = CDSetJunkNo
    Left = 382
    Top = 68
  end
  object CDSetCU2: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DEPT_CD,'
      #9'DEPT_NM    ,'
      #9'DEPT_ENGNM ,'
      #9'HSP_CLS    ,'
      #9'DEPT_RNK   ,'
      #9'DEPT_PLACE ,'
      #9'SUP_DEPT_CD,'
      #9'DEPT_LEVEL ,'
      #9'ACT_UNT_YN ,'
      #9'DP_YN      ,'
      #9'DPCD       ,'
      #9'PRSGWCD    ,'
      #9'TRND_YN    ,'
      #9'AS_DPCD    ,'
      #9'AS_DP_SEQ  ,'
      #9'AS_FC_CL   ,'
      #9'PRTH_SEQ   ,'
      #9'PHONE      ,'
      #9'CHA_DEPT_CD,'
      #9'CHA_DTE    ,'
      #9'FACOM_CD   ,'
      #9'GA_YN      ,'
      #9'GC_YN      ,'
      #9'GE_YN      ,'
      #9'REGDTE     ,'
      #9'REG_USR    ,'
      #9'EDIT_DT    ,'
      #9'EDIT_ID    ,'
      #9'ARTICLE_YN ,'
      #9'GAR_DTE     '
      '  FROM CCDEPART'
      'ORDER BY  DEPT_NM  ')
    Left = 326
    Top = 720
  end
  object DSCU2: TDataSource
    DataSet = CDSetCU2
    Left = 398
    Top = 722
  end
end
