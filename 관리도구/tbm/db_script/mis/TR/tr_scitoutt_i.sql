/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_scitoutt_i                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep 15 2005  7:52PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_scitoutt_i                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_scitoutt_i')
begin
    DROP procedure tr_scitoutt_i
end
go
--drop trigger tr_scitoutt_i
create trigger tr_scitoutt_i
    on scitoutt
   for insert as
begin
     declare @new_inserted  int,
             @new_iodate    varchar(10),
             @new_itemcode  varchar(10),
             @new_ioqty     varchar(13),
             @new_srdate    datetime   ,
             @new_ioto      varchar(06),
             @new_iofrom    varchar(06),
             @new_reqtype   char   (01),
             @new_retcode   char   (01),
             @new_seqno     int   ,
             @new_order     int        ,
             @s_manageyn    char   (01),
             @s_itemtype    char   (01)

     select @new_inserted = @@rowcount

     if @new_inserted = 0     return

     select @new_iodate   = convert(varchar(10),inserted.iodate,111),
            @new_itemcode = inserted.itemcode,
            @new_ioqty    = convert(varchar(13),inserted.ioqty),
            @new_srdate   = inserted.srdate       ,
            @new_ioto     = inserted.ioto,
            @new_iofrom   = inserted.iofrom,
            @new_reqtype  = inserted.reqtype,
            @new_retcode  = inserted.retcode,
            @new_seqno    = inserted.srno1,
            @new_order    = inserted.srno2,
            @s_manageyn   = b.manageyn,
            @s_itemtype   = b.itemtype
       from inserted, scitemmt b
      where b.itemcode = inserted.itemcode

     update scitreqt
        set convqty  = isnull(convqty,0) + convert(numeric(12,2),@new_ioqty),
            endyn    = case ioqty when isnull(convqty,0) + convert(numeric(12,2),@new_ioqty) then 'Y'
                                  else '' end
      where iodate   = @new_srdate
        and itemcode = @new_itemcode
        and ioto     = @new_ioto
        and reqtype  = @new_reqtype
        and retcode  = @new_retcode
        and seqno    = @new_seqno
        and order_no = @new_order

     if @@rowcount = 0 begin
          rollback transaction
          raiserror 20101 "Update scitreqt Error"
          return
     end

     /* 청구/의뢰 일경우 */
     if (@new_retcode = '1' or @new_retcode = '3') and
        (@s_itemtype = '1'  or @s_itemtype = '3') begin
        update scfxqtyt
        set    rtnqty = isnull(rtnqty,0) + convert(numeric(12,2),@new_ioqty)
    where  deptcode = @new_ioto
        and    itemcode = @new_itemcode

        if (@@rowcount = 0) begin
           insert into scfxqtyt (
                 deptcode, itemcode, rtnqty)
           values (
                  @new_ioto, @new_itemcode,
                  convert(numeric(12,2),@new_ioqty))
           if @@error != 0 begin
              rollback transaction
              raiserror 20103 "insert scfxqtyt Error"
              return
           end
        end

        update scfxqtyt
        set    rtnqty = isnull(rtnqty,0) - convert(numeric(12,2),@new_ioqty)
        where  deptcode = @new_iofrom
        and    itemcode= @new_itemcode

        if (@@rowcount = 0) begin
           insert into scfxqtyt (
                  deptcode, itemcode, rtnqty)
           values (
                  @new_iofrom, @new_itemcode,
                  convert(numeric(12,2),@new_ioqty))
           if @@error != 0 begin
              rollback transaction
              raiserror 20103 "insert scfxqtyt Error"
              return
           end
        end
     end

     if (@new_retcode = '2') and
        (@s_itemtype = '1' or @s_itemtype = '3') begin
        update scfxqtyt
           set rtnqty = isnull(rtnqty,0) - convert(numeric(12,2),@new_ioqty)
         where deptcode = @new_ioto
           and itemcode = @new_itemcode

        if (@@rowcount = 0)
        begin
           insert into scfxqtyt
                   (deptcode, itemcode, rtnqty)
             values
          (@new_ioto, @new_itemcode,
                    convert(numeric(12,2),@new_ioqty))
             if @@error != 0
             begin
                  rollback transaction
                  raiserror 20103 "insert scfxqtyt Error"
      return
             end
        end

        update scfxqtyt
           set rtnqty = isnull(rtnqty,0) + convert(numeric(12,2),@new_ioqty)
         where deptcode = @new_iofrom
           and itemcode = @new_itemcode

        if (@@rowcount= 0)
        begin
             insert into scfxqtyt
                   (deptcode, itemcode, rtnqty)
             values
                   (@new_iofrom, @new_itemcode,
                    convert(numeric(12,2),@new_ioqty))
             if @@error!= 0
             begin
                  rollback transaction
                  raiserror 20103 "insert scfxqtyt Error"
                  return
             end
        end

     end
end

