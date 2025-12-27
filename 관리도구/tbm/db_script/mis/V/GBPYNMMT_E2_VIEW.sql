/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GBPYNMMT_E2_VIEW                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GBPYNMMT_E2_VIEW                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'GBPYNMMT_E2_VIEW')
begin
    DROP procedure GBPYNMMT_E2_VIEW
end
go
CREATE VIEW GBPYNMMT_E2_VIEW (
   ITM_LAR_CD,ITM_SMA_CD,ITM_MN,ITM_OLDMN,ITM_NM,EDIT_DT,EDIT_ID,NUM ) AS
( SELECT ITM_LAR_CD,ITM_SMA_CD,ITM_MN,ITM_OLDMN,ITM_NM,EDIT_DT,EDIT_ID ,CONVERT(INT,SUBSTRING(ITM_NM,5,2))
  FROM GBPYNMMT
WHERE ITM_LAR_CD = 'E2' )

