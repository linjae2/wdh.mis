/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_jaboord_03102006025409003                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 10 2006 11:56AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_jaboord_03102006025409003                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_jaboord_03102006025409003')
begin
    DROP procedure vw_jaboord_03102006025409003
end
gocreate view vw_jaboord_03102006025409003(patno, meddate, ordseqno, jlargcd, jmiddcd, sugacode, matchcd, krname, trprice, qty,  count1, useday, addamt, nightype, babytype, maintype, exceptcd, trreqyn, instat, tablename, recdtype, suga_trreqyn, rcptype)
as
select a.patno, a.meddate, a.ordseqno, b.jlargcd, b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, a.qty, a.count1, a.dosday,
       b.trprice * a.qty addamt, '1' nightype, '0' babytype, '' maintype, a.exceptcd, a.trreqyn, a.instat,
  'mdodgijt' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mdodgijt a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.meddate, a.ordseqno, b.jlargcd,b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, a.qty, a.execount, a.useday,
       b.trprice * a.qty addamt, isnull(a.nightype,'1') nightype, '0' babytype, '' maintype, '' exceptcd, a.trreqyn, a.instat,
       'mdotrett' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mdotrett a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.meddate, a.ordseqno, b.jlargcd, b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, a.qty, 1 count1, 1 useday,
       b.trprice * a.qty addamt, '1' nightype, '0' babytype, '' maintype, '' exceptcd, a.trreqyn, a.instat,
       'mdoexamt' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mdoexamt a, acsugamt b
  where a.sugacode = b.sugacode
    and b.fromdate <= a.workdate
    and b.todate >= a.workdate
union all
select a.patno, a.meddate, a.ordseqno, b.jlargcd, b.jmiddcd, a.sugacode, b.matchcd, b.krname, b.trprice, 1 qty, 1 count1, 1 useday,
b.trprice * 1 addamt, isnull(a.nightype,'1') nightype, '0' babytype, a.mainflag, '' exceptcd, a.trreqyn, a.instat,
       'mdoopant' tablename, b.recdtype, b.trreqyn, a.rcptype
  from mdoopant a, acsugamt b
  where a.sugacode = b.sugacode
    andb.fromdate <= a.workdate    and b.todate >= a.workdate
