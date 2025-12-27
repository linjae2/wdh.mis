/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GESSSNMT_VIEW                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan  5 2007  9:37AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GESSSNMT_VIEW                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'GESSSNMT_VIEW')
begin
    DROP procedure GESSSNMT_VIEW
end
go
CREATE VIEW GESSSNMT_VIEW
( SLP_CLS,DEPT_CD,YR,SEQ
)
AS
(
  SELECT SLP_CLS,DEPT_CD,YR,MAX(SEQ) SEQ FROM (
    SELECT TOUT_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEMDPOCT
    GROUP BY TOUT_CLS,DEPT_CD,YR
    UNION ALL
    select BUY_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEBRCMST
    GROUP BY BUY_CLS,DEPT_CD,YR
    UNION ALL
    select BUY_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEBRCMOT
    GROUP BY BUY_CLS ,DEPT_CD,YR
    UNION ALL
    SELECT SLP_CLS, DEPT_CD, YR, SEQ FROM GESSSNMT
  WHERE SLP_CLS = 'K'
    UNION ALL
    select CONT_SEND_CD SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GECDCMNT
    GROUP BY CONT_SEND_CD,DEPT_CD,YR
    UNION ALL
    select BUY_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEBRDEST
    GROUP BY BUY_CLS,DEPT_CD,YR
    UNION ALL
    select PUTIN_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEUSDICT
    GROUP BY PUTIN_CLS,DEPT_CD,YR
    UNION ALL
    select TOUT_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEUSDOCT
    GROUP BY TOUT_CLS,DEPT_CD,YR
    UNION ALL
select PUTIN_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEMDPICT
    GROUP BY PUTIN_CLS,DEPT_CD,YR
    UNION ALL
    select CNSLT_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GECNSTCT
    GROUP BY CNSLT_CLS,DEPT_CD,YR
    UNION ALL
    select DMD_CLS  SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEREQDET
    GROUP BY DMD_CLS ,DEPT_CD,YR
    UNION ALL
    SELECT CLS,DEPT,YEAR,MAX(SEQ) FROM (
    select SUBSTRING(ACPTNO,1,1) CLS,RTRIM(STR_REPLACE(SUBSTRING(ACPTNO,2,5),'-','')) DEPT,SUBSTRING(ACPTNO,7,4) YEAR,CONVERT(INT,SUBSTRING(ACPTNO,11,5)) SEQ from GEBRCMST
    WHERE ACPTNO LIKE 'L%') AA
    GROUP BY CLS,DEPT,YEAR
    UNION ALL
    select PRC_CONT_CLS SLP_CLS,DEPT_CD,YR,MAX(SEQ)SEQ from GEUNCNCT
    GROUP BY PRC_CONT_CLS,DEPT_CD,YR ) GG
  GROUP BY SLP_CLS,DEPT_CD,YR

)


