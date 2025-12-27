/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_report_of_inpatient                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Feb 16 2006  3:25PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_report_of_inpatient                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_report_of_inpatient')
begin
    DROP procedure sp_report_of_inpatient
end
go

create procedure sp_report_of_inpatient ( @a_datefrom varchar(10), @a_dateto varchar(10) )
as
begin
    declare @datefrom datetime,
            @dateto   datetime

    set @datefrom = convert(datetime, @a_datefrom)
    set @dateto   = dateadd(day, 1, convert(datetime, @a_dateto))

    create table #temp_report_of_inpatient (
        meddept varchar(10) null,
        deptname varchar(30) null,
        wardno  varchar(10) null,
        pattypesort varchar(1) null,
        pattype varchar(20) null,
        special int null,
        oneroom int null,
        level2 int null,
        level3 int null,
        multiroom int null,
        total int null
        )
    declare @meddept varchar(10),
            @deptname varchar(30),
        @wardno varchar(30)

    declare cur_meddept cursor for
        select m.meddept, d.deptname, m.wardno
         from apiplist m, codeptmt d
        where m.admdate >= @datefrom
          and m.admdate <  @dateto
          and m.meddept = d.meddept
        group by m.meddept, d.deptname, m.wardno

    open cur_meddept

    fetch cur_meddept into @meddept, @deptname, @wardno

    while @@sqlstatus = 0 begin

        insert into #temp_report_of_inpatient values (@meddept,@deptname,@wardno,'1','일반',0,0,0,0,0,0)
        insert into #temp_report_of_inpatient values (@meddept,@deptname,@wardno,'2','보험',0,0,0,0,0,0)
        insert into #temp_report_of_inpatient values (@meddept,@deptname,@wardno,'3','보호',0,0,0,0,0,0)
        insert into #temp_report_of_inpatient values (@meddept,@deptname,@wardno,'4','기타',0,0,0,0,0,0)

        insert into #temp_report_of_inpatient
              select @meddept as meddept,
                     @deptname as deptname,
                     m.wardno as wardno,
                     ( case left(m.pattype,1) when '5' then '1'
                                              when '1' then '2'
                                              when '2' then '3'
            else '4' end) as pattypesort,
                     ( case left(m.pattype,1) when '5' then '일반'
                                              when '1' then '보험'
                                              when '2' then '보호'
                                               else '기타' end) as pattype,
                     sum(case when r.roomgrad = '01' then 1 else 0 end) as special,
                     sum(case when r.roomgrad = '02' then 1 else 0 end) as oneroom,
             sum(case when r.roomgrad = '03' then 1 else 0 end) as level2,
                     sum(case when r.roomgrad = '04' then 1 else 0 end) as level3,
                     sum(case when r.roomgrad = '06' then 1 else 0 end) as multiroom,
             count(m.patno) as total
                from apiplist as m, caroommt as r
               where m.roomno = r.roomno
                 and r.usestat = 'U'
                 and r.roomtype = '00'
                 and r.roomno   <> '7777'
              and m.admdate >= @datefrom
                 and m.admdate <  @dateto
                 and m.meddept =  @meddept
                -- and left(m.pattype,1) = '5'
               group by m.meddept, m.wardno,
                     ( case left(m.pattype,1) when '5' then '1'
                                              when '1' then '2'
                                              when '2' then '3'
                                                       else '4' end),
( case left(m.pattype,1) when '5' then '일반'
                                              when '1' then '보험'
                                              when '2' then '보호'
                                                       else '기타' end)

        fetch cur_meddept into @meddept, @deptname, @wardno

    end -- while

    close cur_meddept
    deallocate cursor cur_meddept

    select mm.meddept as meddept,
           mm.pattypesort as pattypesort,
           mm.pattype as pattype ,
           mm.wardno as wardno,
           mm.deptname as deptname,
           sum(isnull(mm.special,0)) as special,
           sum(isnull(mm.oneroom,0)) as oneroom,
           sum(isnull(mm.level2,0)) as level2,
           sum(isnull(mm.level3,0)) as level3,
           sum(isnull(mm.multiroom,0)) as multiroom,
           sum(isnull(mm.total,0)) as total
     from #temp_report_of_inpatient as mm
    group by mm.meddept, mm.pattypesort, mm.pattype, mm.wardno, mm.deptname
    order by 1, 2

end

