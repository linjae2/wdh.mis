/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_cousermt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 15 2006 10:11AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_cousermt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_cousermt')
begin
    DROP procedure vw_cousermt
end
go    create view vw_cousermt(userid, hname, groupw, gsort)
    as
        select userid as userid,
               case when u.groupw = 'WO' or u.userid = 'D4606' then u.hname else '선진료' end as hname,
               case when u.userid = 'D4606' then'WO' else isnull(groupw,'**') end as groupw,
               case when u.groupw = 'WO' then 1 else 2 end as gsort
          from cousermt u

