/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : v_mdexamt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 23 2006  5:12PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : v_mdexamt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'v_mdexamt')
begin
    DROP procedure v_mdexamt
end
go

create view v_mdexamt as
select patno,meddate,meddept,orddate,ordseqno,sugacode,sugagrp,ordtype,rcptype,rcpdate,acptdate,'O' gubun,outyn,null dcgb,null dcdate
from mdoexamt   union all
select patno,admdate,meddept,orddate,ordseqno,sugacode,sugagrp,ordtype,rcptype,execdate,acptdate ,'I' gubun,outyn,dcgb,dcdate
from mdiexamt

