/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium130_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 12 2006 12:22PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium130_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium130_01')
begin
    DROP procedure sp_apium130_01
end
go

create procedure sp_apium130_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    select
           --a.caldate,
           left(a.pattype,1) as pattype,
           a.meddept,
           a.sugacode,
           a.accucd,
       -- 일반검사인 경우 수가그룹코드를 체크한다.
           (case when a.accucd in ('21','22') and s.sugagrp like 'BP%' then 'BP' else '00' end) as sugagrp,
           -- 재료대인 경우 수가코드의 통계코드를 분류한다.
           (case when a.accucd ='20' and s.statcd = '34' then '34' else '00' end) as statcd,
           -- 수탁 플래그를 검사할 accucd 를 분류한다.
           (case when a.accucd in ('24','26', '27', '28') and a.ordtable =  'MDIEXAMT' then isnull(rtrim(a.sutkflag),'N')
   when a.accucd in ('24','26', '27', '28') and a.ordtable <> 'MDIEXAMT' then 'Y'
                 when a.accucd in ('21','22')                                          then isnull(rtrim(a.sutkflag),'N') else 'N' end ) as sutkflag,
           sum(isnull(a.addamt,0)) as addamt,
           --floor(sum(isnull(a.spcprice,0)) / 10) * 10 as spcprice
           -- 다른 보고서와 비교시 accucd별로 절사와 pattype별 절사시 금액 차이때문에 절사처리 안함.
           sum(isnull(a.spcprice,0)) as spcprice
      into #acipcalt
      from acipcalt a, acsugamt s, apiplist k
     where a.caldate >= @fromdate || ' 00:00:00'
       and a.caldate <= @todate   || ' 23:59:59'
       and left(a.patno,3) <> '009'
       and a.sugacode = s.sugacode
       and s.fromdate <= a.orddate
       --and s.todate >= a.orddate
       and convert(varchar(10), s.todate, 111) >= convert(varchar(10), a.orddate, 111)
       and a.patno = k.patno
       and a.admdate = k.admdate
     group by --a.caldate,
              left(a.pattype,1),
              a.meddept,
              a.sugacode,
              a.accucd,
              (case when a.accucd in ('21','22') and s.sugagrp like 'BP%' then 'BP' else '00' end),
              (case when a.accucd = '20' and s.statcd = '34' then'34' else '00' end),
              (case when a.accucd in ('24','26', '27', '28') and a.ordtable =  'MDIEXAMT' then isnull(rtrim(a.sutkflag),'N')
                    when a.accucd in ('24','26', '27', '28') and a.ordtable <> 'MDIEXAMT' then 'Y'
             when a.accucd in ('21','22')                                          then isnull(rtrim(a.sutkflag),'N') else 'N' end )


    -- 데이터가 존재하는 부서
    select distinct isnull(rtrim(v.todept), d.meddept) as meddept,
           d.deptname
      into #existdept
      from #acipcalt m, vw_caaccumt v, codeptmt d
     where m.accucd = v.accucd
       and m.statcd = v.statcd
       and m.sutkflag = v.sutkflag
       and m.sugagrp = v.sugagrp
       and isnull(m.addamt,0) + isnull(m.spcprice,0) <> 0
       and isnull(rtrim(v.todept), m.meddept) = d.meddept


    select isnull(rtrim(v.todept), isnull(m.meddept,d.meddept)) as meddept,
           c.deptname,
           v.grpnm,
           v.grpcd,
           sum(case when m.pattype = '5' then addamt else 0 end) as ilban,
           sum(case when m.pattype = '1' then addamt else 0 end) as bohum,
           sum(case when m.pattype = '2' then addamt else 0 end) as boho,
           sum(case when m.pattype = '4' then addamt else 0end) as jabo,
           sum(spcprice) as spcprice
      from #existdept d, #acipcalt m, vw_caaccumt v, codeptmt c
     where d.meddept *= m.meddept
       and m.accucd =* v.accucd
       and m.statcd =* v.statcd
       and m.sutkflag =* v.sutkflag
       and m.sugagrp =* v.sugagrp
       and isnull(rtrim(v.todept), isnull(m.meddept,d.meddept)) *= c.meddept
     group by isnull(rtrim(v.todept), isnull(m.meddept,d.meddept)), c.deptname, v.grpnm, v.grpcd

     union all

    select 'zz' as meddept,
           '총계' as deptname,
           v.grpnm,
           v.grpcd,
           sum(case when m.pattype = '5' then addamt else 0 end) as ilban,
           sum(case when m.pattype = '1' then addamt else 0 end) as bohum,
           sum(case when m.pattype = '2' then addamt else 0 end) as boho,
           sum(case when m.pattype = '4' then addamt else 0 end) as jabo,
           sum(spcprice) as spcprice
      from #acipcalt m, vw_caaccumt v
     where m.accucd =* v.accucd
       and m.statcd =* v.statcd
       and m.sutkflag =* v.sutkflag
       and m.sugagrp =* v.sugagrp
     group by v.grpnm, v.grpcd
     order by 1, 4

end

