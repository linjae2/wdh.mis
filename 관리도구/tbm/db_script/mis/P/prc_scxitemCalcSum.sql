/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : prc_scxitemCalcSum                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Nov 16 2006  5:44PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : prc_scxitemCalcSum                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'prc_scxitemCalcSum')
begin
    DROP procedure prc_scxitemCalcSum
end
go
CREATE  PROCEDURE prc_scxitemCalcSum   @St_Date VarChar(10) = '2004-09-01'
                                     , @Et_Date VarChar(10) = '9999-99-99'
                                     , @itemcd  VarChar(07)
                                     , @ideptcd VarChar(07)
AS
     /* -------------------------------------------------------------------------------------------------------- */
     Declare
               @lsCurr_deptcd               VarChar(7)
             , @lsCurr_itemcd VarChar(12)
             , @lsCurr_dte                  datetime
             , @lfCurrCalc_Out_qty          numeric(12, 3)  --조정수량
             , @lfCurr_stck_qty             numeric(12, 3)  --현재보유량
             , @lfCurr_ins_qty   numeric(12, 3)  --입고수량
             , @lfCurr_out_qty              numeric(12, 3)  --불출수량
             , @lfCurr_res_qty              numeric(12, 3)  --반입수량
             , @lfCurr_dep_qty              numeric(12, 3)  --의뢰수량
     , @lfPrev_stck_qty             numeric(12, 3)  --전일보유
             , @lfCurr_rtn_qty              numeric(12, 3)

     Declare   @sMsg Varchar(100)

/* -------------------------------------------------------------------------------------------------------- */
begin
      select   @lsCurr_itemcd               = ''
             , @lfCurrCalc_Out_qty          = 0
             , @lfCurr_stck_qty             = 0
             , @lfCurr_ins_qty              = 0
             , @lfCurr_out_qty             = 0
             , @lfCurr_res_qty              = 0
             , @lfCurr_dep_qty              = 0
             , @lfPrev_stck_qty             = 0
             , @lfCurr_rtn_qty              = 0
             , @lsCurr_deptcd   = @ideptcd

      delete from scxitemcalcsum
      WHERE dte   BETWEEN convert(datetime,@St_Date)
                      AND convert(datetime,@Et_Date)
        AND itemcode   = isnull(rtrim(@itemcd), itemcode )
        AND deptcd     = isnull(rtrim(@lsCurr_deptcd), deptcd )
      if @@ERROR <> 0
      begin
          Rollback transaction
             raiserror 99999 '(prc_scxitemCalcSum 프로시져) Delete scxitemcalcsum Error 발생.'
             return @@ERROR
      end

      ---
