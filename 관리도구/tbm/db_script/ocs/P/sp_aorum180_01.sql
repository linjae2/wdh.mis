/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum180_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 11:52AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum180_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum180_01')
begin
    DROP procedure sp_aorum180_01
end
go

create procedure sp_aorum180_01(
  @inout varchar(1),
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null,
  @meddept varchar(5) = null
)
as
begin
    /*  카드 수납자 현황 */

    if @inout = 'O' -- 외래.
    begin

        SELECT 1 as datacount,
               m.meddept,
               m.meddate,
               m.rcpid,
               m.rejtyn,
               (case when m.rejtyn = 'Y' then '취소' else '' end) as rejtnm,
               m.rcpdate,
    m.rcphmm,
               m.halbu_term,
               m.billno,
               m.patno,
               m.appr_no,
               m.cardid1,
               m.cardsa,
               p.patname,
               d.codename as cardsanm,
   u.hname,
               p.pattype,
               f.pattypnm,
               (case when m.rejtyn = 'Y' then m.cardamt1 * -1 else m.cardamt1 end) as cardamt1,
               (case when m.rejtyn = 'Y' then 0 else m.cardamt1 end) as cardamt
 FROM acapprno m, cocodemt d, appatbat p, vw_cousermt u, catypemt f
         WHERE m.rcpdate >= @fromdate || ' 00:00:00'
           AND m.rcpdate <= @todate   || ' 23:59:59'
           AND left(m.patno,3) <> '009'
           AND d.codegubn = '060'
         AND d.commcode = m.cardsa
           AND m.patno = p.patno
           AND u.groupw = 'WO'
           AND isnull(rtrim(m.patsec),'O') <> 'I'
           AND m.rcpid = u.userid
           AND m.rcpid = isnull(rtrim(@rcpid), m.rcpid)
 AND m.meddept = isnull(rtrim(@meddept), m.meddept)
           AND f.pattype = p.pattype
           AND m.cardamt1 <> 0
         ORDER BY m.rcpid, m.cardsa, m.rcpdate, m.rcphmm

    end else
    begin -- 입원.

        SELECT
               1 datacount,
               a.meddept,
               a.admdate meddate,
               a.rcpid,
               a.returnyn,
               (case when a.returnyn = 'Y' then '취소' else '' end) rejtnm,
               a.rcpdate,
               a.rcphmm,
              a.halbu_term,
               a.billno,
               a.patno,
               a.appr_no,
               a.cardid,
               left(a.cardid,2) cardsa,
               b.patname,
               d.codename cardsanm,
               c.hname,
               b.pattype,
               f.pattypnm,
               (a.cardamt1) cardamt1,
               (a.cardamt1) cardamt
          FROM acicasht a, appatbat b, vw_cousermt c, cocodemt d, codeptmt e, catypemt f
         WHERE a.rcpdate >= @fromdate || ' 00:00:00'
           AND a.rcpdate <= @todate   || ' 23:59:59'
           AND rtrim(a.cardid) IS NOT NULL
           AND left(a.patno,3) <> '009'
           AND b.patno = a.patno
           AND c.userid = a.rcpid
           AND c.groupw = 'WO'
           AND a.rcpid = c.userid
           AND a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
           AND a.meddept = isnull(rtrim(@meddept), a.meddept)
           AND d.codegubn = '060'
           AND d.commcode = substring( a.cardid, 1,2)
           AND a.pattype = f.pattype
           AND a.meddept = e.meddept
           AND a.cardamt1 <> 0
           and a.rcptype <> '1' -- 외래 정산금.
    union all
        SELECT 1 as datacount,
               m.meddept,
               m.meddate,
               m.rcpid,
               m.rejtyn,
               (case when m.rejtyn = 'Y' then '취소' else '' end) as rejtnm,
               m.rcpdate,
               m.rcphmm,
               m.halbu_term,
               m.billno,
     m.patno,
               m.appr_no,
               m.cardid1,
               m.cardsa,
               p.patname,
               d.codename as cardsanm,
               u.hname,
               p.pattype,
               f.pattypnm,
  (case when m.rejtyn = 'Y' then m.cardamt1 * -1 else m.cardamt1 end) as cardamt1,
               (case when m.rejtyn = 'Y' then 0 else m.cardamt1 end) as cardamt
          FROM acapprno m, cocodemt d, appatbat p, vw_cousermt u, catypemt f
         WHERE m.rcpdate >= @fromdate || ' 00:00:00'
           AND m.rcpdate <= @todate   || ' 23:59:59'
           AND left(m.patno,3) <> '009'
           AND d.codegubn = '060'
           AND d.commcode = m.cardsa
           AND m.patno = p.patno
AND u.groupw = 'WO'
           AND isnull(rtrim(m.patsec),'O') = 'I'
           AND m.rcpid = u.userid
           AND m.rcpid = isnull(rtrim(@rcpid), m.rcpid)
           AND m.meddept = isnull(rtrim(@meddept), m.meddept)
           AND f.pattype = p.pattype
           AND m.cardamt1 <> 0
         ORDER BY 4, 14, 7, 8

    end

end

