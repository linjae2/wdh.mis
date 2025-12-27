/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium161_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul  7 2006 10:00AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium161_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium161_01')
begin
    DROP procedure sp_apium161_01
end
go

create procedure sp_apium161_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    /*
      입원수익 총괄표
    */
    create table #tempaorum700 (
        pcode      varchar(1) null
       ,gcode      varchar(2) null
,ecode      varchar(2) null
       ,ilban      numeric(14,2) null
       ,suntack    numeric(14,2) null
       ,helth      numeric(14,2) null
       ,boho       numeric(14,2) null
       ,sanjae     numeric(14,2) null
       ,jabo       numeric(14,2) null
       ,hakgu      numeric(14,2) null
       ,gita       numeric(14,2) null
       ,totamt     numeric(14,2) null
    )

    declare @gcode      varchar(2)
           ,@ecode      varchar(2)
           ,@ilban      numeric(14,2)
 ,@suntack    numeric(14,2)
           ,@helth      numeric(14,2)
           ,@boho       numeric(14,2)
           ,@sanjae     numeric(14,2)
           ,@jabo       numeric(14,2)
           ,@hakgu      numeric(14,2)
           ,@gita       numeric(14,2)
           ,@totamt     numeric(14,2)


     select @gcode   = '2'
           ,@ecode   = '2'
           ,@ilban   = sum(case when left(a.pattype,1) = '5' then isnull(a.addamt,0) + isnull(a.spcprice,0) else 0 end)
           ,@suntack = 0
          ,@helth   = sum(case when left(a.pattype,1) = '1' then isnull(a.addamt,0) + isnull(a.spcprice,0) else 0 end)
           ,@boho    = sum(case when left(a.pattype,1) = '2' then isnull(a.addamt,0) + isnull(a.spcprice,0) else 0 end)
           ,@sanjae  = sum(case when left(a.pattype,1) = '3' then isnull(a.addamt,0) + isnull(a.spcprice,0) else 0 end)
           ,@jabo    = sum(case when left(a.pattype,1) = '4' then isnull(a.addamt,0) + isnull(a.spcprice,0) else 0 end)
           ,@hakgu   = 0
          ,@gita    = sum(case when left(a.pattype,1) not in('5','1','2','3','4') then isnull(a.addamt,0) + isnull(a.spcprice,0) else 0 end)
           ,@totamt  = sum(isnull(a.addamt,0) + isnull(a.spcprice,0))
      from acipcalt a
     where a.caldate >= @fromdate || ' 00:00:00'
       and a.caldate <= @todate   || ' 23:59:59'
       and left(a.patno,3) <> '009'
       and left(a.patno,1) <> 'S'
       and a.accucd = '31'



    -- 기타수익 - 제증명료
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('1', @gcode ,@ecode ,@ilban ,@suntack ,@helth ,@boho ,@sanjae ,@jabo ,@hakgu ,@gita ,@totamt)

    -- 입원 수익금에서 차감 금액으로 등록
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)                       values ('1', '1' ,'1' ,@ilban * -1 ,@suntack * -1 ,@helth * -1 ,@boho * -1 ,@sanjae * -1 ,@jabo * -1 ,@hakgu * -1 ,@gita *
 -1 ,@totamt * -1)

    -- 수익 - 수탁검사
    -- 입원은 수탁검사 없어서 0으로 입력.
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('1', '2' ,'1' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)

      -- 수익 - 입원, 수탁
      insert into #tempaorum700
      select '1' as pcode,
             case when left(a.patno,1) <> 'S' then '1' else '2' end as gcode,
             '1' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.addamt,0) else 0 end) as ilban,
             sum(isnull(a.spcprice,0)) as suntack,
             --sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcprice,0) end) as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.addamt,0) else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.addamt,0) else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.addamt,0) else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.addamt,0) else 0 end) as jabo,
             0 as hakgu,
             sum(case when left(a.pattype,1) < '1' or left(a.pattype,1) > '5' then isnull(a.addamt,0) else 0 end) as gita,
           sum(isnull(a.addamt,0) + isnull(a.spcprice,0)) as totamt
        from acipcalt a, apiplist k
       where a.caldate >= @fromdate || ' 00:00:00'
         and a.caldate <= @todate || ' 23:59:59'
         and a.patno = k.patno
         and a.admdate = k.admdate
         and left(a.patno,3) <> '009'
        group by case when left(a.patno,1) <> 'S' then '1' else '2' end


