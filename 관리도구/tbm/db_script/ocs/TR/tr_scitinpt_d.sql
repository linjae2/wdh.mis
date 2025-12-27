/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_scitinpt_d                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:05AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_scitinpt_d                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_scitinpt_d')
begin
    DROP procedure tr_scitinpt_d
end
gocreate trigger tr_scitinpt_d
    on scitinpt
   for delete as
begin
   declare @s_deleted  int,
           @s_iodate   varchar(10),
           @s_itemcode varchar(10),
           @s_retcode  varchar(2),
           @s_seqno    numeric(5),
   @s_itemkind varchar(2),
           @s_ioqty    varchar(13)
 
   select @s_deleted = @@rowcount
 
   if @s_deleted = 0 return
 
   declare c1 cursor for
      select itemcode,
             convert(varchar(7),iodate,111) + '/01',
             substring(retcode, 1, 1),
             convert(varchar(13),0 - ioqty),
             seqno,
             itemkind
        from deleted
       where iodate > dateadd(ss,1,dateadd(mm,-1,getdate()))
   open c1
 
   fetch c1 into @s_itemcode, @s_iodate, @s_retcode, @s_ioqty, @s_seqno, @s_itemkind
 
   while @@sqlstatus = 0 begin
      if @s_itemkind = '1' begin
         if @s_retcode = '1' begin
            execute pr_scitinvt_u @p_inout    = 'I',
                                  @p_stkdept  = 'CSP',
                                  @p_itemcode = @s_itemcode,
                                  @p_iodate   = @s_iodate,
                                  @p_ioqty    = @s_ioqty
            if @@error != 0 begin
                  rollback transaction
                  raiserror 20101 "pr_scitinvt_u Error"
                  return
            end
         end
         else begin
            execute pr_scitinvt_u @p_inout    = 'O',
                                  @p_stkdept  = 'CSP',
                         @p_itemcode = @s_itemcode,
                                  @p_iodate   = @s_iodate,
                                  @p_ioqty    = @s_ioqty
            if @@error != 0 begin
               rollback transaction
   raiserror 20101 "pr_scitinvt_u Error"
               return
            end
         end
      end
      fetch c1 into @s_itemcode, @s_iodate, @s_retcode, @s_ioqty, @s_seqno, @s_itemkind
   end
   deallocate cursor c1
end

