/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium110_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:28PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium110_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium110_01')
begin
    DROP procedure sp_apium110_01
end
go

create procedure sp_apium110_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

     -- 금일수납액
    select
           isnull(k.ipgubn,'N') as ipgubn,
           left(m.pattype,1) as pattype,
           '0' as rcptype,
     sum(isnull(m.rcpamt,0) + isnull(m.cardamt1,0) - isnull(m.spcamt,0) ) as totamt,
--           sum(isnull(m.uniamt,0) + isnull(m.inownamt,0) ) as totamt,
           0 as totamt2,
           sum(isnull(m.spcamt,0)) as spcamt,
           0 as spcamt2,
           sum(isnull(m.dcamt,0)) as dcamt,
           sum(isnull(spdcamt,0)) as spdcamt
      into #temp_apium110
      from acippayt m, apiplist k
     where m.rcpdate >= @fromdate || ' 00:00:00'
       and m.rcpdate <= @todate   || ' 23:59:59'
       and m.patno = k.patno
       and m.admdate = k.admdate
       and m.rcptype <> '4'
       and left(m.patno,3) <> '009'
     group by isnull(k.ipgubn,'N'),
              left(m.pattype,1)

     -- 금일수납액 (중간납 + 보증금)
    insert into #temp_apium110
    select
           isnull(k.ipgubn,'N') as ipgubn,
           left(m.pattype,1) as pattype,
           m.rcptype as rcptype,
           sum(isnull(m.rcpamt,0) + isnull(m.cardamt1,0)) as totamt,
           0 as totamt2,
  0 as spcamt,
           0 as spcamt2,
           0 as dcamt,
           0 as spdcamt
      from acicasht m, apiplist k
     where m.rcpdate >= @fromdate || ' 00:00:00'
       and m.rcpdate <= @todate   || ' 23:59:59'
       and m.patno = k.patno
       and m.admdate = k.admdate
       and m.rcptype in ('1','2','3','4')
       and left(m.patno,3) <> '009'
     group by isnull(k.ipgubn,'N'),
              left(m.pattype,1),
              m.rcptype

     -- 금일 조정액
    insert into #temp_apium110
    select
           isnull(k.ipgubn,'N') as ipgubn,
           left(m.pattype,1) as pattype,
           '0' as rcptype,
           0 as totamt1,
           sum(isnull(m.addamt,0)) as totamt2,
           0 as spcamt,
           --floor(sum(isnull(m.spcprice,0)) / 10) * 10 as spcamt2,
           -- 다른 보고서와 비교시 accucd별로 절사와 pattype별 절사시 금액 차이때문에 절사처리 안함.
           sum(isnull(m.spcprice,0)) as spcamt2,
           0 as dcamt,
           0 as spdcamt
  from acipcalt m, apiplist k
     where m.caldate >= @fromdate || ' 00:00:00'
       and m.caldate <= @todate   || ' 23:59:59'
       and m.patno = k.patno
       and m.admdate = k.admdate
       and left(m.patno,3) <> '009'
     group by isnull(k.ipgubn,'N'),
              left(m.pattype,1)


    select distinct
           case when left(d.pattype, 1) = '5' then '0' else left(d.pattype, 1) end as sort,
           left(d.pattype, 1) as cd,
           case when left(d.pattype, 1) = '5' then '일    반'
                when left(d.pattype, 1) = '1' then '보    험'
                when left(d.pattype, 1) = '2' then '보    호'
                when left(d.pattype, 1) = '4' then '자    보' end as nm
     into #catypemt
     from catypemt d
  where left(d.pattype,1) in ('5','1','2','4')


