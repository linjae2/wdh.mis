/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : v_slxblwkt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 26 2006  9:44PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : v_slxblwkt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'v_slxblwkt')
begin
    DROP procedure v_slxblwkt
end
gocreate view v_slxblwkt asselect 'O' gubun,S.roomcode, S.patno, S.orddate, S.ordseqno, S.examcode, S.spcid, S.patname, S.sex, S.workcode, S.examdate, S.areano, S.workno, S.jinstat, S.acptdate, S.meddept, S.hname, S.reqdept, S.admdate, S.reexamyn, S.examtech, S.examdr, S.rsltdate, S.reptyn, S.repttec
h, S.txtrltyn, S.rslt1, S.rslt2, S.rslttext, S.orslt1, S.caliyn, S.prexamyn, S.panicyn, S.deltayn, S.noryn, S.eryn, S.druginyn, S.norhighm, S.norlowm, S.norhighf, S.norlowf, S.norhighc, S.norlowc, S.rslttype, S.birthday, S.sugacode, S.remark                                                             ,M.outyn from slxblwkt S,mdoexamt M where
S.patno=M.patno
and S.orddate=M.orddate
and S.ordseqno=M.ordseqno
and S.meddept=M.meddept
and S.sugacode=M.sugacode
union all
select 'I' gubun,S.roomcode, S.patno, S.orddate, S.ordseqno, S.examcode, S.spcid, S.patname, S.sex, S.workcode, S.examdate, S.areano, S.workno, S.jinstat, S.acptdate, S.meddept, S.hname, S.reqdept, S.admdate, S.reexamyn, S.examtech, S.examdr, S.rsltdate, S.reptyn, S.repttec
h, S.txtrltyn, S.rslt1, S.rslt2, S.rslttext, S.orslt1, S.caliyn, S.prexamyn, S.panicyn, S.deltayn, S.noryn, S.eryn, S.druginyn, S.norhighm, S.norlowm, S.norhighf, S.norlowf, S.norhighc, S.norlowc, S.rslttype, S.birthday, S.sugacode, S.remark ,M.outyn from
 slxblwkt S,mdiexamt M where
S.patno=M.patno
and S.orddate=M.orddate
and S.ordseqno=M.ordseqno
and S.meddept=M.meddept
and S.sugacode=M.sugacode

