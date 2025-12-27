/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium150_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006  1:15PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium150_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium150_02')
begin
    DROP procedure sp_apium150_02
end
go

create procedure sp_apium150_02(
  @fromdate varchar(10),
  @todate varchar(10),
  @ipgubn int = 0
)
as
begin

    /* 입원 선택진료 보전금 현황 상세내역. */

    select u.userid, u.hname, u.hosptype, u.pwupdtt, u.password, u.grade, u.telno,u.nurselvl, u.nurse, u.email, u.workdept, u.secret, u.yyyymmdd, u.lsupdt, u.lsupsn, u.groupw, u.groupb, u.licencno, u.meddept, u.wardno, u.ename, u.seq1, u.seq2, u.seq3, u.seq4
      into #temp_cousermt
      from cousermt u
     where u.yyyymmdd >= @todate   || ' 23:59:59'
       and u.groupw = 'DO'
       and u.groupb = '01'
       and u.userid <> 'C0003'

    select 'X' as ipgubn into #temp_ipgubn

    if @ipgubn = 0
    begin
        insert into #temp_ipgubn values ('Y')
        insert into #temp_ipgubn values ('N')
    end

    if @ipgubn = 1
    begin
        insert into #temp_ipgubn values ('Y')
    end

    if @ipgubn = 2
    begin
        insert into #temp_ipgubn values ('N')
    end

    select
           case when @ipgubn = 0 then '전체'
                when @ipgubn = 1 then '정규' else '단기' end as ipgubnnm,
           isnull(m.meddept,u.meddept) as meddept,
           d.deptname as deptname,
           u.hname as spcdrnm,
           isnull(m.incomdr, u.userid) as spcdr,
           m.patno,
           a.patname,
           count(distinct m.patno + convert(varchar(10),m.admdate,112) + convert(varchar(10),m.orddate,112) + m.sugacode) as patcnt,
           floor(sum(isnull(m.spcmamt, 0)) / 10) * 10 as spcmamt
      from acipcalt m, #temp_cousermt u, codeptmt d, appatbat a
     where m.caldate >= @fromdate || ' 00:00:00'
       and m.caldate <= @todate   || ' 23:59:59'
       and m.patno = a.patno
       and exists ( select 1
                     from apiplist p
                    where m.patno = p.patno
                      and m.admdate = p.admdate
                      and p.ipgubn in (select ipgubn from #temp_ipgubn )
                  )
       and m.incomdr = u.userid
       and isnull(m.meddept,u.meddept) *= d.meddept
       --and isnull(m.rejtyn, 'N') <> 'Y'
       and isnull(m.spcyn, 'N') = 'Y'
       and left(m.patno,3) <> '009'
       and isnull(m.spcmamt, 0) <> 0
     group by m.patno, a.patname, m.meddept, u.meddept, d.deptname, u.hname, m.incomdr, u.userid
     having sum(isnull(m.spcmamt, 0)) <> 0
     order by 1, 4 --m.meddept, m.spcdr


end

