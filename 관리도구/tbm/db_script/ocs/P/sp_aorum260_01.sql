/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum260_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 23 2006  2:40PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum260_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum260_01')
begin
    DROP procedure sp_aorum260_01
end
go

create procedure sp_aorum260_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @bogubn varchar(1) = '0',
  @meddept varchar(5) = null
)
as
begin

    /*
        외래 총진료비 집계표(과별, 행위별)
    */


    select
           pa.patno,
           pa.meddate,
           pa.rcpseq--,           sum(spcamt) spcamt,           sum(totamt) totamt
      into #acoepayt
      from acoepayt pa, vw_cousermt us
     where pa.rcpid = us.userid
       and (us.groupw = 'WO' or pa.misucd = '10')
       and pa.rcpdate >= @fromdate || ' 00:00:00'
       and pa.rcpdate <= @todate   || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       --and isnull(pa.changecd,'0') <> '3' -- 입원전환자 제외.
       and pa.meddept = isnull(rtrim(@meddept), pa.meddept)
       --group by            pa.patno,           pa.meddate,           pa.rcpseq


/*
        select
               ca.patno, ca.meddate, ca.rcpseq,
               sum(ca.addamt) addamt, sum(ca.spcprice) spcprice
          into #acoecalt
          from acoecalt ca
         where exists (select 1
                        from #acoepayt pa
                       where pa.patno = ca.patno
                         and pa.meddate = ca.meddate
                         and pa.rcpseq= ca.rcpseq)
         group by ca.patno,     ca.meddate,     ca.rcpseq



        select pa.patno,pa.meddate, pa.rcpseq,
               sum(pa.totamt) as totamt,
               sum(pa.spcamt) as spcamt,
               sum(ca.addamt) as addamt,
             sum(ca.spcprice) as spcprice,
               sum(pa.spcamt - ca.spcprice) as amt
          from #acoepayt pa, #acoecalt ca
         where pa.patno = ca.patno
           and pa.meddate = ca.meddate
           and pa.rcpseq = ca.rcpseq
         and pa.spcamt <> ca.spcprice
         group by pa.patno,pa.meddate, pa.rcpseq

return
*/



    if (@bogubn = '0') -- 보험구분 없이 전체.
    begin
        select
               case when @bogubn = '0' then '전체'
