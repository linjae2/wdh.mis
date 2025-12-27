/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_mdogoldcls                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 13 2006  4:22PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_mdogoldcls                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_mdogoldcls')
begin
    DROP procedure sp_mdogoldcls
end
go
create procedure   sp_mdogoldcls ( @cls_yymm  varchar(6), @editid varchar(7) )
as

/*--------------------------------------------------------------------------*/
/* 2006.4.4  / 사광환                                                       */
/* 재고 이월마감 proc                                                       */
/* 당월수불을 집계하며,                                                     */
/* 당월말 재고 = 당월기초 + 당월입고 - 당월불출 + 당월반품 + 당월환자반품   */
/* 결과를 이월 table(mdogoldmm)에 update하고                                */
/* 당월말 재고를 다음월 기초재고에 update 한다.                             */
/* 최종마감월 일자를 1개월 add하여 update시킨다.                            */
/* mis로 interface하기위한 데이터를 집계한다.                               */
/*--------------------------------------------------------------------------*/

begin

    declare     @base_qty       numeric(12,2),
                @in_qty         numeric(12,2),
                @req_qty       numeric(12,2),
                @out_qty        numeric(12,2),
                @use_qty        numeric(12,2),
                @waste_qty      numeric(12,2),
                @rtn_qty        numeric(12,2),
                @pat_ret_qty    numeric(12,2),
                @base_amt       numeric(12,2),
                @in_amt         numeric(12,2),
                @req_amt        numeric(12,2),
                @out_amt        numeric(12,2),
                @use_amt        numeric(12,2),
         @waste_amt      numeric(12,2),
                @rtn_amt        numeric(12,2),
                @pat_ret_amt    numeric(12,2),
                @mtr_cd         varchar(10),
                @base_yymm      datetime,
                @now_yymm   datetime,
                @now_yymm_end   datetime,
                @next_yymm      datetime,
                @if_flag        varchar(1),
                @price          numeric(12,2)

    set  @now_yymm     = convert(datetime,@cls_yymm + '01')                                                    -- 마감월 1일
    set  @now_yymm_end = dateadd(dd,-1, convert(datetime, CONVERT(CHAR(6), dateadd(mm,+1,@now_yymm),112) +'01')) -- 마감월 마지막일자
    set  @next_yymm    = dateadd(mm,1,@now_yymm)                                                            -- 마감차월 1일

/* MIS로 DATA INTERFACE되었는지 확인한다.                                   */
/* 이미 인터페이스하였으면 인터페이스된 자료를 삭제한 후 다시 작업 한다.    */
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

    create table #temp_goldsum (
                 mtr_cd         varchar(10),
                 base_q         numeric(10,2),
                 base_a         numeric(10,2),
                 in_q           numeric(10,2),
                 in_a     numeric(10,2),
                 req_q          numeric(10,2),
                 req_a          numeric(10,2),
                 out_q          numeric(10,2),
                 out_a          numeric(10,2),
                 use_q          numeric(10,2),
                 use_a          numeric(10,2),
                 waste_q        numeric(10,2),
                 waste_a        numeric(10,2),
                 rtn_q          numeric(10,2),
                 rtn_a          numeric(10,2),
        pat_ret_q      numeric(10,2),
                 pat_ret_a      numeric(10,2))

    begin transaction

        /* 기존자료 이월자료 삭제 */
        delete  mdogoldmm
        where   base_yymm >= @next_yymm

        /* 당월 수불데이터 집계하여 tmp table에 insert한다. -- 불출, 입고, 기초  */
        insert into #temp_goldsum
                select  mtr_cd,
                        0.0              base_q,
                        0.0              base_a,
                        0.0      in_q,
                        0.0              in_a,
                        sum(req_qty)     req_q,
                        0                req_a,
                        sum(out_qty)     out_q,
                        0                out_a,
                        sum(use_qty)     use_q,
                        0                use_a,
                        sum(waste_qty)   waste_q,
                        0                waste_a,
                        sum(rtn_qty)     rtn_q,
                    0     rtn_a,
                        sum(pat_ret_qty) pat_ret_q,
                        0                pat_ret_a
                from    mdogoldo
                where   trans_date >= @now_yymm
                and     trans_date <= @now_yymm_end
                group by mtr_cd

                union all

                select  mtr_cd,
                        0.0,
                        0.0,
                        sum(in_qty) in_q,
                        0 in_a,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                 0.0,
                        0.0,
                        0.0,
                        0.0
                from    mdogoldi
                where   in_date >= @now_yymm
                and     in_date <= @now_yymm_end
   group by mtr_cd

                union all

                select  mtr_cd,
                        base_qty,
                        base_amt,
                        0.0,
                        0.0,
                        0.0,
             0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0
                from    mdogoldmm
                where   base_yymm = @now_yymm

