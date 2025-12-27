/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_select_order                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar  6 2006  4:04PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_select_order                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_select_order')
begin
    DROP procedure sp_select_order
end
gocreate procedure sp_select_order ( @i_spcid varchar(10) )
as

return  select slxblwkt.roomcode, slxblwkt.patno, slxblwkt.orddate, slxblwkt.ordseqno, slxblwkt.examcode, slxblwkt.spcid, slxblwkt.patname, slxblwkt.sex, slxblwkt.workcode, slxblwkt.examdate, slxblwkt.areano, slxblwkt.workno, slxblwkt.jinstat, slxblwkt.acptdate, slxblwkt.meddept, slxblwkt.hname, slxblwkt.reqdept, slxblwkt.admdate, slxblwkt.reexamyn, slxblwkt.examtech, slxblwkt.examdr, slxblwkt.rsltdate, slxblwkt.reptyn, slxblwkt.repttech, sl
xblwkt.txtrltyn, slxblwkt.rslt1, slxblwkt.rslt2, slxblwkt.rslttext, slxblwkt.orslt1, slxblwkt.caliyn, slxblwkt.prexamyn, slxblwkt.panicyn, slxblwkt.deltayn, slxblwkt.noryn, slxblwkt.eryn, slxblwkt.druginyn, slxblwkt.norhighm, slxblwkt.norlowm, slxblwkt.no
rhighf, slxblwkt.norlowf, slxblwkt.norhighc, slxblwkt.norlowc, slxblwkt.rslttype, slxblwkt.birthday, slxblwkt.sugacode, slxblwkt.remark from slxblwkt where spcid=@i_spcid


