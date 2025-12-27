/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum250_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 15 2006 10:49AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum250_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum250_01')
begin
    DROP procedure sp_aorum250_01
end
go
create procedure sp_aorum250_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @jojeong varchar(1) = '0',
  @takwa varchar(2) = '22'
)
as
begin

    /*
        외래 진료과별 환자수 실적 통계
    */


    select
           a.meddept as meddept,
           isnull(p.sex,'F') as sex,
           a.meddr as meddr,
           isnull(a.spcdryn,'N') as spcdryn,
           left(a.pattype,1) as pattype,
           isnull(a.fstmedty,'0') as fstmedty,
           count(distinct a.patno || convert(varchar(8),a.meddate,112) || convert(varchar(8),a.meddate,108) || a.meddept) as patnocnt
      into #aorum250_01
      from apoejubt a, appatbat p, cousermt u
     where a.meddate >= @fromdate || ' 00:00:00'
       and a.meddate <= @todate   || ' 23:59:59' -- 진료기준.
     --where a.rcpdate >= @fromdate || ' 00:00:00'       and a.rcpdate <= @todate   || ' 23:59:59' -- 수납기준.
       and a.patno = p.patno
       -- 타과의뢰건 제외.
       and isnull(a.nochcd,'00') <> isnull(rtrim(@takwa),'**')
       --and isnull(a.medyn,'N') = 'Y' -- 수진여부.
       --and isnull(a.rejtyn,'N') <> 'Y'
       and a.rcpid = u.userid
       and left(a.patno,3) <> '009'
       and isnull(convert(varchar(10),a.rejtdate,111),'2999/12/31') > convert(varchar(10),a.meddate,111)
       --and u.groupw = 'WO'
       -- 유형변경자료에 대해서 진료일별로 한건만 건수로 계산하기 위해서...
       and exists (select 1
                     from apoejubt j
                    where j.meddate >= @fromdate || ' 00:00:00'
                      and j.meddate <= @todate   || ' 23:59:59' -- 진료기준.
                      and j.patno = a.patno
                      and j.meddept = a.meddept
                      and j.meddate = a.meddate
                    group by j.patno, j.meddept, j.meddate
                   having max(isnull(j.rejtdate, @todate || ' 23:59:59')) = isnull(a.rejtdate, @todate || ' 23:59:59')
                  )
     group by a.meddept,
              isnull(p.sex,'F'),
              a.meddr,
             isnull(a.spcdryn,'N'),
              left(a.pattype,1),
              isnull(a.fstmedty,'0')



    if @jojeong = '0'
    begin

        select
               case when rtrim(@takwa) = '22' then '타과의뢰건 제외' else ' ' end as takwacaption,
               m.meddept,
               d.deptname,
               -- 일반.
               sum(case when m.pattype = '5' and m.fstmedty = '0' then m.patnocnt else 0 end) as ilban0,
               sum(case when m.pattype = '5' and m.fstmedty = '1' then m.patnocnt else 0 end) as ilban1,
               sum(case when m.pattype = '5' and m.fstmedty = '2' then m.patnocnt else 0 end) as ilban2,
               -- 보험.
               sum(case when m.pattype = '1' and m.fstmedty = '0' then m.patnocnt else 0 end) as bohum0,
               sum(case when m.pattype = '1' and m.fstmedty = '1' then m.patnocnt else 0 end) as bohum1,
               sum(case when m.pattype = '1' and m.fstmedty = '2' then m.patnocnt else 0 end) as bohum2,
   -- 보호.
               sum(case when m.pattype = '2' and m.fstmedty = '0' then m.patnocnt else 0 end) as boho0,
               sum(case when m.pattype = '2' and m.fstmedty = '1' then m.patnocnt else 0 end) as boho1,
               sum(case when m.pattype = '2' and m.fstmedty = '2' then m.patnocnt else 0 end) as boho2,
               -- 자보.
               sum(case when m.pattype = '4' and m.fstmedty = '0' then m.patnocnt else 0 end) as jabo0,
               sum(case when m.pattype = '4' and m.fstmedty = '1' then m.patnocnt else 0 end) as jabo1,
               sum(case when m.pattype = '4' and m.fstmedty = '2' then m.patnocnt else 0 end) as jabo2,
               -- 기타. 보험유형 오류건.
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '0' then m.patnocnt else 0 end) as etc0,
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '1' then m.patnocnt else 0 end) as etc1,
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '2' then m.patnocnt else 0 end) as etc2,
               -- 선택, 일반 (신환, 초진, 재진별 합계.)
               sum(case when m.spcdryn = 'N' and m.fstmedty = '0' then m.patnocnt else 0 end) as normal0,
               sum(case when m.spcdryn = 'N' and m.fstmedty = '1' then m.patnocnt else 0 end) as normal1,
               sum(case when m.spcdryn = 'N' and m.fstmedty = '2' then m.patnocnt else 0 end) as normal2,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '0' then m.patnocnt else 0 end) as spcprice0,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '1' then m.patnocnt else 0 end) as spcprice1,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '2' then m.patnocnt else 0 end) as spcprice2,
               -- 성별 합계.
               sum(case when m.sex =  'M' then m.patnocnt else 0 end) as men,
               sum(case when m.sex <> 'M' then m.patnocnt else 0 end) as women,

               sum(case when m.sex =  'M' and m.fstmedty = '0' then m.patnocnt else 0 end) as men0,
               sum(case when m.sex =  'M' and m.fstmedty = '1' then m.patnocnt else 0 end) as men1,
               sum(case when m.sex =  'M' and m.fstmedty = '2' then m.patnocnt else 0 end) as men2,

       sum(case when m.sex <> 'M' and m.fstmedty = '0' then m.patnocnt else 0 end) as women0,
               sum(case when m.sex <> 'M' and m.fstmedty = '1' then m.patnocnt else 0 end) as women1,
               sum(case when m.sex <> 'M' and m.fstmedty= '2' then m.patnocnt else 0 end) as women2,
               -- 신촨, 초진, 재진별 합계.
               sum(case when m.fstmedty = '0' then m.patnocnt else 0 end) as totcnt0,
               sum(case when m.fstmedty = '1' then m.patnocnt else 0 end) as totcnt1,
               sum(case when m.fstmedty = '2' then m.patnocnt else 0 end) as totcnt2,
               -- 전체합계.
               sum(m.patnocnt) as totcnt

          from #aorum250_01 m, codeptmt d
         where m.meddept = d.meddept
    group by m.meddept, d.deptname
         order by 2
    end
    else
    begin

        /* 외래 진료과별 조정 환자수 실적 통계 */
        select m.userid, d.meddept
          into #deptmt
          from cousermt m, codeptmt d
         where (case when m.meddept = '28' then '04' else m.meddept end) = d.meddept
           and d.useyn = 'Y'
           and m.groupw = 'DO'
           and m.yyyymmdd > @todate || ' 23:59:59'



        select
               (case when m.meddept = '28' then '04' else m.meddept end) as meddept,
               -- 일반.
               sum(case when m.pattype = '5' and m.fstmedty = '0' then m.patnocnt else 0 end) as ilban0,
               sum(case when m.pattype = '5' and m.fstmedty = '1' then m.patnocnt else0 end) as ilban1,
               sum(case when m.pattype = '5' and m.fstmedty = '2' then m.patnocnt else 0 end) as ilban2,
               -- 보험.
               sum(case when m.pattype = '1' and m.fstmedty = '0' then m.patnocnt else 0 end) as bohum0,
               sum(case when m.pattype = '1' and m.fstmedty = '1' then m.patnocnt else 0 end) as bohum1,
               sum(case when m.pattype = '1' and m.fstmedty = '2' then m.patnocnt else 0 end) as bohum2,
               -- 보호.
               sum(case when m.pattype = '2' and m.fstmedty = '0' then m.patnocnt else 0 end) as boho0,
               sum(case when m.pattype = '2' and m.fstmedty = '1' then m.patnocnt else 0 end) as boho1,
               sum(case when m.pattype = '2' and m.fstmedty ='2' then m.patnocnt else 0 end) as boho2,
               -- 자보.
               sum(case when m.pattype = '4' and m.fstmedty = '0' then m.patnocnt else 0 end) as jabo0,
               sum(case when m.pattype = '4' and m.fstmedty = '1' then m.patnocntelse 0 end) as jabo1,
               sum(case when m.pattype = '4' and m.fstmedty = '2' then m.patnocnt else 0 end) as jabo2,
               -- 기타. 보험유형 오류건.
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '0' then m.patnocnt else 0 end) as etc0,
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '1' then m.patnocnt else 0 end) as etc1,
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '2' then m.patnocnt else 0 end) as etc2,
               -- 선택, 일반 (신환, 초진, 재진별 합계.)
               sum(case when m.spcdryn = 'N' and m.fstmedty = '0' then m.patnocnt else 0 end) as normal0,
               sum(case when m.spcdryn = 'N' and m.fstmedty = '1' then m.patnocnt else 0 end) as normal1,
               sum(case when m.spcdryn = 'N' and m.fstmedty = '2' then m.patnocnt else 0 end) as normal2,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '0' then m.patnocnt else 0 end) asspcprice0,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '1' then m.patnocnt else 0 end) as spcprice1,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '2' then m.patnocnt else 0 end) as spcprice2,
               -- 성별 합계.
               sum(case when m.sex =  'M' then m.patnocnt else 0 end) as men,
               sum(case when m.sex <> 'M' then m.patnocnt else 0 end) as women,

               sum(case when m.sex =  'M' and m.fstmedty = '0' then m.patnocnt else 0 end) as men0,
               sum(case when m.sex =  'M' and m.fstmedty = '1' then m.patnocnt else 0 end) as men1,
               sum(case when m.sex =  'M' and m.fstmedty = '2' then m.patnocnt else 0 end) as men2,

               sum(case when m.sex <>'M' and m.fstmedty = '0' then m.patnocnt else 0 end) as women0,
               sum(case when m.sex <> 'M' and m.fstmedty = '1' then m.patnocnt else 0 end) as women1,
               sum(case when m.sex <> 'M' and m.fstmedty = '2' then m.patnocnt else 0 end) as women2,
               -- 신촨, 초진, 재진별 합계.
               sum(case when m.fstmedty = '0' then m.patnocnt else 0 end) as totcnt0,
               sum(case when m.fstmedty = '1' then m.patnocnt else 0 end) as totcnt1,
               sum(case when m.fstmedty = '2' then m.patnocnt else 0 end) as totcnt2,
               -- 전체합계.
               sum(m.patnocnt) as totcnt
          into #aorum250_02
          from #aorum250_01 m
         where m.meddept in ('01','02','03','04','05','06','07','08','09','10','11','28')
          group by (case when m.meddept = '28' then '04' else m.meddept end)


        insert into #aorum250_02
        select
               de.meddept,
               -- 일반.
               sum(case when m.pattype = '5' and m.fstmedty = '0' then m.patnocnt else 0 end) as ilban0,
               sum(case when m.pattype = '5' and m.fstmedty = '1' then m.patnocnt else 0 end) as ilban1,
               sum(case when m.pattype = '5' and m.fstmedty = '2' then m.patnocnt else 0 end) as ilban2,
               -- 보험.
               sum(case when m.pattype = '1' and m.fstmedty = '0' then m.patnocnt else 0 end) as bohum0,
               sum(case when m.pattype = '1' and m.fstmedty = '1' then m.patnocnt else 0 end) as bohum1,
               sum(case when m.pattype = '1' and m.fstmedty = '2' then m.patnocnt else 0 end) as bohum2,
               -- 보호.
               sum(case when m.pattype = '2' and m.fstmedty = '0' then m.patnocnt else 0 end) as boho0,
    sum(case when m.pattype = '2' and m.fstmedty = '1' then m.patnocnt else 0 end) as boho1,
               sum(case when m.pattype = '2' and m.fstmedty = '2' then m.patnocnt else 0 end) as boho2,
               -- 자보.
               sum(case when m.pattype = '4' and m.fstmedty = '0' then m.patnocnt else 0 end) as jabo0,
               sum(case when m.pattype = '4' and m.fstmedty = '1' then m.patnocnt else 0 end) as jabo1,
               sum(case when m.pattype = '4' and m.fstmedty = '2' then m.patnocnt else 0 end) as jabo2,
               -- 기타. 보험유형 오류건.
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '0' then m.patnocnt else 0 end) as etc0,
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '1' then m.patnocnt else 0 end) as etc1,
               --sum(case when m.pattype not in ('5','1','2','4') and m.fstmedty = '2' then m.patnocnt else 0 end) as etc2,
               -- 선택, 일반 (신환, 초진, 재진별 합계.)
        sum(case when m.spcdryn = 'N' and m.fstmedty = '0' then m.patnocnt else 0 end) as normal0,
               sum(case when m.spcdryn = 'N' and m.fstmedty = '1' then m.patnocnt else 0 end) as normal1,
               sum(case when m.spcdryn = 'N' and m.fstmedty = '2' then m.patnocnt else 0 end) as normal2,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '0' then m.patnocnt else 0 end) as spcprice0,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '1' then m.patnocnt else0 end) as spcprice1,
               sum(case when m.spcdryn = 'Y' and m.fstmedty = '2' then m.patnocnt else 0 end) as spcprice2,
               -- 성별 합계.
               sum(case when m.sex =  'M' then m.patnocnt else 0 end) as men,
