object GCCmnDMS: TGCCmnDMS
  OldCreateOrder = True
  OnCreate = GCCmnDMSCreate
  OnDestroy = DataModuleDestroy
  Left = 500
  Top = 135
  Height = 815
  Width = 638
  object DS01: TDataSource
    DataSet = CDSet01
    Left = 75
    Top = 72
  end
  object DS02: TDataSource
    DataSet = CDSet02
    Left = 75
    Top = 120
  end
  object DS03: TDataSource
    DataSet = CDSet03
    Left = 75
    Top = 168
  end
  object DS04: TDataSource
    DataSet = CDSet04
    Left = 75
    Top = 216
  end
  object DS05: TDataSource
    DataSet = CDSet05
    Left = 75
    Top = 264
  end
  object DS06: TDataSource
    DataSet = CDSet06
    Left = 75
    Top = 312
  end
  object DS07: TDataSource
    DataSet = CDSet07
    Left = 75
    Top = 360
  end
  object DS08: TDataSource
    DataSet = CDSet08
    Left = 75
    Top = 408
  end
  object DS09: TDataSource
    DataSet = CDSet09
    Left = 75
    Top = 456
  end
  object DS10: TDataSource
    DataSet = CDSet10
    Left = 75
    Top = 504
  end
  object DS11: TDataSource
    DataSet = CDSet11
    Left = 75
    Top = 552
  end
  object DS15: TDataSource
    DataSet = CDSet15
    Left = 173
    Top = 72
  end
  object DS16: TDataSource
    DataSet = CDSet16
    Left = 173
    Top = 120
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 176
    Top = 510
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 280
    Top = 408
  end
  object DSCUFA: TDataSource
    DataSet = CDSetCUFA
    Left = 280
    Top = 240
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 280
    Top = 128
  end
  object DSACNF: TDataSource
    DataSet = CDSetACNF
    Left = 176
    Top = 566
  end
  object DS18: TDataSource
    DataSet = CDSet18
    Left = 173
    Top = 214
  end
  object DS21: TDataSource
    DataSet = CDSet21
    Left = 173
    Top = 366
  end
  object DSUser: TDataSource
    DataSet = CDSetUser
    Left = 280
    Top = 352
  end
  object DSFXAC: TDataSource
    DataSet = CDSetFXAC
    Left = 280
    Top = 296
  end
  object DS22: TDataSource
    DataSet = CDSet22
    Left = 173
    Top = 414
  end
  object DSID: TDataSource
    DataSet = CDSetID
    Left = 280
    Top = 72
  end
  object DS23: TDataSource
    DataSet = CDSet23
    Left = 173
    Top = 462
  end
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;User ID=jmis;Data Source=jmis' +
      ';Persist Security Info=False;'
    DefaultDatabase = 'sdh_mis'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 51
    Top = 14
  end
  object CDSetCDD: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select '#9'CODEGUBN,'
      ' '#9'CCD'#9','
      ' '#9'CODNAME'#9','#9
      ' '#9'ETC'#9#9
      '    from CCCODEST'
      ' where CODEGUBN between '#39'101'#39' and '#39'201'#39
      '      or CODEGUBN = '#39'R11'#39
      '  order by CODEGUBN, CCD'#9)
    Left = 445
    Top = 417
  end
  object CDSet01: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'106'#39
      'ORDER BY CCD')
    Left = 32
    Top = 72
  end
  object CDSet02: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'157'#39
      'ORDER BY CCD')
    Left = 32
    Top = 120
  end
  object CDSet03: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'111'#39
      'ORDER BY CCD')
    Left = 32
    Top = 168
  end
  object CDSet04: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'103'#39
      'ORDER BY CCD')
    Left = 32
    Top = 216
  end
  object CDSet05: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'118'#39
      'ORDER BY CCD')
    Left = 32
    Top = 264
  end
  object CDSet06: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'102'#39
      '    AND (CCD in ('#39'1'#39', '#39'2'#39', '#39'3'#39'))'
      'ORDER BY CCD')
    Left = 32
    Top = 312
  end
  object CDSet07: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'101'#39
      'ORDER BY CCD')
    Left = 32
    Top = 360
  end
  object CDSet08: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'107'#39
      '-- AND CCD IN ('#39'A'#39','#39'B'#39')  -- 2020.04.13 '#49464#48120#49368' '#50836#52397' '#49888#54620'/'#44592#50629#47564' '#48372#51060#44172
      'ORDER BY CODNAME ')
    Left = 32
    Top = 408
  end
  object CDSet09: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'108'#39
      'ORDER BY CCD')
    Left = 31
    Top = 456
  end
  object CDSet10: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'109'#39
      'ORDER BY CCD')
    Left = 32
    Top = 504
  end
  object CDSet11: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'110'#39
      'ORDER BY CCD')
    Left = 32
    Top = 552
  end
  object CDSet15: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'104'#39
      'ORDER BY CCD')
    Left = 133
    Top = 72
  end
  object CDSet16: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'115'#39
      'ORDER BY CCD')
    Left = 133
    Top = 120
  end
  object CDSet18: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'101'#39
      'ORDER BY CCD')
    Left = 133
    Top = 214
  end
  object CDSet23: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'123'#39
      'ORDER BY CCD')
    Left = 133
    Top = 462
  end
  object CDSet22: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'122'#39
      'ORDER BY CCD')
    Left = 133
    Top = 414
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
    Left = 133
    Top = 366
  end
  object CDSetAC: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 133
    Top = 510
  end
  object CDSetACNF: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE NOFX_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 133
    Top = 566
  end
  object CDSetID: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'WKPERS'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT a.ID, a.NM, a.DEPT_CD, b.HSP_CLS'
      '  FROM GAINSAMV a, CCDEPART b'
      'WHERE a.ID = :WKPERS'
      '     AND b.DEPT_CD = a.DEPT_CD'
      '     AND a.RET_DTE IS NULL'
      '     AND a.GUBUN = '#39'M'#39)
    Left = 237
    Top = 72
  end
  object CDSetVC: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT VENDOR_CD, VENDOR_NM, BIZSNO,'
      ' '#9'ACCNO, BNK_CD, PRESI'#9
      '   FROM GEVNDIFT'
      'WHERE ISNULL(VALID, '#39'Y'#39') <> '#39'N'#39' '
      'ORDER BY VENDOR_NM')
    Left = 237
    Top = 128
  end
  object CDSetCUFA: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT a.COST_UNT,'
      '  '#9'b.DEPT_NM'
      '  FROM GCFXMGDT a, CCDEPART b '
      'WHERE  VALID is null '
      '    AND  a.COST_UNT = b.DEPT_CD ')
    Left = 237
    Top = 240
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
      #9'GAR_DTE ,'
      '            BUD_DEPT_CD    '
      '  FROM CCDEPART'
      'ORDER BY  DEPT_NM  ')
    Left = 237
    Top = 408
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
      'SELECT WKPERS, DEPT_CD, TRT_DEPT, HOSPI_CLS'
      '   FROM CCUSERMT'
      ' WHERE WKPERS = :WKPERS')
    Left = 237
    Top = 352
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
    Left = 237
    Top = 296
  end
  object CDSetAC01: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE BUD_CD > '#39#39
      '   and BUD_YN = '#39'Y'#39' '
      '   and ACCT_CD = BUD_ACCT_CD'
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 383
    Top = 495
  end
  object CDSetSNUDH: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM CCSNUDHT'
      'WHERE SDTE <= CONVERT(VARCHAR(10), GETDATE(), 112)'
      
        '     AND ISNULL(EDTE,'#39'9'#39') >= CONVERT(VARCHAR(10), GETDATE(), 112' +
        ') ')
    Left = 455
    Top = 494
  end
  object CDSet20: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'120'#39
      'ORDER BY CCD')
    Left = 133
    Top = 318
  end
  object DS20: TDataSource
    DataSet = CDSet20
    Left = 173
    Top = 318
  end
  object DSMK: TDataSource
    DataSet = CDSetMK
    Left = 280
    Top = 184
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
    Left = 237
    Top = 184
  end
  object CDSet190: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'190'#39
      'ORDER BY CCD')
    Left = 376
    Top = 72
  end
  object DS190: TDataSource
    DataSet = CDSet190
    Left = 439
    Top = 72
  end
  object CDSetBudAC: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      '  FROM GCCACCTT'
      ' WHERE BUD_CD = '#39'2'#39
      'ORDER BY ACCT_NM')
    Left = 376
    Top = 121
  end
  object dsBudAC: TDataSource
    DataSet = CDSetBudAC
    Left = 446
    Top = 121
  end
  object CDSetCU1: TADOQuery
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
      #9'GAR_DTE ,'
      '            BUD_DEPT_CD    '
      '  FROM CCDEPART'
      'WHERE ISNULL(GC_YN, '#39'*'#39') = '#39'1'#39
      'ORDER BY  DEPT_NM  ')
    Left = 375
    Top = 257
  end
  object DSCU1: TDataSource
    DataSet = CDSetCU1
    Left = 449
    Top = 257
  end
  object qry_Trigger: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT name'
      '  FROM CCTRIGER m'
      ' WHERE NOT EXISTS'
      '      (select 1'
      '        from sysobjects'
      '       where type in ('#39'TR'#39')'
      '         AND name = m.name)')
    Left = 382
    Top = 579
    object qry_Triggername: TStringField
      FieldName = 'name'
      Size = 30
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = #44208#51032#50836#52397#49436' '#51076#49884#54028#51068'|*.xml'
    Left = 247
    Top = 565
  end
  object OpenDialog1: TOpenDialog
    Left = 243
    Top = 640
  end
  object DS12: TDataSource
    DataSet = CDSet12
    Left = 75
    Top = 600
  end
  object CDSet12: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'117'#39
      'ORDER BY CCD')
    Left = 32
    Top = 600
  end
  object DS13: TDataSource
    DataSet = CDSet13
    Left = 74
    Top = 652
  end
  object DS14: TDataSource
    DataSet = CDSet14
    Left = 74
    Top = 700
  end
  object CDSet13: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'116'#39
      'ORDER BY CCD')
    Left = 34
    Top = 652
  end
  object CDSet14: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'112'#39
      'ORDER BY CCD')
    Left = 34
    Top = 700
  end
  object DS17: TDataSource
    DataSet = CDSet17
    Left = 172
    Top = 167
  end
  object CDSet17: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'113'#39
      'ORDER BY CCD')
    Left = 132
    Top = 167
  end
  object DS19: TDataSource
    DataSet = CDSet19
    Left = 174
    Top = 268
  end
  object CDSet19: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'119'#39
      'AND (CCD LIKE '#39'0%'#39' OR CCD LIKE '#39'A%'#39')'
      'ORDER BY CCD')
    Left = 134
    Top = 268
  end
  object CDSetNewACCT: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT 0 CCD, '#39#44396#48516#39' CODNAME'
      'UNION'
      'SELECT 1 CCD, '#39#44288#39' CODNAME'
      'UNION'
      'SELECT 2 CCD, '#39#54637#39' CODNAME'
      'UNION'
      'SELECT 3 CCD, '#39#47785#39' CODNAME'
      'UNION'
      'SELECT 4 CCD, '#39#49464#47785#39' CODNAME'
      'UNION'
      'SELECT 5 CCD, '#39#49464#49464#47785#39' CODNAME'
      '')
    Left = 375
    Top = 185
    object CDSetNewACCTCCD: TIntegerField
      FieldName = 'CCD'
    end
    object CDSetNewACCTCODNAME: TStringField
      FieldName = 'CODNAME'
      Size = 6
    end
  end
  object DSNewAcct: TDataSource
    DataSet = CDSetNewACCT
    Left = 450
    Top = 190
  end
  object DSRoom: TDataSource
    DataSet = CDSetRoom
    Left = 445
    Top = 320
  end
  object CDSetCDM: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT '#9'CODEGUBN, CODNAME, CLASS  GUBUN, JOBID'
      '   FROM CCCODELT')
    Left = 380
    Top = 431
  end
  object CDSetRoom: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT MST_CD, MST_NM'
      '   FROM GDCLASST'
      'WHERE MST_TYPE = '#39'BLD'#39
      'ORDER BY MST_NM')
    Left = 386
    Top = 320
  end
  object CDSetAC03: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select ACCT_CD ACCT_CD01, ACCT_NM ACCT_NM01'
      '  from GCCACCTT'
      ' where IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 381
    Top = 686
    object CDSetAC03ACCT_CD01: TStringField
      FieldName = 'ACCT_CD01'
      Size = 9
    end
    object CDSetAC03ACCT_NM01: TStringField
      FieldName = 'ACCT_NM01'
      Size = 100
    end
  end
  object DSAC03: TDataSource
    DataSet = CDSetAC03
    Left = 440
    Top = 686
  end
  object qry_124: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD , CODNAME, ETC  '
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'124'#39
      'ORDER BY CCD')
    Left = 453
    Top = 577
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'#9#9
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'106'#39
      'ORDER BY CCD')
    Left = 376
    Top = 24
  end
end
