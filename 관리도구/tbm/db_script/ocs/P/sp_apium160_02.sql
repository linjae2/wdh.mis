/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium160_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006  1:19PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium160_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium160_02')
begin
    DROP procedure sp_apium160_02
end
go

create procedure sp_apium160_02(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin
   /* 외래 진료비 수납일보 */

   select  a.patno, b.patname, a.pattype, d.pattypnm, e.admdate, e.dschdate,
           0 as totamt,
           0 as ownamt,
           0 as inownamt,
           0 as reqamt,
           0 as uniamt,
           0 as spcamt,
           0 as misuamt,
           0 as dcamt,
           sum(case when isnull(a.rcptype,'0') = '1' then a.rcpamt + a.cardamt1 else 0 end) as oadjust,
           sum(case when isnull(a.rcptype,'0') = '2' then a.rcpamt + a.cardamt1 else 0 end) as warranty,
           sum(case when isnull(a.rcptype,'0') in ('3','4') then a.rcpamt + a.cardamt1 else 0 end) as midamt,
           sum(isnull(a.rcpamt,0) + isnull(cardamt1,0)) as rcpamt,
           sum(isnull(a.rcpamt,0)) as cashamt,
           sum(isnull(a.cardamt1,0)) as cardamt1,
           0 as misuipamt,
           0 as pre_warranty,
           0 as pre_midamt,
           0 as pre_oadjust
      from acicasht a, appatbat b, catypemt d, apiplist e
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and a.rcptype in ('1','2','3','4')
       and left(a.patno,3) <> '009'
       and b.patno = a.patno
       and e.patno = a.patno
       and e.admdate = a.admdate
       and d.pattype = a.pattype
     group by a.patno, b.patname, a.pattype, d.pattypnm, e.admdate, e.dschdate

     union  all

    select a.patno, b.patname, a.pattype,d.pattypnm, e.admdate, e.dschdate,
           sum(isnull(a.totamt,0)) as totamt,
           sum(isnull(a.ownamt,0)) as ownamt,
           sum(isnull(a.inownamt,0)) as inownamt,
           sum(isnull(a.reqamt,0)) as reqamt,
           sum(isnull(a.uniamt,0)) as uniamt,
           sum(isnull(a.spcamt,0)) as spcamt,
           sum( case when isnull(a.changecd,'0') <> '4' then
                     isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)
                     else 0 end
           ) as misuamt,
           sum(isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as dcamt,
           0 as oadjust,
           0 as warranty,
           0 as middamt,
           sum(isnull(a.rcpamt,0) + isnull(cardamt1,0)) asrcpamt,
           sum(isnull(a.rcpamt,0)) as cashamt,
           sum(isnull(a.cardamt1,0)) as cardamt1,
           sum(case when isnull(a.changecd,'0') = '4' then a.rcpamt + a.cardamt1 else 0 end) as misuipamt,
           sum(isnull(a.warranty,0)) as pre_warranty,
           sum(isnull(a.midamt,0)) as pre_midamt,
           sum(isnull(a.oadjust,0)) as pre_oadjust
      from acippayt a, appatbat b, catypemt d, apiplist e
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and left(a.patno,3) <> '009'
       and a.patno = b.patno
       and e.patno = a.patno
       and e.admdate = a.admdate
       and d.pattype = a.pattype
     group by a.patno, b.patname, a.pattype, d.pattypnm, e.admdate, e.dschdate
     order by 3, 1

end

