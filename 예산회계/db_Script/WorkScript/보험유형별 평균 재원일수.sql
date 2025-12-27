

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
        @v_patcnt   int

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
    deallocate cursor cur_toiwon

    select #pattype_avg_jaewonrpt.patno, #pattype_avg_jaewonrpt.meddept, #pattype_avg_jaewonrpt.jaewon, #pattype_avg_jaewonrpt.pattype from #pattype_avg_jaewonrpt

end
