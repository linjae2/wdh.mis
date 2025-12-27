/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium120_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:31PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium120_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium120_01')
begin
    DROP procedure sp_apium120_01
end
go

create procedure sp_apium120_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    /* 입원 일일 진료비 수납 현황 (수납용) */

    declare @ipwon numeric(4),
            @toiwon numeric(4),
            @jaewon numeric(4),
       @sipwon numeric(4),
            @stoiwon numeric(4),

            @v_workdate datetime,
            @v_patcnt   int,
            @v_days     int,

            @v_temp     varchar(100)


    -- 입원환자수.
    select @ipwon = count(distinct patno || convert(varchar(30),admdate))
      from apiplist
     where admdate >= @fromdate || ' 00:00:00'
       and admdate <= @todate   || ' 23:59:59'
       and left(patno, 3) <> '009'
       and isnull(rtrim(rejtyn), 'N') <> 'Y'
       and isnull(rtrim(ipgubn), 'N') <> 'N'


    -- 퇴원환자수.
    select @toiwon = count(distinct patno || convert(varchar(30),admdate))
      from apiplist
     where dschdate >= @fromdate || ' 00:00:00'
       and dschdate <= @todate   || ' 23:59:59'
    and left(patno, 3) <> '009'
       and isnull(rtrim(rejtyn), 'N') <> 'Y'
       and isnull(rtrim(ipgubn), 'N') <> 'N'



    set @v_days = datediff(day,convert(date,@fromdate), convert(date,@todate)) + 1
    set @v_workdate = convert(datetime,@fromdate)
    set @jaewon = 0

    while @v_workdate < dateadd(day, 1, convert(datetime,@todate)) begin


        select @v_patcnt = count(distinct patno || convert(varchar(30),admdate))
          from apiplist
         where isnull(rtrim(rejtyn), 'N') <> 'Y'
           -- 단기및 정규 구분없이 재원환자수 구하기 위해 조건 제거..
           --and isnull(rtrim(ipgubn), 'N') <> 'N'
           and left(patno, 3) <> '009'
           and dschdate > convert(varchar(10),@v_workdate,111) || ' 23:59:59'
           and admdate  < convert(varchar(10),@v_workdate,111) || ' 23:59:59'


           --set @v_temp = '날짜별 재원환자는? : ' + convert(varchar(30), @v_workdate, 111)  + '   ' + convert(varchar,@v_patcnt) + '명'
           --print @v_temp


       if (@v_patcnt > 0) begin
            set @jaewon = @jaewon + @v_patcnt
        end


        set @v_workdate = dateadd(day, 1, @v_workdate)
    end -- while