declare sel_cur cursor for

  select    mtr_cd,
            sum(base_q),
            sum(base_a),
       sum(in_q),
            sum(in_a),
            sum(req_q),
            sum(req_a),
            sum(out_q),
            sum(out_a),
            sum(use_q),
            sum(use_a),
            sum(waste_q),
            sum(waste_a),
    sum(rtn_q),
            sum(rtn_a),
            sum(pat_ret_q),
            sum(pat_ret_a)
  from      #temp_goldsum
  group by  mtr_cd

open  sel_cur

fetch sel_cur into
            @mtr_cd,
            @base_qty,  @base_amt,  @in_qty,@in_amt,    @req_qty,  @req_amt,  @out_qty,     @out_amt,
            @use_qty,   @use_amt,   @waste_qty, @waste_amt, @rtn_qty,  @rtn_amt,  @pat_ret_qty, @pat_ret_amt

while @@sqlstatus = 0
    begin

            select  @price = price
from    mdogoldm
            where   mtr_cd = @mtr_cd

            /* 당월 집계자료 update or insert */
            if exists  (select  *
                        from    mdogoldmm
                        where   base_yymm = @now_yymm
          and     mtr_cd    = @mtr_cd
                        and     mtr_subcd = '01')
            begin
              update  mdogoldmm
              set     in_qty      = @in_qty,
                      in_amt      = @in_amt,
 out_qty     = @out_qty,
                      out_amt     = @out_amt,
                      use_qty     = @use_qty,
                      use_amt     = @use_amt,
                      waste_qty   = @waste_qty,
                      waste_amt   = @waste_amt,
                      rtn_qty     = @rtn_qty,
                      rtn_amt     = @rtn_amt,
                      pat_ret_qty = @pat_ret_qty,
                      pat_ret_amt = @pat_ret_amt,
                      stock_qty   = @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,
                      stock_amt   = @base_amt + @in_amt - @out_amt + @rtn_amt + @pat_ret_amt,
                      editid      = @editid,
                      editdate    = getdate()
              where mtr_cd      = @mtr_cd
              and     base_yymm   = @now_yymm
              and     mtr_subcd   = '01'
            end
            else
            begin
              insert  into mdogoldmm
                     (base_yymm,    mtr_cd,     mtr_subcd,
                      base_qty,     base_amt,   in_qty,     in_amt,
                      out_qty,      out_amt,    use_qty,    use_amt,
                      waste_qty,    waste_amt,  rtn_qty,    rtn_amt,
                      pat_ret_qty,pat_ret_amt,stock_qty,  stock_amt,
                      price,        fst_editid, editdate,   editid,     fst_date)
              values (@now_yymm,    @mtr_cd,    '01',
                      @base_qty,    @base_amt,  @in_qty,    @in_amt,
           @out_qty,     @out_amt,   @use_qty,   @use_amt,
                      @waste_qty,   @waste_amt, @rtn_qty,   @rtn_amt,
                      @pat_ret_qty, @pat_ret_amt,@base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,
      @base_amt + @in_amt - @out_amt + @rtn_amt + @pat_ret_amt,
                      @price,       @editid,    getdate(),  @editid,    getdate())
            end
            IF @@ERROR <> 0
               begin
                 close sel_cur
           deallocate cursor sel_cur
                 rollback transaction
                 return -1
               end

            /* 차월 이월재고 update or insert */
            if exists  (select  *
                        from    mdogoldmm
                        where   base_yymm = @next_yymm
                        and     mtr_cd    = @mtr_cd
                        and     mtr_subcd = '01')
            begin
              update  mdogoldmm
              set     base_qty    = @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty,
                      base_amt    = @base_amt + @in_amt - @out_amt + @rtn_amt + @pat_ret_amt,
                      in_qty      = 0,
                      in_amt      = 0,
                      out_qty     = 0,
                      out_amt     = 0,
                      use_qty     = 0,
                      use_amt     = 0,
                      waste_qty   = 0,
                      waste_amt   = 0,
                      rtn_qty     = 0,
                   rtn_amt     = 0,
                      pat_ret_qty = 0,
                      pat_ret_amt = 0,
                      stock_qty   = 0,
                      stock_amt   = 0,
                      price       = @price,
         editid      = @editid,
                      editdate    = getdate()
              where   mtr_cd      = @mtr_cd
              and     base_yymm   = @next_yymm
              and     mtr_subcd   = '01'
            end
            else
       begin
              insert  into mdogoldmm
                     (base_yymm,    mtr_cd,     mtr_subcd,
                      base_qty,     base_amt,   in_qty,     in_amt,
                      out_qty,      out_amt,    use_qty,    use_amt,
                  waste_qty,    waste_amt,  rtn_qty,    rtn_amt,
                      pat_ret_qty,  pat_ret_amt,stock_qty,  stock_amt,
                      price,        fst_editid, editdate,   editid,     fst_date)
              values (@next_yymm,  @mtr_cd,    '01',
                      @base_qty + @in_qty - @out_qty + @rtn_qty + @pat_ret_qty, @base_amt + @in_amt - @out_amt + @rtn_amt + @pat_ret_amt,
                      0,    0,
                      0,    0,      0,  0,
   0,    0,      0,  0,
                      0,    0,      0,  0,
                      @price, @editid,   getdate(), @editid,  getdate())
            end
            IF @@ERROR <> 0
               begin
                 close sel_cur
     deallocate cursor sel_cur
                 rollback transaction
                 return -1
               end

            /* MIS Interface 자료생성 */
            begin
              insert into mdogoldif
                 select @now_yymm,
                        a.mtr_cd,
                        '01',
                        a.meddept,
                        sum(a.out_qty  - a.rtn_qty - a.pat_ret_qty),
                        sum(round((a.out_qty - a.rtn_qty - a.pat_ret_qty) * b.price,0)),
                        sum(a.out_qty),
                        sum(round(a.out_qty   * b.price,0)),
                        sum(a.use_qty),
                        sum(round(a.use_qty   * b.price,0)),
                        sum(a.waste_qty),
                        sum(round(a.waste_qty * b.price,0)),
                        sum(a.rtn_qty),
                        sum(round(a.rtn_qty   * b.price,0)),
                        sum(a.pat_ret_qty),
                        sum(round(a.pat_ret_qty * b.price,0)),
                        b.price,
                        null,
                        null,
                        null,
                        null,
                        null,
                        'N',
        null,
                        null,
                        null,
                        null
                from    mdogoldo a,
                        mdogoldm b
                where   a.trans_date >= @now_yymm
                anda.trans_date <= @now_yymm_end
                and     a.mtr_cd = b.mtr_cd
                and     a.mtr_cd = @mtr_cd
                group by a.mtr_cd,
                        a.meddept,
                        b.price
            end

 IF @@ERROR <> 0
               begin
                 close sel_cur
                 deallocate cursor sel_cur
                 rollback transaction
                 return -1
               end

        fetch sel_cur into
            @mtr_cd,
            @base_qty,  @base_amt,  @in_qty,    @in_amt,    @req_qty,  @req_amt,  @out_qty,     @out_amt,
            @use_qty,   @use_amt,   @waste_qty, @waste_amt, @rtn_qty,  @rtn_amt,  @pat_ret_qty, @pat_ret_amt

    end

/* I/F table 작업자 및 시간 update */
    update mdogoldif
      set fst_editid = @editid,
          editdate   = getdate(),
          editid     = @editid,
          fst_date   = getdate()
    where base_yymm  = @now_yymm


/* 최종이월 일자 update */
    update  mdogoldcls
    set     close_yymm  = @now_yymm,
            editid      = @editid,
            editdate    = getdate()
    where   close_key_flag = '1'

    if @@ERROR <> 0
       begin
         CLOSE sel_cur
         deallocate cursor sel_cur
  rollback
         return -1
       end

close sel_cur
deallocate cursor sel_cur
commit

return 0
end

/* end of proc */

exec sp_mdogoldcls '200604' , 'D0010'

















