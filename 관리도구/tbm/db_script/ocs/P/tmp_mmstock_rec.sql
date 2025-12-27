/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_mmstock_rec                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr  3 2006  9:45PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_mmstock_rec                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_mmstock_rec')
begin
    DROP procedure tmp_mmstock_rec
end
go
CREATE PROCEDURE    tmp_mmstock_rec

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
            @mtr_cd         varchar(10),
            @base_yymm      datetime,
            @rec_date       datetime,
            @rec_date_end   datetime,
            @a              varchar(50),
            @next_date      datetime

select  @rec_date     = '2006-03-01'
select  @next_date    = dateadd(mm,1,@rec_date)
select  @rec_date_end = dateadd(dd,-1, convert(datetime, CONVERT(CHAR(6), dateadd(mm,+1,@rec_date),112) +'01'))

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
        where   trans_date >= '2006-03-01' -- @rec_date
      and     trans_date <= '2006-03-31' -- @rec_date_end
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
        where   in_date >= '2006-03-01' -- @rec_date
        and     in_date <= '2006-03-31' -- @rec_date_end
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
        where   base_yymm = '2006-03-01' /*@rec_date*/) a
group by mtr_cd


open sel_cur

fetch sel_cur into
            @mtr_cd,    @base_qty,  @in_qty,    @req_qtuy,  @out_qty,
            @use_qty,   @waste_qty, @rtn_qty,   @pat_ret_qty

WHILE @@sqlstatus = 0
    begin
            /* 당월 집계 */
            if not exists  (select  *
                            from    mdogoldmm
                            where   base_yymm = '2006-03-01' -- @rec_date
                            and     mtr_cd = @mtr_cd
                            and mtr_subcd = '01')
            begin
              insert  into mdogoldmm
                     (base_yymm,    mtr_cd,     mtr_subcd,
                      base_qty,     base_amt,   in_qty,     in_amt,
                      out_qty,      out_amt,    use_qty,    use_amt,
                      waste_qty,    waste_amt,  rtn_qty,    rtn_amt,
                      pat_ret_qty,  pat_ret_amt,stock_qty,  stock_amt,
                      price,        fst_editid, editdate,   editid,     fst_date)
     values ('2006-03-01' /*@rec_date*/,    @mtr_cd,    '01',
                      @base_qty,    0,          @in_qty,    0,
                      @out_qty,     0,          @use_qty,   0,
                      @waste_qty,   0,          @rtn_qty,   0,
                      @pat_ret_qty, 0,          @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,  0,
                      0,            'us001',    getdate(),  'us001',     getdate())
            end
            else
            begin
         update  mdogoldmm
              set     in_qty      = @in_qty,
                      out_qty     = @out_qty,
                      use_qty     = @use_qty,
                      waste_qty   = @waste_qty,
                      rtn_qty     = @rtn_qty,
                      pat_ret_qty = @pat_ret_qty,
                      stock_qty   = @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,
                      editid      = 'US001',
                      editdate    = getdate()
       where   mtr_cd      = @mtr_cd
              and     base_yymm   = '2006-03-01' -- @rec_date
              and     mtr_subcd   = '01'
            end

            IF @@ERROR <> 0
               begin
                 print ' TABLE(mdogoldmm)error! '
                 CLOSE sel_cur
                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end

            /* 차월 이월 */
            if not exists  (select  *
             from    mdogoldmm
                            where   base_yymm = '2006-04-01' -- @next_date
                            and     mtr_cd = @mtr_cd
                            and     mtr_subcd = '01')
            begin
              insert  into mdogoldmm
                     (base_yymm,    mtr_cd,     mtr_subcd,
                      base_qty,     base_amt,   in_qty,     in_amt,
                      out_qty,      out_amt,    use_qty,    use_amt,
                      waste_qty,    waste_amt,  rtn_qty,    rtn_amt,
                      pat_ret_qty,  pat_ret_amt,stock_qty,  stock_amt,
                      price,        fst_editid, editdate,   editid,     fst_date)
              values ('2006-04-01'/*@next_date*/,   @mtr_cd,    '01',
                      @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,     0,      0,    0,
                      0,    0,      0,  0,
                      0,    0,      0,  0,
                      0,    0,      0,  0,
     0, 'us001',   getdate(), 'us001',  getdate())
            end
            else
            begin
              update  mdogoldmm
              set     base_qty    = @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,
 in_qty      = 0,
                      out_qty     = 0,
                      use_qty     = 0,
                      waste_qty   = 0,
                      rtn_qty     = 0,
                      pat_ret_qty = 0,
                      stock_qty   =0,
                      editid      = 'US001',
                      editdate    = getdate()
              where   mtr_cd      = @mtr_cd
              and     base_yymm   = '2006-04-01' -- @next_date
              and     mtr_subcd   = '01'
     end

            IF @@ERROR <> 0
               begin
                 print ' TABLE(mdogoldmm) error! '
                 CLOSE sel_cur
                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end


        fetch sel_cur into
            @mtr_cd,    @base_qty,  @in_qty,    @req_qtuy,  @out_qty,
            @use_qty,   @waste_qty, @rtn_qty,   @pat_ret_qty

    end

/* 최종이월 일자 update */
    update  mdogoldcls
    set     close_yymm = '2006-03-01', -- @rec_date,
            editid = 'us001',
            editdate = getdate()
    where   close_key_flag = '1'

    IF @@ERROR <> 0
       begin
         CLOSE sel_cur
         deallocate cursor sel_cur
         ROLLBACK TRANSACTION
       RETURN
    end

close sel_cur
deallocate cursor sel_cur
commit transaction

END



--select * from mdogoldmm


