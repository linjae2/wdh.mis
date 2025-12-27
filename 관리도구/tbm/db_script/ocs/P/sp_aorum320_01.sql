/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum320_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:11PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum320_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum320_01')
begin
    DROP procedure sp_aorum320_01
end
go

create procedure sp_aorum320_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null,
  @meddept varchar(5) = null
)
as
begin

    /*   외래 - 월간 수요 야간진료 실적  */


    select a.meddept,
          c.deptname,
          a.meddr,
          b.hname,
          sum(case a.fstmedty when '0' then 1 else 0 end) fstmedty1,
          sum(case a.fstmedty when '1' then 1 else 0 end) fstmedty2,
          sum(case a.fstmedty when '2' then 1 else 0 end) fstmedty3,
        sum(d.totamt) totamt,
          sum(d.rcpamt) rcpamt
     into #aorum320_01
     from apoejubt a, cousermt b, codeptmt c, vw_cousermt u,
        ( select meddr, patno, rcpdate, totamt, rcpamt, rcphmm, meddate, rcpid, misucd
            from acoepayt
           where rcpdate >= @fromdate || ' 00:00:00'
             and rcpdate <= @todate   || ' 23:59:59'
             and rcphmm >= '18:00:00'
             and datepart(weekday, rcpdate) = 4) d
    where convert(char(8), a.meddate, 108) >= '18:00:00'
      and a.meddate >= @fromdate || ' 00:00:00'
      and a.meddate <= @todate   || ' 23:59:59'
      and datepart(weekday, a.meddate) = 4
      and isnull(a.rejtyn,'N') = 'N'
      and a.meddr = b.userid
      and d.rcpid = u.userid
  and (u.groupw = 'WO' or d.misucd = '10')
      and left(a.patno,3) <> '009'
      and a.meddept = c.meddept
      and a.patno = d.patno
      and a.meddate = d.meddate
    group by a.meddept,c.deptname, a.meddr, b.hname


    select (m.fstmedty1 + m.fstmedty2 + m.fstmedty3) as fstmedysum, m.meddept, m.deptname, m.meddr, m.hname, m.fstmedty1, m.fstmedty2, m.fstmedty3, m.totamt, m.rcpamt
      from #aorum320_01 m

end

