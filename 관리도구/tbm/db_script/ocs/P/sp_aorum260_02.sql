/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum260_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 11:57AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum260_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum260_02')
begin
    DROP procedure sp_aorum260_02
end
go
create procedure sp_aorum260_02(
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
           pa.rcpseq
      into #acoepayt
      from acoepayt pa, vw_cousermt us
     where pa.rcpid = us.userid
       and (us.groupw = 'WO' or pa.misucd = '10')
       and pa.rcpdate >= @fromdate || ' 00:00:00'
       and pa.rcpdate <= @todate   || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       --and isnull(pa.changecd,'0') <> '3' -- 입원전환자 제외.


    select m.userid, d.meddept
      into #deptmt
      from cousermt m, codeptmt d
     where (case when m.meddept = '28' then '04' else m.meddept end) = d.meddept
       and d.useyn = 'Y'
       and m.groupw = 'DO'
--       and m.yyyymmdd > @todate || ' 23:59:59'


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
               (case when ca.meddept = '28' then '04' else ca.meddept end) as meddept,
               ca.incomdr,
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
               sum(ca.addamt + ca.spcprice) as addamt2
          into #aorum260_01
          from acoecalt ca, acsugamt su
         where ca.addamt + ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)  -- calt자료의 meddept에 조건을 지정한다.
           and ca.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                and pa.rcpseq = ca.rcpseq)
         group by (case when ca.meddept = '28' then '04' else ca.meddept end), ca.incomdr



        insert into #aorum260_01
        select
               case when @bogubn = '0' then '전체'
        when @bogubn = '1' then '일반'
                    when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
                 when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               de.meddept,
               ca.incomdr,
               sum(case when su.largcd = '01' then ca.addamt + ca.spcprice else 0 end) as jinchal,
               sum(case when su.largcd = '03' then ca.addamt + ca.spcprice else 0 end) as toyak,
               sum(case when su.largcd = '04' then ca.addamt + ca.spcprice else 0 end) as jusa,
               sum(case when su.largcd = '08' then ca.addamt + ca.spcprice else 0 end) as chechi,
               sum(case when su.largcd = '05' then ca.addamt + ca.spcprice else 0 end) as machy,
               sum(case when su.largcd = '14' then ca.addamt + ca.spcprice else 0 end) as jungmyung,
               sum(case when su.largcd ='09' and su.sugagrp not like 'BP%' then ca.addamt + ca.spcprice else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then ca.addamt + ca.spcprice else 0 end) as buyngri,
               sum(case when su.largcd in('10','11','12') then ca.addamt + ca.spcprice else 0 end) as bangsasun,
               --sum(case when su.largcd = '99' then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(ca.addamt + ca.spcprice) as addamt,
               sum(ca.addamt + ca.spcprice) as addamt2
          from acoecalt ca, acsugamt su, #deptmt de
         where ca.addamt+ ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           andca.meddr = de.userid
           and de.meddept = isnull(rtrim(@meddept), de.meddept)  -- 의사들의 소속과에 조건을 지정한다.
           and ca.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq )
         group by de.meddept, ca.incomdr



      insert into #aorum260_01
        select m.bogubnnm , m.meddept , d.deptname,
               0 as jinchal,               0 as toyak,               0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,       0 as gumsa,
               0 as buyngri,               0 as bangsasun,           0 as etc,                0 as addamt,
               sum(m.bangsasun + m.buyngri) * -1 as addamt2
          from #aorum260_01 m, codeptmt d
         where m.meddept = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt) <> 0

        insert into #aorum260_01
