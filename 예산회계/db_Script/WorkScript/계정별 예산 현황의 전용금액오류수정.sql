/********************************************************************/
/* 연결정보 : Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog="";Password=mis123;User ID=mis;Data Source="";Extended Properties="";Server Name=172.16.90.236;Network Protocol=Winsock;Server Port Address=3000;HA Server Name="";HA Server Port Address="";Character Set="";Language="";Application Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Error Behavior=MS Compatible;Print Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interfaces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTypeFractions=1*/
/* 상위폼명 : */
/* 실행시간 : 2006-01-24 11:17:08*/
/*********************************************************************/
 SELECT CC.FIS_YR,
        AA.BUD_CD,
        AA.ACCT_CD,
        AA.LEVL,
        AA.IN_ACCT_YN  IN_ACCT_YN,
        REPLICATE('', (AA.LEVL-2)*2) + AA.ACCT_NM ACCT_NM
        ,CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = 'Y') THEN CC.COST_UNT ELSE '' END COST_UNT_GRP
        ,CASE WHEN MAX(CC.COST_UNT)=MIN(CC.COST_UNT) THEN MAX(CC.COST_UNT) ELSE '' END COST_UNT,
        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.BASE_BUD,0)))     BASE_BUD,
        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.ADD_MONY,0)))      ADD_MONY,
        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.TRANS_MONY,0)))    TRANS_MONY,
        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.ESTI_MONY,0)))     ESTI_MONY,
        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.BASE_BUD,0)+ISNULL(CC.ADD_MONY,0)+ISNULL(CC.TRANS_MONY,0))) TOT_BUD ,
        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.BASE_BUD,0)+ISNULL(CC.ADD_MONY,0)+ISNULL(CC.TRANS_MONY,0)-ISNULL(CC.ESTI_MONY,0))) RSLT_MONY
   from GCCACCTT AA, GCCACCTT_CON BB,
     (  SELECT  M.FIS_YR
              , M.COST_UNT
              , M.BUD_CD
              , M.ACCT_CD                       ACCT_CD
              , ROUND(SUM(ISNULL(M.BASE_BUD,0) * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END))/1000,0)       BASE_BUD
              , ROUND(SUM(ISNULL(T.TRANS_MONY,0) * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END))/1000,0)      TRANS_MONY
              , 0                             ADD_MONY
              , 0                             ESTI_MONY
           FROM VW_GCBGTRAN T,
                GCBGEXTT M,
                GCCACCTT C
          WHERE M.FIS_YR = '2005'
            AND M.COST_UNT LIKE CASE '51223' WHEN '12350' THEN '21CA' ELSE '22BB%' END
            AND M.ACCT_CD  LIKE '51223%'
            AND M.BUD_CD   LIKE '2%'
            AND M.ACCT_CD  = C.ACCT_CD
          GROUP BY M.FIS_YR, M.COST_UNT, M.BUD_CD, M.ACCT_CD


SELECT
		FIS_YR,FIS_MONTH,COST_UNT,BUD_CD,ACCT_CD,BUD_SEQNO,HOSPI,TRANS_DTE,TRANS_SEQNO

FIS_YR,COST_UNT,BUD_CD,ACCT_CD,BUD_SEQNO,FIS_MONTH,HOSPI

		FIS_YR,COST_UNT,BUD_CD,ACCT_CD,BUD_SEQNO,FIS_MONTH,HOSPI,BASE_BUD,ADD_BUD,PRE_EXE_BUD,HANDOVER_BUD,TRANS_BUD,ESTI_MONY,USED_MONY,ACCT_MONY,OG_MONY
	FROM GCBGEXTT


  UNION
         SELECT  M.FIS_YR
               , M.COST_UNT
               , M.BUD_CD
               , M.ACCT_CD
               , 0                          BASE_BUD
               , 0                          TRANS_MONY
               , ROUND(SUM(ISNULL(M.ALLO_MONY,0) * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END))/1000,0)   ADD_MONY
               , 0                          ESTI_MONY
            FROM GCBGADTT M, GCCACCTT C
           WHERE M.FIS_YR = '2005'
             AND M.COST_UNT LIKE CASE '51223' WHEN '12350' THEN '21CA' ELSE '22BB%' END
             AND M.ACCT_CD  LIKE '51223%'
             AND M.BUD_CD   LIKE '2%'
             AND M.REGDTE   <=   '20050101'
             AND M.ACCT_CD  = C.ACCT_CD
             AND M.ACT_STEP = '2'
          GROUP BY M.FIS_YR, M.COST_UNT, M.BUD_CD, M.ACCT_CD
  UNION
       SELECT  M.FIS_YR
             , M.COST_UNT
             , M.BUD_CD
             , M.ACCT_CD
             , 0                          BASE_BUD
             , 0                          TRANS_MONY
             , 0                          ADD_MONY
             , ROUND(SUM(ISNULL(M.ESTI_MONY,0) * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END))/1000,0)   ESTI_MONY
          FROM GCBGAGRT M, GCCACCTT C
         WHERE M.FIS_YR = '2005'
           AND M.COST_UNT LIKE CASE '51223' WHEN '12350'  THEN '21CA' ELSE '22BB%'  END
           AND M.ACCT_CD  LIKE '51223%'
           AND M.BUD_CD   LIKE '2%'
           AND M.BUD_DTE   <= '20050101'
           AND M.ACCT_CD  = C.ACCT_CD
           AND M.AGRE_STEP = '3'
         GROUP BY M.FIS_YR, M.COST_UNT, M.BUD_CD, M.ACCT_CD   ) CC
   WHERE AA.ACCT_CD in (BB.ACCT0,BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4,BB.ACCT5)
     AND AA.LEVL BETWEEN 3 AND 5
     AND BB.ACCT_CD = CC.ACCT_CD
  GROUP BY CC.FIS_YR,AA.BUD_CD,AA.ACCT_CD,AA.ACCT_NM,AA.LEVL,AA.IN_ACCT_YN
  ,CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = 'Y') THEN CC.COST_UNT ELSE '' END
  ORDER BY 1, 2, 3

