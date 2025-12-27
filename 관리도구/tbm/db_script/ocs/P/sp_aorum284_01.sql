/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum284_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:05PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum284_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum284_01')
begin
    DROP procedure sp_aorum284_01
end
go

create procedure sp_aorum284_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @inout varchar(1)
)
as
begin

    if @inout = '1' -- 입원.
    begin

        declare
            @v_workdate datetime,
            @v_temp varchar(1000)

        set @v_workdate = convert(date,@fromdate)

        -- 등급별 병실별 자료를 임시저장할 테이블을 생성한다.
        create table #temp_sexagetoiwonrpt (
            meddept      varchar(6) null,
            age          int        null,
       sex          varchar(1) null
        )

        while @v_workdate < dateadd(day, 1, convert(date,@todate)) begin

            insert into #temp_sexagetoiwonrpt
            select a.meddept,
                   convert(int, convert(varchar(4), a.dschdate, 111) ) -
                   case when (rtrim(b.citizen1) is null) or (rtrim(b.citizen2) is null) then 0 else
                       convert(int , case when substring(b.citizen2,1,1) in ('1','2') then '19' else '20' end || substring(b.citizen1,1,2) ) + 1
                   end,
                   b.sex
              from apiplist a, appatbat b
             where a.patno = b.patno
               and isnull(a.rejtyn, 'N') = 'N'
               and a.dschdate >= @v_workdate
 and a.dschdate < dateadd(day, 1, @v_workdate)
               and a.dschgubn  in ('D', 'G')

            set @v_workdate = dateadd(day, 1, @v_workdate)
        end -- while

        select mm.meddept, mm.man00, mm.woman00, mm.man16, mm.woman16, mm.man26, mm.woman26, mm.man36, mm.woman36, mm.man46, mm.woman46, mm.man56, mm.woman56, mm.man66, mm.woman66, mm.mantot, mm.womantot                                ,
               md.deptname meddeptnm
          from (
                select
           m.meddept,
                       sum(case when m.age between  0 and 15 and m.sex = 'M' then 1 else 0 end) as man00,
                       sum(case when m.age between  0 and 15 and m.sex = 'F' then 1 else 0 end) as woman00,
       sum(case when m.age between 16 and 25 and m.sex = 'M' then 1 else 0 end) as man16,
                       sum(case when m.age between 16 and 25 and m.sex = 'F' then 1 else 0 end) as woman16,
                       sum(case when m.age between 26 and 35 and m.sex = 'M' then 1 else 0 end) as man26,
                       sum(case when m.age between 26 and 35 and m.sex = 'F' then 1 else 0 end) as woman26,
                       sum(case when m.age between 36 and 45 and m.sex = 'M' then 1 else 0 end) as man36,
                       sum(case when m.age between 36 and 45 and m.sex = 'F' then 1 else 0 end) as woman36,
                       sum(case when m.age between 46 and 55 and m.sex = 'M' then 1 else 0 end) as man46,
                       sum(case when m.age between 46 and 55 and m.sex = 'F' then 1 else 0 end) as woman46,
                       sum(case when m.age between 56 and 65 and m.sex = 'M' then 1 else 0 end) as man56,
                       sum(case when m.age between 56 and 65 andm.sex = 'F' then 1 else 0 end) as woman56,
                       sum(case when m.age >=      66        and m.sex = 'M' then 1 else 0 end) as man66,
                       sum(case when m.age >=      66        and m.sex = 'F' then 1 else 0 end) as woman66,
                       sum(case when m.sex = 'M' then 1 else 0 end) as mantot,
                       sum(case when m.sex = 'F' then 1 else 0 end) as womantot
                  from #temp_sexagetoiwonrpt m
                 group by m.meddept
            ) mm, codeptmt md
          where mm.meddept = md.meddept
          order by mm.meddept


    end
    else
    begin

        select
               a.meddept as meddept,

               convert(int, convert(varchar(4), a.meddate, 111) ) -
               case when (rtrim(p.citizen1) is null) or (rtrim(p.citizen2) is null) then 0 else
                    convert(int , case when substring(p.citizen2,1,1) in ('1','2') then '19' else '20' end || substring(p.citizen1,1,2) ) + 1
         end as age,
               isnull(p.sex,'F') as sex,
               count(distinct a.patno || convert(varchar(8),a.meddate,112) || convert(varchar(8),a.meddate,108) || a.meddept) as patnocnt
          into #aorum284_01
          from apoejubt a, appatbat p, cousermt u
         where a.meddate >= @fromdate || ' 00:00:00'
           and a.meddate <= @todate   || ' 23:59:59'
           and a.patno = p.patno
           and isnull(a.medyn,'N') = 'Y'
           and isnull(a.rejtyn,'N') <> 'Y'
           and a.rcpid = u.userid
           and u.groupw = 'WO'
         group by a.meddept, a.meddate, p.citizen1, p.citizen2, isnull(p.sex,'F')


        select mm.meddept, mm.man00, mm.woman00, mm.man16, mm.woman16, mm.man26, mm.woman26, mm.man36, mm.woman36, mm.man46, mm.woman46, mm.man56, mm.woman56, mm.man66, mm.woman66, mm.mantot, mm.womantot           ,
               md.deptname meddeptnm
          from (
                select
                       m.meddept,
sum(case when m.age between  0 and 15 and m.sex = 'M' then m.patnocnt else 0 end) as man00,
                       sum(case when m.age between  0 and 15 and m.sex = 'F' then m.patnocnt else 0 end) as woman00,
                       sum(case when m.age between 16 and 25 and m.sex = 'M' then m.patnocnt else 0 end) as man16,
                       sum(case when m.age between 16 and 25 and m.sex = 'F' then m.patnocnt else 0 end) as woman16,
                       sum(case when m.age between 26 and 35 andm.sex = 'M' then m.patnocnt else 0 end) as man26,
                       sum(case when m.age between 26 and 35 and m.sex = 'F' then m.patnocnt else 0 end) as woman26,
                       sum(case when m.age between 36 and 45 and m.sex = 'M' then m.patnocnt else 0 end) as man36,
                       sum(case when m.age between 36 and 45 and m.sex = 'F' then m.patnocnt else 0 end) as woman36,
                       sum(case when m.age between 46 and 55 and m.sex = 'M' then m.patnocnt else 0 end) as man46,
                       sum(case when m.age between 46 and 55 and m.sex = 'F' then m.patnocnt else 0 end) as woman46,
                       sum(case when m.age between 56 and 65 and m.sex = 'M' then m.patnocnt else 0 end) as man56,
           sum(case when m.age between 56 and 65 and m.sex = 'F' then m.patnocnt else 0 end) as woman56,
                       sum(case when m.age >=      66        and m.sex = 'M' then m.patnocnt else 0 end) as man66,
                       sum(case when m.age >=      66        and m.sex = 'F' then m.patnocnt else 0 end) as woman66,
                       sum(case when m.sex = 'M' then m.patnocnt else 0 end) as mantot,
                       sum(case when m.sex = 'F' then m.patnocnt else 0 end) as womantot
                  from #aorum284_01 m
                 group by m.meddept
                ) mm, codeptmt md
          where mm.meddept = md.meddept
          order by mm.meddept

    end

end