select m.bogubnnm , substring(m.incomdr,4,2), d.deptname,
               0 as jinchal,               0 as toyak,               0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,           0 as gumsa,
         0 as buyngri,               0 as bangsasun,           0 as etc,                0 as addamt,
               sum(m.bangsasun + m.buyngri) as addamt2
          from #aorum260_01 m, codeptmt d
         where substring(m.incomdr,4,2) = d.meddept
          and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by m.bogubnnm, substring(m.incomdr,4,2), d.deptname
        having sum(m.addamt) <> 0



        select m.bogubnnm , m.meddept , d.deptname,
               sum(m.jinchal) as jinchal,
               sum(m.toyak) as toyak,
               sum(m.jusa) as jusa,
               sum(m.chechi) as chechi,
               sum(m.machy) as machy,
               sum(m.jungmyung) as jungmyung,
               sum(m.gumsa) as gumsa,
               sum(m.buyngri) as buyngri,
               sum(m.bangsasun) as bangsasun,
               sum(m.etc) as etc,
               sum(m.addamt) as addamt,
               sum(m.addamt2) as addamt2
       from #aorum260_01 m, codeptmt d
         where m.meddept = d.meddept
         group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt + m.addamt2) <> 0
         order by m.meddept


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
               (case when ca.meddept = '28' then '04' else ca.meddept end) as meddept,
               ca.incomdr,
               sum(case when su.largcd = '01' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as jinchal,
               sum(case when su.largcd = '03' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as toyak,               sum(case when su.largcd = '04' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end)
 as jusa,
               sum(case when su.largcd = '08' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as chechi,
               sum(case when su.largcd = '05' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as machy,
               sum(case when su.largcd = '14' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp not like 'BP%' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as gumsa,               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then (case when ca.patt
ype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as buyngri,               sum(case when su.largcd in ('10','11','12') then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as bangsasun,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then
                  (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as etc,
               sum(case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) as addamt,
               sum(case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) as addamt2
          into #aorum260_02
          from acoecaltca, acsugamt su
         where ca.addamt <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
           and ca.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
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
         group by (case when ca.meddept = '28' then '04' else ca.meddept end), ca.incomdr

        insert into #aorum260_02
        select
               case when @bogubn = '0' then '전체'
                    when @bogubn = '1' then '일반'
                    when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
                    when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               de.meddept,
               ca.incomdr,
               sum(case when su.largcd = '01' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as jinchal,
               sum(case when su.largcd = '03' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as toyak,
               sum(case when su.largcd = '04' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as jusa,
               sum(case when su.largcd = '08' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as chechi,
               sum(case when su.largcd = '05' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as machy,               sum(case when su.largcd = '14' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end)
else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp not like 'BP%' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as buyngri,               sum(case when su.largcd in ('10','11','12') then (case when ca.pattype like '4%' then  ca.addamt +
 ca.spcprice else ca.addamt end) else 0 end) as bangsasun,               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then (case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) else 0 end) as etc,
               sum(case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) as addamt,
               sum(case when ca.pattype like '4%' then  ca.addamt + ca.spcprice else ca.addamt end) as addamt2
          from acoecalt ca, acsugamt su, #deptmt de
         where ca.addamt <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddr  = de.userid
           and de.meddept = isnull(rtrim(@meddept), de.meddept)
           and ca.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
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
         group by de.meddept, ca.incomdr


        insert into #aorum260_02
        select m.bogubnnm , m.meddept , d.deptname,
               0 as jinchal,   0 as toyak,               0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,           0 as gumsa,
               0 as buyngri,               0 as bangsasun,           0 as etc,                0 as addamt,
               sum(m.bangsasun + m.buyngri) * -1 as addamt2
          from #aorum260_02 m, codeptmt d
         where m.meddept = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
       group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt) <> 0

        insert into #aorum260_02
        select m.bogubnnm , substring(m.incomdr,4,2), d.deptname,
               0 as jinchal,               0 as toyak,   0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,           0 as gumsa,
               0 as buyngri,               0 as bangsasun,           0 as etc,                0 as addamt,
               sum(m.bangsasun + m.buyngri) as addamt2
          from #aorum260_02 m, codeptmt d
         where substring(m.incomdr,4,2) = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group bym.bogubnnm, substring(m.incomdr,4,2), d.deptname
        having sum(m.addamt) <> 0


        select m.bogubnnm , m.meddept , d.deptname,
               sum(m.jinchal) as jinchal,
               sum(m.toyak) as toyak,
               sum(m.jusa) as jusa,
               sum(m.chechi) as chechi,
               sum(m.machy) as machy,
               sum(m.jungmyung) as jungmyung,
               sum(m.gumsa) as gumsa,
               sum(m.buyngri) as buyngri,
               sum(m.bangsasun) as bangsasun,
               sum(m.etc) as etc,
               sum(m.addamt) as addamt,
               sum(m.addamt2) as addamt2
          from #aorum260_02 m, codeptmt d
         where m.meddept = d.meddept
         group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt + m.addamt2) <> 0
         order by m.meddept

    end --if (@bogubn = '0') -- 보험구분 없이 전체.
    else if (@bogubn = '5') -- 선택진료.
    begin

        select
               case when @bogubn = '0' then '전체'
                    when @bogubn = '1' then '일반'
                    when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then'선택진료'
                    when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               (case when ca.meddept = '28' then '04' else ca.meddept end) as meddept,
               ca.incomdr,
               sum(case when su.largcd = '01' then ca.spcprice else 0 end) as jinchal,
               sum(case when su.largcd = '03' then ca.spcprice else 0 end) as toyak,
               sum(case when su.largcd = '04' then ca.spcprice else 0 end) as jusa,
               sum(case when su.largcd = '08'then ca.spcprice else 0 end) as chechi,
               sum(case when su.largcd = '05' then ca.spcprice else 0 end) as machy,
               sum(case when su.largcd = '14' then ca.spcprice else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp not like 'BP%' then ca.spcprice else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then ca.spcprice else 0 end) as buyngri,
               sum(case when su.largcd in ('10','11','12') then ca.spcprice else 0 end) as bangsasun,
               --sum(case when su.largcd = '99' then ca.spcprice else 0 end) as etc,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(ca.spcprice) as addamt,
               sum(ca.spcprice) as addamt2
          into #aorum260_03
          from acoecalt ca, acsugamt su
         where ca.spcprice <> 0
           and ca.sugacode = su.sugacode
         and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
           and ca.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and ca.pattype not like '4%'
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                  and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
           and left(ca.patno,1) <> 'S'
         group by (case when ca.meddept = '28' then '04' else ca.meddept end), ca.incomdr


        insert into #aorum260_03
        select
               case when @bogubn = '0' then '전체'
                    when @bogubn = '1' then '일반'
                    when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
                    when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               de.meddept,
               ca.incomdr,
               sum(case when su.largcd = '01' then ca.spcprice else 0 end) as jinchal,
               sum(case when su.largcd = '03' then ca.spcprice else 0 end) as toyak,
               sum(case when su.largcd = '04' then ca.spcprice else 0 end) as jusa,
               sum(case when su.largcd = '08' then ca.spcprice else 0 end) as chechi,
               sum(case when su.largcd = '05' then ca.spcprice else 0 end) as machy,
               sum(case when su.largcd = '14' then ca.spcprice else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp not like 'BP%' then ca.spcprice else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then ca.spcprice else 0 end) as buyngri,
               sum(case when su.largcd in ('10','11','12') then ca.spcprice else 0 end) as bangsasun,
               --sum(case when su.largcd = '99' then ca.spcprice else 0 end) as etc,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(ca.spcprice) as addamt,
               sum(ca.spcprice) as addamt2
          from acoecalt ca, acsugamt su, #deptmt de
         where ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddr = de.userid
           and de.meddept = isnull(rtrim(@meddept), de.meddept)
           and ca.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and ca.pattype not like '4%'
           and exists (select 1
                         from #acoepayt pa
         where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
           and left(ca.patno,1) <> 'S'
         group by de.meddept, ca.incomdr



        insert into #aorum260_03
        select m.bogubnnm , m.meddept , d.deptname,
               0 as jinchal,               0 as toyak,               0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,           0 as gumsa,
               0 as buyngri,               0 as bangsasun,           0 as etc,                0 as addamt,
               sum(m.bangsasun + m.buyngri) * -1 as addamt2
          from #aorum260_03 m, codeptmt d
         where m.meddept = d.meddept
      and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt) <> 0

        insert into #aorum260_03
        select m.bogubnnm ,substring(m.incomdr,4,2), d.deptname,
               0 as jinchal,               0 as toyak,               0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,           0 as gumsa,
               0 as buyngri,               0 as bangsasun,           0 as etc,                0 as addamt,
               sum(m.bangsasun + m.buyngri) as addamt2
          from #aorum260_03 m, codeptmt d
         where substring(m.incomdr,4,2) = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by m.bogubnnm, substring(m.incomdr,4,2), d.deptname
        having sum(m.addamt) <> 0



        select m.bogubnnm , m.meddept , d.deptname,
         sum(m.jinchal) as jinchal,
               sum(m.toyak) as toyak,
               sum(m.jusa) as jusa,
               sum(m.chechi) as chechi,
               sum(m.machy) as machy,
               sum(m.jungmyung) as jungmyung,
sum(m.gumsa) as gumsa,
               sum(m.buyngri) as buyngri,
               sum(m.bangsasun) as bangsasun,
               sum(m.etc) as etc,
               sum(m.addamt) as addamt,
               sum(m.addamt2) as addamt2
          from #aorum260_03 m, codeptmt d
         where m.meddept = d.meddept
         group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt + m.addamt2) <> 0
         order by m.meddept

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
               (case when ca.meddept = '28' then '04' else ca.meddept end) as meddept,
               ca.incomdr,
               sum(case when su.largcd = '01' then ca.addamt + ca.spcprice else 0 end) as jinchal,
               sum(case when su.largcd = '03' then ca.addamt + ca.spcprice else 0 end) as toyak,
           sum(case when su.largcd = '04' then ca.addamt + ca.spcprice else 0 end) as jusa,
               sum(case when su.largcd = '08' then ca.addamt + ca.spcprice else 0 end) as chechi,
               sum(case when su.largcd = '05' then ca.addamt +ca.spcprice else 0 end) as machy,
               sum(case when su.largcd = '14' then ca.addamt + ca.spcprice else 0 end) as jungmyung,
               sum(case when su.largcd = '09' and su.sugagrp not like 'BP%' then ca.addamt + ca.spcprice else 0 end) as gumsa,
               sum(case when su.largcd = '09' and su.sugagrp like 'BP%' then ca.addamt + ca.spcprice else 0 end) as buyngri,
               sum(case when su.largcd in ('10','11','12') then ca.addamt + ca.spcprice else 0 end) as bangsasun,
           --sum(case when su.largcd = '99' then ca.addamt + ca.spcprice else 0 end) as etc,
               sum(case when su.largcd not in ('01','03','04','08','05','14','09','10', '11','12') then ca.addamt + ca.spcprice else 0 end) as etc,
   sum(ca.addamt + ca.spcprice) as addamt,
               sum(ca.addamt + ca.spcprice) as addamt2
          into #aorum260_04
          from acoecalt ca, acsugamt su
         where ca.addamt + ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
 and ca.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
           and left(ca.patno,1) = 'S'
         group by (case when ca.meddept = '28' then '04' else ca.meddept end), ca.incomdr



        insert into #aorum260_04
        select
          case when @bogubn = '0' then '전체'
                    when @bogubn = '1' then '일반'
                    when @bogubn = '2' then '보험'
                    when @bogubn = '3' then '보호'
                    when @bogubn = '4' then '자보'
                    when @bogubn = '5' then '선택진료'
                    when @bogubn = '6' then '수탁' else '' end as bogubnnm,
               de.meddept,
               ca.incomdr,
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
               sum(ca.addamt + ca.spcprice) as addamt2
          from acoecalt ca, acsugamt su, #deptmt de
         where ca.addamt + ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddr = de.userid
           and de.meddept = isnull(rtrim(@meddept), de.meddept)
           and ca.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and exists (select 1
                         from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq)
           and left(ca.patno,1) = 'S'
         group by de.meddept, ca.incomdr


        -- 방사선과 구강병리로 보내줄 금액만큼 빼주기 위해서..
        insert into #aorum260_04
        select m.bogubnnm , m.meddept , d.deptname,
               0 as jinchal,               0 as toyak,               0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,           0 as gumsa,
               0 as buyngri,               0 as bangsasun,           0 as etc,                0 as addamt,
        sum(m.bangsasun + m.buyngri) * -1 as addamt2
          from #aorum260_04 m, codeptmt d
         where m.meddept = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt) <> 0

        -- 방사선과 구강병리로 보내준 금액만큼 방사선과 구강병리에 더해준다.
        insert into #aorum260_04
        select m.bogubnnm , substring(m.incomdr,4,2), d.deptname,
               0 as jinchal,               0 as toyak,               0 as jusa,               0 as chechi,
               0 as machy,                 0 as jungmyung,           0 as gumsa,
               0 as buyngri,               0 as bangsasun,      0 as etc,                0 as addamt,
               sum(m.bangsasun + m.buyngri) as addamt2
          from #aorum260_04 m, codeptmt d
         where substring(m.incomdr,4,2) = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by m.bogubnnm, substring(m.incomdr,4,2), d.deptname
        having sum(m.addamt) <> 0


        select m.bogubnnm , m.meddept , d.deptname,
               sum(m.jinchal) as jinchal,
             sum(m.toyak) as toyak,
               sum(m.jusa) as jusa,
               sum(m.chechi) as chechi,
               sum(m.machy) as machy,
               sum(m.jungmyung) as jungmyung,
               sum(m.gumsa) as gumsa,
sum(m.buyngri) as buyngri,
               sum(m.bangsasun) as bangsasun,
               sum(m.etc) as etc,
               sum(m.addamt) as addamt,
               sum(m.addamt2) as addamt2
          from #aorum260_04 m, codeptmt d
         where m.meddept = d.meddept
         group by m.bogubnnm, m.meddept, d.deptname
        having sum(m.addamt + m.addamt2) <> 0
         order by m.meddept

    end --if (@bogubn = '0') -- 보험구분 없이 전체.


end

