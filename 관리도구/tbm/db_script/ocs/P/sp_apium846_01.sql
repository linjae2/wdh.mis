/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium846_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 15 2006  8:44PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium846_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium846_01')
begin
    DROP procedure sp_apium846_01
end
go

create procedure sp_apium846_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    declare @v_workdate datetime,
            @v_patcnt   int,
            @v_days     int,

            @v_temp     varchar(100)


    create table #temp_MDIEXAMT(
        spcdr varchar(10),
        patno varchar(10),
        admdate datetime,
        caldate datetime,
        calseqno numeric(10),
        serial numeric(10),
        spcdrnm varchar(20),
        spcprice numeric(14,2),
       spdcbase numeric(14,2))



    create table #apium846_01(
        spcdr varchar(10),
        spcdrnm varchar(20),
        patcnt numeric(10),
        spcprice numeric(14,2),
        spdcbase numeric(14,2))



    set @v_workdate = convert(datetime,@fromdate)

    while @v_workdate < dateadd(day, 1, convert(datetime,@todate)) begin


        truncate table #temp_MDIEXAMT

        insert into #temp_MDIEXAMT
        select '　' as spcdr, m.patno, m.admdate, m.caldate, m.calseqno,m.serial,
               (case when s.sugagrp = 'BR1' then '방사선지정'
                     when s.sugagrp in ('BP1','BP2','BP3') then '병리과지정' end) as spcdrnm,
               isnull(m.spcprice, 0) as spcprice,
               isnull(m.spdcbase, 0) as spdcbase
          from acipcalt m, cousermt u, acsugamt s
         where m.caldate >= convert(varchar(10),@v_workdate,111) || ' 00:00:00'
           and m.caldate <= convert(varchar(10),@v_workdate,111) || ' 23:59:59'
    --     where m.caldate>= @fromdate || ' 00:00:00'       and m.caldate <= @todate   || ' 23:59:59'
           and m.sugacode = s.sugacode
           --and isnull(s.confirmyn,'N') <> 'Y' /* 수가 마스터 수탁구분 */
           and isnull(m.sutkflag,'N') <> 'Y' /* order 입력시 수탁구분 */
           and s.fromdate <= m.orddate
           and s.todate >= m.orddate
           and m.spcdr = u.userid
           --and isnull(m.rejtyn, 'N') <> 'Y'
           and isnull(m.spcyn, 'N') = 'Y'
           and left(m.patno,3) <> '009'
           and m.ordtable = 'MDIEXAMT'
           and s.sugagrp in ('BR1','BP1','BP2','BP3')
           and (isnull(m.spcprice, 0) <> 0
            or  isnull(m.spdcbase, 0) <> 0)


        insert into #apium846_01
        select
               m.spcdr,
               u.hname as spcdrnm,
               count(distinct m.patno) as patcnt,
               sum(isnull(m.spcprice, 0)) as spcprice,
               sum(isnull(m.spdcbase, 0)) as spdcbase
          from acipcalt m, cousermt u
where m.caldate >= convert(varchar(10),@v_workdate,111) || ' 00:00:00'
           and m.caldate <= convert(varchar(10),@v_workdate,111) || ' 23:59:59'
    --     where m.caldate >= @fromdate || ' 00:00:00'       and m.caldate <= @todate   || ' 23:59:59'
           and m.spcdr = u.userid
           --and isnull(m.rejtyn, 'N') <> 'Y'
           and isnull(m.spcyn, 'N') = 'Y'
           and left(m.patno,3) <> '009'
           and not exists (select *
                             from #temp_MDIEXAMT d
                            where m.patno = d.patno
                              and m.admdate = d.admdate
                              and m.caldate = d.caldate
                              and m.calseqno = d.calseqno
   and m.serial = d.serial )

         group by m.spcdr, u.hname
        having (sum(isnull(m.spcprice, 0)) <> 0
            or  sum(isnull(m.spdcbase, 0)) <> 0)


        insert into #apium846_01
        select
               m.spcdr,
      m.spcdrnm,
               count(distinct m.patno) as patcnt,
               sum(isnull(m.spcprice, 0)) as spcprice,
               sum(isnull(m.spdcbase, 0)) as spdcbase
          from #temp_MDIEXAMT m
         group by m.spcdr, m.spcdrnm
     order by 5

        set @v_workdate = dateadd(day, 1, @v_workdate)
    end -- while


    select spcdr,
           spcdrnm,
           sum(patcnt) as patcnt,
           sum(spcprice) as spcprice,
           sum(spdcbase) as spdcbase
from #apium846_01
     group by spcdr, spcdrnm




end

