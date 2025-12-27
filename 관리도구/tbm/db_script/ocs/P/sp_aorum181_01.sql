/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum181_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 23 2006  6:32PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum181_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum181_01')
begin
    DROP procedure sp_aorum181_01
end
go

create procedure sp_aorum181_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    -- 카드사 정보.
    select commcode as cardsa, codename as cardsanm
      into #cardsamt
      from cocodemt
     where codegubn = '060'
     order by commcode

    insert into #cardsamt
    select 'zz' as cardsa, '기타' as cardsanm


    -- 입원 데이터중 등록된 카드사에 대한 자료.
    select
           substring(a.cardid,1,2) as cardsa,
           'I' as gubun,
           count(a.rcpseq) as datacount,
           sum(a.cardamt1) as cardamt,
           0 as datacount2,
           0 as cardamt2
      into #aorum181
      from acicasht a
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and a.rcptype <> '1'
       and left(a.patno,3) <> '009'
       and rtrim(a.cardid) is not null
       and a.cardamt1 <> 0
       and exists (select 1 from #cardsamt d where d.cardsa = substring(a.cardid,1,2))
     group by substring(a.cardid,1,2)

    -- 외래 데이터중 입원전환자 자료.
    insert into #aorum181
    select
           a.cardsa,
           'I',
           isnull(count(*),0),
           isnull(sum(a.cardamt1),0),
           0,
           0
      from acapprno a
where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and isnull(a.rejtyn, 'N') <> 'Y'
       and left(a.patno,3) <> '009'
       and rtrim(a.cardsa) is not null
       and isnull(rtrim(patsec),'O') = 'I'
       and a.cardamt1 <> 0
       and exists (select 1 from #cardsamt d where d.cardsa = a.cardsa)
     group by a.cardsa

    insert into #aorum181
    select
           'zz',
           'I',
           isnull(count(*),0),
           isnull(sum(a.cardamt1),0),
           0,
           0
      from acapprno a
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and isnull(a.rejtyn, 'N') <> 'Y'
       and left(a.patno,3) <> '009'
       and rtrim(a.cardsa) is not null
       and isnull(rtrim(patsec),'O') = 'I'
       and a.cardamt1 <> 0
       and not exists (select 1 from #cardsamt d where d.cardsa = a.cardsa)
     group by a.cardsa



    -- 입원 데이터중 등록되지 않은 자료...
   insert into #aorum181
    select
           'zz' as cardsa,
           'I' as gubun,
           count(a.rcpseq) as datacount,
           sum(a.cardamt1) as cardamt,
           0 as datacount2,
           0 as cardamt2
      from acicasht a
  where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and a.rcptype <> '1'
       and left(a.patno,3) <> '009'
       and rtrim(a.cardid) is not null
       and a.cardamt1 <> 0
       and not exists (select 1 from #cardsamt d where d.cardsa = substring(a.cardid,1,2))



-----------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------



    -- 외래 데이터중
    -- 등록된 카드사에 대한 자료...
    insert into #aorum181
    select
           a.cardsa,
           'O',
           0,
           0,
           count(*),
           sum(a.cardamt1)
      from acapprno a
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and isnull(a.rejtyn, 'N') <> 'Y'
       and left(a.patno,3) <> '009'
       and rtrim(a.cardsa) is not null
       and isnull(rtrim(patsec),'O')<> 'I'
       and a.cardamt1 <> 0
       and exists (select 1 from #cardsamt d where d.cardsa = a.cardsa)
     group by a.cardsa

    -- 왜래 데이터중...
    -- 등록되지 않은 카드사에 대한 자료.
    insert into #aorum181
    select
           'zz',
           'O',
           0,
           0,
           count(*),
           sum(a.cardamt1)
      from acapprno a
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and isnull(a.rejtyn, 'N')<> 'Y'
       and left(a.patno,3) <> '009'
       and rtrim(a.cardsa) is not null
       and isnull(rtrim(patsec),'O') <> 'I'
       and a.cardamt1 <> 0
       and not exists (select 1 from #cardsamt d where d.cardsa = a.cardsa)
     group by a.cardsa




    -- 최종결과값 select...
    select c.cardsanm as cardsanm,
           sum(isnull(datacount,0)) as datacount,
           sum(isnull(cardamt,0)) as cardamt,
           c.cardsanm as cardsanm2,
           sum(isnull(datacount2,0)) as datacount2,
           sum(isnull(cardamt2,0)) as cardamt2,
           c.cardsanm as cardsanm3,
           sum(isnull(datacount,0) + isnull(datacount2,0)) as datacount3,
           sum(isnull(cardamt,0) + isnull(cardamt2,0)) as cardsaamt3,
           sum(isnull(cardamt,0) + isnull(cardamt2,0)) as cardamt3
    from #aorum181 a, #cardsamt c
    where a.cardsa =* c.cardsa
      and exists (select 1 from #cardsamt d where d.cardsa = a.cardsa)
    group by c.cardsanm
    order by c.cardsa


end

