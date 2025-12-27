/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum290_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:10PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum290_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum290_01')
begin
    DROP procedure sp_aorum290_01
end
go

create procedure sp_aorum290_01(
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
       andpa.meddept = '06'


    select '1' groupcd, '임플란트 1차 수술관련 수납내역' groupnm, sugacode, krname, fromdate, todate
      into #acsugamt
      from acsugamt
     where sugacode in ('H504081','H504107')

    insert into #acsugamt
    select '2' groupcd, '임플란트 보철관련 수납내역' groupnm, sugacode, krname, fromdate, todate
      from acsugamt
     where sugacode like 'H50720[1-3]'

    insert into #acsugamt
    select '3' groupcd, '임플란트 시술진단 및 분석관련 수납내역' groupnm, sugacode, krname, fromdate, todate
      from acsugamt
     where sugacode like 'H50720[4-6]'

    insert into #acsugamt
    select '4' groupcd, '임플란트 CT촬영관련 수납내역' groupnm, sugacode, krname, fromdate, todate
      from acsugamt
     where sugacode like 'R693000'


   select su.groupcd,
          su.groupnm,
          ca.sugacode,
          su.krname suganm,
          count(ca.sugacode) datacount,
          sum(isnull(ca.addamt,0)) addamt,
          sum(isnull(ca.spcprice,0)) spcprice,
          sum(isnull(ca.addamt,0) + isnull(ca.spcprice,0)) total
     from acoecalt ca, #acsugamt su
    where ca.sugacode = su.sugacode
      and su.fromdate <= ca.orddate
      and convert(varchar(10), su.todate, 111) >= convert(varchar(10), ca.orddate, 111)
      and exists (select 1
                    from #acoepayt m
                   where ca.patno = m.patno
                     and ca.meddate = m.meddate
                     and ca.rcpseq = m.rcpseq
                  )
    group by su.groupcd, su.groupnm, ca.sugacode, su.krname
    order by 1, 3


end

