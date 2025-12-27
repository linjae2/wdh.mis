/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum630_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:14PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum630_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum630_01')
begin
    DROP procedure sp_aorum630_01
end
go

create procedure sp_aorum630_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @jojung varchar(1) = '0',
  @rcpid varchar(8) = null
)
as
begin

    /*
        미수현황
        - 외래 미수금(후불금) 발생 현황
    */

    select
      left(a.pattype,1) as pattype,
           left(a.patno,1) as sutack,
           a.meddept as meddept,
           a.meddr as meddr,
           -- 당일발생 미수금은 미수입금이 아니고. rejectdate가 설정되지 않은 자료만 누적.
           -- convert(varchar(10),a.rejtdate,111) >= convert(varchar(10),a.rcpdate,111)
           sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmmisuamt,0) else 0 end) as misuamt,
           sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.spcmisuamt,0) else 0 end) as spcmisuamt
      into #minudata
      from acoepayt a, vw_cousermt u
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       -- 시료할인(changecd=8)일 경우 misudccode가 07이므로 이경우에 해당하는 건을 제외시킴...
       and isnull(a.misudccode,'00') <> '07'
       and left(a.patno,3) <> '009'
       and (u.groupw = 'WO' or a.misucd = '10')
       and a.rcpid = u.userid
       and a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
     group by
           left(a.pattype,1),
           left(a.patno,1),
           a.meddept,
           a.meddr


    if @jojung = '0'
    begin


        select a.meddept as meddept,
               b.deptname as deptname,
             sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt1,
               sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt3,
               sum(case when a.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt4,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end)as rcpamt5,
               sum(a.spcmisuamt) as spcrcpamt,
               sum(a.misuamt + a.spcmisuamt) as totamt
          from #minudata a, codeptmt b
         where a.meddept = b.meddept
         group by a.meddept, b.deptname


    end else
   begin

        select m.userid, d.meddept
          into #codeptmt
          from cousermt m, codeptmt d
         where (case when m.meddept = '28' then '04' else m.meddept end) = d.meddept
           and d.useyn = 'Y'
           and m.groupw ='DO'
           and m.yyyymmdd > @todate || ' 23:59:59'


        select (case when a.meddept = '28' then '04' else a.meddept end) as meddept,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt1,
             sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt3,
               sum(case when a.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt4,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as rcpamt5,
               sum(a.spcmisuamt) as spcrcpamt,
               sum(a.misuamt + a.spcmisuamt) as totamt
          into #aorum630_01
          from #minudata a, codeptmt b
         where a.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and a.meddept = b.meddept
         group by (case when a.meddept = '28' then '04' else a.meddept end)


        insert into #aorum630_01
        select b.meddept,
               sum(case when a.pattype = '5' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt1,
               sum(case when a.pattype = '1' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt2,
               sum(case when a.pattype = '2' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt3,
               sum(case when a.pattype = '4' and a.sutack <> 'S' then a.misuamt else 0 end) as rcpamt4,
               sum(case when a.sutack  = 'S'                     then a.misuamt else 0 end) as rcpamt5,
               sum(a.spcmisuamt) as spcrcpamt,
               sum(a.misuamt + a.spcmisuamt) as totamt
          from #minudata a, #codeptmt b
         where a.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and a.meddr = b.userid
         group by b.meddept

        select m.meddept as meddept,
               d.deptname as deptname,
 sum(m.rcpamt1) as rcpamt1,
               sum(m.rcpamt2) as rcpamt2,
               sum(m.rcpamt3) as rcpamt3,
               sum(m.rcpamt4) as rcpamt4,
               sum(m.rcpamt5) as rcpamt5,
               sum(m.spcrcpamt) as spcrcpamt,
        sum(m.totamt) as totamt
          from #aorum630_01 m, codeptmt d
         where m.meddept = d.meddept
         group by m.meddept, d.deptname
        having sum(totamt) <> 0
         order by 1

    end

end

