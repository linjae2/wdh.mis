
/*
11880001    종로구  연건동275－1번지（치과병원）    3435357230.00
11890001    종로구  연건동２８－６번지（치과병원）  214116000.00
11890002    종로구  연건동28－7번지（치과병원） 3317000.00
11890003    종로구  연건동28－8번지（치과병원） 21228400.00
11920001    종로구  연건동275－4번지(치과병원)  142510740.00
*/

--3,816,529,370.00

select *--M.DEPT_CD, M.MGTNO, D.MODEL_NM-- SUM(D.ACQ_PRC)
from GCFXASTT M , GCFXASDT A
where M.MGTNO = A.MGTNO
AND M.ACCT_CD = '12310'
AND
AND (RTRIM(A.DEAL_DTE) IS NULL OR A.DEAL_DTE > '20050929')


UPDATE GCFXASDT SET DEAL_DTE = RTRIM(LTRIM(DEAL_DTE))





/********************************************************************/
/* 연결정보 : Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog="";Password=mis123;User ID=mis;Data Source="";Extended Properties="";Server Name=172.16.90.236;Network Protocol=Winsock;Server Port Address=3000;HA Server Name="";HA Server Port Address="";Character Set="";Language="";Application Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Error Behavior=MS Compatible;Print Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interfaces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTypeFractions=1*/
/* 상위폼명 : */
/* 실행시간 : 2005-09-29 13:44:08*/
/*********************************************************************/
 select B.MGTNO, substring(B.CONT_NO,1,1) || '-' || rtrim(Str_Replace(substring(B.CONT_NO,2,5),'-','')) || '-' || substring(B.CONT_NO,7,4) || '-' || convert(varchar,convert(int,substring(B.CONT_NO,11,5))) CONT_NO
 ,B.ACCT_CD    ACCT_CD
 ,D.ACCT_NM    ACCT_NM
 , max(distinct(case when B.SEQNO=1 then B.MODEL_NM else null end)) MODEL_NM
 ,count(distinct(case when B.SEQNO=1 then B.MODEL_NM else null end)) MODEL_COUNT
 ,count(1)  ACQ_QTY
 ,B.ACQ_DTE ACQ_DTE
 ,sum(B.ACQ_PRC)  ACQ_PRC
 ,B.VENDOR_CD   VENDOR_CD
 ,C.VENDOR_NM   VENDOR_NM
  from GCFXASDT B, GCFXASTT A, GEVNDIFT C, GCCACCTT D
 where B.ACCT_CD = isnull(rtrim( '12310' ), B.ACCT_CD )
--  and B.ACQ_DTE between isnull(rtrim( '00000000' ), B.ACQ_DTE) and isnull(rtrim( '99991231' ), B.ACQ_DTE)
  and A.MGTNO = B.MGTNO
--  and A.ASSET_SENTA_DEPT = '22BB'
  and C.VENDOR_CD =* B.VENDOR_CD
  and D.ACCT_CD  = B.ACCT_CD
 group by B.ACCT_CD
  ,D.ACCT_NM
  ,B.ACQ_DTE
  ,substring(B.CONT_NO,1,1) || '-' || rtrim(Str_Replace(substring(B.CONT_NO,2,5),'-','')) || '-' || substring(B.CONT_NO,7,4) || '-' || convert(varchar,convert(int,substring(B.CONT_NO,11,5)))
  ,B.VENDOR_CD
  ,C.VENDOR_NM
  ,B.MGTNO


UPDATE

SELECT VENDOR_CD FROM
--UPDATE
GCFXASDT --SET VENDOR_CD = '19999'
WHERE ACCT_CD = '12310'


SELECT * FROM GEVNDIFT WHERE VENDOR_NM LIKE '서울대%'

