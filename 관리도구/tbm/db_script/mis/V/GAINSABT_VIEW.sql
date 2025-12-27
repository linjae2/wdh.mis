/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GAINSABT_VIEW                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul 18 2006  5:42PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GAINSABT_VIEW                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'GAINSABT_VIEW')
begin
    DROP procedure GAINSABT_VIEW
end
go
CREATE VIEW GAINSABT_VIEW (
   ID,NM,SSN,ENG_NM,HANMUN_NM,
   JOBTYPE_CD,JOBTYPE_NAME,POSRK_CD,
   POSRK_NAME,DEPT_CD,DEPT_NAME,COST_UNT_CD,ZIPCODE,ZIPNAME ) AS
(
SELECT ID,NM,SSN,ENG_NM,HANMUN_NM,
A.JOBTYPE_CD JOBTYPE_CD,/*현재직종코드*/
B.CODNAME JOBTYPE_NAME,
A.POSRK_CD POSRK_CD,/*현재직급코드*/
D.CODNAME POSRK_NAME,
A.DEPT_CD DEPT_CD,  /*부서코드*/
E.CODNAME DEPT_NAME,
A.COST_UNT_CD COST_UNT_CD,
A.ADDR_ZIP  ZIPCODE,
F.ZIPNM     ZIPNAME
FROM GAINSABT A,
(/* 직종*/
SELECT
        CCD,    /*Y*/   /*공통코드*/
        CODEGUBN,   /*Y*/   /*공통코드구분*//*공통코드명칭*/
        CODNAME,
        ETC,
      ISNULL(SORT,0) SORT,
        YN
FROM CCCODEST
WHERE CODEGUBN = '005'
AND YN IN ('Y', 'y') ) B,
(/* 직급*/
SELECT
CCD,    /*Y*/   /*공통코드*/
        CODEGUBN,   /*Y*/   /*공통코드구분*//*공통코드명칭*/
        CODNAME,
        ETC,
      ISNULL(SORT,0) SORT,
        YN
FROM CCCODEST
WHERE CODEGUBN = '007'
AND YN IN ('Y', 'y')  ) D,
(
SELECT
 DEPT_CD CCD, /* 부서코드 */
 DEPT_NM CODNAME
FROM CCDEPART
 ) E,
(
SELECT ZIPCODE,ZIPNM FROM GAZIPNOT
) F

WHERE A.JOBTYPE_CD *= B.CCD
AND A.POSRK_CD *= D.CCD
AND RTRIM(A.DEPT_CD) *= RTRIM(E.CCD)
AND RTRIM(A.ADDR_ZIP) *= RTRIM(F.ZIPCODE)
)

