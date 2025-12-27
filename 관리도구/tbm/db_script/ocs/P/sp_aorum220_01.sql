/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum220_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 10:01AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum220_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum220_01')
begin
    DROP procedure sp_aorum220_01
end
go

create procedure sp_aorum220_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rcpid varchar(8) = null
)
as
begin

/* (일)진료비 발생 집계표 */

/*
    drop view vw_cousermt

    김광석(D4606) 아이디의 groupw구분을 WO로 바꿔주고.
  선진료 후수납 데이터를 선지료로 묶어주기 위해서..
    create view vw_cousermt(userid, hname, groupw, gsort)
    as
        select userid as userid,
               case when u.groupw = 'WO' or u.userid = 'D4606' then u.hname else '선진료' end as hname,
               case when u.userid = 'D4606' then 'WO' else isnull(groupw,'**') end as groupw,
               case when u.groupw = 'WO' then 1 else 2 end as gsort
          from cousermt u

*/


    select
           case when isnull(a.changecd,'0') = '3' then '입원전환' else u.hname end as hname,
           max(case when isnull(a.changecd,'0') = '3' then 9 else u.gsort end) as gsort,
           sum(a.totamt) as totamt,
           sum(a.ownamt) as htotamt,
           sum(a.inownamt) as inownamt,
           sum(a.reqamt) as reqamt,  -- jangamt에 대한 처리 필요함.
           sum(isnull(a.uniamt,0)) as uniamt,
           sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end) as spcamt,
           sum(isnull(a.custamt,0)) as custamt,
           -- 당일발생 미수금은 미수입금이 아니고. rejectdate가 설정되지 않은 자료만 누적.
           -- convert(varchar(10),a.rejtdate,111) >= convert(varchar(10),a.rcpdate,111)
           sum( case when isnull(a.changecd,'0') <> '4' then isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) else 0 end) as misuamt,
           sum(isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as dcamt,
           sum(a.rcpamt) as rcpamt,
           sum(case when isnull(rtrim(a.changecd),'0') = '0' and isnull(convert(varchar(8),a.admdate,112),'*') >= convert(varchar(8),a.rcpdate,112) then a.rcpamt else 0 end) as oadjust,
           sum(a.cashamt) as cashamt,
           sum(a.cardamt1) as cardamt1,
           -- 미수 수납액
           sum(case when isnull(a.changecd,'0') = '4' then rcpamt else 0 end) as rcpamt2,
           sum(a.totamt - a.ownamt - a.reqamt) as etcamt
      from acoepayt a, vw_cousermt u
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate   || ' 23:59:59'
       -- 시료할인(changecd=8)일 경우 misudccode가 07이므로 이경우에 해당하는 건을 제외시킴...
       and isnull(a.misudccode,'00') <> '07'
       and left(a.patno,3) <> '009'
       and (u.groupw = 'WO' or a.misucd = '10')
       and a.rcpid = u.userid
       --and isnull(a.changecd,'0') <> '3' -- 입원전환자 제외.
       and a.rcpid = isnull(rtrim(@rcpid), a.rcpid)
     group by case when isnull(a.changecd,'0') = '3' then '입원전환' else u.hname end --u.hname
     order by 2, 1


end

