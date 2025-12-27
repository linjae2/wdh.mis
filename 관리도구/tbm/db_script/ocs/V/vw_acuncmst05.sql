/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acuncmst05                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 20 2006 12:11PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acuncmst05                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acuncmst05')
begin
    DROP procedure vw_acuncmst05
end
gocreate view vw_acuncmst05 as

select a.patno,
       sum(isnull(a.misuamt, 0) + isnull(a.spcmisuamt, 0) + isnull(a.spcmmisuamt, 0)
                - isnull(a.rcpamt, 0) - isnull(a.cardamt1, 0) + isnull(b.rcpamt, 0) ) as misujanamt
from acuncmst a,
    (select patno, meddate, mgrseqno, sum(rcpamt) as rcpamt
      from acuncamt
      where rcpdate >= '2006/06/01 00:00:00'
      and meddate <= '2006/03/17 23:59:59'
      group by patno, meddate, mgrseqno) b
where a.uncdate <= '2006/03/17 23:59:59'
and a.meddate >= '2002/12/31 23:59:59'
and a.owflag = 'O'
and isnull(a.rejtyn, 'N') <> 'Y'
and a.mgrseqno *= b.mgrseqno
group by a.patno
having sum(isnull(a.misuamt, 0) + isnull(a.spcmisuamt, 0) + isnull(a.spcmmisuamt, 0)
                - isnull(a.rcpamt, 0) - isnull(a.cardamt1, 0) +  isnull(b.rcpamt, 0) ) > 0