/*
    -- 재원환자수.
    select @jaewon = count(distinct patno || convert(varchar(30),admdate))
      from apiplist
     where isnull(rtrim(rejtyn), 'N') <> 'Y'
       and isnull(rtrim(ipgubn), 'N') <> 'N'
       and left(patno, 3) <> '009'
       and dschdate > @fromdate || ' 23:59:59'
       and admdate  < @todate   || ' 23:59:59'

*/
    -- 단기입원환자수.
    select @sipwon = count(distinct patno || convert(varchar(30),admdate))
      from apiplist
     where isnull(rtrim(rejtyn), 'N') <> 'Y'
       --and dschgubn not in ('D','G')
   and left(patno, 3) <> '009'
       and isnull(rtrim(ipgubn), 'N') =  'N'
       and admdate >= @fromdate || ' 00:00:00'
       and admdate <= @todate   || ' 23:59:59'


    -- 단기 퇴원환자수.
    select @stoiwon = count(distinct patno || convert(varchar(30),admdate))
      from apiplist
     where isnull(rtrim(rejtyn), 'N') <> 'Y'
       and dschgubn in ('D','G')
       and left(patno, 3) <> '009'
       and isnull(rtrim(ipgubn), 'N') =  'N'
       and dschdate >= @fromdate || ' 00:00:00'
       and dschdate <= @todate   || ' 23:59:59'


    select distinct
           case when left(d.pattype, 1) = '5' then '0' else left(d.pattype, 1) end as sort,
           left(d.pattype, 1) as cd,
           case when left(d.pattype, 1) = '5' then '일반'
                when left(d.pattype, 1) = '1' then '보험'
                when left(d.pattype, 1) = '2' then '보호'
                when left(d.pattype, 1) = '4' then '자보' end as nm
     into #catypemt
     from catypemt d
    where left(d.pattype,1) in ('5','1','2','4')


    select
           left(a.rcptype,1) as rcptype,
           left(a.pattype,1) as pattype,
           sum(isnull(a.uniamt,0) + isnull(a.inownamt,0)) as totamt,
           sum(isnull(a.warranty,0)) as warranty,
           sum(isnull(a.rcpamt,0) + isnull(cardamt1,0)) as receiptamt,
           sum(isnull(a.spcamt,0)) as spcamt,
           sum(isnull(a.bldamt,0)) as bldamt
           into #temp_apium120
      from acippayt a,
           appatbat b,
           apiplist e
     where a.hosptype = 'S0'
       and a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and a.patno = b.patno
       and a.rcptype <> '4'
       and left(a.patno,3) <> '009'
       and e.patno = a.patno
       and e.admdate = a.admdate
     group by left(a.rcptype,1), left(a.pattype,1)

    insert into #temp_apium120
    select
           left(a.rcptype,1) as rcptype,
           left(a.pattype,1) as pattype,
        0 as totamt,
           sum(isnull(a.warranty,0)) as warranty,
           sum(isnull(a.rcpamt,0) + isnull(a.cardamt1, 0)) as receiptamt,
           0 as spcamt,
           0 as bldamt
      from acicasht a, appatbat b, codeptmt c, catypemt d, apiplist e
     where a.hosptype = 'S0'
       and a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and a.rcptype in ('1','2','3','4')
       and b.patno = a.patno
       and c.meddept = a.meddept
  and c.hosptype = 'S0'
       and d.pattype = a.pattype
       and e.patno = a.patno
       and e.admdate = a.admdate
     group by left(a.rcptype,1), left(a.pattype,1)


    select
           cd as pattype,
           nm as pattypenm,
   sum(oadjust) as oadjust,
           sum(midamt) as midamt,
           sum(toiwonamt) as toiwonamt,
           sum(midamt + toiwonamt) as totamt1,
           sum(iwarranty) as iwarranty,
           sum(owarranty) as owarranty,
           sum(bldamt) as bldamt,
           sum(receiptamt) as receiptamt,
           @ipwon as ipwon,
           @toiwon as toiwon,
           @jaewon as jaewon,
           @sipwon as sipwon,
           @stoiwon as stoiwon
      from (
            select a.cd, a.nm, a.sort,
                   --0 as midamt,
                   sum(case when b.rcptype in ('1') then receiptamt else 0 end) as oadjust,
                   sum(case when b.rcptype in ('3') then receiptamt else 0 end) as midamt,
                   sum(case when b.rcptype in ('4','5','6') then totamt else 0 end) as toiwonamt,
                   sum(case when b.rcptype in ('2') then receiptamt else 0 end) as iwarranty,
                   sum(isnull(b.warranty,0)) as owarranty,
                   sum(isnull(b.bldamt,0)) as bldamt,
                   sum(isnull(b.receiptamt,0)) as receiptamt
              from #catypemt a, #temp_apium120 b
             where a.cd *= b.pattype
             group by a.cd, a.nm, a.sort
             union all
   select 'S' as cd, '선택진료' as nm, '6' as sort,
                   0 as oadjust,
                   0 as midamt,
                   sum(case when b.rcptype in ('4','5','6') then spcamt else 0 end) as toiwonamt,
                   0 as iwarranty,
                   0 as owarranty,
                   0 as bldamt,
                   0 as receiptamt
              from #temp_apium120 b
          ) tab
     group by cd, nm
     order by sort

end

