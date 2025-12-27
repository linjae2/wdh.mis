/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum1100_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul  6 2006 10:57AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum1100_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum1100_01')
begin
    DROP procedure sp_aorum1100_01
end
go
create procedure sp_aorum1100_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @meddept varchar(5) = null,
  @meddr varchar(8) = null
)
as
begin


    /*
        진료과 의사별 진료실적
    */

    -- 의사의 발령이력을 조회한다.
    select m.userid as meddr,
           m.groupb,
           m.hname as meddrnm,
           m.fromdate,
           m.yyyymmdd
      into #cousermt
      from couserht m
     where m.groupw = 'DO'
       and m.userid = isnull(rtrim(@meddr), m.userid)
       and ((m.fromdate <= @fromdate || ' 00:00:00' and
             m.yyyymmdd >= @fromdate || ' 00:00:00') or
            (m.fromdate <= @todate   || ' 23:59:59' and
             m.yyyymmdd >= @todate   || ' 23:59:59'))


    -- 진료일자기준으로 각 의사별 예약및 수진환자수 통계.
    select
           a.meddept as meddept,
           --(case when rtrim(@meddept) is null then 'zz' else a.meddept end) as meddept,
           a.meddr as meddr,
           u.groupb as groupb,
           sum(case when isnull(rtrim(a.medyn),'N') = 'Y' then 1 else 0 end) as medyes,
           count(distinct a.patno || convert(varchar(8),a.meddate,112) || convert(varchar(8),a.meddate,108) || a.meddept) as medno
      into #aorum1100_01
      from apoejubt a, #cousermt u
     where a.meddate >= @fromdate || ' 00:00:00'
       and a.meddate <= @todate   || ' 23:59:59'
       -- 진료일에 해당하는 사용자 정보와 연결.
       and a.meddr = u.meddr
       and a.meddate >= u.fromdate
       and a.meddate <= u.yyyymmdd
       and left(a.patno,3) <> '009'
       --and isnull(a.nochcd,'00') <> '22'
       and isnull(a.rejtyn,'N') <> 'Y'
       and a.meddept = isnull(rtrim(@meddept), a.meddept)
       and a.meddr = isnull(rtrim(@meddr), a.meddr)
     group by a.meddept, a.meddr, u.groupb


    -- 조회 기준이 되는 수납정보.
    select
           pa.patno,
           pa.meddate,
           pa.rcpseq,
           pa.meddr
      into #acoepayt
      from acoepayt pa, vw_cousermt us
     where pa.rcpid = us.userid
       and (us.groupw = 'WO' or pa.misucd = '10')
       and pa.rcpdate >= @fromdate || ' 00:00:00'
       and pa.rcpdate <= @todate   || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       and pa.spcamt <> 0
       and pa.meddept = isnull(rtrim(@meddept), pa.meddept)
       and pa.meddr = isnull(rtrim(@meddr), pa.meddr)



    -- payt에서 총진료비, 기관청구액, 실수납액, 미수발생금을 조회한다.
    select pa.meddept,
           pa.meddr,
           u.groupb as groupb,
           convert(numeric(16,2), 0) as medpay,
           sum(pa.totamt) as totamt,
           sum(pa.reqamt) as reqamt,
           sum(pa.rcpamt) as rcpamt,
           sum( case when isnull(pa.changecd,'0') <> '4' and (isnull(rtrim(pa.rejtdate),'*') = '*' or pa.rejtdate > @todate || ' 23:59:59') then
                     isnull(pa.misuamt,0) + isnull(pa.spcmisuamt,0) + isnull(pa.spcmmisuamt,0)
                     else 0 end
           ) as misuamt,
           convert(numeric(16,2), 0) as spcprice1,
   convert(numeric(16,2), 0) as spcprice2,
           convert(numeric(16,2), 0) as spcmamt
      into #aorum1100_02
      from acoepayt pa, vw_cousermt us, #cousermt u
     where pa.rcpid = us.userid
       and (us.groupw = 'WO' or pa.misucd = '10')
       and pa.rcpdate >= @fromdate || ' 00:00:00'
       and pa.rcpdate <= @todate   || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       and pa.meddept = isnull(rtrim(@meddept), pa.meddept)
       and pa.meddr = isnull(rtrim(@meddr), pa.meddr)
       -- 진료일에 해당하는 사용자 정보와 연결.
       and pa.meddr = u.meddr
       and pa.meddate >= u.fromdate
       and pa.meddate <= u.yyyymmdd
     group by pa.meddept,
              pa.meddr,
              u.groupb


    -- calt에서 친찰료, 선택진찰료, 선택진료비, 선택보존금을 조회한다.
    insert into #aorum1100_02
    select
           ca.meddept,
           pa.meddr,
           u.groupb as groupb,
           sum(case when ca.accucd = '01' then ca.addamt else 0 end) as medpay,
           0 as totamt,
           0 as reqamt,
           0 as rcpamt,
           0 as misuamt,
          -- 자보
          -- 방사선지정및 구강병리 지정자료를 제외한다.
           sum(case when ca.accucd =  '01' and left(ca.pattype,1) <> '4' and ca.incomdr not in ('Z0102','Z0109') then ca.spcprice else 0 end) as spcprice1,
           sum(case when ca.accucd <> '01' and left(ca.pattype,1) <> '4' and  ca.incomdr not in ('Z0102','Z0109') then ca.spcprice else 0 end) as spcprice2,
           sum(ca.spcmamt) as spcmamt
      from #acoepayt pa, acoecalt ca, acsugamt su, codeptmt de, #cousermt u
     where ca.addamt + ca.spcprice <> 0
       and ca.sugacode = su.sugacode
       and su.fromdate <= ca.orddate
       and su.todate >= ca.orddate
     and ca.meddept = de.meddept
       and ca.meddept = isnull(rtrim(@meddept), ca.meddept)
       and pa.meddr = isnull(rtrim(@meddr), pa.meddr)
       -- 진료일에 해당하는 사용자 정보와 연결.
       and pa.meddr = u.meddr
       and ca.meddate >=u.fromdate
       and ca.meddate <= u.yyyymmdd
                      and pa.patno = ca.patno
                      and pa.meddate = ca.meddate
                      and pa.rcpseq = ca.rcpseq
     group by ca.meddept, pa.meddr, u.groupb


    -- payt와 calt의 정보를 하나로 합쳐준다.
    select
           m.meddept
           --(case when rtrim(@meddept) is null then 'zz' else m.meddept end) as meddept
          ,m.meddr
          ,m.groupb
          ,0 as patcnt
          ,0 as medyes
     ,sum(m.medpay) as medpay
          ,sum(m.totamt) as totamt
          ,sum(m.reqamt) as reqamt
          ,sum(m.rcpamt) as rcpamt
          ,sum(m.misuamt) as misuamt
          ,sum(m.spcprice1) as spcprice1
          ,sum(m.spcprice2) as spcprice2
          ,sum(m.spcmamt) as spcmamt
      into #aorum1100_03
      from #aorum1100_02 m
     group by m.meddept --(case when rtrim(@meddept) is null then 'zz' else m.meddept end)
             ,m.meddr
             ,m.groupb


    -- 진료과, 의사, 직급에 맞게 예약환수및 수진환자수를 업데이트 한다.
    update #aorum1100_03
    set medyes = m.medyes,
        patcnt = m.medno
    from #aorum1100_01 m
    where m.meddept = #aorum1100_03.meddept
      and m.meddr = #aorum1100_03.meddr
  and m.groupb = #aorum1100_03.groupb


    if rtrim(@meddept) is null
    begin

        -- 진료과 의사별 진료실적을 조회한다.
        select
               m.meddept
              -- 'zz' as meddept
              --,'전체' as deptname
       ,d.deptname as deptname
              ,m.meddr as meddr
              ,u.hname as meddrnm
              ,m.groupb as drgroup
              ,g.grpname as drgroupnm
              ,sum(m.patcnt) as patcnt
              ,sum(m.medyes) as medyes
              ,sum(m.medpay) as medpay
              ,sum(m.totamt) as totamt
              ,sum(m.reqamt) as reqamt
              ,sum(m.rcpamt) as rcpamt
              ,sum(m.misuamt) as misuamt
              ,sum(m.spcprice1) as spcprice1
       ,sum(m.spcprice2) as spcprice2
              ,sum(m.spcmamt) as spcmamt
          from #aorum1100_03 m, cousermt u, cogrpbmt g, codeptmt d
         where m.meddr = u.userid
           and u.groupw = g.groupw
           and m.groupb = g.groupb
           and m.meddept = d.meddept
         group by m.meddept
                 ,d.deptname
                 ,m.meddr
                 ,u.hname
                 ,m.groupb
                 ,g.grpname
         order by 1, 5, 3

    end else
 begin

        -- 진료과 의사별 진료실적을 조회한다.
        select
               m.meddept as meddept
              ,d.deptname as deptname
              ,m.meddr as meddr
              ,u.hname as meddrnm
              ,m.groupb as drgroup
            ,g.grpname as drgroupnm
              ,m.patcnt as patcnt
              ,m.medyes as medyes
              ,m.medpay as medpay
              ,m.totamt as totamt
              ,m.reqamt as reqamt
              ,m.rcpamt as rcpamt
      ,m.misuamt as misuamt
              ,m.spcprice1 as spcprice1
              ,m.spcprice2 as spcprice2
              ,m.spcmamt as spcmamt
          from #aorum1100_03 m, cousermt u, cogrpbmt g, codeptmt d
         where m.meddr = u.userid
       and m.meddept = d.meddept
           and u.groupw = g.groupw
           and m.groupb = g.groupb
         order by 1, 5, 3

    end

end

