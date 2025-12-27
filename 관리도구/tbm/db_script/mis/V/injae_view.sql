/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : injae_view                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul 10 2006  8:05PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : injae_view                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'injae_view')
begin
    DROP procedure injae_view
end
go
create view injae_view as
select ASSET_CLS, MTR_CD, MTR_SUBCD, sum(PRC * QTY) / sum(QTY) as PRC, PUTIN_DTE
from GEMDPICT a , GEMDPIDT b
where a.PUTIN_CLS = b.PUTIN_CLS
and a.DEPT_CD = b.DEPT_CD
and a.YR = b.YR
and a.SEQ = b.SEQ
group by ASSET_CLS, MTR_CD, MTR_SUBCD, PUTIN_DTE
