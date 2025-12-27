/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum640_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:15PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum640_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum640_01')
begin
    DROP procedure sp_aorum640_01
end
go

create procedure sp_aorum640_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @jojung varchar(1) = '0',
  @rcpid varchar(8) = null
)
as
begin

    /*
        미수현황
        외래 미수금(후불금) 발생/수납 현황
    */

    select
         left(a.pattype,1) as pattype,
           left(a.patno,1) as sutack,
           a.meddept as meddept,
           a.meddr as meddr,
           -- 당일발생 미수금은 미수입금이 아니고. rejectdate가 설정되지 않은 자료만 누적.
           -- convert(varchar(10),a.rejtdate,111) >= convert(varchar(10),a.rcpdate,111)
           sum( case when isnull(a.changecd,'0') <> '4' and (isnull(rtrim(a.rejtdate),'*') = '*' or a.rejtdate > @todate || ' 23:59:59') then
                     isnull(a.misuamt,0) +isnull(a.spcmmisuamt,0)
                     else 0 end
           ) as misuamt,
           sum( case when isnull(a.changecd,'0') <> '4' and (isnull(rtrim(a.rejtdate),'*') = '*' or a.rejtdate > @todate || ' 23:59:59') then
                     isnull(a.spcmisuamt,0)
                     else 0 end
           ) as spcmisuamt
      into #minudata_1
      from acoepayt a, vw_cousermt u
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       -- 시료할인(changecd=8)일 경우 misudccode가 07이므로 이경우에 해당하는 건을 제외시킴...
       and isnull(a.misudccode,'00') <> '07'
       and left(a.patno,3) <> '009'
       and (u.groupw = 'WO' or a.misucd = '10')
       and a.rcpid = u.userid
       anda.rcpid = isnull(rtrim(@rcpid), a.rcpid)
     group by
           left(a.pattype,1),
           left(a.patno,1),
           a.meddept,
           a.meddr


    select
           left(d.pattype,1) as pattype,
           left(d.patno,1) as sutack,
           j.meddept as meddept,
           j.meddr as meddr,
           sum(isnull(a.misuamt,0) + isnull(a.spcmmisuamt,0)) as misuamt,
           sum(isnull(a.spcmisuamt,0)) as spcmisuamt
      into #minudata_2
      from acuncamt a, acuncmst d, apoejubt j
     where a.rcpdate >= @fromdate || ' 00:00:00' and a.rcpdate <= @todate   || ' 23:59:59'
       and d.meddate >= @fromdate || ' 00:00:00' and d.meddate <= @todate   || ' 23:59:59'
       and a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