/*  불출(1),반납(2),의뢰(3) => retcode


select ioto,retcode,itemcode,DEPT_NM, ioqty FROM (
select ioto,retcode,itemcode, sum(ioqty) ioqty
from   scitoutt
where  iodate   BETWEEN convert(datetime,'2006-08-01')
                AND     convert(datetime,'2006-08-10')
and itemcode = '00SW003'
group  by ioto,retcode,itemcode) a, CCDEPART b
where ioto = DEPT_CD
order  by itemcode,ioto,retcode



select ioto,retcode,itemcode,iodate,ioqty FROM (
select ioto,retcode,itemcode, iodate,sum(ioqty) ioqty
from scitoutt
where  iodate   BETWEEN convert(datetime,'2006-08-01')
                AND     convert(datetime,'2006-08-10')
group  by ioto,retcode,itemcode,iodate ) a
order  by iodate,ioto,retcode,itemcode


--입고내역 조회... ioto
select  ioto,a.retcode, a.itemcode,a.iodate,sum(a.ioqty)
from   scitinpt a, cocodemt b
where  b.codegubn = '661'
and    b.commcode = a.retcode
and   a.iodate   BETWEEN convert(datetime,'2006-11-01')
                  AND     convert(datetime,'2006-12-10')
group  by a.retcode, b.codename,a.itemcode,a.iodate
order  by a.retcode,a.itemcode,a.iodate

select * from scitoutt
where   iodate   BETWEEN convert(datetime,'2006-06-01')
                  AND     convert(datetime,'2006-08-10')

--입고(0),불출(1),반납(2),의뢰(3) => retcode
select * from (

select ioto,itemcode,dte,sum(in_qty) in_qty,sum(out_qty) out_qty,sum(res_qty) res_qty,sum(dep_qty) dep_qty from (

select ioto,retcode gubn,itemcode,iodate dte,0 in_qty,
case when retcode = '1' then sum(ioqty) else 0end out_qty,
case when retcode = '2' then sum(ioqty) else 0 end res_qty,
case when retcode = '3' then sum(ioqty) else 0 end dep_qty
from   scitoutt
where  iodate   BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
       and itemcode = '00SW003'
group  by ioto,retcode,itemcode,iodate
union all
select  ioto,'0'  gubn, a.itemcode,a.iodate dte,sum(a.ioqty) in_qty,0 out_qty,0 res_qty,0 dep_qty
from   scitinpt a
where   a.iodate   BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
                and itemcode = '00SW003'
group  by a.retcode, a.itemcode,a.iodate
) a group  by ioto,itemcode,dte
) bb
where itemcode = '00SW003'
order by dte,itemcode,ioto



--입고(0),불출(1),반납(2),의뢰(3) => retcode
select ioto,itemcode,dte,sum(in_qty) in_qty,sum(out_qty) out_qty,sum(res_qty) res_qty,sum(dep_qty) dep_qty from (
select ioto,itemcode,dte,sum(in_qty) in_qty,sum(out_qty) out_qty,sum(res_qty) res_qty,sum(dep_qty) dep_qty from (
select ioto,retcode gubn,itemcode,iodate dte,0 in_qty,
case when retcode = '1' then sum(ioqty) else 0 end out_qty,
case when retcode = '2' then sum(ioqty) else 0 end res_qty,
case when retcode = '3' then sum(ioqty) else 0 end dep_qty
from   scitoutt
where  iodate   BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
group  by ioto,retcode,itemcode,iodate
union all
select  ioto,'0'  gubn, a.itemcode,a.iodate dte,sum(a.ioqty) in_qty,0out_qty,0 res_qty,0 dep_qty
from   scitinpt a
where   a.iodate   BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
group  by a.retcode, a.itemcode,a.iodate
) a group  by ioto,itemcode,dte
) bb
where itemcode like '%00SW003%'
group  by ioto,itemcode,dte
order by dte,itemcode,ioto


select * --ioto,'0'  gubn, a.itemcode,a.iodate dte,sum(a.ioqty) in_qty,0 out_qty,0 res_qty,0 dep_qty
from   scitinpt a
where   a.iodate   BETWEEN convert(datetime,'2004-01-01')
                  AND     convert(datetime,'2006-11-10')
and    itemcode like '00SW002%'
group  by ioto,a.retcode, a.itemcode,a.iodate


select ioto,retcode, itemtype,itemcode,iodate dte,0 in_qty,
case when retcode = '1' then sum(ioqty) else 0 end out_qty,
case when retcode = '2' then sum(ioqty) else 0 end res_qty,
case when retcode = '3' then sum(ioqty) else 0 end dep_qty
from   scitoutt
where  iodate   BETWEEN convert(datetime,'2006-10-01')
                AND     convert(datetime,'2006-11-10')
and    itemcode like '00SW002%'
group  by ioto,retcode,itemtype,itemcode,iodate


--입고(0),불출(1),반납(2),의뢰(3) => retcode

select ioto,itemcode,dte,sum(in_qty) in_qty,sum(out_qty) out_qty,sum(res_qty) res_qty,sum(dep_qty) dep_qty from (

select ioto,retcode, itemtype,itemcode,iodate dte,0 in_qty,
case when retcode = '1' then sum(ioqty) else 0 end out_qty,
case when retcode = '2' then sum(ioqty) else 0 end res_qty,
case when retcode = '3' then sum(ioqty) else 0 end dep_qty
from   scitoutt
where  iodate   BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
and    itemcode like '00SW002%'
and     ioto      = isnull(rtrim('12AA'), ioto )
group  by ioto,retcode,itemtype,itemcode,iodate

union all

select ioto,substring(retcode,1,1) retcode,itemtype,a.itemcode,a.iodate dte,sum(a.ioqty) in_qty,0 out_qty,0 res_qty,0 dep_qty
from   scitinpt a
where   a.iodate BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
and    itemcode like '00SW002%'
group  by ioto,a.retcode, itemtype,a.itemcode,a.iodate
) a
group  by ioto,itemcode,dte
order by ioto,itemcode,dte

prc_scxitemCalcSum '2006-11-10','2006-12-20','00SS034','12AA'

select * from scxitemcalcsum
where itemcode = '00SS034'

*/
      select ioto,'0'  gubn, itemcode,iodate dte,
            CONVERT(NUMERIC(12,3),sum(ioqty),0) in_qty,
            CONVERT(NUMERIC(12,3),0)  out_qty,
            CONVERT(NUMERIC(12,3),0)  res_qty,
         CONVERT(NUMERIC(12,3),0)  dep_qty
      INTO #temp_scxitemcalcsum
      from   scitinpt
      where   iodate   BETWEEN convert(datetime,@St_Date)
                       AND     convert(datetime,@Et_Date)
      AND     itemcode  = isnull(rtrim(@itemcd), itemcode)
      and     ioto      = isnull(rtrim(@lsCurr_deptcd), ioto )
      group  by ioto,retcode, itemcode,iodate

      --입고(0),불출(1),반납(2),의뢰(3) => retcode
      INSERT INTO #temp_scxitemcalcsum
      select  ioto,retcodegubn,itemcode,iodate dte,       0 in_qty,
              case when retcode in ('1') then sum(ioqty) else 0 end out_qty,
              case when retcode = '2' then sum(ioqty) else 0 end res_qty,
              case when retcode = '3' then sum(ioqty) else0 end dep_qty
      from   scitoutt
      where  iodate   BETWEEN convert(datetime,@St_Date)
                      AND     convert(datetime,@Et_Date)
      AND     itemcode  = isnull(rtrim(@itemcd), itemcode)
      and     ioto      = isnull(rtrim(@lsCurr_deptcd), ioto )
      group  by ioto,retcode,itemcode,iodate

      Declare cur_proc_calc_stck cursor
      For
          select ioto,itemcode,dte,sum(in_qty) in_qty,sum(out_qty) out_qty,sum(res_qty) res_qty,sum(dep_qty) dep_qty
          from #temp_scxitemcalcsum
          group  by ioto,itemcode,dte
          order by ioto,dte,itemcode

      Open cur_proc_calc_stck

      Fetch cur_proc_calc_stck Into    @lsCurr_deptcd
                                     , @lsCurr_itemcd
                           , @lsCurr_dte
                                     , @lfCurr_ins_qty
                                     , @lfCurr_out_qty
                                     , @lfCurr_res_qty
                                     , @lfCurr_dep_qty



    While @@Sqlstatus != 2
    Begin
          SELECT  @lfPrev_stck_qty      = 0
                , @lfCurrCalc_Out_qty   = 0


          /*전일 보유량 조회  */
          SELECT @lfPrev_stck_qty   = stck_qty
                FROM scxitemcalcsum
          WHERE 1 = 1
            AND deptcd    = @lsCurr_deptcd
            AND itemcode  = @lsCurr_itemcd
            AND dte       < @lsCurr_dte
            GROUP BY deptcd, itemcode, dte
          HAVING  dte     = MAX(dte)

    -- 현 보유량 계산 = 전일보유량 + 입고 - 불출  + 반납 - 의뢰
         SELECT @lfCurr_stck_qty =    @lfPrev_stck_qty
                                    + @lfCurr_ins_qty
                                    - @lfCurr_out_qty
            + @lfCurr_res_qty
  --                                  - @lfCurr_dep_qty