----------------------------------------------------------------------------------------------------
------------------------------------    Page 1   ---------------------------------------------------
----------------------------------------------------------------------------------------------------



      insert into #tempaorum700
      select '2' as pcode,
             '11' as gcode,
             '1' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.totamt,0) - isnull(a.spcamt,0) else 0 end) as ilban,
             sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end) as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.totamt,0) - isnull(a.spcamt,0) else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.totamt,0) - isnull(a.spcamt,0) else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.totamt,0) - isnull(a.spcamt,0) else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.totamt,0) - isnull(a.spcamt,0) else 0 end) as jabo,
             0 as hakgu,
             sum(case when left(a.pattype,1) < '1' or left(a.pattype,1) > '5' then isnull(a.totamt,0) - isnull(a.spcamt,0) else 0 end) as gita,
             sum(isnull(a.totamt,0)) as totamt
        from acippayt a
       where a.hosptype = 'S0'
         and a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and left(a.patno,3) <> '009'


      -- 미수금발생 - 조합미수
      insert into #tempaorum700
      select '2' as pcode,
   '3' as gcode,
             '1' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.reqamt,0) else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.reqamt,0) else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.reqamt,0) else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.reqamt,0) else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.reqamt,0) else 0 end) as jabo,
             0 as hakgu,
             sum(case when left(a.pattype,1) < '1' or left(a.pattype,1) > '5' then isnull(a.reqamt,0) else 0 end) as gita,
             sum(isnull(reqamt,0)) as totamt
  from acippayt a, codeptmt b, cousermt u
       where a.hosptype = 'S0'
         and a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
 and u.groupw = 'WO'
         and left(a.patno,3) <> '009'
--       and a.rcptype <> '4'


      -- 미수금 - 개인미수
      insert into #tempaorum700
      select '2' as pcode,
             '3' as gcode,
             '2' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.misuamt,0) else 0 end) ilban,
             sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0) end) suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.misuamt,0) else 0 end) helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.misuamt,0) else 0 end) boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.misuamt,0) else 0 end) sanjae,
