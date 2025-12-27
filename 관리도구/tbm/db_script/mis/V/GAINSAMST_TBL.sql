/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GAINSAMST_TBL                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GAINSAMST_TBL                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'GAINSAMST_TBL')
begin
    DROP procedure GAINSAMST_TBL
end
go
CREATE VIEW GAINSAMST_TBL (
   ID,NM,SSN,BRTH,HANMUN_NM,
   JOBTYPE_CD,JOBTYPE_NAME,POSRK_CD,
   POSRK_NAME,JOB_CD,JOB_NAME,DEPT_CD,DEPT_NAME,COST_UNT_CD,ZIPCODE,ZIPNAME ) AS
(
SELECT ID,NM,SSN,BRTH,HANMUN_NM,
A.JOBTYPE_CD JOBTYPE_CD,/*현재직종코드*/
B.CODNAME JOBTYPE_NAME,
A.POSRK_CD POSRK_CD,/*현재직급코드*/
D.CODNAME POSRK_NAME,
A.JOB_CD JOB_CD,/*현재직무코드*/
C.CODNAME JOB_NAME,
A.DEPT_CD DEPT_CD,  /*부서코드*/
E.DEPT_NM DEPT_NAME,
A.COST_UNT_CD COST_UNT_CD,
A.ADDR_ZIP  ZIPCODE,
F.ZIPNM     ZIPNAME
FROM GAINSAMT A,
(/* 직종*/
SELECT DISTINCT
        CCD,    /*Y*/   /*공통코드*/
        CODNAME
FROM CCCODEST
WHERE CODEGUBN = '005'
AND YN IN ('Y', 'y') ) B,
(
/* 직무*/
SELECT
        CCD,    /*Y*/   /*공통코드*/
        CODEGUBN,   /*Y*/   /*공통코드구분*//*공통코드명칭*/
        CODNAME,
        ETC,
      ISNULL(SORT,0) SORT,
        YN
FROM CCCODEST
WHERE CODEGUBN = '009'
AND YN IN ('Y', 'y') ) C,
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
SELECT DISTINCT DEPT_CD,DEPT_NM
FROM CCDEPART ) E,
(
SELECT ZIPCODE,ZIPNM FROM GAZIPNOT
) F

WHERE A.JOBTYPE_CD *= B.CCD
AND A.JOB_CD *= C.CCD
AND A.POSRK_CD *= D.CCD
AND RTRIM(A.DEPT_CD) *= RTRIM(E.DEPT_CD)
AND RTRIM(A.ADDR_ZIP) *= RTRIM(F.ZIPCODE)
)

