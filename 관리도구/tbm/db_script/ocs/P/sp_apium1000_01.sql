/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium1000_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 23 2006 12:23PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium1000_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium1000_01')
begin
    DROP procedure sp_apium1000_01
end
go

create procedure sp_apium1000_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @patno varchar(8)
)
as
begin

    /* 연말정산 */



    SELECT patno, convert(char(30),meddate,111) a_meddate,
           '0' witype,
           sum(isnull(totamt, 0) - isnull(dcamt, 0)) totamt,
           sum(isnull(totamt, 0) - isnull(ownamt, 0)) johapamt,
           sum(isnull(ownamt, 0) - isnull(dcamt, 0)) ownamt,
           sum(isnull(cardamt1,0)) cardamt,
           sum(isnull(cashamt, 0)) cashamt1,
           0 cashamt2
      into #temp_apium1000_01
      FROM acoepayt
     WHERE patno = @patno
       --AND rcpamt > 0
       AND rcpdate >= @fromdate || ' 00:00:00'
       AND rcpdate <= @todate   || ' 23:59:59'
       AND rtrim(rejtdate) is null
       AND rtrim(cashappr_no) is not null
     GROUP BY patno, meddate

    INSERT INTO #temp_apium1000_01
    SELECT patno, convert(char(10),meddate,111) a_meddate,
           '0' witype,
           sum(isnull(totamt, 0) - isnull(dcamt, 0)) totamt,
           sum(isnull(totamt, 0) - isnull(ownamt, 0)) johapamt,
           sum(isnull(ownamt, 0) - isnull(dcamt, 0)) ownamt,
           sum(isnull(cardamt1,0)) cardamt,
           0 cashamt1,
           sum(isnull(cashamt, 0)) cashamt2
    FROM acoepayt
     WHERE patno = @patno
       --AND rcpamt > 0
       AND rcpdate >= @fromdate || ' 00:00:00'
       AND rcpdate <= @todate   || ' 23:59:59'
       AND rtrim(rejtdate) is null
       AND rtrim(cashappr_no) is null
     GROUP BY patno, meddate
     union all

    SELECT A.patno,
           convert(char(10),B.admdate,111) || '~' || convert(char(10),B.dschdate, 111)  a_meddate,
           '1' witype,
           sum(isnull(A.totamt, 0) - isnull(dcamt, 0)) totamt,
sum(isnull(A.totamt, 0) - isnull(A.ownamt, 0)) johapamt,
           sum(isnull(A.ownamt, 0) - isnull(A.dcamt, 0)) ownamt,
           sum(isnull(A.cardamt1,0)) cardamt1,
           --sum(isnull(A.rcpamt,0)) cashamt1,
           0 as cashamt1,
   sum(isnull(A.rcpamt,0) + isnull(A.midamt,0) + isnull(A.oadjust,0) + isnull(A.warranty,0)) cashamt2
      FROM acippayt A, apiplist B
     WHERE A.patno = @patno
       AND A.patno = B.patno
       AND A.admdate = B.admdate
       --AND (A.cardamt1 + A.rcpamt) > 0
       AND B.rcpdate >= @fromdate || ' 00:00:00'
       AND B.rcpdate <= @todate   || ' 23:59:59'
       AND isnull(rtrim(A.rejtyn), 'N') <> 'Y'
       AND rtrim(A.cashappr_no) is null
     GROUP BY A.patno, convert(char(10),B.admdate,111) || '~' || convert(char(10),B.dschdate, 111)

     union all
    SELECT A.patno,
           convert(char(10),B.admdate,111) || '~' || convert(char(10),B.dschdate, 111)  a_meddate,
           '1' witype,
           sum(isnull(A.totamt, 0) - isnull(dcamt, 0)) totamt,
           sum(isnull(A.totamt, 0) - isnull(A.ownamt, 0)) johapamt,
           sum(isnull(A.ownamt, 0) - isnull(A.dcamt, 0)) ownamt,
           sum(isnull(A.cardamt1,0)) cardamt1,
           0  cashamt1,
           sum(isnull(A.rcpamt,0)) cashamt2
      FROM acippayt A, apiplist B
     WHERE A.patno = @patno
       AND A.patno = B.patno
       AND A.admdate = B.admdate
       --AND (A.cardamt1 + A.rcpamt) > 0
       AND B.rcpdate >= @fromdate || ' 00:00:00'
       AND B.rcpdate <= @todate   || ' 23:59:59'
       AND isnull(rtrim(A.rejtyn), 'N') <> 'Y'
       AND rtrim(A.cashappr_no) is not null
     GROUP BY A.patno, convert(char(10),B.admdate,111) || '~' || convert(char(10),B.dschdate, 111)


--select totamt, dcamt, rcpamt, cardamt1, midamt, oadjust, warranty, * from acippayt where patno = '00525014'

    SELECT B.patname,
          (B.citizen1  || ' - ' ||  B.citizen2) citizen,
           A.witype,
           A.a_meddate,
           A.totamt,
           A.johapamt,
           A.ownamt,
           A.cardamt,
           A.cashamt1,
           A.cashamt2
      FROM #temp_apium1000_01 A, appatbat B
     WHERE A.patno = B.patno
     ORDER BY A.a_meddate


end

