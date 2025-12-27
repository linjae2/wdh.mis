/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_mdogoldcls_cancel                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 13 2006  4:07PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_mdogoldcls_cancel                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_mdogoldcls_cancel')
begin
    DROP procedure sp_mdogoldcls_cancel
end
go
create procedure   sp_mdogoldcls_cancel ( @cls_yymm  varchar(6), @editid varchar(7) )

as

/*--------------------------------------------------------------------------*/
/* 2006.4.4  / 사광환                                                       */
/* 재고 이월마감 취소 proc                                                  */
/* 이월된 재고집계자료를 clear하고, 월말재고를 clear한다.                   */
/* 다음월로 이월시킨 재고를 삭제한다.                                       */
/* 최종마감월 일자를 1개월 (-)하여 update시킨다.                            */
/*--------------------------------------------------------------------------*/

begin

    declare     @now_yymm       datetime,
                @bef_yymm       datetime,
     @if_flag        varchar(1)

    set  @now_yymm   = convert(datetime,@cls_yymm + '01')
    set  @bef_yymm   = dateadd(mm,-1, @now_yymm)

/* 시스템적용이전 월로 취소하면 초기의 데이타가 삭제되므로 2006.2월이전으로의 취소는 할 수 없다. */
    if@now_yymm <= '2006-02-01'
        begin
          return -3
        end

/* MIS로 DATA INTERFACE되었는지 확인한다.                                   */
/* 이미 인터페이스하였으면 마감취소를 할 수 없다.                           */
    select  @if_flag = max(if_flag)
    from    mdogoldif
    where   base_yymm = @now_yymm

    if @if_flag = 'Y'
       begin
         return -2
       end
       else
       begin
         delete  mdogoldif
         where   base_yymm = @now_yymm
       end

begin transaction

/* 취소월의 수불자료 및 월말자료를 clear한다.  단, 기초재고는 그대로 둔다. */
        update  mdogoldmm
        set     in_qty      = 0.0,
                in_amt      = 0.0,
                out_qty     = 0.0,
                out_amt     = 0.0,
                use_qty     = 0.0,
                use_amt     = 0.0,
                waste_qty   = 0.0,
                waste_amt   = 0.0,
                rtn_qty     = 0.0,
                rtn_amt     = 0.0,
                pat_ret_qty = 0.0,
                pat_ret_amt = 0.0,
                stock_qty   = 0.0,
                stock_amt   = 0.0,
                editdate    = getdate(),
                editid      = @editid
        where   base_yymm   = @now_yymm
        IF  @@ERROR <> 0
            begin
              rollback
              return -1
            end

/* 취소월의 다음월 이월자료는 삭제시킨다.  */
        delete  mdogoldmm
        where   base_yymm  > @now_yymm
        IF  @@ERROR <> 0
 begin
              rollback
              return -1
            end

/* 최종이월 일자 update */
        update  mdogoldcls
        set     close_yymm  = @bef_yymm,
                editid      = @editid,
                editdate    = getdate()
        where   close_key_flag = '1'
        IF  @@ERROR <> 0
            begin
              rollback
              return -1
            end
commit

return 0

END

/* end of proc */




