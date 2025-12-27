/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum300_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:11PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum300_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum300_01')
begin
    DROP procedure sp_aorum300_01
end
go

create procedure sp_aorum300_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null,
  @retcode varchar(5) = null
)
as
begin

    /* 외래 환불대장 */

    SELECT e.deptname,
           a.patno,
           d.patname,
           f.pattypnm,
           c.totamt,
           isnull(c.cashamt,0) + isnull(c.cardamt1,0) as amt1,
           isnull(b.cashamt,0) - isnull(c.cashamt,0) as amt2,
           isnull(b.cardamt1,0) - isnull(c.cardamt1,0) as amt3,
           b.totamt,
           b.cashamt,
           b.cardamt1,
           g.codename,
           a.rcpdate,
           b.rcpdate,
           h.hname
    FROM acoepayt a, ( /* 최초 수납 */
                       SELECT patno,
                              totamt,
                              cashamt,
                              cardamt1,
                              rcpdate,
                              rejtdate,
                              pattype,
                              meddate
                  FROM acoepayt
                        WHERE rtrim(retcode) is null ) b,
                     ( /* 유형 변경후 재수납 */
                       SELECT patno,
                              totamt,
                              cashamt,
                              cardamt1,
                              pattype,
                              rcpdate,
                              meddate,
                              billno
                         FROM acoepayt
           WHERE retcode is null ) c,
         appatbat d, codeptmt e, catypemt f, caretcdt g, cousermt h
   WHERE a.rcpdate >= @fromdate || ' 00:00:00'
     AND a.rcpdate <= @todate   || ' 23:59:59'
     AND a.patno = d.patno
     AND a.meddept = e.meddept
     AND a.pattype = f.pattype
     AND a.retcode = g.retcode
     AND h.groupw = 'WO'
     AND a.rcpid = h.userid
     AND a.patno = b.patno
     AND a.rejtdate = b.rejtdate
     AND a.pattype = b.pattype
     AND a.meddate = b.meddate
    AND a.patno   *= c.patno
     AND a.rcpdate *= c.rcpdate
     AND a.meddate *= c.meddate
     AND a.billno  *= c.billno
     AND left(a.patno,3) <> '009'
     AND a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
     AND isnull(rtrim(a.retcode),'*') = isnull(rtrim(@retcode), a.retcode)
   ORDER BY e.deptname, f.pattypnm, a.rcpdate, a.patno, b.rcpdate


end

