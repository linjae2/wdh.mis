/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum120_03                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun  9 2006 10:12AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum120_03                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum120_03')
begin
    DROP procedure sp_aorum120_03
end
go

create procedure sp_aorum120_03(
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null,
  @meddept varchar(5) = null,
  @pattype varchar(2) = null
)
as
begin

    /* 입원전환자 정보 조회 */

    SELECT
           a.patno patno,
           b.patname patname,
           a.meddept meddept,
           f.deptname deptname,
           c.pattypnm pattypenm,
           a.rcpid rcpid,
           e.hname hname,
           isnull(a.totamt, 0) totamt,
           isnull(a.reqamt, 0) reqamt,
           isnull(a.ownamt, 0) ownamt,
           isnull(a.uniamt, 0) uniamt,
           isnull(a.preamt, 0) preamt,
           isnull(a.cashamt, 0) rcpamt,
           isnull(a.cardamt1,0) cardamt1,
           isnull(a.dcamt,  0)dcamt,

           case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end as misuamt,

--           isnull(a.misuamt,0)+isnull(a.custamt,0)+isnull(a.custamt2,0)+isnull(a.jangamt,0)+isnull(a.bldamt,0)+isnull(a.othpay,0) misuamt,
           ' ' fstmedty
      FROM acoepayt a, appatbat b, catypemt c, vw_cousermt e, codeptmt f
     WHERE a.rcpdate >= @fromdate || ' 00:00:00'
       AND a.rcpdate <= @todate   || ' 23:59:59'
 AND rtrim(a.retcode) IS NULL
       AND isnull(a.changecd,'0') = '3'  /* 입원전환자 정보 조회 */
       AND a.admdate IS NOT NULL
       AND b.patno = a.patno
       AND c.pattype = a.pattype
       AND a.rcpid = e.userid
       AND (e.groupw = 'WO' or a.misucd = '10')
       AND a.meddept = f.meddept
       AND a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
       AND a.meddept = isnull(rtrim(@meddept), a.meddept)
       AND a.pattype = isnull(rtrim(@pattype), a.pattype)
     ORDER BY a.meddept, c.pattypnm, a.rcpid
 

end

