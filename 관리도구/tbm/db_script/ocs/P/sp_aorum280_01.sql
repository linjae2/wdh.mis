/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum280_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:01PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum280_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum280_01')
begin
    DROP procedure sp_aorum280_01
end
go

create procedure sp_aorum280_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @jojung varchar(1),
  @meddr varchar(8)
)
as
begin
    -- 외래 선택 진료비 현황(집계) --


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

    -- payt의 spcamt 에서 방사선 지정및 구강병리 지정인 calt해당건의 금액을 빼주고 payt임시 테이블을 생성한다.
    select
           pa.patno,
           pa.meddate,
      pa.rcpseq,
           pa.meddept,
           pa.meddr,
           --sum(pa.spcamt - isnull(ca.spcprice,0)) spcamt,
           sum(pa.spcamt) as spcamt,
           -- 미수 발생.
           sum(case when isnull(pa.changecd,'0') <> '4' and (isnull(rtrim(pa.rejtdate),'*') = '*' or pa.rejtdate > @todate || ' 23:59:59') then 0 else isnull(pa.spcmisuamt,0) end) spcmisuamt,
           -- 미수 입금.
           sum(case when isnull(pa.changecd,'0') =  '4' then isnull(pa.spcmisuamt,0) * -1 else 0 end)misuinamt
      into #acoepayt
      from acoepayt pa, vw_cousermt us--, #acoecalt ca
     where pa.rcpid = us.userid
       and (us.groupw = 'WO' or pa.misucd = '10')
       and left(pa.pattype,1) <> '4'  -- 자보
       and pa.rcpdate >= @fromdate|| ' 00:00:00'
       and pa.rcpdate <= @todate   || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       and pa.spcamt <> 0
       and pa.meddr like isnull(rtrim(@meddr)+'%','%')
     group by pa.patno, pa.meddate, pa.rcpseq, pa.meddept, pa.meddr


    --- Select Start
    -- calt의 선택진찰료와 payt의 지정진료 금액에서 calt의 선택 진찰료를 뺀 금액을 선택진료비로 처리하여 계산한다.
    select a.meddept         meddept,
           d.deptname        deptname,
           a.meddr           meddr,
           u.hname           drname,
           0                 prespcamt,
           sum(b.spcprice1)  spcprice1,
           --sum(a.spcamt - b.spcprice1)  spcprice2,
           sum(b.spcprice2)  spcprice2,
           sum(b.spcprice1 + b.spcprice2) flooramt,
           sum(a.spcmisuamt) spcmisuamt,
           sum(a.misuinamt)  misuinamt
      from #acoepayt a, (

           select bb.patno, bb.meddate, bb.rcpseq, bb.meddr,
                  -- 선택 진찰료...
                  sum(case when bb.accucd =  '01' then isnull(bb.spcprice,0) else 0 end) spcprice1,
                  -- 선택 진료비...
                  sum(case when bb.accucd <> '01' then isnull(bb.spcprice,0) else 0 end) spcprice2
             from acoecalt bb
where bb.incomdr not in ('Z0102','Z0109')  -- 방사선지정및 구강병리 지정자료를 제외한다.
              and exists (select 1
                            from #acoepayt m
                           where bb.patno = m.patno
                             and bb.meddate = m.meddate
                             and bb.rcpseq = m.rcpseq
                          )
            group by bb.patno, bb.meddate, bb.rcpseq, bb.meddr

      ) b, cousermt u, codeptmt d
     where a.patno = b.patno
       and a.meddate = b.meddate
       and a.rcpseq = b.rcpseq
       and a.meddr = u.userid
       and a.meddept = d.meddept
       and not exists (select 1 from #mis_usermt mu where mu.meddrid = a.meddr)
       and exists (select 1 from cousermt de where a.meddr = de.userid and de.groupb = '01')
     group by a.meddept, d.deptname, a.meddr, u.hname

union all

    select substring(b.meddr,4,2) as meddept,
           d.deptname        deptname,
           b.meddr           meddr,
           u.hname      drname,
           0                 prespcamt,
           0  spcprice1,
           sum(b.spcprice2)  spcprice2,
           sum(b.spcprice2)  flooramt,
           0 spcmisuamt,
           0  misuinamt
      from #acoepayt a, (
           select bb.patno, bb.meddate, bb.rcpseq, bb.incomdr as meddr,
                  sum(case when bb.accucd <> '01' then isnull(bb.spcprice,0) else 0 end) spcprice2
             from acoecalt bb
            where bb.incomdr in ('Z0102','Z0109')
and exists (select 1
                            from #acoepayt m
                           where bb.patno = m.patno
                             and bb.meddate = m.meddate
                             and bb.rcpseq = m.rcpseq
    )
            group by bb.patno, bb.meddate, bb.rcpseq, bb.incomdr
      ) b, cousermt u, codeptmt d
     where a.patno = b.patno
       and a.meddate = b.meddate
       and a.rcpseq = b.rcpseq
       and b.meddr = u.userid
       and substring(b.meddr,4,2) = d.meddept
       and not exists (select 1 from #mis_usermt mu where mu.meddrid = a.meddr)
       and exists (select 1 from cousermt de where a.meddr = de.userid and de.groupb = '01')
     group by substring(b.meddr,4,2), d.deptname, b.meddr, u.hname

union all

    select 'zy'         meddept,
           '기타'       deptname,
           a.meddr           meddr,
           u.hname           drname,
           0                 prespcamt,
           sum(b.spcprice1)  spcprice1,
           sum(b.spcprice2)  spcprice2,
           sum(b.spcprice1 + b.spcprice2) flooramt,
           sum(a.spcmisuamt) spcmisuamt,
           sum(a.misuinamt)  misuinamt
      from #acoepayt a, (
           select bb.patno, bb.meddate, bb.rcpseq,bb.meddr,
                  sum(case when bb.accucd =  '01' then isnull(bb.spcprice,0) else 0 end) spcprice1,
                  sum(case when bb.accucd <> '01' then isnull(bb.spcprice,0) else 0 end) spcprice2
             from acoecalt bb
where exists (select 1
                            from #acoepayt m
                           where bb.patno = m.patno
                             and bb.meddate = m.meddate
                             and bb.rcpseq = m.rcpseq
      )
            group by bb.patno, bb.meddate, bb.rcpseq, bb.meddr
      ) b, cousermt u, codeptmt d
     where a.patno = b.patno
       and a.meddate = b.meddate
       and a.rcpseq = b.rcpseq
       and a.meddr = u.userid
       and a.meddept = d.meddept
       and (exists (select 1 from #mis_usermt mu where mu.meddrid = a.meddr)
       or   not exists (select 1 from cousermt de where a.meddr = de.userid and de.groupb = '01'))
     group by a.meddr, u.hname

union all

    select 'zz'        meddept,
           '절사차액(수납액 - 계산액)'       deptname,
           ''           meddr,
           ''           drname,
           0                 prespcamt,
           0  spcprice1,
           a.spcamt - b.spcprice as spcprice2,
          a.spcamt - b.spcprice as flooramt,
           0  spcmisuamt,
           0  misuinamt
      from (select sum(isnull(aa.spcamt,0))    as spcamt
              from #acoepayt aa) a,
           (select sum(isnull(bb.spcprice,0)) as spcprice
           from acoecalt bb
             where exists (select 1
                             from #acoepayt m
                            where bb.patno = m.patno
                              and bb.meddate = m.meddate
and bb.rcpseq = m.rcpseq )
           ) b
     order by 1, 3



end