sum(case when m.sex <> 'M' then m.patnocnt else 0 end) as women,

               sum(case when m.sex =  'M' and m.fstmedty = '0' then m.patnocnt else 0 end) as men0,
               sum(case when m.sex =  'M' and m.fstmedty = '1' then m.patnocnt else 0end) as men1,
               sum(case when m.sex =  'M' and m.fstmedty = '2' then m.patnocnt else 0 end) as men2,

               sum(case when m.sex <> 'M' and m.fstmedty = '0' then m.patnocnt else 0 end) as women0,
               sum(case when m.sex <> 'M' and m.fstmedty = '1' then m.patnocnt else 0 end) as women1,
               sum(case when m.sex <> 'M' and m.fstmedty = '2' then m.patnocnt else 0 end) as women2,
               -- 신촨, 초진, 재진별 합계.
               sum(case when m.fstmedty = '0' then m.patnocnt else 0 end) as totcnt0,
               sum(case when m.fstmedty = '1' then m.patnocnt else 0 end) as totcnt1,
               sum(case when m.fstmedty = '2' then m.patnocnt else 0 end) as totcnt2,
               -- 전체합계.
           sum(m.patnocnt) as totcnt
          from #aorum250_01 m, #deptmt de
         where m.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28')
           and m.meddr = de.userid
          group by de.meddept


