/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GAINSAMT_FAMILLY                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 30 2006 10:16AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GAINSAMT_FAMILLY                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'GAINSAMT_FAMILLY')
begin
    DROP procedure GAINSAMT_FAMILLY
end
go
CREATE VIEW GAINSAMT_FAMILLY
( GUBN,ID,NM,OWNER_SSN,IN_DTE,RET_DTE,DEPT_CD,DEPT_NAME,FAMLY_NM,SSN ,CAREINS_NO,FAMLY_CD,CODNAME
)
AS
(
  SELECT GG.GUBN, GG.ID, GG.NM, GG.OWNER_SSN, GG.IN_DTE, GG.RET_DTE, GG.DEPT_CD, GG.DEPT_NAME, GG.FAMLY_NM, GG.SSN, GG.CAREINS_NO, GG.FAMLY_CD, GG.CODNAME
    FROM (
     SELECT 'SNUDH' GUBN, A.ID,A.NM,A.SSN OWNER_SSN, IN_DTE,A.RET_DTE,A.DEPT_CD,DEPT_NAME,A.NM FAMLY_NM,A.SSN AS SSN,C.CAREINS_NO,'01' FAMLY_CD,'본인' CODNAME
       FROM mis.dbo.GAINSAMT A, mis.dbo.GBSALBCT C,mis.dbo.GAINSAMT_VIEW D
       WHERE A.ID = D.ID
       AND   A.JOBTYPE_CD <> '61'
       AND   A.ID = D.ID
       AND   A.ID *= C.ID
       --and A.ID = 'R0119'
     UNION
     SELECT 'SNUDH' GUBN, A.ID,A.NM,A.SSN OWNER_SSN, IN_DTE,A.RET_DTE,A.DEPT_CD,DEPT_NAME,A.NM FAMLY_NM,A.SSN AS SSN,C.CAREINS_NO,'01' FAMLY_CD,'본인' CODNAME
       FROM mis.dbo.GAINSAMT A, mis.dbo.GBSALBCT C,mis.dbo.GAINSAMT_VIEW D
       WHERE A.ID = D.ID
       AND   A.JOBTYPE_CD = '61'
       AND   A.ID = D.ID
       AND   A.ID *= C.ID
       AND DATEDIFF(mm,CONVERT(DATE,IN_DTE),GETDATE()) >= 3
     UNION
     SELECT 'SNUDH' GUBN, A.ID,A.NM,A.SSN OWNER_SSN, IN_DTE,A.RET_DTE,A.DEPT_CD,DEPT_NAME,B.FAMLY_NM,B.SSN AS SSN,C.CAREINS_NO,B.FAMLY_CD,CODNAME
 FROM mis.dbo.GAINSAMT A, mis.dbo.GAFAMLYT B, mis.dbo.GBSALBCT C,mis.dbo.GAINSAMT_VIEW D,
     (SELECT CCD,   CODNAME FROM CCCODEST  WHERE CODEGUBN = '012' AND YN IN ('Y', 'y') ) F
       WHERE A.ID = B.ID
       AND   A.JOBTYPE_CD <> '61'
       AND  A.ID = D.ID
       AND   A.ID *= C.ID
       AND   B.FAMLY_CD = F.CCD
     UNION ALL
     SELECT 'SNUDH' GUBN, A.ID,A.NM,A.SSN OWNER_SSN, IN_DTE,A.RET_DTE,A.DEPT_CD,DEPT_NAME,B.FAMLY_NM,B.SSN AS SSN,C.CAREINS_NO,B.FAMLY_CD,CODNAME
       FROM mis.dbo.GAINSAMT A, mis.dbo.GAFAMLYT B, mis.dbo.GBSALBCT C,mis.dbo.GAINSAMT_VIEW D,
     (SELECT CCD,   CODNAME FROM CCCODEST  WHERE CODEGUBN = '012' AND YN IN ('Y', 'y') ) F
       WHERE A.ID = B.ID
         AND A.JOBTYPE_CD = '61'
         AND A.ID = D.ID
         AND A.ID *= C.ID
         AND B.FAMLY_CD = F.CCD
         AND DATEDIFF(mm,CONVERT(DATE,IN_DTE),GETDATE()) >= 3
     UNION
     SELECT 'SNUDH' GUBN, A.ID,A.NM,A.SSN OWNER_SSN,IN_DTE,A.RET_DTE,A.DEPT_CD,DEPT_NAME,B.NM AS FAMLY_NM,B.SSN  AS SSN,C.CAREINS_NO,EMP_REL,CODNAME
     FROM mis.dbo.GAINSAMT A, mis.dbo.GBGAMFMT B,mis.dbo.GBSALBCT C,mis.dbo.GAINSAMT_VIEW D,
     (SELECT CCD,   CODNAME FROM CCCODEST  WHERE CODEGUBN = '012' AND YN IN ('Y', 'y') ) F
     WHERE A.ID = B.ID
     AND   A.JOBTYPE_CD <> '61'
     AND   A.ID = D.ID
     AND   A.ID *= C.ID
     AND   EMP_REL = F.CCD
     UNION ALL
     SELECT 'SNUDH' GUBN, A.ID,A.NM,A.SSN OWNER_SSN,IN_DTE,A.RET_DTE,A.DEPT_CD,DEPT_NAME,B.NM AS FAMLY_NM,B.SSN  AS SSN,C.CAREINS_NO,EMP_REL,CODNAME
     FROM mis.dbo.GAINSAMT A, mis.dbo.GBGAMFMT B,mis.dbo.GBSALBCT C,mis.dbo.GAINSAMT_VIEW D,
     (SELECT CCD,   CODNAME FROM CCCODEST  WHERE CODEGUBN = '012' AND YN IN ('Y', 'y') ) F
     WHERE A.ID = B.ID
     AND   A.JOBTYPE_CD = '61'
 AND   A.ID = D.ID
     AND   A.ID *= C.ID
     AND   EMP_REL = F.CCD
     AND   DATEDIFF(mm,CONVERT(DATE,IN_DTE),GETDATE()) >= 3
     UNION ALL
     SELECT 'SSNUDH' GUBN, A.ID,A.NM,A.SSN OWNER_SSN,IN_DTE,A.RET_DTE,A.DEPT_CD,'' DEPT_NAME,B.NM AS FAMLY_NM,B.SSN  AS SSN,A.CAREINS_NO,EMP_REL,CODNAME
     FROM mis.dbo.GAINSABT A, mis.dbo.GBGAMFMT B,
     (SELECT CCD,   CODNAME FROM CCCODEST  WHERE CODEGUBN = '012' AND YN IN ('Y', 'y') ) F
     WHERE A.ID = B.ID
     AND   EMP_REL = F.CCD
     AND A.ID LIKE 'S%'
     UNION
     SELECT GUBN,ID,NM,SSN OWNER_SSN,IN_DTE,RET_DTE,A.DEPT_CD, B.DEPT_NAME DEPT_NAME,NM FAMLY_NM,SSN SSN,CAREINS_NO CAREINS_NO,'01' EMP_REL,'본인' CODNAME
         FROM mis.dbo.GAINSAMT_OTHER A,DEPT_SNU B
         WHERE  A.DEPT_CD *= B.DEPT_CD
     UNION
     SELECT A.GUBN,A.ID,A.NM,A.SSN OWNER_SSN,IN_DTE,A.RET_DTE,A.DEPT_CD,D.DEPT_NAME DEPT_NAME,B.NM FAMLY_NM,B.SSN AS SSN,A.CAREINS_NO,EMP_REL,CODNAME
     FROM mis.dbo.GAINSAMT_OTHER A,mis.dbo.GBGAMFMT_OTHER  B,DEPT_SNU D,
     (SELECT CCD,   CODNAME FROM CCCODEST  WHERE CODEGUBN = '012' AND YN IN ('Y', 'y') ) F
     WHERE A.ID *= B.ID
       AND A.GUBN *= B.GUBN
       AND EMP_REL *= F.CCD
       AND A.DEPT_CD *= D.DEPT_CD
  ) GG
--     ORDER BY GG.ID,GG.FAMLY_CD
)




