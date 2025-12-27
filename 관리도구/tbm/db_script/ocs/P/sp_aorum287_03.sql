/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum287_03                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:06PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum287_03                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum287_03')
begin
    DROP procedure sp_aorum287_03
end
go
create procedure sp_aorum287_03(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    /*
        방사선과 실적.
    */

    -- 검사코드...
    select slipcode, slipname
      into #mdxslipt
      from mdxslipt
     where slipcode like 'GR[A-K]'


    -- 외래데이타.
    select b.slipcode,
           count(a.patno)   as cnt
      into #aorum287_03
      from mdoexamt a, slxitemt b
     where a.orddate >= @fromdate
       and a.orddate <= @todate
       and a.sugagrp = 'BR1'
       and isnull(jinstat, '0') >= 'C'
       and isnull(rtnyn, 'N') <> 'Y'
       and a.sugacode = b.examcode
       and exists (select 1 from #mdxslipt t where t.slipcode = b.slipcode)
     group by b.slipcode


    -- 입원데이타.
    insert into #aorum287_03
    select b.slipcode,
           count(a.patno)   as cnt
      from mdiexamt a, slxitemt b
     where a.orddate >= @fromdate
       and a.orddate <= @todate
       and a.sugagrp = 'BR1'
       and isnull(jinstat, '0') >= 'C'
      and isnull(dcgb, 'N') <> 'Y'
       and a.sugacode = b.examcode
       and exists (select 1 from #mdxslipt t where t.slipcode = b.slipcode)
     group by b.slipcode


    -- 검사종류 코드와 조인하여 코드별 집계...
    select c.slipcode as roomcode,
           c.slipname as gubun,
           isnull(sum(m.cnt),0) as cnt
      from #aorum287_03 m, #mdxslipt c
     where m.slipcode =* c.slipcode
     group by c.slipcode, c.slipname

end

