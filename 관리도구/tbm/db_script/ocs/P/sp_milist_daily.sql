/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_milist_daily                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 11 2006  8:40PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_milist_daily                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_milist_daily')
begin
    DROP procedure sp_milist_daily
end
goCREATE PROCEDURE sp_milist_daily(
  @f_meddate varchar(10),
  @t_meddate varchar(10)
)
AS

begin

--select X.MEDDATE, X.MEDDEPT, X.DEPTNAME, X.PATNO, X.PATNAME, X.SEX, X.PATTYPNM, X.SPCDRYN, X.CODENAME--, X.incomdr
--from
--(
 SELECT a.meddate  as MEDDATE,
        a.meddept  as MEDDEPT,
        c.deptname as DEPTNAME,
        a.patno  as   PATNO,
        b.patname  as PATNAME,
        b.sex     as  SEX,
        e.pattypnm as PATTYPNM,
        d.spcdryn  as SPCDRYN,
        f.codenameas CODENAME --,a.incomdr|| ' ' ||b.patname   INCOMDR
   FROM mdotrett a, appatbat b, codeptmt c, apoejubt d, catypemt e, cocodemt f, cousermt g
      WHERE a.meddate  >= @f_meddate||' 00:00:00'
        and a.meddate  <= @t_meddate||' 23:59:59'
    and a.patno = b.patno
    --and a.meddate = b.meddate
    and a.meddept = c.meddept
    and a.incomdr = g.userid
    and a.patno = d.patno
    and a.meddate = d.meddate
    and d.pattype = e.pattype
    and d.fstmedty = f.commcode
    and f.codegubn= '001'
    --and a.admission is null
    and a.rcptype is null
group by a.meddate, a.meddept , c.deptname, a.patno , b.patname ,b.sex, e.pattypnm, d.spcdryn, f.codename--, a.incomdr
union all
SELECT  a.meddate as  MEDDATE,
        a.meddept  as MEDDEPT,
        c.deptname as DEPTNAME,
        a.patno   as  PATNO,
        b.patname  as PATNAME,
        b.sex      as SEX,
        e.pattypnm  as PATTYPNM,
        d.spcdryn  as  SPCDRYN,
        f.codename   as CODENAME--, a.incomdr|| ' ' ||b.patname   INCOMDR
   FROM mdoopant a, appatbat b, codeptmt c, apoejubt d, catypemt e, cocodemt f, cousermt g
    WHERE a.meddate  >= @f_meddate||' 00:00:00'
    and a.meddate  <= @t_meddate||' 23:59:59'
    and a.patno = b.patno
    --and a.meddate = b.meddate
    and a.meddept = c.meddept
    and a.incomdr = g.userid
    and a.patno = d.patno
    and a.meddate = d.meddate
    and d.pattype = e.pattype
    and d.fstmedty = f.commcode
    and f.codegubn = '001'
    --and a.admission is null
 and a.rcptype is null
group by a.meddate, a.meddept , c.deptname, a.patno , b.patname ,b.sex, e.pattypnm, d.spcdryn, f.codename--, a.incomdr
--) X
--group by X.MEDDATE, X.MEDDEPT, X.DEPTNAME, X.PATNO, X.PATNAME, X.SEX, X.PATTYPNM, X.SPCDRYN, X.CODENAME--, X.incomdr
--ORDER BY convert(char(10),X.MEDDATE,112),X.MEDDEPT

end

