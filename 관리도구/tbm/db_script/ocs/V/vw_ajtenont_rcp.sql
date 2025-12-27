/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_ajtenont_rcp                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_ajtenont_rcp                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_ajtenont_rcp')
begin
    DROP procedure vw_ajtenont_rcp
end
gocreate view vw_ajtenont_rcp(reqno, reqseq, medyymm, reqyymm, medtypegn, reqgubn, listno, patno, patname,
  custcd, custnm, status, totamt, ownamt, uniamt, spcamt, reqamt, reduamt, reducode, diffamt,
  rcpamt1, rcpamt2, rcpamt3, rtnamt)
as
select a.reqno,
       a.reqseq,
       a.medyymm,
       a.reqyymm,
       a.medtypegn,
       a.reqgubn,
       a.listno,
       a.patno,
       a.patname,
       a.custcd,
       b.custnm,
       a.status,
       isnull(a.totamt,0) totamt,
       isnull(a.ownamt,0) ownamt,
       isnull(a.uniamt,0) uniamt,
       isnull(a.spcamt,0) spcamt,
       isnull(a.reqamt,0) reqamt,
       isnull(a.reduamt,0) reduamt,
       a.reducode,
       isnull(a.diffamt,0) diffamt,
       isnull(c.rcpamt1,0) rcpamt1,
       isnull(c.rcpamt2,0) rcpamt2,
       isnull(c.rcpamt3,0) rcpamt3,
       isnull(c.rtnamt,0) rtnamt
  from ajtenont a, cageyakt b,
       (select reqno, reqseq,
            sum(case rcpflag
                  when 'R' then 0
       else case serial when 1 then rcpamt else 0 end
                end) rcpamt1,
            sum(case rcpflag
                  when 'R' then 0
                  else case serial when 2 then rcpamt else 0 end
                end) rcpamt2,
     sum(case rcpflag
                  when 'R' then 0
                  else case serial when 3 then rcpamt else 0 end
                end) rcpamt3,
            sum(case rcpflag
                  when 'R' then rcpamt * -1
                  else 0
                end) rtnamt
          from ajinamtt
          group by reqno, reqseq) c
  where isnull(a.status, '*') not in ('D', 'B')
    and b.custgubn = '01'
    and a.custcd = b.custcd
    and a.reqno *= c.reqno
    and a.reqseq *= c.reqseq

