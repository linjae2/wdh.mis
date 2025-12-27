/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_aiinommt_old_qry01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 10 2006  2:53PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_aiinommt_old_qry01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_aiinommt_old_qry01')
begin
    DROP procedure vw_aiinommt_old_qry01
end
gocreate view vw_aiinommt_old_qry01(patno, reqno, reqseq, seqno, ynhpdept, medsdate, meddept,
  ameddept)
as
select a.w1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.w1chdt), 112), 1, 6) + '1800' reqno,
       a.w1jrno reqseq,
 a.w1seno seqno,
       a.w1chdp ynhpdept,
       a.w1sidt medsdate,
       a.w1dpcd meddept,
       a.w1dpcd ameddept
  from dem..w1byunw a
union all
select a.i1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.i1chdt), 112), 1, 6)+ '2600' reqno,
       a.i1jrno reqseq,
       a.i1seno seqno,
       a.i1chdp ynhpdept,
       a.i1sidt medsdate,
       right('00' + a.i1dpcd, 2) meddept,
       right('00' + a.i1dpcd, 2) ameddept
  from dem..i1byunw a

