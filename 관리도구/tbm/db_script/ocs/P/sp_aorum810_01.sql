/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum810_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:17PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum810_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum810_01')
begin
    DROP procedure sp_aorum810_01
end
go
create procedure sp_aorum810_01(
  @fromdate varchar(10),
  @todate varchar(10)
)as
begin
    -- rcpamt - uniamt = 급여액
    -- uniamt = 비급여액
    -- rcpamt = 총금액
    -- 일반 보험 보호 자보만 해당됨.
    select ( case when left(a.patno,1) <> 'S' then left(a.pattype,1) else 'S' end) gubun,
           sum(isnull(a.rcpamt,0)
             -(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end)
              ) totamt,
           sum(case when isnull(a.changecd,'0') = '4' then (a.misuamt + a.spcmmisuamt) * -1 else 0 end ) misuinamt,
           sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmmisuamt,0) else 0 end) as misuamt
      into #temp_aorum810
      from acoepayt a, codeptmt b,vw_cousermt u
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and a.meddept = b.meddept
       and a.rcpid = u.userid
       and (u.groupw = 'WO' or a.misucd = '10')
       and left(a.patno,3) <> '009'
     group by case when left(a.patno,1) <> 'S' then left(a.pattype,1) else 'S' end

    insert into #temp_aorum810
    select 'A',
           sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end),
           sum(case when isnull(a.changecd,'0') = '4' then a.spcmisuamt * -1 else 0 end) misuinamt,
           sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.spcmisuamt,0) else 0 end) as misuamt
      from acoepayt a, codeptmt b, vw_cousermt u
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and a.meddept = b.meddept
       and a.rcpid = u.userid
       and (u.groupw = 'WO' or a.misucd = '10')
       and left(a.patno,3) <> '009'


    select (case when gubun = '5' then '0' else gubun end) gubun,
           (case when gubun = '5' then '일    반'
                 when gubun = '1' then '보    험'
                 when gubun = '2' then '보    호'
                 when gubun = '4' then '자    보'
               when gubun = 'A' then '선택진료'
                 when gubun = 'S' then '수    탁'
                 else gubun end) gubunnm,
           totamt - misuinamt as totamt, misuamt, misuinamt
      from #temp_aorum810 tb
      order by 1

end
