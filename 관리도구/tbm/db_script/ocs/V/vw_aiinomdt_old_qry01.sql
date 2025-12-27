/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_aiinomdt_old_qry01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 10 2006  3:08PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_aiinomdt_old_qry01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_aiinomdt_old_qry01')
begin
    DROP procedure vw_aiinomdt_old_qry01
end
gocreate view vw_aiinomdt_old_qry01(patno, reqno, reqseq, seqno, opyn, ecode, vcode)
as
select a.w1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.w1chdt), 112), 1, 6) + '1800' reqno,
       a.w1jrno reqseq,
       a.w1seno seqno,
   a.w1susl opyn,
       a.w1sang ecode,
       a.w1tkcd vcode
  from dem..w1byunw a
union all
select a.i1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.i1chdt), 112), 1, 6) + '1800' reqno,
       a.i1jrno reqseq,
       a.i1senoseqno,
       a.i1susl opyn,
       a.i1sang ecode,
       b.vcode vcode
  from dem..i1byunw a, siicdmst b
  where a.i1bycd *= b.icdtcode

