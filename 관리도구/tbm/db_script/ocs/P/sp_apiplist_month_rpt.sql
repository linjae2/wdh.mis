/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apiplist_month_rpt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul  4 2006  6:37PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apiplist_month_rpt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apiplist_month_rpt')
begin
    DROP procedure sp_apiplist_month_rpt
end
go

create procedure sp_apiplist_month_rpt ( @a_datefrom varchar(10), @a_dateto varchar(10) )
as
begin

    declare
        @v_workdate datetime,
        @v_days int,
        @bedsum int,
        @v_temp varchar(1000)

    set @v_workdate = convert(date,@a_datefrom)
    -- 조건으로 주어진 날짜사이의 날짜수를 구한다.
    set @v_days = datediff(day,convert(date,@a_datefrom), convert(date,@a_dateto)) + 1

    -- 등급별 병실별 자료를 임시저장할 테이블을 생성한다.
    create table #temp_jaewonmonthrpt (
        roomno       varchar(4),
        meddept      varchar(6),
        sex          varchar(1),
        pattype      varchar(1),
        spc          numeric(5))


    while @v_workdate < dateadd(day, 1, convert(date,@a_dateto)) begin

        insert into #temp_jaewonmonthrpt
        select a.roomno,
               a.meddept,
               b.sex,
               substring(a.pattype, 1, 1) as pattype,
               case when rtrim(a.chiefdr) is null then 0 else 1 end as spc
       from apiplist a, appatbat b
         where a.patno = b.patno
           and isnull(rtrim(a.rejtyn), 'N') <> 'Y'
           and left(a.patno, 3) <> '009'
           and a.dschdate > convert(varchar(10),@v_workdate,111) || ' 23:59:59'
 and a.admdate  < convert(varchar(10),@v_workdate,111) || ' 23:59:59'


        set @v_workdate = dateadd(day, 1, @v_workdate)
    end -- while



    -- 전체 병상수조회
    select @bedsum = sum(c.bedcnt) * @v_days
      from caroommt c
     where c.roomno in (
           select distinct m.roomno
             from #temp_jaewonmonthrpt m
           )

    select mm.roomno, mm.meddept, mm.man, mm.woman, mm.ilban, mm.bohum, mm.boho, mm.jabo, mm.etc           ,
           c.bedcnt * @v_days as bedcnt,
           d.codename,
           @bedsum as bedsum
      from (
            select
                   m.roomno,
                   m.meddept,
                   sum(case when m.sex = 'M' then 1 else 0 end) as man,
                   sum(case when m.sex = 'F' then 1 else 0 end) as woman,
                   sum(case when m.pattype = '5' then 1 else 0 end) as ilban,
                   sum(case when m.pattype = '1' then 1 else 0 end) as bohum,
                   sum(case when m.pattype = '2' then 1 else 0 end) as boho,
                   sum(case when m.pattype = '4' then 1 else 0 end) as jabo,
                   sum(m.spc) as etc
              from #temp_jaewonmonthrpt m
             group by m.roomno, m.meddept
            ) mm, caroommt c, carmgrmt d
      where mm.roomno = c.roomno
        and c.roomgrad = d.roomgrad
      order by mm.roomno


end

