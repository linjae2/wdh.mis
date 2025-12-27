/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_scitinpt_i                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:05AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_scitinpt_i                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_scitinpt_i')
begin
    DROP procedure tr_scitinpt_i
end
gocreate trigger tr_scitinpt_i
    on scitinpt
   for insert as
begin
     declare @s_inserted int,
             @s_iodate   varchar(10),
             @s_itemcode varchar(10),
             @s_retcode  varchar(2),
             @s_seqno    numeric(5),
             @s_itemkind varchar(2),
             @s_ioqty    varchar(13)
 
     select @s_inserted = @@rowcount
 
     if @s_inserted = 0
        return
 
     select @s_iodate   = convert(varchar(7),inserted.iodate,111) + '/01',
            @s_itemcode = inserted.itemcode,
            @s_retcode  = substring(inserted.retcode, 1, 1),
            @s_seqno    = inserted.seqno,
            @s_itemkind = inserted.itemkind,
            @s_ioqty    = convert(varchar(13),inserted.ioqty)
       from inserted
 
     if (@s_itemkind != '2') begin
        if (@s_retcode = '1') begin
           execute pr_scitinvt_u @p_inout    = 'I',
                                 @p_stkdept  = 'CSP',
                                 @p_itemcode = @s_itemcode,
                                 @p_iodate   = @s_iodate,
                                 @p_ioqty    = @s_ioqty
        end
        else begin
           execute pr_scitinvt_u @p_inout    = 'O',
                                 @p_stkdept  = 'CSP',
                                 @p_itemcode = @s_itemcode,
                                 @p_iodate   = @s_iodate,
                                 @p_ioqty    = @s_ioqty
        end
        if @@error != 0
        begin
             rollback transaction
             raiserror 20101 "pr_scitinvt_u Error"
             return
        end
     end
end

