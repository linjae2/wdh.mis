/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_mdoptrvt_full                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 27 2006 11:19PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_mdoptrvt_full                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_mdoptrvt_full')
begin
    DROP procedure sp_mdoptrvt_full
end
go

create procedure sp_mdoptrvt_full(@v_date varchar(10), @v_meddept varchar(10), @v_userid varchar(10))
as
begin

    declare @meddept         varchar(50),
            @deptname        varchar(50),
            @userid          varchar(50),
      @groupb          varchar(50),
            @hname           varchar(50),
            @patno           varchar(50),
            @kind            int,
            @T09_00          varchar(50),
            @T10_00          varchar(50),
 @T11_00          varchar(50),
            @T13_00          varchar(50),
            @T14_00          varchar(50),
            @T15_00          varchar(50),
            @T16_00          varchar(50),
            @T17_00          varchar(50)

    declare @olduserid          varchar(10),
            @oldkind        int,
            @stmt           varchar(3000),
            @rowno          int


create table #tmp_mdoptrvt (
             meddept    varchar(50) null,
             deptname   varchar(50) null,
             userid     varchar(50) null,
             groupb     varchar(50) null,
             hname      varchar(50) null,
             patno      varchar(50) null,
             kind       int null,
             rowno      int null,
             T09_00     varchar(50) null,
             T10_00     varchar(50) null,
             T11_00     varchar(50) null,
             T13_00     varchar(50) null,
             T14_00     varchar(50) null,
             T15_00     varchar(50) null,
             T16_00     varchar(50) null,
             T17_00     varchar(50) null)

    declare cur_mdoptrvt cursor for
        select m.meddept, d.deptname, u.userid, u.groupb, u.hname, m.patno,
               (case when m.rsvdate < convert(datetime, @v_date || ' ' || '10:00:00') then 1
                when m.rsvdate >= convert(datetime, @v_date || ' ' || '10:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '11:00:00') then 2
                when m.rsvdate >= convert(datetime, @v_date || ' ' || '11:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '13:00:00') then 3
                when m.rsvdate >= convert(datetime, @v_date || ' ' || '13:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '14:00:00') then 4
              when m.rsvdate >= convert(datetime, @v_date || ' ' || '14:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '15:00:00') then 5                when m.rsvdate >= convert(datetime, @v_date || ' ' || '15:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '16:00:00') then 6
                when m.rsvdate >= convert(datetime, @v_date || ' ' || '16:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '17:00:00') then 7
                else 8 end) as kind,
   (case when m.rsvdate < convert(datetime, @v_date || ' ' || '10:00:00') then
                     case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end ||
                     substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T09_00,
               (case when m.rsvdate >= convert(datetime, @v_date || ' ' || '10:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '11:00:00') then
              case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end ||
                    substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T10_00,
               (case when m.rsvdate >= convert(datetime, @v_date || ' ' || '11:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '13:00:00') then
                     case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end||
                     substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T11_00,
               (case when m.rsvdate >= convert(datetime, @v_date || ' ' || '13:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '14:00:00') then
                     case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end ||
                     substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T13_00,
               (case when m.rsvdate >= convert(datetime, @v_date || ' ' || '14:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '15:00:00') then
       case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end ||
                     substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T14_00,
            (case when m.rsvdate >= convert(datetime, @v_date || ' ' || '15:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '16:00:00') then
                     case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end ||
                   substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T15_00,
               (case when m.rsvdate >= convert(datetime, @v_date || ' ' || '16:00:00') and m.rsvdate < convert(datetime, @v_date || ' ' || '17:00:00') then
                     case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end ||
                     substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T16_00,
               (case when m.rsvdate >= convert(datetime, @v_date || ' ' || '17:00:00') then
                     case isnull(convert(char, m.meddate), 'N') when 'N' then 'N' else 'Y' end ||
                     substring(m.patno, 3, 6) || p.patname || convert(char(5), m.rsvdate, 108) || substring(remarks, 1, 4)
                else null end) as T17_00
        from mdoptrvt m, codeptmt d, cousermt u, appatbat p
        where rsvdate >= convert(datetime,@v_date)
          and rsvdate < dateadd(day, 1, convert(datetime,@v_date))
        and m.meddept = d.meddept
        and m.meddept like isnull(rtrim(@v_meddept)||'%', '%')
        and m.rsvdr = u.userid
        and m.patno = p.patno
        and m.rsvdr like isnull(rtrim(@v_userid)||'%', '%')
        and isnull(rtrim(m.rejtyn),'N') not in ('Y','C')
        and m.jubtgubn = '2'
        and substring(m.rsvdr, 1, 1) <> 'C'
        and substring(m.patno, 1, 4) <> '0099'
--        order by m.meddept, u.groupb, u.hname, m.rsvdate, m.patno
        order by m.meddept,
                 case u.groupb when '01' then 1
                               when '02' then 2
                               when '04' then 3
                      when '03' then 4
                               when '09' then 5
                               when '05' then 6
                               when '06' then 7
                               when '07' then 8
            when '08' then 9
                 end, u.hname, m.rsvdate, m.patno



    open  cur_mdoptrvt

    fetch cur_mdoptrvt into
           @meddept,
           @deptname,
           @userid,
           @groupb,
           @hname,
     @patno,
           @kind,
           @T09_00,
           @T10_00,
           @T11_00,
           @T13_00,
           @T14_00,
           @T15_00,
           @T16_00,
           @T17_00

    set @rowno = 0
    set @oldkind = 0
    while @@sqlstatus = 0 begin

        if @oldkind <> @kind or  @olduserid <> @userid
        begin
            set @oldkind = @kind
            set @olduserid = @userid
            set @rowno = 1
        end else
        begin
            set @rowno = @rowno + 1
        end



        if exists (select 1
                     from #tmp_mdoptrvt
                    where meddept = @meddept
                      and userid = @userid
                      and rowno  = @rowno )
        begin
      print 'exists'

            update  #tmp_mdoptrvt
              set T09_00 = case when @kind = 1 then @T09_00 else T09_00 end
                 ,T10_00 = case when @kind = 2 then @T10_00 else T10_00 end
                 ,T11_00 = case when @kind = 3 then @T11_00 else T11_00 end
                 ,T13_00 = case when @kind = 4 then @T13_00 else T13_00 end
                 ,T14_00 = case when @kind = 5 then @T14_00 else T14_00 end
                 ,T15_00 = case when @kind = 6 then @T15_00 else T15_00 end
                 ,T16_00 = case when @kind = 7 then @T16_00 else T16_00 end
                 ,T17_00 = case when @kind = 8 then @T17_00 else T17_00 end
              where meddept = @meddept
                 and userid = @userid
      and rowno  = @rowno

        end else
        begin
            insert into #tmp_mdoptrvt
            values(  @meddept,
                    @deptname,
                    @userid,
                    @groupb,
                    @hname,
                   @patno,
                    @kind,
--                    isnull(max(rowno),0) + 1,
                    @rowno,
                    @T09_00,
                    @T10_00,
                    @T11_00,
                    @T13_00,
                   @T14_00,
                    @T15_00,
                    @T16_00,
                    @T17_00)
/*
            from #tmp_mdoptrvt
           where meddept = @meddept
             and userid = @userid
*/
        end

        fetch cur_mdoptrvt into
               @meddept,
               @deptname,
               @userid,
               @groupb,
               @hname,
               @patno,
               @kind,
               @T09_00,
               @T10_00,
        @T11_00,
               @T13_00,
               @T14_00,
               @T15_00,
               @T16_00,
               @T17_00


    end -- while

    close cur_mdoptrvt
    deallocate cursor cur_mdoptrvt


    select #tmp_mdoptrvt.meddept, #tmp_mdoptrvt.deptname, #tmp_mdoptrvt.userid, #tmp_mdoptrvt.groupb, #tmp_mdoptrvt.hname, #tmp_mdoptrvt.patno, #tmp_mdoptrvt.kind, #tmp_mdoptrvt.rowno, #tmp_mdoptrvt.T09_00, #tmp_mdoptrvt.T10_00, #tmp_mdoptrvt.T11_00, #tmp_mdoptrvt.T13_00, #tmp_md
optrvt.T14_00, #tmp_mdoptrvt.T15_00, #tmp_mdoptrvt.T16_00, #tmp_mdoptrvt.T17_00         from #tmp_mdoptrvt
    order by meddept, case groupb when '01' then 1
                                  when '02' then 2
                                  when '04' then 3
                                  when '03' then 4
                                  when '09' then 5
                                  when '05' then 6
                                  when '06' then 7
                                  when '07' then 8
                                  when '08' then 9
                      end, userid, kind, rowno, patno



end

