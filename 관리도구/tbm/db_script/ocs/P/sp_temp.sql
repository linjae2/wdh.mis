/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_temp                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 14 2006  5:44PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_temp                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_temp')
begin
    DROP procedure sp_temp
end
go
create procedure sp_temp(
  @fromdate varchar(10),
  @todate varchar(10),
  @bogubn varchar(1) = '0',
  @meddept varchar(5) = null
)
as
begin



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
       and isnull(pa.changecd,'0') <> '3' -- 입원전환자 제외.
       and pa.meddept = isnull(rtrim(@meddept), pa.meddept)


/*

        select
               ca.meddept,
               de.deptname,
               sum(case when su.largcd = '01' then ca.addamt + ca.spcprice else 0 end) as jinchal,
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
*/




    select m.userid, d.meddept
      into #deptmt
      from cousermt m, codeptmt d
     where (case when m.meddept = '28' then '04' else m.meddept end) = d.meddept
       and d.useyn = 'Y'
       and m.groupw = 'DO'
       and m.yyyymmdd > @todate || ' 23:59:59'



--select * from #deptmt where userid in ('55612','55613','70971') return





/*

        select
               (case when ca.meddept = '28' then '04' else ca.meddept end) as meddept,
               '' incomdr,
--               ca.incomdr,
               sum(case when su.largcd = '01' then ca.addamt + ca.spcprice else 0 end) as jinchal,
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
         group by (case when ca.meddept = '28' then '04' else ca.meddept end)--, ca.incomdr

--select * from #aorum260_01 return
*/

--        insert into #aorum260_01
        select
               isnull(de.meddept, ca.meddept) meddept,
               ca.meddr,
               ca.patno,
               ca.meddate,
               '' incomdr,
               --ca.incomdr,
               sum(case when su.largcd = '01' then ca.addamt + ca.spcprice else 0 end) as jinchal,
               sum(ca.addamt + ca.spcprice) as addamt,
               sum(ca.addamt + ca.spcprice) as addamt2
          from acoecalt ca, acsugamt su, #deptmt de
         where ca.addamt + ca.spcprice <> 0
           and ca.sugacode = su.sugacode
           and ca.meddept = '21'
           and su.fromdate <= ca.orddate
           --and su.todate >= ca.orddate
           and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
           and ca.meddr *= de.userid
--           and de.meddept = isnull(rtrim(@meddept), de.meddept)  -- 의사들의 소속과에 조건을 지정한다.
           and ca.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and exists (select 1
              from #acoepayt pa
                        where pa.patno = ca.patno
                          and pa.meddate = ca.meddate
                          and pa.rcpseq = ca.rcpseq )
         group by isnull(de.meddept, ca.meddept),
     ca.meddr,
               ca.patno,
               ca.meddate
 --, ca.incomdr


return
/*
        insert into #aorum260_01
        select m.meddept , d.deptname,
               0 as jinchal,
               0 as addamt,
               0 asaddamt2
          from #aorum260_01 m, codeptmt d
         where m.meddept = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by m.meddept, d.deptname
        having sum(m.addamt) <> 0

        insert into #aorum260_01
        select substring(m.incomdr,4,2), d.deptname,
               0 as jinchal,
               0 as addamt,
               0 as addamt2
          from #aorum260_01 m, codeptmt d
         wheresubstring(m.incomdr,4,2) = d.meddept
           and m.incomdr in ('Z0102','Z0002','Z0109','Z0009')
           and m.meddept not in ('02','09')
         group by substring(m.incomdr,4,2), d.deptname
        having sum(m.addamt) <> 0



        select m.meddept , d.deptname,
               sum(m.jinchal) as jinchal,
               sum(m.addamt) as addamt,
               sum(m.addamt2) as addamt2
          from #aorum260_01 m, codeptmt d
         where m.meddept = d.meddept
         group by m.meddept, d.deptname
        having sum(m.addamt + m.addamt2) <> 0
         order by m.meddept
*/

end

