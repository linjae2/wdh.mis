/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_stock_rec                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr  3 2006  9:55PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_stock_rec                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_stock_rec')
begin
    DROP procedure tmp_stock_rec
end
go
CREATE PROCEDURE    tmp_stock_rec

AS

BEGIN


declare     @base_qty       numeric(12,2),
            @in_qty         numeric(12,2),
            @req_qtuy       numeric(12,2),
            @out_qty        numeric(12,2),
            @use_qty     numeric(12,2),
            @waste_qty      numeric(12,2),
            @rtn_qty        numeric(12,2),
            @pat_ret_qty    numeric(12,2),
            @mtr_cd         varchar(10)


BEGIN TRANSACTION

declare sel_cur cursor for



select  mtr_cd,
        sum(base_q),
        sum(in_q),
        sum(req_q),
        sum(out_q),
        sum(use_q),
        sum(waste_q),
        sum(rtn_q),
        sum(pat_ret_q)
from  (select   mtr_cd,
                0               base_q,
               0               in_q,
                sum(req_qty)    req_q,
                sum(out_qty)    out_q,
                sum(use_qty)    use_q,
                sum(waste_qty)  waste_q,
                sum(rtn_qty)    rtn_q,
 sum(pat_ret_qty) pat_ret_q
        from    mdogoldo
        where   trans_date >= '2006-03-01'
        group by mtr_cd

        union all

        select  mtr_cd,
                0,
                sum(in_qty) in_q,
                0,
        0,
                0,
                0,
                0,
                0
        from    mdogoldi
        where   in_date >= '2006-03-01'
        group by mtr_cd

        union all

        select  mtr_cd,
                base_qty,
                0,
                0,
                0,
                0,
                0,
                0,
                0
        from    mdogoldmm
        where   base_yymm = '2006-03-01' ) a
group by mtr_cd


open sel_cur

print 'start'

fetch sel_cur into
            @mtr_cd,    @base_qty,  @in_qty,    @req_qtuy,  @out_qty,
            @use_qty,   @waste_qty, @rtn_qty,   @pat_ret_qty

WHILE @@sqlstatus = 0
    begin

            update  mdogoldj
            setstock_qty = @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,
                    editid    = 'US001',
                    editdate  = getdate()
            where   mtr_cd    = @mtr_cd

            IF @@ERROR <> 0
               begin
            print ' TABLE(mdogoldj) insert error! '
                 CLOSE sel_cur
                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end

        fetch sel_cur into
@mtr_cd,    @base_qty,  @in_qty,    @req_qtuy,  @out_qty,
            @use_qty,   @waste_qty, @rtn_qty,   @pat_ret_qty

    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'

END