--          Print ' lfPrev_stck_qty = %1!, lfCurr_ins_qty= %2!,lfCurr_out_qty = %3!, lfCurr_res_qty =  %4!,lfCurr_dep_qty %5!,lfCurr_stck_qty = %6!  ',
--          @lfPrev_stck_qty, @lfCurr_ins_qty, @lfCurr_out_qty, @lfCurr_res_qty,@lfCurr_dep_qty,@lfCurr_stck_qty
/*


prc_scxitemCalcSum '2006-11-10','2006-12-20','00SW003','12AA'

select * from scxitemcalcsum
where itemcode = '00SW003'

select *
from   scitoutt
where  iodate   BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
and    itemcode like '00SW003%'



--입고(0),불출(1),반납(2),의뢰(3) => retcode

select ioto,itemcode,dte,sum(in_qty) in_qty,sum(out_qty) out_qty,sum(res_qty) res_qty,sum(dep_qty) dep_qty from (

select ioto,retcode, itemtype,itemcode,iodate dte,0 in_qty,
case when retcode in ('1') then sum(ioqty) else 0 end out_qty,
case when retcode = '2' then sum(ioqty) else 0 end res_qty,
case when retcode = '3' then sum(ioqty) else 0 end dep_qty
from   scitoutt
where  iodate   BETWEEN convert(datetime,'2006-11-10')
                AND     convert(datetime,'2006-12-10')
and    itemcode like '00SS034%'
group  by ioto,retcode,itemtype,itemcode,iodate

union all

select ioto,substring(retcode,1,1) retcode,itemtype,a.itemcode,a.iodate dte,sum(a.ioqty) in_qty,0 out_qty,0 res_qty,0 dep_qty
from   scitinpt a
where   a.iodate BETWEEN convert(datetime,'2006-11-10')
    AND     convert(datetime,'2006-12-10')
and    itemcode like '00SW014%'
group  by ioto,a.retcode, itemtype,a.itemcode,a.iodate
) a
group  by ioto,itemcode,dte
order by ioto,itemcode,dte

*/
           INSERT INTO scxitemcalcsum ( itemcode ,
                                      deptcd ,
                                        dte ,
                                        stck_qty ,
                                        in_qty   ,
                                        out_qty ,
                                   res_qty ,
                                        dep_qty ,
                                        rtn_qty )
                           VALUES     ( @lsCurr_itemcd
                                      , @lsCurr_deptcd
                                      , @lsCurr_dte
                                      , @lfCurr_stck_qty
                                      , @lfCurr_ins_qty
                                      , @lfCurr_out_qty
             , @lfCurr_res_qty
                                      , @lfCurr_dep_qty
                                      , 0   )

            if @@ERROR <> 0
            Begin
               Rollback transaction
               raiserror 99999'prc_scxitemCalcSum 프로시져) cur_proc_calc_stck Error'
               Close cur_proc_calc_stck
               deallocate cursor cur_proc_calc_stck
               Return @@ERROR
            End

            Fetch cur_proc_calc_stck Into    @lsCurr_deptcd
                                           , @lsCurr_itemcd
                                           , @lsCurr_dte
                                           , @lfCurr_ins_qty
                                           , @lfCurr_out_qty
                                     , @lfCurr_res_qty
                                           , @lfCurr_dep_qty
   End  -- while
   Close cur_proc_calc_stck
   deallocate cursor cur_proc_calc_stck
   drop table #temp_scxitemcalcsum
end


