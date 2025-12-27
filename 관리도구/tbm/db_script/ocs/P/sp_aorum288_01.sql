/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum288_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:07PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum288_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum288_01')
begin
    DROP procedure sp_aorum288_01
end
go

create procedure sp_aorum288_01(
  @fromdate varchar(10),
  @todate varchar(10)
)as
begin

    /* 퇴원환자 재원일수 현황  */

    select a.meddept,
           a.patno,
           isnull(rtrim(a.chiefdr), a.chadr) as chadr,
           u.hname as chadrnm,
           c.deptname,
           b.patname,
           convert(char(10), a.admdate, 111) admdate,
           convert(char(10), a.dschdate,111) dschdate,
           datediff(day,convert(date, a.admdate), convert(date, a.dschdate)) + 1cnt
      from apiplist a,
           appatbat b,
           codeptmt c,
           cousermt u
     where isnull(a.rejtyn, 'N') = 'N'
       and a.patno = b.patno
       and a.meddept = c.meddept
       and isnull(rtrim(a.chiefdr), a.chadr) = u.userid
       and isnull(a.dschgubn, 'N') = 'D'
       and a.dschdate >= @fromdate || ' 00:00:00'
       and a.dschdate <= @todate   || ' 23:59:59'
       and left(a.patno,3) <> '009'
     order by 3, 2

end

