/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum600_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:12PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum600_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum600_01')
begin
    DROP procedure sp_aorum600_01
end
go

create procedure sp_aorum600_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @patno varchar(8) = null,
  @rcpid varchar(8) = null,
  @misucd varchar(5) = null
)
as
begin

    /*
        미수발생대장
        외래 진료비 개인별 후불(미수) 현황
    */

    select a.meddept,
           b.deptname,
           a.patno,
           c.patname,
           c.telno2,
           a.meddate,
           a.rcpdate,
           a.pattype,
           d.pattypnm,
           e.codename,
      a.misucd,
           sum(isnull(a.misuamt,0)) misuamt,
           sum(isnull(a.spcmisuamt,0)) spcmisuamt,
           sum(isnull(a.spcmmisuamt,0)) spcmmisuamt,
           sum(isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) totmisuamt
      from acoepayt a, codeptmt b, appatbat c, catypemt d, cauncdmt e, vw_cousermt f
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       and left(a.patno,3) <> '009'
       and a.meddept = b.meddept
       and a.patno = c.patno
       and a.pattype = d.pattype
       and a.misucd *= e.misucd
       and (a.misuamt <> 0 or a.spcmisuamt <> 0 or a.spcmmisuamt <> 0)
       and a.rcpid = f.userid
       and (f.groupw = 'WO' or a.misucd= '10')
       AND left(a.patno,3) <> '009'
       AND a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
       AND a.patno = isnull(rtrim(@patno), a.patno)
       AND isnull(a.misucd,'*') = isnull(isnull(rtrim(@misucd), a.misucd),'*')
       AND isnull(a.changecd,'0') <> '4'
     group by a.meddept,b.deptname, a.patno, c.patname, c.telno2, a.meddate,
              a.rcpdate,a.pattype, d.pattypnm, e.codename, a.misucd
    having sum(isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) <> 0
     order by meddept

end


