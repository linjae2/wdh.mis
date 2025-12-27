/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_jaboorderlist_qry03                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 12 2006 11:31AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_jaboorderlist_qry03                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_jaboorderlist_qry03')
begin
    DROP procedure vw_jaboorderlist_qry03
end
gocreate VIEW vw_jaboorderlist_qry03
       (patno,meddate,ordseqno,jlargcd,jmiddcd,sugacode,matchcd,krname,trprice,qty,count1,useday,addamt,nightype,babytype,maintype,exceptcd,trreqyn,instat,tablename,recdtype,suga_trreqyn,rcptype) AS
select a.patno, a.orddate, a.ordseqno, b.jlargcd, b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, a.qty, a.count1, a.dosday,
       b.trprice * a.qty addamt, '1' nightype, '0' babytype, '' maintype, '', a.trregyn, a.instat,
       'mdidgijt' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mdidgijt a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.orddate, a.ordseqno, b.jlargcd, b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, a.qty, a.execount, 1 useday,
       b.trprice * a.qty addamt, isnull(a.nightype,'1') nightype, '0' babytype, '' maintype, '' exceptcd, a.trregyn, a.instat,
       'mditrett' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mditrett a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.orddate, a.ordseqno, b.jlargcd, b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, a.qty, 1 count1,1 useday,
       b.trprice * a.qty addamt, '1' nightype, '0' babytype, '' maintype, '' exceptcd, a.trregyn, a.instat,
       'mdiexamt' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mdiexamt a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.orddate, a.ordseqno, b.jlargcd, b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, 1 qty, 1 count1, 1 useday,
       b.trprice * 1 addamt, isnull(a.nightype,'1') nightype, '0' babytype, a.mainflag, '' exceptcd, a.trregyn, a.instat,
       'mdiopant' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mdiopant a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
