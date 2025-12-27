/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium814_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006  1:25PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium814_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium814_01')
begin
    DROP procedure sp_apium814_01
end
go

create procedure sp_apium814_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null,
  @meddept varchar(5) = null
)
as
begin
    /* 퇴원 대장 */

    select a.patno, b.patname, d.pattypnm, e.pattype,
           c.deptname, a.roomno,
           convert(char(10),a.admdate, 111) admdate,
           convert(char(10),a.dschdate,111) dschdate,
           sum(isnull(e.totamt,0)) totamt,
           sum(isnull(e.reqamt,0)) reqamt,
           sum(isnull(e.uniamt,0)) uniamt,
           sum(isnull(e.ownamt,0)) ownamt,
           sum(isnull(e.rcpamt,0)) rcpamt,
           sum(isnull(e.cardamt1,0)) cardamt,
           sum(isnull(e.midamt,0)) preamt,
           0 predschamt,
           sum(isnull(e.dcamt, 0) + isnull(e.spdcamt,0) + isnull(e.spcmdcamt,0)) dcamt,
           sum(isnull(e.misuamt,0) + isnull(e.spcmisuamt,0) + isnull(e.spcmmisuamt,0)) misuamt,
           e.unioncd,
           convert(varchar(30),null) as unionnm
      into #apium814_01
      from apiplist a, appatbat b, codeptmt c, catypemt d, acippayt e
     where a.hosptype = 'S0'
       and a.dschgubn is not null
       and isnull(a.rejtyn, 'N') = 'N'
       and a.patno = b.patno
       and e.meddept = c.meddept
       and e.pattype = d.pattype
       and a.patno = e.patno
       and a.admdate = e.admdate
       and left(a.patno,3) <> '009'
       and a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
       and a.meddept = isnull(rtrim(@meddept), a.meddept)
       and a.dschdate >= @fromdate || ' 00:00:00'       and a.dschdate <= @todate   || ' 23:59:59' -- 퇴원일자.
       --and e.rcpdate >= @fromdate || ' 00:00:00' and e.rcpdate <= @todate   || ' 23:59:59' -- 수납일자.
       and e.rcptype in ('5','6')
     group by a.patno, b.patname, d.pattypnm, e.pattype, c.deptname,
              a.roomno, a.admdate, a.dschdate, a.dschgubn, e.unioncd



    insert into #apium814_01
    select a.patno, b.patname, d.pattypnm, e.pattype,
           c.deptname, a.roomno,
           convert(char(10), a.admdate, 111) admdate,
           convert(char(10), a.dschdate, 111) dschdate,
           0 totamt,
           0 reqamt,
           0 uniamt,
           0 ownamt,
           0 rcpamt,
           sum(isnull(e.cardamt1,0)) cardamt,
           0 preamt,
           sum(e.rcpamt)+sum(e.cardamt1) predschamt,
           0 dcamt,
           0 misuamt,
           e.unioncd,
           convert(varchar(30),null) as unionnm
      from apiplist a, appatbat b, codeptmt c, catypemt d, acippayt e
     where a.hosptype = 'S0'
       and a.dschgubn is not null
       and isnull(a.rejtyn, 'N') = 'N'
       and isnull(e.rejtyn, 'N') = 'N'
       and a.patno = b.patno
       and e.meddept = c.meddept
       and e.pattype = d.pattype
       and a.patno =e.patno
       and a.admdate = e.admdate
       and a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
       and a.meddept = isnull(rtrim(@meddept), a.meddept)
       and a.dschdate >= @fromdate || ' 00:00:00'       and a.dschdate <= @todate   || ' 23:59:59' -- 퇴원일자.
       --and e.rcpdate >= @fromdate || ' 00:00:00'       and e.rcpdate <= @todate   || ' 23:59:59' -- 수납일자.
       and left(a.patno,3) <> '009'
       and e.rcptype in ('4')
     group by a.patno, b.patname, d.pattypnm, e.pattype, c.deptname,
              a.roomno, a.admdate, a.dschdate, a.dschgubn, e.unioncd



    -- 산재 , 산재(100%)
    update #apium814_01
       set unionnm = (select m.corpname
                        from apdcorpt m
                       where m.corpcode = #apium814_01.unioncd)
     where #apium814_01.pattype in ('31','32')



    update #apium814_01
       set unionnm = (select m.custnm
                        from cageyakt m
                       where m.custcd = #apium814_01.unioncd)
where #apium814_01.pattype in ('41')



    update #apium814_01
       set unionnm = ' '
     where #apium814_01.pattype in ('51','52','53','54')



    update #apium814_01
       set unionnm = (select m.unionnm
                        from caunitmt m
                       where m.unioncd = #apium814_01.unioncd)
     where #apium814_01.pattype not in ('31','32','41','51','52','53','54')



    select #apium814_01.patno, #apium814_01.patname, #apium814_01.pattypnm, #apium814_01.pattype,#apium814_01.deptname, #apium814_01.roomno, #apium814_01.admdate, #apium814_01.dschdate, #apium814_01.totamt, #apium814_01.reqamt, #apium814_01.uniamt, #apium814_01.ownamt, #apium814_01.rcpamt, #apium814_01.cardamt, #apium814_01.preamt, #apium814_01.preds
chamt, #apium814_01.dcamt, #apium814_01.misuamt, #apium814_01.unioncd, #apium814_01.unionnm
      from #apium814_01
     order by deptname, pattype, patno



end

