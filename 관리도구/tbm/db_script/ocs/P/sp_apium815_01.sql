/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium815_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 14 2006 11:45AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium815_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium815_01')
begin
    DROP procedure sp_apium815_01
end
go

create procedure sp_apium815_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @patno varchar(10) = null,
  @misucd varchar(5) = null
)
as
begin
    select e.deptname,
           a.patno,
           b.patname,
           b.telno,
      convert(varchar(10),a.meddate,111) meddate,
           c.pattypnm,
          (a.misuamt + a.spcmisuamt + a.spcmmisuamt) misuamt,
           d.codename,
           a.rcpamt,
          (a.misuamt + a.spcmisuamt + a.spcmmisuamt) - rcpamt lastamt
      from acuncmst a, appatbat b, catypemt c, cauncdmt d, codeptmt e, apiplist f
     where a.uncdate >= @fromdate || ' 00:00:00'
       and a.uncdate <= @todate || ' 23:59:59'
       and a.owflag = 'I'
       and left(a.patno,3) <> '009'
       and a.patno = b.patno
       and a.pattype  = c.pattype
       and a.misucd = d.misucd
       and a.patno = f.patno
       and a.patno  = isnull(rtrim(@patno), a.patno)
       and a.misucd = isnull(rtrim(@misucd), a.misucd)
       and a.meddate = f.admdate
       and isnull(f.rejtyn, 'N') = 'N'
       and f.meddept = e.meddept
       and (a.misuamt + a.spcmisuamt + a.spcmmisuamt) > a.rcpamt
     order by e.deptname

end

