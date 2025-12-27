/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_mdiorder_qry01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 28 2006  9:42AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_mdiorder_qry01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_mdiorder_qry01')
begin
    DROP procedure vw_mdiorder_qry01
end
gocreate VIEW vw_mdiorder_qry01 (patno,admdate,orddate,ordseqno,jlargcd,jmiddcd,sugacode,matchcd,krname,qty,count1,useday,nightype,babytype,maintype,exceptcd,trreqyn,instat,tablename,recdtype,suga_trreqyn,rcptype,execdate,opangb,dcgb,checkyn,ordtype,opaddra
t,rtnqry,portyn,anethfrm,anethto,instype,insdate,insid,userid,subtype,mainflag,jflag,sugagrp,readoutside,checkdate,dcdate,rtndate) ASselect a.patno, a.admdate, a.orddate, a.ordseqno, b.largcd, b.middcd, a.sugacode, b.matchcd, b.krname, a.qty, a.count1, a.dosday,
       '1' nightype, '0' babytype, '' maintype, '', a.trregyn, a.instat,
       'mdidgijt' tablename, b.recdtype, b.trreqyn, a.rcptype, '1900-01-01' execdate, '' opangb, a.dcgb, a.checkyn, a.ordtype,
       0 opaddrat, a.rtnqry, null portyn, null anethfrm, null anethto, isnull(a.instype, ''), isnull(a.insdate, ''),
       isnull(a.insid, ''), a.userid, a.subtype, '' mainflag, isnull(a.jflag, 'N'), a.sugagrp, 'N' readoutside, a.checkdate, a.dcdate, a.rtndate
  from mdidgijt a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.admdate, a.orddate, a.ordseqno, b.largcd, b.middcd, a.sugacode, b.matchcd, b.krname, a.qty, a.execount, 1 useday,
  isnull(a.nightype,'1') nightype, '0' babytype, '' maintype, '' exceptcd, a.trregyn, a.instat,
       'mditrett' tablename, b.recdtype, b.trreqyn, a.rcptype, '1900-01-01' execdate, '' opangb, a.dcgb, a.checkyn, a.ordtype,
       0 opaddrat, a.rtnqry, null portyn, null anethfrm, null anethto, isnull(a.instype, ''), isnull(a.insdate, ''),
       isnull(a.insid, ''), a.userid, a.subtype, '' mainflag, isnull(a.jflag, 'N'), a.sugagrp, 'N' readoutside, a.checkdate, a.dcdate, a.rtndate
  from mditrett a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.admdate, a.orddate, a.ordseqno, b.largcd, b.middcd, a.sugacode, b.matchcd, b.krname, a.qty, 1 count1, 1 useday,
       '1' nightype, '0' babytype, '' maintype, '' exceptcd, a.trregyn, a.instat,
       'mdiexamt' tablename, b.recdtype, b.trreqyn, a.rcptype, isnull(a.execdate, '1900-01-01'), '' opangb, a.dcgb, a.checkyn, a.ordtype,
       0 opaddrat, 0 rtnqry, a.portyn, null anethfrm, null anethto, isnull(a.instype, ''), isnull(a.insdate, ''),
       isnull(a.insid, ''), a.userid, a.subtype, '' mainflag, isnull(a.jflag, 'N'), a.sugagrp, isnull(a.readoutside, 'N'), a.checkdate, a.dcdate, '' rtndate
  from mdiexamt a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.admdate, a.orddate, a.ordseqno, b.largcd, b.middcd, a.sugacode, b.matchcd, b.krname, isnull(a.qty, 1), 1count1, 1 useday,
       isnull(a.nightype,'1') nightype, '0' babytype, a.mainflag, '' exceptcd, a.trregyn, a.instat,
       'mdiopant' tablename, b.recdtype, b.trreqyn, a.rcptype, '1900-01-01' execdate, a.opangb, a.dcgb, a.checkyn, 'N' ordtype,
 a.opaddrat, 0 rtnqry, null portyn, a.anethfrm, a.anethto, isnull(a.instype, ''), isnull(a.insdate, ''),
       isnull(a.insid, ''), a.userid, a.subtype, a.mainflag, isnull(a.jflag, 'N'), a.sugagrp, 'N' readoutside, a.checkdate, a.dcdate, '' rtndate
from mdiopant a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate









