/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum292_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:10PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum292_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum292_01')
begin
    DROP procedure sp_aorum292_01
end
go

create procedure sp_aorum292_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin
    -- 보철과 임플란트 실적
    select
           pa.patno,
           pa.meddate,
           pa.rcpseq
      into #acoepayt
      from acoepayt pa, vw_cousermt us
     where pa.rcpid = us.userid
       and (us.groupw = 'WO' or pa.misucd = '10')
       and pa.rcpdate >= @fromdate || ' 00:00:00'
       and pa.rcpdate <= @todate   || ' 23:59:59'
       and left(pa.patno, 3) <> '009'
       and pa.meddept = '06'

   select '1' groupcd,
          '수술재료로 발생한 환자 수납액과 재료 총금액' groupnm,
          ca.sugacode,
          su.krname suganm,
          ma.gdanga,
          count(ca.sugacode) datacount,
          sum(isnull(ca.addamt,0)) addamt,
          sum(isnull(ca.spcprice,0)) spcprice,
          sum(isnull(ca.addamt,0) + isnull(ca.spcprice,0)) total
     from acoecalt ca, acsugamt su, test_db.dbo.dangapum ma
    where ca.sugacode = su.sugacode
      and su.sugacode = ma.sucd
      and su.fromdate <= ca.orddate
      and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
      and exists (select 1
                    from #acoepayt m
                   where ca.patno = m.patno
       and ca.meddate = m.meddate
                     and ca.rcpseq = m.rcpseq
                  )
    group by ca.sugacode,          su.krname ,          ma.gdanga
    UNION ALL
   select '2' groupcd,
          '보철재료로 발생한 환자 수납액과 재료 총금액' groupnm,
          ca.sugacode,
          su.krname suganm,
          ma.gdanga,
          count(ca.sugacode) datacount,
          sum(isnull(ca.addamt,0)) addamt,
          sum(isnull(ca.spcprice,0)) spcprice,
          sum(isnull(ca.addamt,0) + isnull(ca.spcprice,0)) total
     from acoecalt ca, acsugamt su, test_db.dbo.dangapum2 ma
    where ca.sugacode = su.sugacode
      and su.sugacode = ma.sucd
      and su.fromdate <= ca.orddate
      and convert(varchar(10), su.todate, 111)>= convert(varchar(10), ca.orddate, 111)
      and exists (select 1
                    from #acoepayt m
                   where ca.patno = m.patno
                     and ca.meddate = m.meddate
                     and ca.rcpseq = m.rcpseq
            )
    group by ca.sugacode,          su.krname ,          ma.gdanga
    order by 1, 3

end

