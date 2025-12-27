/********************************************************************/
/* 연결정보 : Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog="";Password=mis123;User ID=mis;Data Source="";Extended Properties="";Server Name=172.16.90.232;Network Protocol=Winsock;Server Port Address=7000;HA Server Name="";HA Server Port Address="";Character Set="";Language="";Application Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Error Behavior=MS Compatible;Print Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interfaces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTypeFractions=1*/
/* 상위폼명 : */
/* 실행시간 : 2005-12-08 14:46:20*/
/*********************************************************************/
SELECT
       A.MGTNO           MGTNO,
       A.SEQNO           SEQNO,
       B.ASSET_FRCT_CD   ASSET_FRCT_CD,
       B.ASSET_OPER_DEPT ASSET_OPER_DEPT,
       B.ASSET_OPER_DEPT ASSET_USE_DEPT,
       B.ENDUYR          ENDUYR,
       B.ACCT_CD         ACCT_CD,
       A.MODEL_NM        MODEL_NM,
       A.SZ              SZ,
       A.UNT             UNT,
       A.ACQ_DTE         ACQ_DTE,
       A.ACQ_PRC         ACQ_PRC,
       B.POS             POS,
       A.ASSET_ACQ_CD    ASSET_ACQ_CD,
       C.DEPT_NM         OPER_DEPT_NM
  FROM CCDEPART C, GCFXASDT A, GCFXASTT B
 WHERE A.MGTNO           =  B.MGTNO
   AND NOT EXISTS ( SELECT 1
         FROM GCFXMVDT V
        WHERE V.MV_DTE >= '20051208'
          AND V.NEW_DEPT_CD = '22GA'
          AND V.CHK_YN = 'Y'
          AND V.OCHK_YN = 'Y'
          AND V.MGTNO = B.MGTNO)
   AND A.ACQ_DTE        <=  '20051208'
   AND B.ACCT_CD         =  '12410'
   AND B.ASSET_OPER_DEPT =  '22GA'
   AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > '20051208')
   AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = '22BB')
   AND B.ASSET_OPER_DEPT  = C.DEPT_CD
UNION ALL
SELECT A.MGTNO           MGTNO,
       A.SEQNO           SEQNO,
       B.ASSET_FRCT_CD   ASSET_FRCT_CD,
       M.OLD_DEPT_CD ASSET_OPER_DEPT,
       M.OLD_COST_UNT ASSET_USE_DEPT,
       B.ENDUYR          ENDUYR,
       B.ACCT_CD         ACCT_CD,
       A.MODEL_NM        MODEL_NM,
       A.SZ              SZ,
       A.UNT             UNT,
       A.ACQ_DTE         ACQ_DTE,
       A.ACQ_PRC         ACQ_PRC,
       B.POS             POS,
       A.ASSET_ACQ_CD    ASSET_ACQ_CD,
       C.DEPT_NM         OPER_DEPT_NM
  FROM CCDEPART C, GCFXASDT A, GCFXASTT B,
     ( SELECT V.MGTNO, V.OLD_DEPT_CD, V.OLD_COST_UNT
         FROM GCFXMVDT V
        WHERE V.MV_DTE >= '20051208'
          AND V.OLD_DEPT_CD = '22GA'
          AND V.CHK_YN = 'Y'
          AND V.OCHK_YN = 'Y') M
 WHERE A.MGTNO           =  B.MGTNO
   AND A.MGTNO = M.MGTNO
   AND A.ACQ_DTE        <=  '20051208'
   AND B.ACCT_CD         =  '12410'
   AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > '20051208')
   AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = '22BB')
   AND M.OLD_COST_UNT = C.DEPT_CD
   ORDER BY B.ASSET_OPER_DEPT, B.ACCT_CD, A.MGTNO, A.SEQNO

