/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium270_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul  6 2006  5:27PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium270_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium270_01')
begin
    DROP procedure sp_apium270_01
end
go

create procedure sp_apium270_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rptkind varchar(1)
)as
begin

    /* 계정과목별 입원비 현황  */

        if @rptkind = '0' -- 총진료비
        begin

            -- 미수금 정보를 payt에서 읽어온다.
            select a.meddept    meddept,
                   sum(isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) as misuamt
              into #apium270misu
              from acippayt a, codeptmt b, cousermt u
        where a.rcpdate >= @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.meddept = b.meddept
               and a.rcpid = u.userid
               and left(a.patno,3) <> '009'
             group by a.meddept

            -- calt에서 각 부서별로 조정(방사선및 구강병리로 분할작업.)금액을 생성한다.
            select
                   (case when a.accucd in ('21','22') and s.sugagrp like 'BP%' then '09'
                         when a.accucdin ('24','26','27','28') and a.ordtable = 'MDIEXAMT' and isnull(rtrim(a.sutkflag),'N') = 'N' then '02' else a.meddept end) as meddept,                   sum(case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then isnull(a.addamt,0) else 0 end)
  ilban,
                   sum(case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S' then isnull(a.addamt,0) else 0 end)  bohum,
                   sum(case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S' then isnull(a.addamt,0) else 0 end)  boho,
                   sum(case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S' then isnull(a.addamt,0) else 0 end)  jabo,
                   --sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcprice,0) end)    spcamt,
             sum(isnull(a.spcprice,0))    spcamt,
                   sum(case when left(a.patno,1) = 'S' then isnull(a.addamt,0) else 0 end) sutack,
                   sum(isnull(a.addamt,0) + isnull(a.spcprice,0)) totamt
              into #apium270_01
              from acipcalt a, acsugamt s, apiplist k
             where a.caldate >= @fromdate || ' 00:00:00'
               and a.caldate <= @todate   || ' 23:59:59'
               and left(a.patno,3) <> '009'
               and a.sugacode = s.sugacode
               and s.fromdate <= a.orddate
               and convert(varchar(10), s.todate, 111) >= convert(varchar(10), a.orddate, 111)
               and a.patno = k.patno
               and a.admdate = k.admdate
             group by
                 (case when a.accucd in ('21','22') and s.sugagrp like 'BP%' then '09'
                           when a.accucd in ('24','26','27','28') and a.ordtable = 'MDIEXAMT' and isnull(rtrim(a.sutkflag),'N') = 'N' then '02' else a.meddept end)

            -- 부서명과 미수금 정보를 부서별 조정금액에 조인해 준다.
            -- 최종결과 리턴.
            select a.meddept,
                   b.deptname,
                   a.ilban,
                   a.bohum,
                   a.boho,
              a.jabo,
                   a.spcamt,
                   a.sutack,
                   isnull((select isnull(m.misuamt,0) from #apium270misu m where m.meddept = a.meddept), 0) as misuamt,
                   a.totamt
              from #apium270_01 a, codeptmt b
             where a.meddept *= b.meddept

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
                   sum(isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) as misuamt,
                   sum(isnull(a.reqamt,0)) totamt
                   --sum(case when left(a.pattype,1) = '4' then a.reqamt + a.spcamt + a.requniamt - a.ownamt else isnull(a.reqamt,0) end) totamt
              from acippayt a, codeptmt b, cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.meddept = b.meddept
               and a.rcpid = u.userid
               and left(a.patno,3) <> '009'
       group by a.meddept, b.deptname

        end

        if @rptkind = '2' -- 할인금액
        begin

            select a.meddept    meddept,
                   b.deptname   deptname,
                   sum(case when left(a.pattype,1) = '5' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
                   sum(case when left(a.pattype,1) = '1' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
    sum(case when left(a.pattype,1) = '2' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,                   sum(case when left(a.pattype,1) = '4' then isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
                   0 as spcamt,
                   0 as sutack,
                   sum(isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) as misuamt,
                   sum(isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) totamt
              from acippayt a, codeptmt b, cousermt u
             where a.rcpdate >=  @fromdate || ' 00:00:00'
               and a.rcpdate <= @todate   || ' 23:59:59'
               and a.meddept = b.meddept
               and a.rcpid = u.userid
               and left(a.patno,3) <> '009'
             group by a.meddept, b.deptname

        end

end

