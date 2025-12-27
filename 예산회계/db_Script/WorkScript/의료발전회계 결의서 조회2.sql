/*******************************************************************/
/* 연결정보 : Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog="";Password=mis123;User ID=mis;Data Source="";Extended Properties="";Server Name=172.16.90.235;Network Protocol=Winsock;Server Port Address=5000;HA Server Name="";HA Server Port Address="";Character Set="";Language="";Application Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Error Behavior=MS Compatible;Print Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interfaces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTypeFractions=1*/
/* 상위폼명 : */
/* 실행시간 : 2007-02-01 10:00:44*/
/********************************************************************/
select a.DEPT_CD,
       a.REGDTE                 REGDTE,
       a.FIS_DTE        FIS_DTE,
       a.SLP_CD                 SLP_CD,
       a.SEQNO                  SEQNO,
       a.BIL_NO         BIL_NO,
       a.FUNDS_KND_CD      FUNDS_KND_CD,
       CASE WHEN COUNT(DISTINCT TITLE) <= 1 THEN a.TITLE ELSE a.TITLE+' 외 '+CONVERT(VARCHAR(5), COUNT(DISTINCT TITLE) - 1) + ' 건' END TITLE,
       MAX(SLP_ACT_CD)        SLP_ACT_CD,
       MIN(FIS_DTE)           FIS_DTE,
       SUM(D_MONY)            D_SUM,
       SUM(C_MONY)            C_SUM,
       MAX(a.VENDOR)          VENDOR,
       MAX(BUD_SEQNO)         BUD_SEQNO,
       MAX(a.FIS_DTE + '-' + a.SLP_CD + '-' + ISNULL(a.BIL_NO,a.SEQNO)) AS REQ_NO
       'GC1'                  EXENM
  from GCMDSLIP a
 where a.REGDTE BETWEEN '0' AND '9'
--   and a.SLP_CD LIKE RTRIM('3') + '%'
   and a.SEQNO BETWEEN  '001' AND '999'
   and a.FIS_DTE BETWEEN '20060601' AND '20060631'
   and a.SLP_ACT_CD   >= '3'
   and a.HOSPI LIKE RTRIM('1') + '%'
   and ((a.COST_UNT IS NULL) OR (a.COST_UNT LIKE RTRIM('') + '%'))
   and ((a.DEPT_CD  IS NULL) OR (a.DEPT_CD  LIKE RTRIM('22CA')  + '%'))
 group by a.DEPT_CD, a.REGDTE, a.SLP_CD, a.SEQNO, a.BUD_SEQNO
order by a.FIS_DTE, a.SLP_CD, a.BIL_NO





