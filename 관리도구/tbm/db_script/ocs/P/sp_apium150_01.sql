/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium150_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006  1:14PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium150_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium150_01')
begin
    DROP procedure sp_apium150_01
end
go

create procedure sp_apium150_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @ipgubn int = 0
)
as
begin

    select userid, hname, meddept
      into #temp_cousermt
      from cousermt u
     where u.yyyymmdd >= @todate   || ' 23:59:59'
       and u.groupw = 'DO'
       and u.groupb = '01'
       and u.userid <> 'C0003'
       and u.meddept = '03'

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

    -- 구강악 안면외과 교수 7명은 항상 표시되도록 하기위해서..
    select case when @ipgubn = 0 then '전체' when @ipgubn = 1 then '정규' else '단기' end as ipgubnnm,
           isnull(m.meddept,u.meddept) as meddept,
           d.deptname as deptname,
           u.hname as spcdrnm,
           isnull(m.incomdr, u.userid) as incomdr,
           m.patno,
           count(distinct m.patno + convert(varchar(10),m.admdate,112) + convert(varchar(10),m.orddate,112) + m.sugacode) as patcnt,
           floor(sum(isnull(m.spcmamt, 0)) / 10) * 10 as spcmamt
      into #temp_apium150_01
      from acipcalt m, #temp_cousermt u, codeptmt d
     where m.caldate >= @fromdate || ' 00:00:00'
       and m.caldate <= @todate   || ' 23:59:59'
       and exists ( select 1
   from apiplist p
                    where m.patno = p.patno
                      and m.admdate = p.admdate
                      and p.ipgubn in (select ipgubn from #temp_ipgubn )
                  )
       and m.incomdr =* u.userid
       and isnull(m.meddept,u.meddept) *= d.meddept
       --and isnull(m.rejtyn, 'N') <> 'Y'
       and isnull(m.spcyn, 'N') = 'Y'
       and left(m.patno,3) <> '009'
       and isnull(m.spcmamt, 0) <> 0
     group by m.meddept, u.meddept, d.deptname, u.hname,m.incomdr, u.userid, m.patno
     --having sum(isnull(m.spcmamt, 0)) <> 0


    insert into #temp_apium150_01
    -- 구강악 안면외과 외 기타 교수에 대한 자료.
    select case when @ipgubn = 0 then '전체' when @ipgubn = 1 then '정규' else '단기' endas ipgubnnm,
           isnull(m.meddept,u.meddept) as meddept,
           d.deptname as deptname,
           u.hname as spcdrnm,
           isnull(m.incomdr, u.userid) as spcdr,
           m.patno,
           count(distinct m.patno + convert(varchar(10),m.admdate,112) + convert(varchar(10),m.orddate,112) + m.sugacode) as patcnt,
           floor(sum(isnull(m.spcmamt, 0)) / 10) * 10 as spcmamt
      from acipcalt m, cousermt u, codeptmt d
     where m.caldate >= @fromdate || ' 00:00:00'
       and m.caldate <= @todate   || ' 23:59:59'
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
       and not exists (select 1 from #temp_cousermt uu where uu.userid = m.incomdr)
     group by m.meddept, u.meddept, d.deptname, u.hname, m.incomdr, u.userid, m.patno
    having sum(isnull(m.spcmamt, 0)) <> 0

    select m.ipgubnnm,
           m.meddept,
           m.deptname,
           m.spcdrnm,
           m.incomdr as spcdr,
           sum(patcnt) as patcnt,
           sum(spcmamt) as spcmamt
      from #temp_apium150_01 m
     group by m.ipgubnnm, m.meddept, m.deptname, m.spcdrnm, m.incomdr
     order by 1, 4

end

