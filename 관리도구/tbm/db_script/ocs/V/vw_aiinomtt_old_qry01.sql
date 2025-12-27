/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_aiinomtt_old_qry01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 10 2006  5:38PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_aiinomtt_old_qry01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_aiinomtt_old_qry01')
begin
    DROP procedure vw_aiinomtt_old_qry01
end
gocreate view vw_aiinomtt_old_qry01( patno, reqno, reqseq, seqno, linenum, ordcode,
  sugacode, qty, unitpri, useday, addamt, actmatyp, largcd, middcd, edicode, ordtext,
  chadate, remark, ckmodif, recdtype, teeuplt, teeuprt, teedwlt, teedwrt, price,
  redurat, mednityp, childtyp, maintype, anethmm, limitcd, hosprat, sugagubn,
  execdate, chkcode, exceptcd, efctext, sutkcust, approval_no, sugagrp, historyno,
  inputtyp, promote, editdate, meddr, meddept, ameddept, edittype, ordersrc)
as
select a.w1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.w1chdt), 112), 1, 6) + '1800' reqno,
       a.w1jrno reqseq,
       a.w1seno seqno,
       a.w1seno linenum,
       a.w1sucd ordcode,
       a.w1sucd sugacode,
       isnull(a.w1tuqt,0)qty,
       isnull(a.w1dan1,0) unitpri,
       isnull(a.w1tudy,0) useday,
       isnull(a.w1totl,0) addamt,
       a.w1urgu actmatyp,
       a.w1hang largcd,
       a.w1mook middcd,
       a.w1chcd edicode,
       a.w1chnm ordtext,
       convert(date, null) chandate,
       '' remark,
       '' ckmodif,
       'S' recdtype,
       str_replace(substring(isnull(rtrim(a.w1dntu),'0000000000000000'), 9, 8), '.', '0') teeuplt,
       str_replace(substring(isnull(rtrim(a.w1dntu),'0000000000000000'), 1, 8), '.', '0') teeuprt,
       str_replace(substring(isnull(rtrim(a.w1dntl),'0000000000000000'), 9, 8), '.', '0') teedwlt,
       str_replace(substring(isnull(rtrim(a.w1dntl),'0000000000000000'), 1, 8), '.', '0') teedwrt,
       isnull(a.w1dan1,0) price,
       isnull(a.w1dan3,0) redurat,
       '' mednityp,
       '' childtyp,
       '' maintype,
       0 anethmm,
       '' limitcd,
       30 hosprat,
       a.w1cdgu sugagubn,
       a.w1ordt execdate,
       a.w1hkin chkcode,
       a.w1yygu exceptcd,
       '' efctext,
       '' sutkcust,
       '' approval_no,
       '' sugagrp,
       0 historyno,
       '' inputtyp,
       0 promote,
       convert(date, null) editdate,
       '' meddr,
       a.w1chdp meddept,
       a.w1chdp ameddept,
       '' edittype,
       '' ordersrc
  from dem..w1junpw1 a
union all
select a.i1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.i1chdt), 112), 1, 6) + '2600' reqno,
       a.i1jrno reqseq,
       a.i1seno seqno,
       a.i1seno linenum,
       a.i1sucd ordcode,
       a.i1sucd sugacode,
       isnull(a.i1tuqt,0) qty,
       isnull(a.i1dan1,0) unitpri,
       isnull(a.i1tudy,0) useday,
       isnull(a.i1totl,0) addamt,
       a.i1urgu actmatyp,
       a.i1hang largcd,
       a.i1mook middcd,
       a.i1chcd edicode,
       a.i1chnm ordtext,
       convert(date, null) chandate,
       '' remark,
       '' ckmodif,
       'S' recdtype,
       '00000000' teeuplt,
       '00000000' teeuprt,
 '00000000' teedwlt,
       '00000000' teedwrt,
       isnull(a.i1dan1,0) price,
       isnull(a.i1dan3,0) redurat,
       '' mednityp,
       '' childtyp,
       '' maintype,
       0 anethmm,
       '' limitcd,
       30 hosprat,
       a.i1cdgu sugagubn,
       a.i1ordt execdate,
       '' chkcode,
       '' exceptcd,
       '' efctext,
       '' sutkcust,
       '' approval_no,
       '' sugagrp,
       0 historyno,
       '' inputtyp,
       0 promote,
       convert(date, null)editdate,
       '' meddr,
       a.i1chdp meddept,
       a.i1chdp ameddept,
       '' edittype,
       '' ordersrc
  from dem..i1junpw1 a

