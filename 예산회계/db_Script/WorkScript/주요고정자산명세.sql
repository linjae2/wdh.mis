/*******************************************************************/
/* 연결정보 : Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog="";Password=mis123;User ID=mis;Data Source="";Extended Properties="";Server Name=172.16.90.235;Network Protocol=Winsock;Server Port Address=5000;HA Server Name="";HA Server Port Address="";Character Set="";Language="";Application Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Error Behavior=MS Compatible;Print Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interfaces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTypeFractions=1*/
/* 상위폼명 : */
/* 실행시간 : 2006-12-14 14:57:26*/
/********************************************************************/
    SELECT
           B.ASSET_KBN                             ASSET_KBN,
           B.HOSPI                                 HOSPI,
           A.MGTNO + (CASE WHEN A.CAPITALNO > 0 THEN '-'+ CONVERT(VARCHAR,A.CAPITALNO) ELSE '  ' END)    MGTNO,
           COUNT(A.SEQNO)                          SEQNO,
           MAX(A.ACQ_DTE)                          ACQ_DTE,
           MAX(SUBSTRING(A.ACQ_DTE,1,4))           ADTE,
           SUM(A.ACQ_PRC)                          ACQ_PRC,
           MAX(B.ENDUYR)                           ENDUYR,
           MAX(A.REMAIN_MM)                        REMAIN_MM,
           B.ACCT_CD                               ACCT_CD,
           MAX(B.ASSET_OPER_DEPT)                  ASSET_OPER_DEPT,
           MAX(B.ASSET_USE_DEPT)                   ASSET_USE_DEPT,
           MAX(B.ASSET_FRCT_CD)                    ASSET_FRCT_CD,
           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.MODEL_NM     ELSE ' ' END)   MODEL_NM,
           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.SZ           ELSE ' ' END)         SZ,
           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.ASSET_ACQ_CD ELSE ' ' END)   ASSET_ACQ_CD,
SUM(CASE '01' WHEN '01' THEN C.DPRC01
              WHEN '02' THEN C.DPRC01+C.DPRC02
              WHEN '03' THEN C.DPRC01+C.DPRC02+C.DPRC03
              WHEN '04' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04
              WHEN '05' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05
              WHEN '06' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06
              WHEN '07' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07
              WHEN '08' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08
              WHEN '09' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09
              WHEN '10' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10
              WHEN '11' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11
                        ELSE C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11+C.DPRC12 END)        DPRC,
SUM( C.PRE_DPRC_SUM + C.DPRC01 + C.DPRC02 + C.DPRC03+C.DPRC04+ C.DPRC05+C.DPRC06+ C.DPRC07 + C.DPRC08 +  C.DPRC09+  C.DPRC10 +   C.DPRC11 + C.DPRC12) ACC,
SUM( A.ACQ_PRC  - ( C.PRE_DPRC_SUM + C.DPRC01 + C.DPRC02 + C.DPRC03+C.DPRC04+ C.DPRC05+C.DPRC06+ C.DPRC07 + C.DPRC08 +  C.DPRC09+  C.DPRC10 +   C.DPRC11 + C.DPRC12)) REMAIN
       FROM GCFXASDT A, GCFXASTT B, GCFADYDT C
       WHERE A.MGTNO = C.MGTNO
         AND A.SEQNO = C.SEQNO
       AND C.FIS_YR  = '2006'
       AND A.MGTNO     = B.MGTNO
       AND B.HOSPI     = '1'
       AND B.ACCT_CD   = rtrim('12380')
       AND B.ASSET_OPER_DEPT  = rtrim('22EO')
       AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = rtrim('22CB'))
       AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > '20061214')
 AND A.ACQ_DTE BETWEEN '00000000' AND '20061214'
 GROUP BY B.HOSPI, B.ASSET_KBN,  B.ACCT_CD , A.MGTNO, A.CAPITALNO
 ORDER BY  HOSPI,  ASSET_KBN,  ACCT_CD,  ACQ_PRC,  ACQ_DTE, A.CAPITALNO

