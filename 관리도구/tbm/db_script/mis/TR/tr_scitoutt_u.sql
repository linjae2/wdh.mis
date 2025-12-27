/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_scitoutt_u                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Nov 16 2006  5:45PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_scitoutt_u                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_scitoutt_u')
begin
    DROP procedure tr_scitoutt_u
end
gocreate trigger tr_scitoutt_u
       on scitoutt
       for Update as
begin
   declare @old_deleted  int,
           @old_iodate   varchar (10),
           @old_itemcode varchar (10),
           @old_ioqty    varchar (13),
           @old_srdatedatetime    ,
           @old_ioto     varchar (06),
           @old_iofrom   varchar (06),
           @old_reqtype  char    (01),
           @old_retcode  char    (02),
           @old_seqno     int        ,
           @old_order     int        ,
           @s_manageyn   char    (01),
           @s_itemtype   char    (01)

   select @old_deleted = @@rowcount

   if @old_deleted = 0 return

   declare c1 cursor for
              select a.itemcode,
               convert(varchar(10),a.iodate,111),
               convert(varchar(13),a.ioqty - c.ioqty),
                     a.srdate,
                     a.ioto,
                     a.iofrom,
                     a.reqtype,
                     a.retcode,
                     a.srno1,
                     a.srno2,
                     b.manageyn,
                     b.itemtype
              from   deleted a,inserted c, scitemmt b
              where  a.iodate > dateadd(ss,1,dateadd(mm,-1,getdate()))
              and    b.itemcode = a.itemcode
              and    c.itemcode = a.itemcode
              and    c.iodate = a.iodate
              and    c.iofrom = a.iofrom
              and    c.ioto = a.ioto
              and    c.srno2 = a.srno2
              and    c.reqtype = a.reqtype

   open c1

   fetch c1 into @old_itemcode, @old_iodate , @old_ioqty  , @old_srdate ,
                 @old_ioto    , @old_iofrom , @old_reqtype, @old_retcode,
                 @old_seqno   , @old_order  ,@s_manageyn , @s_itemtype

  while @@sqlstatus = 0 begin
         update scitreqt
         --set    convqty  = 0,
         set    convqty  = isnull(convqty,0) - convert(numeric(12,2),@old_ioqty),
                endyn    = ''
       where  iodate   = @old_srdate
         and   itemcode = @old_itemcode
         and    ioto     = @old_ioto
         and    reqtype  = @old_reqtype
         and    retcode  = @old_retcode
         and    order_no = @old_order
         and    seqno    = convert(numeric(5), @old_seqno)

    if @@rowcount <= 0 begin
            rollback transaction
            raiserror 20101 "Update scitreqt Error"
            return
         end

         /* 청구/의뢰 일경우 */
         if (@old_retcode = '1' or @old_retcode = '3') and
   (@s_itemtype = '1'  or @s_itemtype = '3') begin
            update scfxqtyt
            set    rtnqty = isnull(rtnqty,0) - convert(numeric(13,2),@old_ioqty)
            where  deptcode = @old_ioto
            and itemcode = @old_itemcode

     if (@@rowcount = 0) begin
               insert into scfxqtyt (deptcode, itemcode, rtnqty)
               values (@old_ioto, @old_itemcode,convert(numeric(13,2),@old_ioqty))
               if @@error != 0 begin
                  rollback transaction
                  raiserror 20103 "insert scfxqtyt Error"
                  return
               end
            end

            update scfxqtyt
            set    rtnqty = isnull(rtnqty,0) + convert(numeric(13,2),@old_ioqty)
            where  deptcode = @old_iofrom
            and    itemcode = @old_itemcode

            if (@@rowcount = 0) begin
               insert into scfxqtyt (deptcode, itemcode, rtnqty)
               values (@old_ioto, @old_itemcode,convert(numeric(13,2),@old_ioqty))
               if @@error != 0 begin
                  rollback transaction
                  raiserror 20103 "insert scfxqtyt Error"
                  return
               end
   end
         end

      /* 반품 일경우 */
         if (@old_retcode = '2') and
            (@s_itemtype = '1' or @s_itemtype = '3') begin
            update scfxqtyt
            set    rtnqty = isnull(rtnqty,0) + convert(numeric(13,2),@old_ioqty)
            where  deptcode = @old_ioto
            anditemcode = @old_itemcode

            if (@@rowcount = 0) begin
               insert into scfxqtyt (deptcode, itemcode, rtnqty)
               values (@old_ioto, @old_itemcode,convert(numeric(13,2),@old_ioqty))
               if @@error != 0 begin
                  rollback transaction
                  raiserror 20103 "insert scfxqtyt Error"
                  return
               end
            end

            update scfxqtyt
            set    rtnqty = isnull(rtnqty,0) - convert(numeric(13,2),@old_ioqty)
            where  deptcode = @old_iofrom
            and    itemcode = @old_itemcode

            if (@@rowcount = 0) begin
               insert into scfxqtyt (
             deptcode, itemcode, rtnqty)
               values (
                      @old_iofrom, @old_itemcode,
                      convert(numeric(13,2),@old_ioqty))
               if @@error != 0 begin
                  rollback transaction
                 raiserror 20103 "insert scfxqtyt Error"
        return
               end
            end
         end
         fetch c1 into @old_itemcode, @old_iodate , @old_ioqty  , @old_srdate ,
                       @old_ioto    , @old_iofrom , @old_reqtype, @old_retcode,
                       @old_seqno   , @old_order  ,@s_manageyn , @s_itemtype
   end
   deallocate cursor c1
end

