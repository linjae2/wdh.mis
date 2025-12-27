/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum620_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:13PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum620_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum620_01')
begin
    DROP procedure sp_aorum620_01
end
go

create procedure sp_aorum620_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @misucd varchar(5) = null
)
as
begin

    /*
        미수발생대장
        외래 진료비 과별 후불(미수) 현황 - 수납기준
    */

    select b.meddept,
     b.deptname,
           isnull(sum(a.misuamt1),0) misuamt1,
           isnull(sum(a.misuamt2),0) misuamt2,
           isnull(sum(a.misuamt3),0) misuamt3,
           isnull(sum(a.misuamt4),0) misuamt4,
           isnull(sum(a.misuamt5),0) misuamt5,
           isnull(sum(a.spcmisuamt),0) spcmisuamt,
           isnull(sum(a.rcpamt),0)   rcpamt,
           isnull(sum(a.misuamt1 + a.misuamt2 + a.misuamt3 + a.misuamt4 + a.misuamt5 + spcmisuamt),0) totamt
      from (
            select b.meddept,
                   c.deptname,
                   case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt1,
                   case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt2,
case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt3,
                   case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt4,
                   case when left(a.patno,1) = 'S' then
          a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt5,
                   isnull(a.spcmisuamt,0)  spcmisuamt,
                   a.rcpamt
              from acungmst a, apoejubtb, codeptmt c
             where a.uncdate >= convert(datetime, '2006/04/11 00:00:00')
               and a.uncdate <= convert(datetime, '2006/04/11 23:59:59')
               and a.owflag = 'O'
               and a.patno = b.patno
               anda.meddate = b.meddate
               and isnull(b.rejtyn , 'N') = 'N'
               and b.meddept = c.meddept
               AND left(a.patno,3) <> '009'
               and a.misuamt > a.rcpamt
               and isnull(a.misucd,'*') = isnull(isnull(rtrim(@misucd), a.misucd),'*')
         union all
            select b.meddept,
                   c.deptname,
                   case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt1,
                   case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt2,
                   case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                   else 0
                   end misuamt3,
                   case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S'then
                        a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                  else 0
                  end misuamt4,
                  case when left(a.patno,1) = 'S' then
                       a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1
                  else 0
                  end misuamt5,
                  isnull(a.spcmisuamt,0)  spcmisuamt,
                  a.rcpamt
             from acuncmst a, apoejubt b, codeptmt c
            where a.uncdate >= @fromdate || ' 00:00:00'
              and a.uncdate <= @todate   || ' 23:59:59'
              and a.owflag = 'O'
              anda.patno = b.patno
              and a.meddate = b.meddate
              and isnull(b.rejtyn,'N') <> 'Y'
              and b.meddept = c.meddept
              and left(a.patno,3) <> '009'
              and a.misuamt > a.rcpamt
              and isnull(a.misucd,'*') = isnull(isnull(rtrim(@misucd), a.misucd),'*')
           ) a, codeptmt b
     where a.meddept =* b.meddept
       and b.meddept not in('13', '14', '15', '16','23', 'GS', '99', '30')
     group by b.meddept, b.deptname

end

