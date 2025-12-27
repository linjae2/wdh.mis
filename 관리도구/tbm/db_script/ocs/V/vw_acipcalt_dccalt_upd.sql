/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acipcalt_dccalt_upd                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acipcalt_dccalt_upd                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acipcalt_dccalt_upd')
begin
    DROP procedure vw_acipcalt_dccalt_upd
end
gocreate VIEW vw_acipcalt_dccalt_upd (patno,admdate,execdate,pattype,typecd,accucd,sugacode,instype,addamt,spcprice,spcmamt,dcamt,forcespc,spcmdcamt) ASselect a.patno,   a.admdate,  a.execdate, a.pattype, a.typecd,   a.accucd, a.sugacode,  a.instype, a.addamt, a.spcprice, a.spcmamt, a.dcamt, a.forcespc, a.spcmdcamt
  from acipcalt a, apiplist c
 where isnull(c.rejtyn,'N')='N'
   and c.patno = a.patno
   and c.admdate = a.admdate
   and isnull(a.rejtyn, 'N') = 'N'

