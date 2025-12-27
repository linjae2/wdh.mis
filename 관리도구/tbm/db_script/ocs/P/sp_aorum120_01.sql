/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum120_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 11:37AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum120_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum120_01')
begin
    DROP procedure sp_aorum120_01
end
go

create procedure sp_aorum120_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null,
  @meddept varchar(5) = null,
  @pattype varchar(2) = null
)
as
begin

    SELECT
          '1' as group01,
           a.patno,
          b.patname patname,
           a.meddept+'  ' meddept,
           '    ' as sortdept,
           '진료과 : ' + f.deptname deptname,
           f.deptname orgdeptname,
           a.pattype pattype,
           a.meddate meddate,
           c.pattypnm pattypenm,
           a.rcpid rcpid,
           e.hname hname,
           isnull(a.totamt,0) as totamt,
           (a.ownamt) as htotamt,
           (a.reqamt) as reqamt,  -- jangamt에 대한 처리 필요함.
           (a.inownamt) as inownamt,
           (isnull(a.uniamt,0)) as uniamt,
           isnull(a.preamt, 0) preamt,
           (a.rcpamt) as rcpamt,
           (a.cashamt) as cashamt,
           isnull(a.cardamt1,0) cardamt1,
           --case isnull(a.changecd,'0') when '8' then isnull(a.rcpamt,0) else isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0) end dcamt,
           (isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as dcamt,
           case isnull(a.preamt, 0) when 0 then 0 else (isnull(a.preamt, 0)-(isnull(a.rcpamt, 0)+isnull(a.cardamt1,0)))*-1 end refundamt,
           ( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end) as misuamt,
           (case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end) as spcamt,
           (isnull(a.custamt,0)) as custamt,
           (case when isnull(a.changecd,'0') = '4' then rcpamt else 0 end) as rcpamt2,
           (isnull(a.totamt,0) - isnull(a.ownamt,0) - isnull(a.reqamt,0)) as etcamt,
            isnull(a.changecd,'0') as changecd,
           (SELECT case MAX(fstmedty) when '0' then '신'
                                      when '1' then '초'
                                      when '2' then '재'
                                   else 'X' end
              FROM apoejubt
             WHERE patno = a.patno
               AND pattype = a.pattype
               AND meddept = a.meddept
               AND meddate = a.meddate
           ) fstmedty,
           'Y' as sumyn,
           1 as datacnt
      into #aorum120_01
      FROM acoepayt a, appatbat b, catypemt c, vw_cousermt e, codeptmt f
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
     and isnull(a.misudccode,'00') <> '07'
       and left(a.patno,3) <> '009'
       and (e.groupw = 'WO' or a.misucd = '10')
       and a.rcpid = e.userid
       --and isnull(a.changecd,'0') <> '3' -- 입원전환자 제외.
       and a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
       AND a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
       AND a.meddept = isnull(rtrim(@meddept), a.meddept)
       AND a.pattype = isnull(rtrim(@pattype), a.pattype)
       and a.patno = b.patno
       AND c.pattype = a.pattype
       AND a.meddept = f.meddept
--       AND a.admdate is null

    -- 진료과별, 수납자별 집계생성.
    insert into #aorum120_01
    select '2' as group01,
           rcpid as patno,
           hname as patname,
           meddept + 'z1' as meddept,
           'z1' as sortdept,
           orgdeptname + ' 수납자별 집계' as deptname,
           ' ' as orgdeptname,
           ' ' as pattype,
           ' ' as meddate,
           convert(varchar, sum(datacnt)) + '건' as pattypenm,
  rcpid,
           hname,
           sum(totamt) as totamt,
           sum(htotamt) as htotamt,
           sum(reqamt) as reqamt,
           sum(inownamt) as inownamt,
           sum(uniamt) as uniamt,
           sum(preamt) as preamt,
 sum(rcpamt) as rcpamt,
           sum(cashamt) as cashamt,
           sum(cardamt1) as cardamt1,
           sum(dcamt) as dcamt,
           sum(refundamt) as refundamt,
           sum(misuamt) as misuamt,
           sum(spcamt) as spcamt,
   sum(custamt) as custamt,
           sum(rcpamt2) as rcpamt2,
           sum(etcamt) as etcamt,
           ' ' as changecd,
           ' ' as fstmedty,
           'N' as sumyn,
           sum(datacnt) as datacnt
      from #aorum120_01
     where group01 = '1'
     group by meddept, orgdeptname, rcpid, hname


    -- 진료과별, 보험유형별 집계생성.
    insert into #aorum120_01
    select '3' as group01,
           pattypenm as patno,
           pattype as patname,
           meddept + 'z2' as meddept,
           'z2' as sortdept,
           orgdeptname + ' 보험유형별 집계' as deptname,
           ' ' as orgdeptname,
           ' ' as pattype,
           ' ' as meddate,
           convert(varchar, sum(datacnt)) + '건' as pattypenm,
           ' ' as rcpid,
           ' ' as hname,
           sum(totamt) as totamt,
           sum(htotamt) as htotamt,
           sum(reqamt) as reqamt,
           sum(inownamt) as inownamt,
           sum(uniamt) as uniamt,
           sum(preamt) as preamt,
           sum(rcpamt) as rcpamt,
           sum(cashamt) as cashamt,
           sum(cardamt1) as cardamt1,
           sum(dcamt) as dcamt,
           sum(refundamt) as refundamt,
           sum(misuamt) as misuamt,
           sum(spcamt) as spcamt,
           sum(custamt) as custamt,
           sum(rcpamt2) as rcpamt2,
           sum(etcamt) as etcamt,
           ' ' as changecd,
           ' ' as fstmedty,
           'N' as sumyn,
           sum(datacnt) as datacnt
      from #aorum120_01
     where group01 = '1'
     group by meddept, orgdeptname, pattype, pattypenm

    -- 전체 수납자별 집계생성.
    insert into #aorum120_01
    select '4' as group01,
           rcpid as patno,
           hname as patname,
   'z1' as meddept,
           'z1' as sortdept,
           '전체 수납자별 집계' as deptname,
           ' ' as orgdeptname,
           ' ' as pattype,
           ' ' as meddate,
           convert(varchar, sum(datacnt)) + '건' as pattypenm,
     ' ' as rcpid,
           ' ' as hname,
           sum(totamt) as totamt,
           sum(htotamt) as htotamt,
           sum(reqamt) as reqamt,
           sum(inownamt) as inownamt,
           sum(uniamt) as uniamt,
           sum(preamt) as preamt,
           sum(rcpamt) as rcpamt,
           sum(cashamt) as cashamt,
           sum(cardamt1) as cardamt1,
           sum(dcamt) as dcamt,
           sum(refundamt) as refundamt,
           sum(misuamt) as misuamt,
           sum(spcamt) asspcamt,
           sum(custamt) as custamt,
           sum(rcpamt2) as rcpamt2,
           sum(etcamt) as etcamt,
           ' ' as changecd,
           ' ' as fstmedty,
           'N' as sumyn,
           sum(datacnt) as datacnt
      from #aorum120_01
     where group01 = '1'
     group by rcpid, hname

    -- 전체 보험유형별 집계 생성.
    insert into #aorum120_01
    select '5' as group01,
           pattypenm as patno,
           pattype as patname,
           'z2' as meddept,
      'z2' as sortdept,
           '전체 보험유형별 집계' as deptname,
           ' ' as orgdeptname,
           ' ' as pattype,
           ' ' as meddate,
           convert(varchar, sum(datacnt)) + '건' as pattypenm,
           ' ' as rcpid,
       ' ' as hname,
           sum(totamt) as totamt,
           sum(htotamt) as htotamt,
           sum(reqamt) as reqamt,
           sum(inownamt) as inownamt,
           sum(uniamt) as uniamt,
           sum(preamt) as preamt,
           sum(rcpamt) as rcpamt,
           sum(cashamt) as cashamt,
           sum(cardamt1) as cardamt1,
           sum(dcamt) as dcamt,
           sum(refundamt) as refundamt,
           sum(misuamt) as misuamt,
           sum(spcamt) as spcamt,
           sum(custamt) as custamt,
           sum(rcpamt2) as rcpamt2,
           sum(etcamt) as etcamt,
           ' ' as changecd,
           ' ' as fstmedty,
           'N' as sumyn,
           sum(datacnt) as datacnt
      from #aorum120_01
     where group01 = '1'
     group by pattype, pattypenm


    select #aorum120_01.group01, #aorum120_01.patno, #aorum120_01.patname, #aorum120_01.meddept, #aorum120_01.sortdept, #aorum120_01.deptname, #aorum120_01.orgdeptname, #aorum120_01.pattype, #aorum120_01.meddate, #aorum120_01.pattypenm, #aorum120_01.rcpid, #aorum120_01.hname, #aorum120_01.totamt, #aorum120_01.htotamt, #aorum120_01.reqamt, #aorum120_01.inownamt, #aorum120_01.uniamt, #aorum120_01.preamt, #aorum120_01.rcpamt, #aorum120_01.cashamt, #aorum120_01.
cardamt1, #aorum120_01.dcamt, #aorum120_01.refundamt, #aorum120_01.misuamt, #aorum120_01.spcamt, #aorum120_01.custamt, #aorum120_01.rcpamt2, #aorum120_01.etcamt, #aorum120_01.changecd, #aorum120_01.fstmedty, #aorum120_01.sumyn, #aorum120_01.datacnt from #aorum120_01
     order by meddept, sortdept, rcpid, pattype


end

