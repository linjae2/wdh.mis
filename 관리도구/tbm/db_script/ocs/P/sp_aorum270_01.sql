/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum270_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 23 2006  6:00PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum270_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum270_01')
begin
    DROP procedure sp_aorum270_01
end
go

create procedure sp_aorum270_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rptkind varchar(1),
  @jojeong varchar(1)
)as
begin

    /* 계정과목별 외래진료비 현황  */
 
    if @jojeong = '1'
    begin
        select m.userid, d.meddept
          into #deptmt
          from cousermt m, codeptmt d
         where (case when m.meddept = '28' then '04' else m.meddept end) = d.meddept
           and d.useyn = 'Y'
           and m.groupw = 'DO'
           and m.yyyymmdd > @todate || ' 23:59:59'

        if @rptkind = '0' -- 총진료비
        begin

            select (case when a.meddept = '28' then '04' else a.meddept end) as meddept,
                   sum(case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then
                    isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  ilban,

                   sum(case when left(a.pattype,1)= '1' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  bohum,

                   sum(case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  boho,

                   sum(case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0)
                   else 0
                   end)  jabo,

                   sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end)    spcamt,

                   sum(case when left(a.patno,1) = 'S' then isnull(a.totamt,0) else 0 end) sutack,

                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,

                   sum(isnull(a.totamt,0)) totamt
              into #aorum270_01
              from acoepayt a, vw_cousermt u
             where a.rcpdate>=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3'
               and a.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
             group by (case when a.meddept = '28' then '04' else a.meddept end)


            insert into #aorum270_01
 select b.meddept    meddept,
                   sum(case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then
                    isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  ilban,

        sum(case when left(a.pattype,1)= '1' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  bohum,

                   sum(case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  boho,

                   sum(case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then
              isnull(a.totamt,0)
                   else 0
                   end)  jabo,

                   sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end)    spcamt,
                   sum(case when left(a.patno,1) = 'S'then isnull(a.totamt,0) else 0 end) sutack,

                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,

                   sum(isnull(a.totamt,0)) totamt
              from acoepayt a,  #deptmt b, vw_cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.meddr = b.userid
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3'
               and a.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
             group by b.meddept


            select m.meddept,
                   d.deptname,
                   sum(m.ilban) as ilban,
                   sum(m.bohum) as bohum,
                   sum(m.boho) as boho,
                   sum(m.jabo) as jabo,
                   sum(m.spcamt) as spcamt,
                   sum(m.sutack) as sutack,
                   sum(m.misuamt) as misuamt,
                   sum(m.totamt) as totamt
              from #aorum270_01 m, codeptmt d
      where m.meddept = d.meddept
             group by m.meddept, d.deptname
            having sum(m.totamt) <> 0
             order by 1

        end

        if @rptkind = '1' -- 후불금액
        begin
            select (case when a.meddept= '28' then '04' else a.meddept end) as meddept,
                   sum(case when left(a.pattype,1) = '5' then a.reqamt else 0 end) as ilban,
                   sum(case when left(a.pattype,1) = '1' then a.reqamt else 0 end) as bohum,
  sum(case when left(a.pattype,1) = '2' then a.reqamt else 0 end) as boho,
                   sum(case when left(a.pattype,1) = '4' then a.reqamt else 0 end) as jabo,
                   0 as spcamt,
                   0 as sutack,
                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,
                   sum(isnull(a.reqamt,0)) totamt
              into #aorum270_02
              from acoepayt a, vw_cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <=  @todate   || ' 23:59:59'
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3' /* 입원전환자 제외. */
               and a.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
             group by (case when a.meddept = '28' then '04'else a.meddept end)

            insert into #aorum270_02
            select b.meddept    meddept,
                   sum(case when left(a.pattype,1) = '5' then a.reqamt else 0 end) as ilban,
                   sum(case when left(a.pattype,1) = '1' then a.reqamt else 0 end) as bohum,
                   sum(case when left(a.pattype,1) = '2' then a.reqamt else 0 end) as boho,
                   sum(case when left(a.pattype,1) = '4' then a.reqamt else 0 end) as jabo,
                   0 as spcamt,
                   0 as sutack,
                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,
                   sum(isnull(a.reqamt,0)) totamt
         from acoepayt a, #deptmt b, vw_cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <=  @todate   || ' 23:59:59'
               and a.meddr = b.userid
               and a.rcpid = u.userid
        and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3' /* 입원전환자 제외. */
               and a.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
             group by b.meddept

            select m.meddept,
                   d.deptname,
                   sum(m.ilban) as ilban,
                   sum(m.bohum) as bohum,
                   sum(m.boho) as boho,
   sum(m.jabo) as jabo,
                   sum(m.spcamt) as spcamt,
                   sum(m.sutack) as sutack,
                   sum(m.misuamt) as misuamt,
                   sum(m.totamt) as totamt
              from #aorum270_02 m, codeptmt d
           where m.meddept = d.meddept
             group by m.meddept, d.deptname
            having sum(m.totamt) <> 0
             order by 1

        end

        if @rptkind = '2' -- 할인금액
        begin

            select (case when a.meddept = '28' then '04' else a.meddept end) as meddept,
                   sum(case when left(a.pattype,1) = '5' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
                   sum(case when left(a.pattype,1) = '1' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
                   sum(case when left(a.pattype,1) = '2' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case when left(a.pattype,1) = '4' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
                   0 as spcamt,
                   0 as sutack,
                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,
                   sum(isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) totamt
              into #aorum270_03
      from acoepayt a, vw_cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
           and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3' /* 입원전환자 제외. */
               and a.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
             group by (case when a.meddept = '28' then '04' else a.meddept end)

            insert into #aorum270_03
            select b.meddept as meddept,
                   sum(case when left(a.pattype,1) = '5' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
                   sum(case when left(a.pattype,1) = '1' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
                   sum(case when left(a.pattype,1) = '2' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
                   sum(case when left(a.pattype,1) = '4' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
                   0 as spcamt,
0 as sutack,
                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,
                   sum(isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) totamt
              from acoepayt a, #deptmt b, vw_cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.meddr = b.userid
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3' /* 입원전환자 제외. */
               and a.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
             group by b.meddept

            select m.meddept,
                   d.deptname,
                   sum(m.ilban) as ilban,
                   sum(m.bohum) as bohum,
                   sum(m.boho) as boho,
                   sum(m.jabo) as jabo,
                   sum(m.spcamt) as spcamt,
                   sum(m.sutack) as sutack,
                   sum(m.misuamt) as misuamt,
                   sum(m.totamt) as totamt
              from #aorum270_03 m, codeptmt d
             where m.meddept = d.meddept
             group by m.meddept, d.deptname
            having sum(m.totamt) <> 0
             order by 1

        end

    end

---------------------------------------------------------------
---------------------------------------------------------------
---------------------------------------------------------------

    if @jojeong = '0'
    begin
        if @rptkind = '0' -- 총진료비
        begin


            selecta.meddept    meddept,
                   b.deptname   deptname,
                   sum(case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then
                    isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
        end)  ilban,

                   sum(case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  bohum,

  sum(case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0) - isnull(a.spcamt,0)
                   else 0
                   end)  boho,

                   sum(case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S' then
                     isnull(a.totamt,0)
                   else 0
                   end)  jabo,
                   sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end)    spcamt,
sum(case when left(a.patno,1) = 'S' then isnull(a.totamt,0) else 0 end) sutack,
                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,
           sum(isnull(a.totamt,0)) totamt
              from acoepayt a, codeptmt b, vw_cousermt u
             where a.rcpdate >= @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.meddept = b.meddept
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3' /* 입원전환자 제외. */
             group by a.meddept, b.deptname
        end

        if @rptkind = '1' -- 후불금액
        begin


            select a.meddept    meddept,
                   b.deptname   deptname,
                   sum(case when left(a.pattype,1) = '5' then a.reqamt else 0 end) as ilban,
                   sum(case when left(a.pattype,1) = '1' then a.reqamt else 0 end) as bohum,
                   sum(case when left(a.pattype,1) = '2' then a.reqamt else 0 end) as boho,
                   sum(case when left(a.pattype,1) = '4' then a.reqamt else 0 end) as jabo,
                   0 as spcamt,
                   0 as sutack,
                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,
                   sum(isnull(a.reqamt,0)) totamt
              from acoepayt a, codeptmt b, vw_cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.meddept = b.meddept
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3' /* 입원전환자 제외. */
             group by a.meddept, b.deptname

        end

        if @rptkind = '2' -- 할인금액
        begin

            select a.meddept    meddept,
                   b.deptname   deptname,

                   sum(case when left(a.pattype,1) = '5' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
                   sum(case when left(a.pattype,1) = '1' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
                   sum(case when left(a.pattype,1) = '2' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,                   sum(case when left(a.pattype,1) = '4' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else
0 end) as jabo,

                   0 as spcamt,
                   0 as sutack,

                   sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end ) as misuamt,

                   sum(isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) totamt
              from acoepayt a, codeptmt b, vw_cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate|| ' 23:59:59'
               and a.meddept = b.meddept
               and a.rcpid = u.userid
               and (u.groupw = 'WO' or a.misucd = '10')
               and left(a.patno,3) <> '009'
               --and isnull(a.changecd,'0') <> '3' /* 입원전환자 제외. */
             group by a.meddept, b.deptname

        end
    end


end