sum(case when left(a.pattype,1) = '4' then isnull(a.misuamt,0) else 0 end) jabo,
             0 as hakgu,
             sum(case when left(a.pattype,1) < '1' or left(a.pattype,1) > '5' then isnull(a.misuamt,0) else 0 end) gita,
             sum(isnull(a.misuamt,0) + isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and left(a.patno,3) <> '009'
         and isnull(a.changecd,'0') <> '4'


      -- 미수금 - 계약처미수
      insert into #tempaorum700
      select '2' as pcode,
    '3' as gcode,
             '3' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.custamt,0) else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.custamt,0) else0 end) helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.custamt,0) else 0 end) boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.custamt,0) else 0 end) sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.custamt,0) else 0 end) jabo,
             0 as hakgu,
             sum(case when left(a.pattype,1) < '1' or left(a.pattype,1) > '5' then isnull(a.custamt,0) else 0 end) gita,
             sum(isnull(a.custamt,0)) totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and left(a.patno,3) <> '009'


      -- 미수금입금
      insert into #tempaorum700
      select '2' as pcode,
             '4' as gcode,
             '1' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.rcpamt,0) + isnull(a.cardamt1,0) else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.rcpamt,0) + isnull(a.cardamt1,0) else 0 end) helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.rcpamt,0) + isnull(a.cardamt1,0) else 0 end) boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.rcpamt,0) + isnull(a.cardamt1,0) else 0 end) sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.rcpamt,0) + isnull(a.cardamt1,0) else 0 end) jabo,
             0 as  hakgu,
             sum(case when left(a.pattype,1) < '1' or left(a.pattype,1) > '5' then isnull(a.rcpamt,0) + isnull(a.cardamt1,0) else 0 end) gita,
             sum(isnull(a.rcpamt,0) + isnull(a.cardamt1,0)) totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
       and left(a.patno,3) <> '009'
         and isnull(a.changecd,'0') = '4'

    select dccode,
           case when dccode in ('01','02') then '1'  -- 본원.
                when dccode in ('EE','FF') then '2'  -- 서울대병원.
                whendccode in ('AA','BB') then '3'  -- 분당서울대병원.
                when dccode in ('CC','DD') then '4'  -- 보라매병원.
                when dccode in ('HH','II') then '5'  -- 강남검진센터.
                when dccode in ('03','04') then '6'  -- 서울대교직원.
                when dccode in ('GG'     ) then '7'  -- 명예교수.
                                           else '8' end as dccd
      into #dccdmt
      from cadccdmt
     order by dccode



      -- 감면정보
      insert into #tempaorum700
     select '2' as pcode,
            '5' as gcode,
            d.dccd as ecode,
            sum(case when left(a.pattype,1) = '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(case when isnull(left(a.custcd,1),'0') <> '9' then isnull(a.spdcamt,0) + isnull(spcmdcamt,0) + isnull(spdcbase,0) else 0 end) as spcprice,
            sum(case when left(a.pattype,1) = '1' then isnull(a.dcamt,0) else 0 end) as bohan,
            sum(case when left(a.pattype,1) = '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case when left(a.pattype,1) = '3' then isnull(a.dcamt,0) else 0 end) as sanjae,
            sum(case when left(a.pattype,1) = '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            0 as yungu,
            sum(case when left(a.pattype,1) not in ('5','1','2','4') then isnull(a.dcamt,0) else 0 end) as gita,
            sum(isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(spcmdcamt,0)) as totamt
      from acippayt a, codeptmt b, #dccdmt d, cousermt u
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and a.meddept =* b.meddept
       and isnull(a.dccode,'WW') =* d.dccode
       and a.rcpid =* u.userid
       and u.groupw = 'WO'
       and left(a.patno,3) <> '009'
     group by d.dccd



    -- 외래정산금 - 수입, 환불
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '6' ,'1' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '6' ,'2' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '6' ,'3' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)
    -- 보증금 - 수입, 환불
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '7' ,'1' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '7' ,'2' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '7' ,'3' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)

    -- 중간납 - 수입, 환불
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '8' ,'1' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
                       values ('2', '8' ,'2' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)
    insert into #tempaorum700 (pcode, gcode ,ecode ,ilban ,suntack ,helth ,boho ,sanjae ,jabo ,hakgu ,gita ,totamt)
              values ('2', '8' ,'3' ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0 ,0)

    insert into #tempaorum700
    select '2' as pcode,
           case when a.rcptype = '1' then '6' when a.rcptype = '2' then '7' else '8' end as gcode,
           '1' as ecode,
      sum(case when left(a.pattype,1) = '5' then isnull(a.rcpamt,0) else 0 end) as ilban,
           0 as suntack,
           sum(case when left(a.pattype,1) = '1' then isnull(a.rcpamt,0) else 0 end) as helth,
           sum(case when left(a.pattype,1) = '2' then isnull(a.rcpamt,0) else 0 end) as boho,
           sum(case when left(a.pattype,1) = '3' then isnull(a.rcpamt,0) else 0 end) as sanjae,
           sum(case when left(a.pattype,1) = '4' then isnull(a.rcpamt,0) else 0 end) as jabo,
 0 as hakgu,
           0 as gita,
           sum(isnull(a.rcpamt,0)) as totamt
      from acicasht a, codeptmt b, cousermt u
     where a.rcpdate >= @fromdate || ' 00:00:00'
       and a.rcpdate <= @todate || ' 23:59:59'
       and a.meddept *= b.meddept
       and a.rcpid = u.userid
       and u.groupw = 'WO'
       and left(a.patno,3) <> '009'
       and a.rcptype in ('1','2','3','4')
       and sign(isnull(rcpamt,0) + isnull(cardamt1,0)) <> 0
     group by case when a.rcptype = '1' then '6'
              when a.rcptype = '2' then '7'
              else '8' end


      insert into #tempaorum700
      select '2' as pcode,
             case when a.rcptype = '1' then '6' when a.rcptype = '2' then '7' else '8' end as gcode,
             '2' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.cardamt1, 0) else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.cardamt1, 0) else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.cardamt1, 0) else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.cardamt1, 0) else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.cardamt1, 0) else 0 end) as jabo,
             0 as hakgu,
             0 as gita,
             sum(isnull(a.cardamt1, 0)) as totamt
        from acicasht a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
        and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and left(a.patno,3) <> '009'
         and a.rcptype in ('1','2','3','4')
         and sign(isnull(rcpamt,0) + isnull(cardamt1,0)) <> 0
       group by case when a.rcptype = '1' then '6'
                  when a.rcptype = '2' then '7'
                  else '8' end

      insert into #tempaorum700
      select '2' as pcode,
             '6' as gcode,
             '3' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.oadjust,0) * -1 else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.oadjust,0) * -1 else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.oadjust,0) * -1 else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.oadjust,0) * -1 else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.oadjust,0) * -1 else 0 end) as jabo,
             0 as hakgu,
             0 as gita,
             sum(isnull(a.oadjust,0) * -1) as totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >=@fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and left(a.patno,3) <> '009'
         and a.rcptype <> '4'
