/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_pattype_avg_jaewonrpt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Feb  1 2006  7:30PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_pattype_avg_jaewonrpt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_pattype_avg_jaewonrpt')
begin
    DROP procedure sp_pattype_avg_jaewonrpt
end
go

create procedure sp_pattype_avg_jaewonrpt ( @a_datefrom varchar(10), @a_dateto varchar(10) )
as
begin

    declare
        @v_workdate datetime,
        @v_temp     varchar(1000),
        @v_patno    varchar(8),
        @v_meddept  varchar(3),
        @v_pattype  varchar(2),
        @v_jaewon   int,
        @v_patcnt   int,
        @v_days     int,
        @v_bedcnt   int

    declare
        -- 기간내 퇴원환자의 환자번호와 진료과 보험유형을 구한다.
        cur_toiwon cursor for
    select
               a.patno,
               a.meddept,
               substring(a.pattype, 1, 1) as pattype
          from apiplist a
         where isnull(a.rejtyn, 'N') = 'N'
           and a.dschdate >= convert(datetime,@a_datefrom)
     and a.dschdate < dateadd(day, 1, convert(datetime,@a_dateto))
           and a.dschgubn = 'D'

    set @v_days = datediff(day,convert(date,@a_datefrom), convert(date,@a_dateto)) + 1

    -- 임시저장할 테이블을 생성한다.
    create table #pattype_avg_jaewonrpt (
        patno        varchar(8) null,
        meddept      varchar(3) null,
        jaewon       int        null,
        pattype      varchar(1) null
    )

    open cur_toiwon

    fetch cur_toiwon into @v_patno, @v_meddept, @v_pattype

    while  @@sqlstatus = 0 begin

        set @v_workdate = convert(datetime,@a_datefrom)
        set @v_jaewon = 0

        while @v_workdate < dateadd(day, 1, convert(datetime,@a_dateto)) begin


            select @v_patcnt = count(patno)
              from apiplist a
             where isnull(a.rejtyn, 'N') = 'N'
               and a.admdate  <= @v_workdate
               and a.dschdate > dateadd(day, 1, @v_workdate)
               and a.dschgubn in ('D', 'G')
 and a.patno = @v_patno

            if (@v_patcnt > 0) begin
                set @v_jaewon = @v_jaewon + 1
            end


            set @v_workdate = dateadd(day, 1, @v_workdate)
        end -- while

        insert into #pattype_avg_jaewonrpt (patno, meddept, jaewon, pattype)
                                    values (@v_patno, @v_meddept, @v_jaewon, @v_pattype)


        fetch cur_toiwon into @v_patno, @v_meddept, @v_pattype
    end -- while

    close cur_toiwon
    deallocatecursor cur_toiwon

    select @v_bedcnt = sum(c.bedcnt) * @v_days from caroommt c
    --select @v_bedcnt = sum(c.bedcnt) from caroommt c



            select mm.meddept,
                   md.deptname as meddeptnm,
                   @v_bedcnt as bedcnt,
                   sum(case when mm.pattype = '5'                then 1      else 0      end) as ilban_realcnt,
                   sum(case when mm.pattype = '5'                then mm.jaewon else 0      end) as ilban_jaewon,
   sum(case when mm.pattype = '1'                then 1      else 0      end) as bohum_realcnt,
                   sum(case when mm.pattype = '1'                then mm.jaewon else 0      end) as bohum_jaewon,
                   sum(case when mm.pattype = '2'                then 1      else 0      end) as boho_realcnt,
                   sum(case when mm.pattype = '2'                then mm.jaewon else 0      end) as boho_jaewon,
                   sum(case when mm.pattype = '3'                then 1     else 0      end) as jabo_realcnt,
                   sum(case when mm.pattype = '3'                then mm.jaewon else 0      end) as jabo_jaewon,
                   sum(case when mm.pattype in ('5','1','2','3') then 0      else 1      end) as etc_realcnt,
                   sum(case when mm.pattype in ('5','1','2','3') then 0      else mm.jaewon end) as etc_jaewon,
                   count(mm.patno)                                                            as sum_realcnt,
                   sum(mm.jaewon)                                                             as sum_jaewon
              from #pattype_avg_jaewonrpt mm, codeptmt md
              where mm.meddept = md.meddept
             group by mm.meddept, md.deptname





end

