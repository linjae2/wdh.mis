/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : pr_scitinvt_set                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : pr_scitinvt_set                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'pr_scitinvt_set')
begin
    DROP procedure pr_scitinvt_set
end
go

--drop procedure pr_scitinvt_set
--exec pr_scitinvt_set '21DA','','2005-01-01'
--select * from scitinvt order by iodate

create procedure pr_scitinvt_set @p_stkdept  varchar(06),
                                 @p_itemcode varchar(10),
                 @p_iodate   varchar(10)

as
declare
        @cur_iodate     varchar(8),
        @cur_itemcode   varchar(12),
        @cur_iotype1    varchar(1),
        @cur_ioqty      numeric(12,2),
        @cur_ioamt      numeric(12,2),
        @pre_ioqty      numeric(12,2),
        @pre_ioamt      numeric(12,2),
        @cur_itemkind   varchar(2),
        @cur_retcode    varchar(2)
begin
        select @cur_iodate     = ''
        select @cur_itemcode   = ''
        select @cur_iotype1    = ''
 select @cur_ioqty      = 0
        select @cur_ioamt      = 0
        select @pre_ioqty      = 0
        select @pre_ioamt      = 0
        select @cur_itemkind   = ''
        select @cur_retcode    = ''

        Declare cur_scitinpt cursor     -- cursor 선언
        for
              select substring(convert(char(8),iodate,112),1,6)||'01',itemcode,itemkind,retcode,sum(ioqty),sum(ioamt) from scitinpt
              where iodate >= convert(datetime, @p_iodate)
              group by substring(convert(char(8),iodate,112),1,6),itemcode,itemkind,retcode

        Open cur_scitinpt
        Fetch cur_scitinpt INTO @cur_iodate,
                                @cur_itemcode,
                                @cur_itemkind,
                                @cur_retcode,
                                @cur_ioqty,
                                @cur_ioamt

        While @@Sqlstatus = 0
        begin
             print 'Count curr_open 후  %1!',@@Sqlstatus
             If exists (
                         select 1 from scitinvt
                          where stkdept  = @p_stkdept
                            and itemcode = @cur_itemcode
                            and iodate   = convert(datetime, @cur_iodate))--@cur_iodate,@cur_ioqty,@cur_ioamt
             begin
           if ((@cur_itemkind = '1') and  (@cur_retcode = '1')) -- ,출고
                begin
                      print '출고 자료 ..'
                      update scitinvt set
                        nxtotqty = convert(numeric(12,2), @cur_ioqty),
                    nxtotamt = convert(numeric(12,2), @cur_ioamt)
                      where stkdept  = @p_stkdept
                        and itemcode = @cur_itemcode
                        and iodate   = convert(datetime, @cur_iodate)
      if @@error <> 0
                      begin
                          rollback transaction
                          raiserror 20501 "Update scitinvt Error"
                          return -101
                      end
                end
        else   -- 입고
                begin
                      print '입고 자료..%1!  %2!  %3! ', @cur_iodate,@cur_ioqty,@cur_ioamt

                      --select substring(convert(char(8),iodate,112),1,6)||'01',itemcode,itemkind,retcode,sum(ioqty),sum(ioamt) from scitinpt
                      --where iodate >= convert(datetime, @p_iodate)
                      --group by substring(convert(char(8),iodate,112),1,6),itemcode,itemkind,retcode

                      update scitinvt set
        nxtinqty = convert(numeric(12,2),@cur_ioqty),
                         nxtinamt = convert(numeric(12,2),@cur_ioamt)
                       where stkdept  = @p_stkdept
                         and itemcode = @cur_itemcode
                         and iodate   = convert(datetime, @cur_iodate)

                      if @@ERROR <> 0
                      begin
                         print '입고 오류'
                         rollback transaction
                         raiserror 20505 "Update scitinvt Error"
                         return -105
                      end
                end
             end
             else
             begin
                 if ((@cur_itemkind = '1') and  (@cur_retcode = '1')) -- ,출고
                 begin
                   print '출고자료 추가'
                        insert into scitinvt (stkdept , itemcode  , iodate  , nxtotqty, nxtotamt)
                        values (@p_stkdept,@cur_itemcode,convert(datetime, @cur_iodate),convert(numeric(12,2),@cur_ioqty),convert(numeric(12,2),@cur_ioamt))
                        if @@ERROR <> 0
                        begin
                             rollback transaction
                             raiserror 20502 "Insert scitinvt Error"
    return -102
                        end
                 end
                 else
                 begin
                        print '입고자료추가'
                        insert into scitinvt (stkdept  , itemcode  , iodate  , nxtinqty, nxtinamt)
                       values (@p_stkdept,@cur_itemcode,convert(datetime,@cur_iodate),convert(numeric(12,2),@cur_ioqty), convert(numeric(12,2),@cur_ioamt) )
                        if @@error != 0
                        begin
                           rollback transaction
                           raiserror 20506 "Insert scitinvt Error"
                           return -106
                        end
                 end
             end

             Fetch cur_scitinpt INTO @cur_iodate,
                         @cur_itemcode,
                                     @cur_itemkind,
                                     @cur_retcode,
                                     @cur_ioqty,
                                     @cur_ioamt

        end  -- while
        Close cur_scitinpt
        deallocate cursor cur_scitinpt
end

