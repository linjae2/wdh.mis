/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_aiinombt_trace_001                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 14 2006 12:53PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_aiinombt_trace_001                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_aiinombt_trace_001')
begin
    DROP procedure vw_aiinombt_trace_001
end
gocreate view vw_aiinombt_trace_001(reqno, medyymm, medtypegn, instat,
  reqamt, rcpamt, rercpamt, addrcpamt, citizenrcpamt, rtnamt, diffrcpamt)
as
select a.reqno reqno,
       a.medyymm medyymm,
       a.medtypegn medtypegn,
       a.instat instat,
       sum(isnull(a.reqamt, 0)) reqamt,
       isnull(b.rcpamt, 0) rcpamt,
       isnull(c.rcpamt, 0) rercpamt,
       isnull(d.rcpamt, 0) addrcpamt,
       isnull(e.rcpamt, 0) citizenrcpamt,
       isnull(b.rtnamt, 0)+isnull(c.rtnamt,0)+isnull(d.rtnamt,0) rtnamt,
       isnull(f.rcpamt, 0) diffrcpamt
  from aiinombt a,
       (select a.reqno, a.enddate, sum(isnull(b.rcpamt,0)) rcpamt, sum(isnull(b.rtnamt,0)) rtnamt
         from aiinmstt a, (select reqno,
                                  casercpflag when '5' then 0 when '7' then 0 else rcpamt end rcpamt,
                                  case rcpflag when '5' then rcpamt when '7' then rcpamt else 0 end rtnamt
                            from aiinamtt) b
         where a.reqno = b.reqno
       group by a.reqno, a.enddate) b,
       (select a.rreqno, sum(isnull(b.rcpamt,0)) rcpamt, sum(isnull(b.rtnamt,0)) rtnamt
         from aiinombt a, (select reqno,
                                  case rcpflag when '5' then 0 when '7' then 0 elsercpamt end rcpamt,
                                  case rcpflag when '5' then rcpamt when '7' then rcpamt else 0 end rtnamt
                             from aiinamtt) b
         where a.reqno *= b.reqno
           and isnull(a.status, '*') not in ('D', 'B')
           and a.reqgubn = '1'
           and a.breducode != '91'
         group by a.rreqno) c,
       (select a.rreqno, sum(isnull(b.rcpamt,0)) rcpamt, sum(isnull(b.rtnamt,0)) rtnamt
         from aiinombt a, (select reqno,
                     case rcpflag when '5' then 0 when '7' then 0 else rcpamt end rcpamt,
                                  case rcpflag when '5' then rcpamt when '7' then rcpamt else 0 end rtnamt
                             from aiinamtt) b
where a.reqno *= b.reqno
           and isnull(a.status, '*') not in ('D', 'B')
           and a.reqgubn = '2'
         group by a.rreqno) d,
       (select reqno,
               sum(isnull(rcpamt,0)) rcpamt
          from aiinamtt
          wherercpflag = '4'
          group by reqno) e,
       (select reqno,
               sum(isnull(rcpamt,0)) rcpamt
          from aiinamtt
          where rcpflag = '3'
          group by reqno) f
  where isnull(a.status, '*') not in ('D', 'B')
    anda.reqgubn = '0'
    and a.reqno  *= b.reqno
    and a.reqno *= c.rreqno
    and a.reqno *= d.rreqno
    and a.reqno *= e.reqno
    and a.reqno *= f.reqno
  group by a.reqno, a.medyymm, a.medtypegn, a.instat, b.rcpamt, b.rtnamt, c.rcpamt, c.rtnamt, d.rcpamt, d.rtnamt,
           e.rcpamt, f.rcpamt, b.enddate