-----------------------------------------------------------------------------------
----------------------- Return Data Select ----------------------------------------
-----------------------------------------------------------------------------------
    -- 단기 보험유형별
    select '1'            as group1,
           '【 단  기 】' as groupnm,
           c.sort         as sortorder,
           c.nm           as pattypenm,
           isnull(sum(m.totamt),0) as receiptamt,
           isnull(sum(m.totamt2),0) as jojeongamt,
           isnull(sum(m.dcamt),0) as dcamt
      from #temp_apium110 m, #catypemt c
     where m.pattype =* c.cd
       and ipgubn = 'N'
       and rcptype in ('0','1','3','4')
     group by c.cd, c.nm, c.sort

     union all

    -- 단기 선택진료
    select '1' group1,
           '【 단  기 】' as groupnm,
           '6' as sort,
           '선택진료' as nm,
           isnull(sum(m.spcamt),0) as receiptamt,
           isnull(sum(m.spcamt2),0) as jojeongamt,
           isnull(sum(m.spdcamt),0) as dcamt
      from #temp_apium110 m
     where ipgubn = 'N'
       and rcptype = '0'

     union all

    -- 단기 보증금.
    select '1' group1,
           '【 단  기 】' as groupnm,
           '7' as sort,
           '보 증 금' as nm,
           isnull(sum(m.totamt),0) as receiptamt,
           0 as jojeongamt,
           0 as dcamt
      from #temp_apium110 m
     where ipgubn = 'N'
       and rcptype = '2'

     union all

--------------------------------------
    -- 정규 보험유형별.
--------------------------------------
    select '2' group1,
           '【 정  규 】' as groupnm,
           c.sort,
           c.nm,
           isnull(sum(m.totamt),0) as receiptamt,
           isnull(sum(m.totamt2),0) as jojeongamt,
           isnull(sum(m.dcamt),0) as dcamt
      from #temp_apium110 m, #catypemt c
     where m.pattype =* c.cd
       and ipgubn = 'Y'
       and rcptype in ('0','1','3','4')
     group by c.cd, c.nm, c.sort

     union all

    -- 정규 선택진료.
    select '2' group1,
           '【 정  규 】' as groupnm,
           '6' as sort,
           '선택진료' as nm,
           isnull(sum(m.spcamt),0) as receiptamt,
           isnull(sum(m.spcamt2),0) as jojeongamt,
           isnull(sum(m.spdcamt),0) as dcamt
      from #temp_apium110 m
     where ipgubn = 'Y'
       and rcptype = '0'


     union all

    -- 정규 보증금.
    select '2' group1,
   '【 정  규 】' as groupnm,
           '7' as sort,
           '보 증 금' as nm,
           isnull(sum(m.totamt),0) as receiptamt,
           0 as jojeongamt,
           0 as dcamt
      from #temp_apium110 m
     where ipgubn = 'Y'
       and rcptype = '2'

     union all

----------------------------------------
    -- 전체 보험유형별.
----------------------------------------
    select '3' group1,
           '【 전  체 】' as groupnm,
           c.sort,
           c.nm,
isnull(sum(m.totamt),0) as receiptamt,
           isnull(sum(m.totamt2),0) as jojeongamt,
           isnull(sum(m.dcamt),0) as dcamt
      from #temp_apium110 m, #catypemt c
     where m.pattype =* c.cd
       and rcptype in ('0','1','3','4')
     group by c.cd, c.nm, c.sort

     union all

    -- 전체 선택진료.
    select '3' group1,
           '【 전  체 】' as groupnm,
           '6' as sort,
           '선택진료' as nm,
           isnull(sum(m.spcamt),0) as receiptamt,
           isnull(sum(m.spcamt2),0) as jojeongamt,
           isnull(sum(m.spdcamt),0) as dcamt
      from #temp_apium110 m
     where rcptype = '0'


     union all

    -- 전체 보증금.
    select '3' group1,
           '【 전  체 】' as groupnm,
'7' as sort,
           '보 증 금' as nm,
           isnull(sum(m.totamt),0) as receiptamt,
           0 as jojeongamt,
           0 as dcamt
      from #temp_apium110 m
     where rcptype = '2'


     order by 1, 3



end

