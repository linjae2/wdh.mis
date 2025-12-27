/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum281_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:04PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum281_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum281_01')
begin
    DROP procedure sp_aorum281_01
end
go
create procedure sp_aorum281_01(
  @fromdate varchar(10),
  @todate varchar(10)
)as
begin

    /* 지역별 퇴원 환자수. */

    /*
    --    drop view v_sidogugun
    --    go

    --    create view v_sidogugun as
    --        select
    --              substring(zipcode,1,3)as zipcode,
    --              sido + ' ' + gugun as zipname
    --         from gazipnot
    --        where zipcode >= '1' and zipcode < '9'
    --        group by substring(zipcode,1,3),sido,gugun
    --    go
    */

    declare @sumtotal float

    select @sumtotal = count(m.patno)
      from apiplist m, appatbat d
     where m.patno = d.patno
       and isnull(m.rejtyn,'N') = 'N'
       and m.dschdate >= @fromdate || ' 00:00:00'
       and m.dschdate <  @todate   || ' 23:59:59'

    select
           isnull(z.zipcode,'999999') as zipcode,
           isnull(z.zipname,'기타지역') as zipname,
           sum(case when left(m.pattype,1) = '5' then 1 else 0 end) as ilban,
           sum(case when left(m.pattype,1) = '1' then 1 else 0 end) as bohum,
           sum(case when left(m.pattype,1) = '2' then 1 else 0 end) as boho,
           sum(case when left(m.pattype,1) = '4' then 1 else 0 end) as jabo,
           sum(case when left(m.pattype,1) not in ('5','1','2','4') then 1 else 0 end) as gita,
           count(m.pattype) as total,
           @sumtotal as sumtotal
      from apiplist m, appatbat d, v_sidogugun z
     where substring(isnull(d.zipcode,'000000'),1,3) *= z.zipcode
       and m.patno = d.patno
       and isnull(m.rejtyn,'N') = 'N'
       and m.dschdate >= @fromdate || ' 00:00:00'
       and m.dschdate <  @todate   || ' 23:59:59'
       and left(m.patno,3) <> '009'
     group by z.zipcode, z.zipname
     order by 1

end

