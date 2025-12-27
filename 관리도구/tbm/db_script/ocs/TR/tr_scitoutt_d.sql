/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_scitoutt_d                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:05AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_scitoutt_d                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_scitoutt_d')
begin
    DROP procedure tr_scitoutt_d
end
gocreate trigger tr_scitoutt_d
       on scitoutt
       for delete as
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
           @s_manageyn   char    (01),
           @s_itemtype   char    (01)
 
   select @old_deleted = @@rowcount
 
   if @old_deleted = 0 return
 
   declare c1 cursor for
              select deleted.itemcode,
                     convert(varchar(10),deleted.iodate,111),
        convert(varchar(13),deleted.ioqty),
                     deleted.srdate,
                     deleted.ioto,
                     deleted.iofrom,
                     deleted.reqtype,
                     deleted.retcode,
 deleted.srno1,
                     b.manageyn,
                     b.itemtype
              from   deleted, scitemmt b
              where  deleted.iodate > dateadd(ss,1,dateadd(mm,-1,getdate()))
              and    b.itemcode = deleted.itemcode
 
   open c1
 
   fetch c1 into @old_itemcode, @old_iodate , @old_ioqty  , @old_srdate ,
                 @old_ioto    , @old_iofrom , @old_reqtype, @old_retcode,
                 @old_seqno   , @s_manageyn , @s_itemtype
 
   while @@sqlstatus = 0 begin
         update scitreqt
         set    convqty  = isnull(convqty,0) - convert(numeric(12,2),@old_ioqty),
                endyn    = ''
         where  iodate   = @old_srdate
         and    itemcode = @old_itemcode
         and    ioto     = @old_ioto
         and    reqtype  = @old_reqtype
         and    retcode  = @old_retcode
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
            and    itemcode = @old_itemcode
 
            if (@@rowcount = 0) begin
               insert into scfxqtyt (
deptcode, itemcode, rtnqty)
               values (
                      @old_ioto, @old_itemcode,
                      convert(numeric(13,2),@old_ioqty))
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
               insert into scfxqtyt (
                      deptcode, itemcode, rtnqty)
               values (
                      @old_ioto, @old_itemcode,
                      convert(numeric(13,2),@old_ioqty))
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
            and    itemcode = @old_itemcode
 
            if (@@rowcount = 0) begin
               insert into scfxqtyt (
                      deptcode, itemcode, rtnqty)
               values (
            @old_ioto, @old_itemcode,
                      convert(numeric(13,2),@old_ioqty))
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
                       @old_seqno   , @s_manageyn , @s_itemtype
   end
   deallocate cursor c1
end

