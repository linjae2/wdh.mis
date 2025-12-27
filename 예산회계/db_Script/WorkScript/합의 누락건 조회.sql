 SELECT A.FIS_DTE                  BUD_DTE ,
        SUBSTRING(A.FIS_DTE,1,4)   FIS_YR  ,
        A.COST_UNT                 COST_UNT,
        B.BUD_CD                   BUD_CD  ,
        CASE WHEN A.ACCT_CD IN ('21630','21690') THEN A.FUNDS_CD ELSE A.ACCT_CD END ACCT_CD ,
        B.ACCT_NM                  ACCT_NM ,
        CASE WHEN B.CD_YN = 'D' OR B.BUD_CD = '4' THEN ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY, 0)  ELSE
                                       ISNULL(A.C_MONY,0) - ISNULL(A.D_MONY, 0)  END   ESTI_MONY,
        A.SLP_ACT_CD               AGRE_STEP,
        0                          AGRENO   ,
        A.VENDOR                   VENDOR   ,
        A.TITLE                    TITLE    ,
        A.REGDTE                   REGDTE   ,
        A.SLP_CD                   SLP_CD   ,
        A.SEQNO                    SEQNO    ,
        A.ROWNO                    ROWNO    ,
        'Y'                      caAgreNo
  FROM  GCPSLPFT A, GCCACCTT B
 WHERE  A.REGDTE   = '20060123'
   AND  A.FIS_DTE  = SUBSTRING('200601252004', 1,8)
   AND  A.SLP_CD   = SUBSTRING('200601252004', 9,1)
   AND  A.SEQNO    = SUBSTRING('200601252004',10,3)
   AND A.SLP_ACT_CD >= '3'
   AND  B.ACCT_CD  = CASE WHEN A.ACCT_CD IN ('21630','21690') THEN A.FUNDS_CD ELSE A.ACCT_CD END
   AND  B.BUD_AGRE_YN = 'Y'
   AND  ABS(A.D_MONY + A.C_MONY)  > 0


SELECT * FROM GCBGAGRT
WHERE BUD_DTE + RIGHT('0000' + CONVERT(VARCHAR, AGRENO), 4) IN (
  select BIL_NO --BUD_AGRE_NO
  from
--  UPDATE
  GCPSLPFT
SET BIL_NO = '007'
  WHERE REGDTE = '20060124' AND SLP_CD = '2' AND SEQNO = '004'
  AND BIL_NO = '013'
)


/********************************************************************/
/* 연결정보 : Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog="";Password=mis123;User ID=mis;Data Source="";Extended Properties="";Server Name=172.16.90.236;Network Protocol=Winsock;Server Port Address=3000;HA Server Name="";HA Server Port Address="";Character Set="";Language="";Application Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Error Behavior=MS Compatible;Print Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interfaces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTypeFractions=1*/
/* 상위폼명 : */
/* 실행시간 : 2006-02-01 16:09:39*/
/*********************************************************************/
 SELECT A.SLP_ACT_CD                                        AGRE_STEP,
        CASE A.SLP_ACT_CD WHEN '1' THEN ''
                          WHEN '2' THEN '2 예산반려'
                          WHEN '6' THEN '6 회계반려'
                          ELSE '3 예산협의' END           AGRE_FLAG,
        SUBSTRING(A.BUD_AGRE_NO,1,8)                        BUD_DTE,
        A.FIS_DTE                                           FIS_DTE  ,
        A.REGDTE                                            REGDTE   ,
        A.FIS_DTE + A.SLP_CD + A.SEQNO                      BUD_REQ_NO,
        A.FIS_DTE + A.SLP_CD + A.BIL_NO                     BUD_REQ_NO2,
        A.SLP_CD                                            SLP_CD,
        A.SEQNO                                             SEQNO,
        A.COST_UNT                                          COST_UNT   ,
        A.DEPT_CD                                           DEPT_CD    ,
        CASE COUNT(1) WHEN 1 THEN MAX(B.ACCT_NM)
                             ELSE MAX(B.ACCT_NM) + '외' + CONVERT(VARCHAR(3), COUNT(1) -1) + '건' END  ACCT_NM,
        SUM(ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY,0))         TOT_MONY
  FROM GCPSLPFT A, GCCACCTT B
 WHERE
 A.REGDTE BETWEEN '20060124' AND '20060124'
 AND A.SEQNO = '004'
 AND A.ACCT_CD LIKE '%'
  AND B.ACCT_CD     =  A.FUNDS_CD
--  AND B.BUD_AGRE_YN = 'Y'
  AND B.BUD_CD     IN ('2','3','4')
  AND A.COST_UNT   LIKE '%'
--  AND A.FIS_DTE    LIKE CASE LEN('') WHEN 1 THEN '%' ELSE SUBSTRING('', 1, 8) + '%' END
--  AND A.SEQNO      LIKE CASE LEN('') WHEN 1 THEN '%' ELSE SUBSTRING('', 10,3) + '%' END
  AND A.EXENM       = 'GC2'
--  AND A.SLP_CD     IN ('1','2','3')
--  AND A.SLP_ACT_CD BETWEEN '3' AND '8'
GROUP BY
--CASE WHEN A.ACCT_CD IN ('21630','21690') THEN A.FIS_DTE ELSE SUBSTRING(A.BUD_AGRE_NO,1,8) END,
  A.FIS_DTE, A.REGDTE, SUBSTRING(A.BUD_AGRE_NO,1,8),
  A.FIS_DTE + A.SLP_CD + A.SEQNO, A.SLP_CD, A.SEQNO, A.BIL_NO, A.COST_UNT, A.DEPT_CD, A.SLP_ACT_CD
  ORDER BY 7



