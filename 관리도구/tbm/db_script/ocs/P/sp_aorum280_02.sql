/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum280_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:02PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum280_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum280_02')
begin
    DROP procedure sp_aorum280_02
end
go
create procedure sp_aorum280_02(
  @fromdate varchar(10),
  @todate varchar(10),
  @jojung varchar(1),
  @meddr varchar(8)
)
as
begin
    /* 외래 선택진료 보전금 수납현황 집계 */


    -- 조회기준일 현재 선택진료 교수였는지 확인하기위해서.
   SELECT MM.ID as meddrid
      INTO #mis_usermt
      FROM mis..GAAPOINT MM
     WHERE MM.POSRK_CD NOT IN ('11','12','13')
       AND EXISTS (SELECT 1 FROM cousermt D WHERE MM.ID = D.userid AND D.groupb = '01')
       AND EXISTS (SELECT 1
             FROM mis..GAAPOINT M
                    WHERE M.JOBTYPE_CD IN ('20','21','22','23')
                      AND M.DTE <= str_replace(@todate, '/', null)
                      AND MM.ID  = M.ID
                    GROUP BY ID
      HAVING MM.DTE = MAX(M.DTE)
                      AND MM.SEQ = MAX(M.SEQ) )



    select pa.meddept        meddept,
           d.deptname        deptname,
           pa.meddr          meddr,
           u.hname           drname,
           0                           prespcamt,
           sum(isnull(pa.spcmamt,0))   spcprice1,  -- 선택보전금
           0                           spcprice2,
           sum(case when isnull(pa.changecd,'0') = '4' then 0 else isnull(pa.spcmmisuamt,0) end) spcmisuamt, -- 선택보존금 미수
           sum(case when isnull(pa.changecd,'0') = '4' then isnull(pa.spcmmisuamt,0) * -1 else 0 end) misuinamt -- 선택보존금 미수 수납
      from acoepayt pa, vw_cousermt us, cousermt u, codeptmt d
     where pa.rcpid = us.userid
       and (us.groupw = 'WO' or pa.misucd = '10')
       and pa.rcpdate >= @fromdate || ' 00:00:00'
       and pa.rcpdate <= @todate || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       and pa.meddr like isnull(rtrim(@meddr)+'%','%')
       and not exists (select 1 from #mis_usermt mu where mu.meddrid = pa.meddr)
       and exists (select 1 from cousermt d where pa.meddr = d.userid and d.groupb = '01')
       and pa.meddr = u.userid
       and pa.meddept = d.meddept
       and pa.spcmamt <> 0
     group by pa.meddept, d.deptname, pa.meddr, u.hname
/*
     union all
    select 'zz'              meddept,
           '기타'            deptname,
           pa.meddr          meddr,
           u.hname           drname,
 0                           prespcamt,
           sum(isnull(pa.spcmamt,0))   spcprice1,  -- 선택보전금
           0                           spcprice2,
           sum(case when isnull(pa.changecd,'0') = '4' then 0 else isnull(pa.spcmmisuamt,0) end)spcmisuamt, -- 선택보존금 미수
           sum(case when isnull(pa.changecd,'0') = '4' then isnull(pa.spcmmisuamt,0) * -1 else 0 end) misuinamt -- 선택보존금 미수 수납
      from acoepayt pa, cousermt us, cousermt u
     where pa.rcpid = us.userid
   and us.groupw = 'WO'
       and pa.rcpdate >= @fromdate || ' 00:00:00'
       and pa.rcpdate <= @todate || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       and pa.meddr like isnull(rtrim(@meddr)+'%','%')
       and not exists (select 1 from #mis_usermt mu where mu.meddrid = pa.meddr)
       and not exists (select 1 from cousermt d where pa.meddr = d.userid and d.groupb = '01')
       and pa.meddr = u.userid
       and pa.spcmamt <> 0
     group by pa.meddr, u.hname
*/
     order by 1, 3


end

