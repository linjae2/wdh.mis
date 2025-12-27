/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GAINSAMV                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GAINSAMV                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'GAINSAMV')
begin
    DROP procedure GAINSAMV
end
go
CREATE VIEW GAINSAMV
( ID, NM, ENG_NM, HANMUN_NM, BRTH, JOBTYPE_CD,
  POSRK_CD, PYSTEP, DUTY_CD1, POS_DTE1, DUTY_CD2,
  POS_DTE2, DUTY_CD3, POS_DTE3, DUTY_CD4, POS_DTE4,
  DUTY_CD5, POS_DTE5, JOB_CD, BRANCH_CD, COST_UNT_CD,
  IN_DTE, RET_DTE, ADDR, ADDR_ZIP, HOUSE_TEL, DEPT_CD,
  INTEL, PAGER_NO, HPHONE_NO, PREV_ID, PTM_WKTM, LICNO,
  REGIT_NO, EMAIL_ADDR, BLN_DP, BLN_DP1, BLN_DP2, BLN_DP3,
  PTR_ACT_YN, CLNC_ACT_YN, GUBUN
)
AS
(
    SELECT
       A.ID            ,
       A.NM            ,
       A.ENG_NM        ,
       A.HANMUN_NM     ,
       A.BRTH          ,
       A.JOBTYPE_CD    ,
       A.POSRK_CD      ,
       A.PYSTEP        ,
       A.DUTY_CD1      ,
       A.POS_DTE1      ,
       A.DUTY_CD2      ,
       A.POS_DTE2      ,
       A.DUTY_CD3    ,
       A.POS_DTE3      ,
       A.DUTY_CD4      ,
       A.POS_DTE4      ,
       A.DUTY_CD5      ,
       A.POS_DTE5      ,
       A.JOB_CD        ,
       A.BRANCH_CD     ,
       A.COST_UNT_CD   ,
       A.IN_DTE        ,
       A.RET_DTE       ,
       A.ADDR          ,
       A.ADDR_ZIP      ,
       A.HOUSE_TEL     ,
       A.DEPT_CD       ,
       A.INTEL         ,
       A.PAGER_NO      ,
       A.HPHONE_NO     ,
       A.PREV_ID       ,
       A.PTM_WKTM      ,
       A.LICNO        ,
  A.REGIT_NO      ,
       A.EMAIL_ADDR    ,
       A.BLN_DP        ,
       A.BLN_DP1       ,
       A.BLN_DP2       ,
       A.BLN_DP3       ,
       A.PTR_ACT_YN    ,
       A.CLNC_ACT_YN   ,
       'M'             "GUBUN"
    FROM GAINSAMT A
    WHERE A.JOBTYPE_CD NOT IN ('91', '95', '96') OR A.JOBTYPE_CD IS NULL --(A.JOBTYPE_CD <> '91' AND A.JOBTYPE_CD <> '95'  AND A.JOBTYPE_CD <> '96' ) OR (A.JOBTYPE_CD IS NULL)

    UNION ALL

    SELECT
        ID,NM,ENG_NM,HANMUN_NM,BRTH,JOBTYPE_CD,POSRK_CD,
    PYSTEP,DUTY_CD1,POS_DTE1,DUTY_CD2,POS_DTE2,DUTY_CD3,POS_DTE3,
        DUTY_CD4,POS_DTE4,DUTY_CD5,POS_DTE5,JOB_CD,BRANCH_CD,COST_UNT_CD,
        IN_DTE,RET_DTE,ADDR,ADDR_ZIP,HOUSE_TEL,DEPT_CD,INTEL,PAGER_NO,
        HPHONE_NO,PREV_ID,PTM_WKTM,LICNO,REGIT_NO,EMAIL_ADDR,BLN_DP,BLN_DP1,
        BLN_DP2,BLN_DP3,PTR_ACT_YN,CLNC_ACT_YN, 'B' "GUBUN"
    FROM GAINSAMT WHERE JOBTYPE_CD IN ('91','95','96')

    UNION ALL

    SELECT
        ID,NM,ENG_NM,HANMUN_NM,BRTH,JOBTYPE_CD,NULL,NULL,NULL,NULL,
        NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,COST_UNT_CD,IN_DTE,
        RET_DTE,ADDR,ADDR_ZIP,HOUSE_TEL,DEPT_CD,INTEL,PAGER_NO,HPHONE_NO,NULL,
        0,LICNO,REGIT_NO,EMAIL_ADDR,BLN_DP,BLN_DP1,BLN_DP2,BLN_DP3,PTR_ACT_YN,
        CLNC_ACT_YN, 'B' "GUBUN"
    FROM GAINSABT
)

