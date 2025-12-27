/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium1100_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May  2 2006  5:29PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium1100_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium1100_02')
begin
    DROP procedure sp_apium1100_02
end
go
create procedure sp_apium1100_02(
  @fromdate varchar(10),
  @todate varchar(10),
  @meddept varchar(5) = null,
  @meddr varchar(8) = null
)
as
begin

    if (@meddr = '%') set @meddr = null
    /*
        입원 진료과 의사별 진료실적
    */

    -- 의사의 발령이력을 조회한다.
    select m.userid as meddr,
           m.groupb,
           m.hname as meddrnm,
           m.fromdate,
           m.yyyymmdd
      into #cousermt
      from couserht m
     where m.groupw = 'DO'
       andm.userid = isnull(rtrim(@meddr), m.userid)
       and ((m.fromdate <= @fromdate || ' 00:00:00' and
             m.yyyymmdd >= @fromdate || ' 00:00:00') or
            (m.fromdate <= @todate   || ' 23:59:59' and
             m.yyyymmdd >= @todate   ||' 23:59:59'))

           select a.meddept,
                  convert(varchar(7), a.admdate, 111) as meddate,
                  isnull(rtrim(a.chiefdr), a.chadr) as meddr,
                  u.groupb,
                  count(*) as ipwon,
       0 as toiwon
             into #patcountdata
             from apiplist a, #cousermt u
            where a.admdate >= @fromdate || ' 00:00:00'
              and a.admdate <= @todate   || ' 23:59:59'
              -- 진료일에 해당하는 사용자 정보와 연결.
              and isnull(rtrim(a.chiefdr), a.chadr) = u.meddr
              and a.admdate >= u.fromdate
              and a.admdate <= u.yyyymmdd
              and left(a.patno,3) <> '009'
              and isnull(a.rejtyn, 'N') = 'N'
          and isnull(rtrim(a.chiefdr), a.chadr) = isnull(rtrim(@meddr), isnull(rtrim(a.chiefdr), a.chadr))
            group by a.meddept, convert(varchar(7), a.admdate, 111),
                     isnull(rtrim(a.chiefdr), a.chadr), u.groupb


    insert into #patcountdata
           select a.meddept,
                  convert(varchar(7), a.dschdate, 111) as meddate,
                  isnull(rtrim(a.chiefdr), a.chadr) as meddr,
                  u.groupb,
                  0 as ipwon,
               count(*) as toiwon
             from apiplist a, #cousermt u
            where dschdate >= @fromdate || ' 00:00:00'
              and dschdate <= @todate   || ' 23:59:59'
              -- 진료일에 해당하는 사용자 정보와 연결.
     and isnull(rtrim(a.chiefdr), a.chadr) = u.meddr
              and a.dschdate >= u.fromdate
              and a.dschdate <= u.yyyymmdd
              and left(a.patno,3) <> '009'
              and isnull(a.rejtyn, 'N') = 'N'
              and isnull(rtrim(a.chiefdr), a.chadr) = isnull(rtrim(@meddr), isnull(rtrim(a.chiefdr), a.chadr))
            group by a.meddept,
                     convert(varchar(7), a.dschdate, 111),
                     isnull(rtrim(a.chiefdr), a.chadr), u.groupb


  select mm.meddept,
           mm.meddate,
           mm.meddr,
           mm.groupb,
           sum(mm.ipwon) as ipwon,
           sum(mm.toiwon) as toiwon
      into #apium1100_01
      from #patcountdata mm
     group by mm.meddept, mm.meddate, mm.meddr, mm.groupb


    select a.meddept,
           convert(varchar(7), a.caldate, 111) as meddate,
           isnull(rtrim(a.incomdr), a.chadr) as meddr,
           u.groupb,
           0 as ipwon,
           0 as toiwon,
           sum(a.addamt + a.spcprice) totamt,
           0 as reqamt,
           floor(sum(a.spcprice) / 10) * 10 as spcprice,
           floor(sum(a.spcmamt) / 10) * 10 as spcmamt
      into #apium1100_02
      from acipcalt a, apiplist b, #cousermt u
     where a.caldate >=  @fromdate || ' 00:00:00'
       and a.caldate <=  @todate   || ' 23:59:59'
       -- 진료일에 해당하는 사용자 정보와 연결.
       and isnull(rtrim(a.incomdr), a.chadr) = u.meddr
       and a.caldate >= u.fromdate
       and a.caldate <= u.yyyymmdd

       and a.patno =  b.patno
       and a.admdate = b.admdate
       and left(a.patno,3) <> '009'
       and isnull(rtrim(a.incomdr), a.chadr) = isnull(rtrim(@meddr), isnull(rtrim(a.incomdr), a.chadr))
     group by a.meddept,
    convert(varchar(7), a.caldate, 111),
              isnull(rtrim(a.incomdr), a.chadr), u.groupb


    select d.meddept as meddept,
           d.meddate as meddate,
           c.deptname,
           d.groupb as drgroup,
           g.grpname as drgroupnm,
           d.meddr as meddr,
           u.hname as meddrnm,
           isnull(m.ipwon, 0) as ipwon,
           isnull(m.toiwon, 0) as toiwon,
           d.totamt,
           d.reqamt,
           d.spcprice,
           d.spcmamt
      from #apium1100_01 m, #apium1100_02 d, codeptmt c, cogrpbmt g, cousermt u
     where m.meddept =* d.meddept
       and m.meddr =* d.meddr
       and m.meddate =* d.meddate
       and d.meddept = c.meddept
       and u.groupw = g.groupw
       and d.groupb = g.groupb
       and d.meddr = u.userid
     order by 1, 3, 5



/*

    -- 진료과, 의사, 직급에 맞게 예약환수및 수진환자수를 업데이트 한다.
    update #apium1100_02
    set ipwon = m.ipwon,
        toiwon = m.toiwon
    from #apium1100_01 m
    where m.meddept = #apium1100_02.meddept
      and m.meddr = #apium1100_02.meddr
      and m.groupb = #apium1100_02.groupb


    select *
    from #apium1100_02

*/




end