select
               --(case when m.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28') then 'zz' else m.meddept end) as meddept,
               --(case when m.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28') then '기타' else d.deptname end) as deptname,
               case when rtrim(@takwa) = '22' then '타과의뢰건 제외' else ' ' end as takwacaption,
               m.meddept as meddept,
               d.deptname as deptname,
               sum(m.ilban0) as ilban0,
               sum(m.ilban1) as ilban1,
               sum(m.ilban2) as ilban2,

               sum(m.bohum0) as bohum0,
               sum(m.bohum1) as bohum1,
               sum(m.bohum2) as bohum2,

               sum(m.boho0) as boho0,
               sum(m.boho1) as boho1,
               sum(m.boho2) as boho2,

               sum(m.jabo0) as jabo0,
               sum(m.jabo1) as jabo1,
               sum(m.jabo2) as jabo2,

               sum(m.normal0) as normal0,
               sum(m.normal1) as normal1,
               sum(m.normal2) as normal2,

               sum(m.spcprice0) as spcprice0,
               sum(m.spcprice1) as spcprice1,
               sum(m.spcprice2) as spcprice2,

               -- 성별합계.
               sum(m.men) as men,
               sum(m.women) as women,

               sum(m.men0) as men0,
               sum(m.men1) as men1,
               sum(m.men2) as men2,

               sum(m.women0) as women0,
               sum(m.women1) as women1,
               sum(m.women2) as women2,

               sum(m.totcnt0) as totcnt0,
               sum(m.totcnt1) as totcnt1,
               sum(m.totcnt2) as totcnt2,

               sum(m.totcnt) as totcnt

          from #aorum250_02 m, codeptmt d
         where m.meddept = d.meddept
         group by --(case when m.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28') then 'zz' else m.meddept end), (case when m.meddept not in ('01','02','03','04','05','06','07','08','09','10','11','28') then '기타' else d.deptname end)
                  m.meddept, d.deptname
         order by 2
    end

end

