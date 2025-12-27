/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_slxworkt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_slxworkt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_slxworkt')
begin
    DROP procedure vw_slxworkt
end
goCREATE VIEW vw_slxworkt ASSELECT roomcode, patno, orddate, ordseqno, examcode, spcid, workcode, examdate, areano, workno, jinstat, acptdate, meddept, orddr, reqdept, admdate, reexamyn, examtech, examdr, rsltdate, reptyn, repttech, txtrltyn, rslt1, rslt2, orslt1, caliyn, prexamyn, panicyn, deltayn, noryn, eryn, druginyn, norhighm, norlowm, norhighf, norlowf, norhighc, norlowc, rslttype, sugacode, 'slxwkblt' tblname FROM slxwkblt
UNION ALL
SELECT roomcode, patno, orddate, ordseqno, examcode, spcid,workcode, examdate, areano, workno, jinstat, acptdate, meddept, orddr, reqdept, admdate, reexamyn, examtech, examdr, rsltdate, reptyn, repttech, txtrltyn, rslt1, rslt2, orslt1, caliyn, prexamyn, panicyn, deltayn, noryn, eryn, druginyn, norhighm, norlowm,
norhighf, norlowf, norhighc, norlowc, rslttype, sugacode, 'slxwkcht' tblname FROM slxwkcht
UNION ALL
SELECT roomcode, patno, orddate, ordseqno, examcode, spcid, workcode, examdate, areano, workno, jinstat, acptdate, meddept, orddr, reqdept, admdate, reexamyn, examtech, examdr, rsltdate, reptyn, repttech, txtrltyn, rslt1, rslt2, orslt1, caliyn, prexamyn, panicyn, deltayn, noryn, eryn, druginyn, norhighm, norlowm, norhighf, norlowf, norhighc, norlowc, rslttype, sugacode, 'slxwkurt' tblname FROM slxwkurt
 
UNION ALL
SELECT roomcode, patno, orddate, ordseqno, examcode, spcid, workcode, examdate, areano, workno, jinstat, acptdate, meddept, orddr, reqdept, admdate, reexamyn, examtech, examdr, rsltdate, reptyn, repttech, txtrltyn, rslt1, rslt2, orslt1, caliyn, prexamyn, panicyn, deltayn, noryn, eryn, druginyn, norhighm, norlowm, norhighf, norlowf, norhighc, norlowc, rslttype, sugacode, 'slxwkext' tblname FROM slxwkext