and a.mgrseqno = d.mgrseqno
       and left(d.patno,3) <> '009'
       and d.owflag = 'O'
       and d.patno = j.patno
       and d.meddate = j.meddate
       and isnull(j.rejtyn,'N') <> 'Y'
     group by left(d.pattype,1)
             ,left(d.patno,1)
             ,j.meddept
             ,j.meddr



    if @jojung = '0'
    begin


        select a.meddept as meddept,
               b.deptname as deptname,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamtelse 0 end) as amt1,
               sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as amt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as amt3,
               sum(case whena.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as amt4,
               sum(a.spcmisuamt) as amt5,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as amt6,
               0 as amt7,
     0 as amt8,
               0 as amt9,
               0 as amt10,
               0 as amt11,
               0 as amt12,
               sum(a.misuamt + a.spcmisuamt) as totamt1,
               0 as totamt2
          into #aorum640_01
          from #minudata_1 a, codeptmt b
         where a.meddept = b.meddept
         group by a.meddept, b.deptname

        insert into #aorum640_01
        select a.meddept as meddept,
               b.deptname as deptname,
               0 as amt1,
           0 as amt2,
               0 as amt3,
               0 as amt4,
               0 as amt5,
               0 as amt6,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end) as amt7,
               sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as amt8,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as amt9,
               sum(case when a.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as amt10,
               sum(a.spcmisuamt) as amt11,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as amt12,
               0 as totamt1,
               sum(a.misuamt + a.spcmisuamt) astotamt2
          from #minudata_2 a, codeptmt b
         where a.meddept = b.meddept
         group by a.meddept, b.deptname

        select meddept, deptname,
               sum(amt1) as amt1,
               sum(amt2) as amt2,
               sum(amt3) as amt3,
               sum(amt4) as amt4,
               sum(amt5) as amt5,
               sum(amt6) as amt6,
               sum(amt7) as amt7,
               sum(amt8) as amt8,
               sum(amt9) as amt9,
               sum(amt10) as amt10,
               sum(amt11) as amt11,
               sum(amt12) as amt12,
               sum(totamt1) as totamt1,
               sum(totamt2) as totamt2
          from #aorum640_01
         group by meddept, deptname
         order by 1


    end else
    begin

        select m.userid, d.meddept
          into #codeptmt
          from cousermt m, codeptmt d
         where (case when m.meddept = '28' then '04' else m.meddept end) = d.meddept
           and d.useyn = 'Y'
and m.groupw = 'DO'
           and m.yyyymmdd > @todate || ' 23:59:59'


        select (case when a.meddept = '28' then '04' else a.meddept end) as meddept,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end)as amt1,
               sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as amt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as amt3,
               sum(case when a.pattype ='4' and a.sutack <> 'S' then a.misuamt else 0 end) as amt4,
               sum(a.spcmisuamt) as amt5,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as amt6,
               0 as amt7,
               0 as amt8,
               0 as amt9,
               0 as amt10,
               0 as amt11,
               0 as amt12,
               sum(a.misuamt + a.spcmisuamt) as totamt1,
               0 as totamt2
          into #aorum640_02
          from #minudata_1 a, codeptmt b
         where a.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and a.meddept = b.meddept
         group by (case when a.meddept = '28' then '04' else a.meddept end)

        insert into #aorum640_02
        select b.meddept,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end) as amt1,
               sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as amt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as amt3,
               sum(case when a.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as amt4,
               sum(a.spcmisuamt) as amt5,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as amt6,
               0 as amt7,
               0 as amt8,
               0 as amt9,
               0 as amt10,
               0 as amt11,
               0 as amt12,
 sum(a.misuamt + a.spcmisuamt) as totamt1,
               0 as totamt2
          from #minudata_1 a, #codeptmt b
         where a.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and a.meddr = b.userid
group by b.meddept

        insert into #aorum640_02
        select (case when a.meddept = '28' then '04' else a.meddept end) as meddept,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end) as amt1,
    sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as amt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as amt3,
               sum(case when a.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as amt4,
               sum(a.spcmisuamt) as amt5,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as amt6,
               0 as amt7,
               0 as amt8,
               0 as amt9,
               0 as amt10,
               0 as amt11,
               0 as amt12,
               sum(a.misuamt + a.spcmisuamt) as totamt1,
               0 as totamt2
          from #minudata_2 a, codeptmt b
         where a.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and a.meddept = b.meddept
         group by (case when a.meddept = '28' then '04' else a.meddept end)

        insert into #aorum640_02
        select b.meddept,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end) as amt1,
               sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as amt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as amt3,
               sum(case when a.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as amt4,
               sum(a.spcmisuamt) as amt5,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as amt6,
               0 as amt7,
               0 as amt8,
               0 as amt9,
               0 as amt10,
               0 as amt11,
               0 as amt12,
               sum(a.misuamt + a.spcmisuamt) as totamt1,
         0 as totamt2
          from #minudata_2 a, #codeptmt b
         where a.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and a.meddr = b.userid
         group by b.meddept

        select m.meddept asmeddept,
               d.deptname as deptname,
               sum(amt1) as amt1,
               sum(amt2) as amt2,
               sum(amt3) as amt3,
               sum(amt4) as amt4,
               sum(amt5) as amt5,
               sum(amt6) as amt6,
               sum(amt7) as amt7,
               sum(amt8) as amt8,
               sum(amt9) as amt9,
               sum(amt10) as amt10,
               sum(amt11) as amt11,
               sum(amt12) as amt12,
               sum(totamt1) as totamt1,
               sum(totamt2) as totamt2
          from #aorum640_02 m, codeptmt d
         where m.meddept = d.meddept
         group by m.meddept, d.deptname
        having sum(m.totamt1) <> 0
            or sum(m.totamt2) <> 0
         order by 1

    end


end

