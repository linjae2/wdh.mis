/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium160_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006  1:17PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium160_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium160_01')
begin
    DROP procedure sp_apium160_01
end
go

create procedure sp_apium160_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    select e.roomno,
           a.patno,
           b.patname,
           a.admdate,
           a.rcpdate,
           a.rcptype as rcptype,
    (case a.rcptype
                when '1' then '외래정산금'
                when '2' then '보증금'
                when '3' then '중간납'
                when '4' then '가퇴원금'
                         else a.rcptype
           end) as rcptynm,
           a.pattype,
           d.pattypnm,
           a.typecd,
           a.meddept,
           c.deptname,
           a.rcpid,
           e.ipgubn,
           0 as totamt0,
           0 as reqamt,
           0 as uniamt,
           0 as inownamt,
           0 as spcamt,
           0 as ownamt,
           sum(isnull(a.rcpamt,0) + isnull(a.cardamt1,0)) as etcamt,
           sum(isnull(a.rcpamt,0) + isnull(a.cardamt1,0)) as totamt,
--           sum(isnull(a.warranty,0)) as warranty,
        sum(isnull(a.warranty,0) + isnull(a.midamt,0)) as warranty,
           sum(isnull(a.rcpamt,0)) as rcpamt,
           sum(isnull(a.cardamt1, 0)) as cardamt1,
           sum(isnull(a.rcpamt,0) + isnull(a.cardamt1,0)) as totamt2,
           0 asmisuamt
--           ,sum(isnull(a.rcpamt,0) + isnull(a.cardamt1,0)) - sum(isnull(a.rcpamt,0) + isnull(a.cardamt1,0)) as misuamt2
      from acicasht a, appatbat b, codeptmt c, catypemt d, apiplist e
     where a.hosptype = 'S0'
       and a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and a.rcptype in ('1','2','3','4')
       and b.patno = a.patno
       and c.meddept = a.meddept
       and c.hosptype = 'S0'
       and d.pattype = a.pattype
 and left(a.patno,3) <> '009'
       and e.patno = a.patno
       and e.admdate = a.admdate
     group by e.roomno,             a.patno     ,             b.patname   ,             a.admdate   ,             a.rcpdate   ,
              a.rcptype,     a.pattype   ,             d.pattypnm  ,             a.typecd    ,             a.meddept   ,
              c.deptname  ,         a.rcpid     ,             e.ipgubn

    union  all

    select e.roomno,
           a.patno     ,
           b.patname   ,
           a.admdate   ,
           a.rcpdate   ,
           a.rcptype as rcptype,
          max(case when isnull(a.changecd,'0') = '4' then '미수수납' else
          (case a.rcptype
                when '2' then '외래정산금'
  when '2' then '보증금'
                when '3' then '중간납'
                when '4' then '가퇴원금'
                when '5' then '퇴원금'
                when '6' then '환불금'
                         else a.rcptype
           end) end) as rcptynm,
           a.pattype   ,
           d.pattypnm  ,
           a.typecd    ,
           a.meddept   ,
           c.deptname  ,
           a.rcpid     ,
           e.ipgubn    ,
           sum(isnull(a.totamt,0)) as totamt0,
           sum(isnull(a.reqamt,0)) as reqamt,
           sum(isnull(a.uniamt,0)) as uniamt,
           sum(isnull(a.inownamt,0)) as inownamt,
           sum(isnull(a.spcamt,0)) as spcamt,
           sum(isnull(a.ownamt,0)) as ownamt,
           0 as etcamt,
   sum(isnull(a.uniamt,0) + isnull(a.inownamt,0) + isnull(a.spcamt,0)) as totamt,
--           sum(isnull(a.warranty,0)) as warranty,
           sum(isnull(a.warranty,0) + isnull(a.midamt,0) + isnull(a.oadjust,0)) as warranty,
           sum(isnull(a.rcpamt,0)) as rcpamt,
           sum(isnull(a.cardamt1,0)) as cardamt1,
           sum(isnull(a.rcpamt,0) + isnull(cardamt1,0)) as totamt2,
           sum(case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end) as misuamt--           ,sum(isnull(a.uniamt,0) + isnull(a.inownamt,0) + isnull(a.spcamt,0)) - sum(isnull(a.rcpamt,0) + isnull(cardamt1,0) + isnull(a.midamt,0) + isnull(a.warranty,0) + isnull(a.dcamt,0) + isnull(a.spdcbase,0
) + isnull(a.spdcamt,0) + isnull(a.oadjust,0)) as misuamt2
      from acippayt a,
           appatbat b,
           codeptmt c,
           catypemt d,
           apiplist e
     where a.hosptype = 'S0'
       and a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and a.patno = b.patno
       and a.rcptype <> '4'
--       and isnull(a.changecd,'0') <> '4'
       and c.meddept = a.meddept
       and c.hosptype = 'S0'
       and d.pattype = a.pattype
       and left(a.patno,3) <> '009'
       and e.patno = a.patno
       and e.admdate = a.admdate
     group by e.roomno,             a.patno     ,             b.patname   ,             a.admdate   ,             a.rcpdate   ,
              a.rcptype,           a.pattype   ,             d.pattypnm  ,             a.typecd    ,             a.meddept   ,
              c.deptname  ,         a.rcpid     ,             e.ipgubn
     order by 11, 9, 6, 1, 2



end

