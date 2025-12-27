/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum120_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun  9 2006 10:03AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum120_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum120_02')
begin
    DROP procedure sp_aorum120_02
end
go

create procedure sp_aorum120_02(
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null,
  @meddept varchar(5) = null,
  @pattype varchar(2) = null
)
as
begin

    -- 미수수납정보
    SELECT
           a.patno patno,
          b.patname patname,
           a.meddept meddept,
           '미수입금' deptname,
           a.pattype pattype,
           a.meddate meddate,
           c.pattypnm pattypenm,
           a.rcpid rcpid,
           e.hname hname,
0 totamt,
           0 reqamt,
           0 ownamt,
           0 uniamt,
           0 preamt,
           0 rcpamt,
           0 cardamt1,
           0 dcamt,
           0 refundamt,
           0 misuamt,
           isnull(a.rcpamt, 0) misuipcashamt,
           isnull(a.cardamt1,0) misuipcardamt1,
           'O' as changecd,
           (SELECT MAX(fstmedty)
              FROM apoejubt
             WHERE patno = a.patno
               AND pattype = a.pattype
               AND meddept = a.meddept
               AND meddate = a.meddate
               --AND isnull(rejtyn,'N') <> 'Y'
               --AND left(patno,3) <> '009'
           ) fstmedty
      FROM acoepayt a, appatbat b, catypemt c, vw_cousermt e
     WHERE a.rcpdate >= @fromdate || ' 00:00:00'
       AND a.rcpdate <= @todate   || ' 23:59:59'
       AND isnull(a.changecd,'0') in ('4', '5', '9')
       AND b.patno = a.patno
       AND left(a.patno,3) <> '009'
       AND c.pattype = a.pattype
       AND rtrim(a.retcode) IS NULL
       AND a.rcpid = e.userid
       AND (e.groupw = 'WO' or a.misucd = '10')
       AND a.admdate IS NULL
       AND a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
       AND a.meddept = isnull(rtrim(@meddept), a.meddept)
       AND a.pattype = isnull(rtrim(@pattype), a.pattype)
     ORDER BY a.meddept, c.pattypnm, a.rcpid
 
end