and sign(isnull(rcpamt,0) + isnull(cardamt1,0)) <> 0


      insert into #tempaorum700
      select '2' as pcode,
             '7' as gcode,
             '3' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.warranty,0) * -1 else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.warranty,0) * -1 else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.warranty,0) * -1 else 0 end) asboho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.warranty,0) * -1 else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.warranty,0) * -1 else 0 end) as jabo,
             0 as hakgu,
 0 as gita,
             sum(isnull(a.warranty,0) * -1) as totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and left(a.patno,3) <> '009'
         and a.rcptype <> '4'
         and sign(isnull(rcpamt,0) + isnull(cardamt1,0)) <> 0

      insert into #tempaorum700
      select '2' as pcode,
             '8' as gcode,
             '3' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.midamt,0) * -1 else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.midamt,0) * -1 else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.midamt,0) * -1 else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.midamt,0) * -1 else 0 end) as sanjae,
    sum(case when left(a.pattype,1) = '4' then isnull(a.midamt,0) * -1 else 0 end) as jabo,
             0 as hakgu,
             0 as gita,
             sum(isnull(a.midamt,0) * -1) as totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and left(a.patno,3) <> '009'
         and a.rcptype<> '4'
         and sign(isnull(rcpamt,0) + isnull(cardamt1,0)) <> 0

      insert into #tempaorum700
      select '2' as pcode,
             '9' as gcode,
             '1' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.rcpamt,0) else 0 end) as ilban,
             0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.rcpamt,0) else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.rcpamt,0) else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.rcpamt,0) else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.rcpamt,0) else 0 end) as jabo,
             0 as hakgu,
       0 as gita,
             sum(isnull(a.rcpamt,0)) as totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and a.rcptype <> '4'
         and left(a.patno,3) <> '009'



      insert into #tempaorum700
      select '2' as pcode,
             '9' as gcode,
             '2' as ecode,
             0 as ilban,
             0 as suntack,
             0 as helth,
             0 as boho,
             0 as sanjae,
             0 as jabo,
             0 as hakgu,
             0 as gita,
             0 as totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw = 'WO'
         and left(a.patno,3) <> '009'


      insert into #tempaorum700
      select '2' as pcode,
             '9' as gcode,
             '3' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.cardamt1,0) else 0 end) as ilban,
       0 as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.cardamt1,0) else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.cardamt1,0) else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.cardamt1,0) else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.cardamt1,0) else 0 end) as jabo,
             0 as hakgu,
             0 as gita,
             sum(isnull(a.cardamt1,0)) as totamt
        from acippayt a, codeptmt b, cousermt u
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.meddept *= b.meddept
         and a.rcpid = u.userid
         and u.groupw= 'WO'
         and a.rcptype <> '4'
         and left(a.patno,3) <> '009'
