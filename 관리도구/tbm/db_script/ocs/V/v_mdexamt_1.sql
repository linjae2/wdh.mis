/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : v_mdexamt_1                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr  4 2006  9:52PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : v_mdexamt_1                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'v_mdexamt_1')
begin
    DROP procedure v_mdexamt_1
end
gocreate view v_mdexamt_1 as
select patno,meddate,meddept,orddate,ordseqno,sugacode,sugagrp,ordtype,rcptype,rcpdate,acptdate,'O' gubun from mdoexamt

