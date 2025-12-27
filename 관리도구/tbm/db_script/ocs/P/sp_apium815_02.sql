/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium815_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 11 2006  9:31AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium815_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium815_02')
begin
    DROP procedure sp_apium815_02
end
go

create procedure sp_apium815_02(
  @fromdate varchar(10),
  @todate varchar(10),
  @patno varchar(10),
  @misucd varchar(5)
)
as
begin
    select e.deptname,
                    a.patno,
                    b.patname,
                    b.telnovarchar(10),a.meddate,111) as meddate,
                    c.pattypnm,
                (a.misuamt + a.spcmisuamt + a.spcmmisuamt) as misuamt,
                    d.codename,
                    a.rcpamt,
                   (a.misuamt + a.spcmisuamt + a.sp from acuncmst a, appatbat b, catypemt c, cauncdmt d, codeptmt e, apiplist f
     where a.uncdate >= @fromdate || ' 00:00:00'
          and a.uncdate <= @todate || ' 23:59:59'
          and a.owflag = 'I'
       and left(a.patno,3) <> '009'
          andtno = b.patno
          and a.pattype  = c.pattype
          and a.misucd = d.misucd
          and a.patno = f.patno
                and a.patno  = isnull(rtrim(@patno), a.patno)
       and a.misucd = isnull(rtrim(@misucd), a.misucd)
          and a.medd
          and isnull(f.rejtyn, 'N') = 'N'
          and f.meddept = e.meddept
          and (a.misuamt + a.spcmisuamt + a.spcmmisuamt) > a.rcpamt
     order by e.deptname

end

