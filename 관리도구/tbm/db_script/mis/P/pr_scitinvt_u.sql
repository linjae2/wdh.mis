/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : pr_scitinvt_u                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : pr_scitinvt_u                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'pr_scitinvt_u')
begin
    DROP procedure pr_scitinvt_u
end
go

--drop procedure pr_scitinvt_u

create procedure pr_scitinvt_u @p_inout    char(01),
                               @p_stkdept  varchar(06),
                               @p_itemcode varchar(10),
                               @p_iodate   varchar(10),
                               @p_ioqty    varchar(13) as
declare
        @s_exist  numeric(01)
/*--------------------------------------------------------*/
/* 재고table에서 수불월을 select한다.                     */
/*--------------------------------------------------------*/
select @s_exist = count(*)
  from scitinvt
 where stkdept  = @p_stkdept
   and itemcode = @p_itemcode
   and iodate   = convert(datetime, @p_iodate)
/*--------------------------------------------------------*/
/* 출고자료인경우                                     */
/*--------------------------------------------------------*/
if (@p_inout = 'O') begin
   if (@s_exist = 1) begin
       update scitinvt
          set nxtotqty = isnull(nxtotqty, 0) + convert(numeric(12,2), @p_ioqty)
        where stkdept  = @p_stkdept
          and itemcode = @p_itemcode
          and iodate   = convert(datetime, @p_iodate)
       if @@rowcount < 1 begin
          rollback transaction
          raiserror 20501 "Update scitinvt Error"
          return -101
       end
   end
   else begin
      insert into scitinvt (
             stkdept , itemcode  , iodate  , nxtotqty)
      values (
             @p_stkdept,
             @p_itemcode,
             convert(datetime, @p_iodate),
             convert(numeric(12,2),@p_ioqty))
      if @@error != 0 begin
         rollback transaction
         raiserror 20502 "Insert scitinvt Error"
         return -102
      end
   end
end
/*--------------------------------------------------------*/
/* 입고자료인경우                                     */
/*--------------------------------------------------------*/
if (@p_inout = 'I') begin
   if (@s_exist = 1) begin
      update scitinvt
         set nxtinqty = isnull(nxtinqty,0) + convert(numeric(12,2),@p_ioqty)
     where stkdept  = @p_stkdept
         and itemcode = @p_itemcode
      if @@rowcount < 1 begin
         rollback transaction
         raiserror 20505 "Update scitinvt Error"
         return -105
      end
   end
   else begin
      insert into scitinvt (
             stkdept  , itemcode  , iodate  , nxtinqty)
      values (
             @p_stkdept,
             @p_itemcode,
             convert(datetime,@p_iodate),
             convert(numeric(12,2),@p_ioqty))
      if @@error != 0 begin
         rollback transaction
         raiserror 20506 "Insert scitinvt Error"
         return -106
      end
   end
end

