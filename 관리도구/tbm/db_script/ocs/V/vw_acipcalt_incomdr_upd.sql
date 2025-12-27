/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acipcalt_incomdr_upd                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acipcalt_incomdr_upd                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acipcalt_incomdr_upd')
begin
    DROP procedure vw_acipcalt_incomdr_upd
end
gocreate view vw_acipcalt_incomdr_upd(patno, admdate, incomdr1, incomdr2, caldate)
as
 select a.patno, a.admdate, a.incomdr, c.userid, a.caldate
   from acipcalt a, cousermt b, cousermt c
  where b.userid = isnull(a.orderid, a.chadr)
    and c.userid = case b.groupw
                     when 'DO' then case b.userid
                                      when '991102Z' then a.chadr
                                      when '0500500' then a.chadr
                                      else b.userid
                                   end
                     else a.chadr
                   end