---------------------------------------------------------A----------------------------------------------------
      -- 선택진료
      insert into #tempaorum700
      select'2' as pcode,
             'A' as gcode,
             '1' as ecode,
             sum(case when left(a.pattype,1) = '5' then isnull(a.spcamt,0) * -1 else 0 end) as ilban,
             sum(case when left(a.pattype,1) = '4' then 0 else isnull(a.spcamt,0) end) as suntack,
             sum(case when left(a.pattype,1) = '1' then isnull(a.spcamt,0) * -1 else 0 end) as helth,
             sum(case when left(a.pattype,1) = '2' then isnull(a.spcamt,0) * -1 else 0 end) as boho,
             sum(case when left(a.pattype,1) = '3' then isnull(a.spcamt,0) * -1 else 0 end) as sanjae,
             sum(case when left(a.pattype,1) = '4' then isnull(a.spcamt,0) * -1 else 0 end) as jabo,
             0 as hakgu,
             sum(case when left(a.pattype,1) < '1' orleft(a.pattype,1) > '5' then isnull(a.spcamt,0) * -1 else 0 end) as gita,
             0 as totamt
        from acippayt a, apiplist k
       where a.rcpdate >= @fromdate || ' 00:00:00'
         and a.rcpdate <= @todate || ' 23:59:59'
         and a.patno = k.patno
         and a.admdate = k.admdate
         and a.rcptype <> '4'
         and left(a.patno,3) <> '009'


      -- 외래 정산금,중간납, 보증금, 가퇴원금(현금,카드).
      insert into #tempaorum700
      select '2' as pcode,
     'A' as gcode,
             ecode,
             ilban,
             suntack,
             helth,
             boho,
             sanjae,
             jabo,
             hakgu,
             gita,
             totamt
        from #tempaorum700
       where gcode in ('6','7','8')
         and ecode in ('1','2')


      -- 퇴원금(현금).
      insert into #tempaorum700
      select '2' as pcode,
             'A' as gcode,
             '1' as ecode,
             ilban,
             suntack,
             helth,
             boho,
             sanjae,
             jabo,
             hakgu,
             gita,
             totamt
        from #tempaorum700
       where gcode = '9'
         and ecode = '1'


      -- 퇴원금(카드).
      insert into #tempaorum700
      select '2' as pcode,
             'A' as gcode,
             '2' as ecode,
             ilban,
             suntack,
             helth,
             boho,
             sanjae,
             jabo,
       hakgu,
             gita,
             totamt
        from #tempaorum700
       where gcode = '9'
         and ecode = '3'


      select
           pcode
          ,gcode
          ,ecode
          ,case when gcode = '1' then '입 원 수 익'
                when gcode = '11' then '퇴원 진료비'
                when gcode = '2' then '기 타 수 익'
                when gcode = '3' then '퇴원미수발생'
                when gcode = '4' then '미수금 입금'
                when gcode = '5' then '감       면'
                when gcode = '6' then '외래 정산금'
                when gcode = '7' then '보   증  금'
                when gcode = '8' then '중   간  납'
                when gcode = '9' then '퇴   원  금'
        else '수   납  계' end as mname
          ,case when gcode = '1' then
                     case when ecode = '1' then '입          원'
                                           else '응    급    실' end
                when gcode = '11' then' '
                when gcode = '2' then
                     case when ecode = '1' then '수  탁  검  사'
                                           else '제  증  명  료' end
                when gcode = '3' then
                     case when ecode = '1' then '조  합  미  수'
                          when ecode = '2' then '개  인  미  수'
                                           else '계 약 처 미 수' end

                when gcode = '4' then           '              '

                when gcode = '5' then
                     case when ecode = '1' then '본          원'
                          when ecode = '2' then '서 울 대 병 원'
                          when ecode = '3' then '분당서울대병원'
                          when ecode= '4' then '보 라 매  병원'
                          when ecode = '5' then '강 남 검진센터'
                          when ecode = '6' then '서울대  교직원'
                          when ecode = '7' then '명  예  교  수'
               else '기          타' end
                when gcode = '6' then
                     case when ecode = '1' then '현          금'
                          when ecode = '2' then '카          드'
 else '환  불 (대 체)' end
                when gcode = '7' then
                     case when ecode = '1' then '현          금'
                          when ecode = '2' then '카          드'
                                           else '환  불(대 체)' end
                when gcode = '8' then
                     case when ecode = '1' then '현          금'
                          when ecode = '2' then '카          드'
                                           else '환  불 (대 체)' end
                when gcode = '9' then
                     case when ecode = '1' then '현  금  입  금'
                          when ecode = '2' then '현 금 미 입 금'
                                           else '카  드  발  생' end
  else
                     case when ecode = '1' then '현          금'
                                           else '카          드' end
                end as dname
          ,sum(isnull(ilban,0)) as ilban
          ,sum(isnull(suntack,0)) as suntack
          ,sum(isnull(helth,0)) as helth
          ,sum(isnull(boho,0)) as boho
          ,sum(isnull(sanjae,0)) as sanjae
          ,sum(isnull(jabo,0)) as jabo
          ,sum(isnull(hakgu,0)) as hakgu
          ,sum(isnull(gita,0)) as gita
          ,sum(isnull(totamt,0)) as totamt
      from #tempaorum700
      group by pcode, gcode, ecode
      order by 1, 2

end