when @bogubn = '1' then '일반'
                    when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
         when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               ca.meddept,
               de.deptname,
               sum(case when su.largcd = '01' then ca.addamt + ca.spcprice else 0 end) as jinchal,
               sum(case when su.largcd = '03' then ca.addamt + ca.spcprice else 0 end) as toyak,
               sum(case when su.largcd = '04' then ca.addamt + ca.spcprice else 0 end) as jusa,
               sum(case when su.largcd = '08' then ca.addamt + ca.spcprice else 0 end) as chechi,
               sum(case when su.largcd = '05' then ca.addamt + ca.spcprice else 0 end) as machy,
               sum(case when su.largcd = '14' then ca.addamt + ca.spcprice else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp not like 'BP%' then ca.addamt + ca.spcprice else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then ca.addamt + ca.spcprice else 0 end) as buyngri,
               sum(case when su.largcd in ('10','11','12') then ca.addamt + ca.spcprice else 0 end) as bangsasun,
               --sum(case when su.largcd = '99' then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(ca.addamt + ca.spcprice) as addamt,
               0 as addamt2
          from acoecalt ca, acsugamt su, codeptmt de
         where ca.addamt + ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddept = de.meddept
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
      group by ca.meddept, de.deptname
    end
    else if (@bogubn in ('1','2','3','4')) -- 보험구분별.
    begin

        select
               case when @bogubn = '0' then '전체'
                    when @bogubn = '1' then '일반'
      when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
                    when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               ca.meddept,
               de.deptname,
               -- 자보인 경우는 선택진료비를 자보금액에 포함시킨다.
               sum(case when su.largcd = '01' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as jinchal,
               sum(case when su.largcd = '03' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as toyak,
               sum(case when su.largcd = '04' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as jusa,               sum(case when su.largcd = '08' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as ch
echi,
               sum(case when su.largcd = '05' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as machy,
               sum(case when su.largcd = '14' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp like 'BL%' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as gumsa,
          sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as buyngri,               sum(case when su.largcd in ('10','11','12') then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as bangsasun,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then
                  (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as etc,
               sum(case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) as addamt,
               0 as addamt2
          from acoecalt ca, acsugamt su, codeptmt de
         where ca.addamt <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddept = de.meddept
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
        and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
           and left(ca.pattype,1) = (case when @bogubn = '1' then '5'
                                          when @bogubn = '2' then '1'
                    when @bogubn = '3' then '2'
                                          when @bogubn = '4' then '4'
                                          else '0' end)
           and left(ca.patno,1) <> 'S'
         group by ca.meddept, de.deptname

    end --if (@bogubn = '0') -- 보험구분 없이 전체.
    else if (@bogubn = '5') -- 선택진료.
    begin

        select
               case when @bogubn = '0' then '전체'
                    when @bogubn = '1' then '일반'
when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
                    when @bogubn = '6' then '수탁' else '' endas bogubnnm,
               ca.meddept,
               de.deptname,
               sum(case when su.largcd = '01' then ca.spcprice else 0 end) as jinchal,
               sum(case when su.largcd = '03' then ca.spcprice else 0 end) as toyak,
     sum(case when su.largcd = '04' then ca.spcprice else 0 end) as jusa,
               sum(case when su.largcd = '08' then ca.spcprice else 0 end) as chechi,
               sum(case when su.largcd = '05' then ca.spcprice else 0 end) as machy,
        sum(case when su.largcd = '14' then ca.spcprice else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp like 'BL%' then ca.spcprice else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then ca.spcprice else 0 end) as buyngri,
               sum(case when su.largcd in ('10','11','12') then ca.spcprice else 0 end) as bangsasun,
               --sum(case when su.largcd = '99' then ca.spcprice else 0 end) as etc,
   sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then ca.spcprice else 0 end) as etc,
               sum(ca.spcprice) as addamt,
               0 as addamt2
          from acoecalt ca, acsugamt su, codeptmt de
      where ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
      and ca.meddept = de.meddept
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
           -- 자보인 경우는 자보에 포함되기 때문에 자보인경우는 제외하고 집계한다.
           and ca.pattype not like '4%'
           and exists (select1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
           and left(ca.patno,1) <> 'S'
 group by ca.meddept, de.deptname

    end --if (@bogubn = '0') -- 보험구분 없이 전체.
    else if (@bogubn = '6') -- 수탁.
    begin

        select
               case when @bogubn = '0' then '전체'
                    when @bogubn = '1' then '일반'
                    when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
                    when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               ca.meddept,
               de.deptname,
               sum(case when su.largcd = '01' then ca.addamt + ca.spcprice else 0 end) as jinchal,
               sum(case when su.largcd = '03' then ca.addamt + ca.spcprice else 0 end) as toyak,
               sum(case when su.largcd = '04' then ca.addamt + ca.spcprice else 0 end) as jusa,
               sum(case when su.largcd = '08' then ca.addamt + ca.spcprice else 0 end) as chechi,
               sum(case when su.largcd = '05' then ca.addamt + ca.spcprice else 0 end) as machy,
               sum(case when su.largcd = '14' then ca.addamt + ca.spcprice else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp like 'BL%' then ca.addamt + ca.spcprice else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then ca.addamt + ca.spcprice else 0 end) as buyngri,
               sum(case when su.largcd in ('10','11','12') then ca.addamt + ca.spcprice else 0 end) as bangsasun,
               --sum(case when su.largcd = '99' then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(ca.addamt + ca.spcprice) as addamt,
               0 as addamt2
          from acoecalt ca, acsugamt su, codeptmt de
         where ca.addamt + ca.spcprice <> 0
           and ca.sugacode = su.sugacode
          and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddept = de.meddept
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
           and left(ca.patno,1) = 'S'
         group by ca.meddept, de.deptname

    end --if (@bogubn = '0') -- 보험구분 없이 전체.


end

