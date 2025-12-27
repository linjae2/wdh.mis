create procedure sp_aorum700_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @gubun varchar(1) = 'N'
)
as
begin

      select dccode,
             case when dccode in ('01','02','10','11','DF') then '1'  -- 본원.원내생.후원회
                  when dccode in ('EE','FF') then '2'  -- 서울대병원.
                  when dccode in ('AA','BB') then '3'  -- 분당서울대병원.
                  when dccode in ('CC','DD') then '4'  -- 보라매병원.
                  when dccode in ('HH','II') then '5'  -- 강남검진센터.
                  when dccode in ('03','04') then '6'  -- 서울대교직원.
                  when dccode in ('GG'     ) then '7'  -- 명예교수.
                                             else '8' end as dccd
        into #dccdmt
        from ocs..cadccdmt
       order by dccode


if (@gubun = 'N')
begin

      select
            gcode
           ,ecode
           ,case when gcode = '1' then '외 래 수 익'
                 when gcode = '2' then '기 타 수 익'
                 when gcode = '3' then '미수금 발생'
                 when gcode = '4' then '미수금 입금'
                 when gcode = '5' then '감       면'
                                  else '수       입' end as mname
           ,case when gcode = '1' then
                      case when ecode = '1' then '외          래'
                                            else '응    급    실' end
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
                           when ecode = '4' then '보 라 매  병원'
                           when ecode = '5' then '강 남 검진센터'
                           when ecode = '6' then '서울대  교직원'
                           when ecode = '7' then '명  예  교  수'
                                            else '기          타' end
                 else
                      case when ecode = '1' then '현  금  입  금'
                                            else '카  드  발  생' end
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
      from aor..tRep1070  a
     where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
       and a.stddt <= str_replace(@todate, '/', '-') || ' 00:00:00.000'
       and gcode >= '1'
       and ecode >= '1'
     group by gcode, ecode
     order by 1, 2


end else
begin

    -- 존재하지 않을경우만 새로 insert한다.

    if not exists (select 1
                    from mis..GCOCSSLP m, aor..tRep1070 a
                    where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
                      and a.stddt <= str_replace(@todate, '/', '-') || ' 00:00:00.000'
                      and m.OUTIN = 'O'
                      and m.RCPDATE = convert(varchar,  a.stddt, 112)
                      --and a.gcode = '1'
                      --and a.ecode = '1'
                      --and m.SEQNO = 1
                  )
    begin

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   1
                    when gcode = '3' and ecode = '2' then  15
                    when gcode = '3' and ecode = '3' then  23
                                                     else  -1 end,
               sum(isnull(a.ilban,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-') || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   1
                    when gcode = '3' and ecode = '2' then  15
                    when gcode = '3' and ecode = '3' then  23
                                                     else  -1 end


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   2
                    when gcode = '3' and ecode = '2' then  16
                    when gcode = '3' and ecode = '3' then  24
                                                     else  -2 end,
               sum(isnull(a.suntack,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   2
                    when gcode = '3' and ecode = '2' then  16
                    when gcode = '3' and ecode = '3' then  24
                                                     else  -2 end


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   3
                    when gcode = '3' and ecode = '1' then  11
                    when gcode = '3' and ecode = '2' then  17
                    when gcode = '3' and ecode = '3' then  25
                                                     else  -3 end,
               sum(isnull(a.helth,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   3
                    when gcode = '3' and ecode = '1' then  11
                    when gcode = '3' and ecode = '2' then  17
                    when gcode = '3' and ecode = '3' then  25
                                                     else  -3 end




        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   4
                    when gcode = '3' and ecode = '1' then  12
                    when gcode = '3' and ecode = '2' then  18
                    when gcode = '3' and ecode = '3' then  26
                                                     else  -4 end,
               sum(isnull(a.boho,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   4
                    when gcode = '3' and ecode = '1' then  12
                    when gcode = '3' and ecode = '2' then  18
                    when gcode = '3' and ecode = '3' then  26
                                                     else  -4 end



        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   5
                    when gcode = '3' and ecode = '1' then  13
                    when gcode = '3' and ecode = '2' then  19
                    when gcode = '3' and ecode = '3' then  27
                                                     else  -5 end,
               sum(isnull(a.jabo,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   5
                    when gcode = '3' and ecode = '1' then  13
                    when gcode = '3' and ecode = '2' then  19
                    when gcode = '3' and ecode = '3' then  27
                                                     else  -5 end




        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   6
                    when gcode = '3' and ecode = '1' then  14
                    when gcode = '3' and ecode = '2' then  20
                    when gcode = '3' and ecode = '3' then  28
                                                     else  -6 end,
               sum(isnull(a.sanjae,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   6
                    when gcode = '3' and ecode = '1' then  14
                    when gcode = '3' and ecode = '2' then  20
                    when gcode = '3' and ecode = '3' then  28
                                                     else  -6 end






        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   7
                    when gcode = '3' and ecode = '2' then  21
                    when gcode = '3' and ecode = '3' then  29
                                                     else  -7 end,
               sum(isnull(a.hakgu,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   7
                    when gcode = '3' and ecode = '2' then  21
                    when gcode = '3' and ecode = '3' then  29
                                                     else  -7 end



        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '1' and ecode = '1' then   8
                    when gcode = '3' and ecode = '2' then  22
                    when gcode = '3' and ecode = '3' then  30
                                                     else  -8 end,
               sum(isnull(a.gita,0))
          from aor..tRep1070 a
         where  a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <=  str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode in ('1','3')
         group by a.stddt,
               case when gcode = '1' and ecode = '1' then   8
                    when gcode = '3' and ecode = '2' then  22
                    when gcode = '3' and ecode = '3' then  30
                                                     else  -8 end




        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when gcode = '2' and ecode = '1' then   9
                    when gcode = '2' and ecode = '2' then  10
                                                     else  -9 end,
               sum(isnull(a.totamt,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '2'
         group by a.stddt,
               case when gcode = '2' and ecode = '1' then   9
                    when gcode = '2' and ecode = '2' then  10
                                                     else  -9 end




-- 4 미수금 입금.

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               31,
               sum(isnull(a.ilban,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               32,
               sum(isnull(a.suntack,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               33,
               sum(isnull(a.helth,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               34,
               sum(isnull(a.boho,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               35,
               sum(isnull(a.jabo,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               36,
               sum(isnull(a.sanjae,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               37,
               sum(isnull(a.hakgu,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               38,
               sum(isnull(a.gita,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '4'
           and ecode = '1'
         group by a.stddt



        -- 감면정보.
        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when ecode = '1' then 39
                    when ecode = '2' then 45
                    when ecode = '3' then 51
                    when ecode = '4' then 57
                    when ecode = '5' then 63
                    when ecode = '6' then 69
                    when ecode = '7' then 75
                    when ecode = '8' then 83
                                     else -50 end,
               sum(isnull(a.ilban,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt,
               case when ecode = '1' then 39
                    when ecode = '2' then 45
                    when ecode = '3' then 51
                    when ecode = '4' then 57
                    when ecode = '5' then 63
                    when ecode = '6' then 69
                    when ecode = '7' then 75
                    when ecode = '8' then 83
                                     else -50 end

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when ecode = '1' then 40
                    when ecode = '2' then 46
                    when ecode = '3' then 52
                    when ecode = '4' then 58
                    when ecode = '5' then 64
                    when ecode = '6' then 70
                    when ecode = '7' then 76
                    when ecode = '8' then 84
                                     else -51 end,
               sum(isnull(a.suntack,0))
          from aor..tRep1070 a
         where  a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <=  str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt,
               case when ecode = '1' then 40
                    when ecode = '2' then 46
                    when ecode = '3' then 52
                    when ecode = '4' then 58
                    when ecode = '5' then 64
                    when ecode = '6' then 70
                    when ecode = '7' then 76
                    when ecode = '8' then 84
                                     else -51 end

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when ecode = '1' then 41
                    when ecode = '2' then 47
                    when ecode = '3' then 53
                    when ecode = '4' then 59
                    when ecode = '5' then 65
                    when ecode = '6' then 71
                    when ecode = '7' then 77
                    when ecode = '8' then 85
                                     else -52 end,
               sum(isnull(a.helth,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt,
               case when ecode = '1' then 41
                    when ecode = '2' then 47
                    when ecode = '3' then 53
                    when ecode = '4' then 59
                    when ecode = '5' then 65
                    when ecode = '6' then 71
                    when ecode = '7' then 77
                    when ecode = '8' then 85
                                     else -52 end


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when ecode = '1' then 42
                    when ecode = '2' then 48
                    when ecode = '3' then 54
                    when ecode = '4' then 60
                    when ecode = '5' then 66
                    when ecode = '6' then 72
                    when ecode = '7' then 78
                    when ecode = '8' then 86
                                     else -53 end,
               sum(isnull(a.boho,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt,
               case when ecode = '1' then 42
                    when ecode = '2' then 48
                    when ecode = '3' then 54
                    when ecode = '4' then 60
                    when ecode = '5' then 66
                    when ecode = '6' then 72
                    when ecode = '7' then 78
                    when ecode = '8' then 86
                                     else -53 end

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when ecode = '1' then 43
                    when ecode = '2' then 49
                    when ecode = '3' then 55
                    when ecode = '4' then 61
                    when ecode = '5' then 67
                    when ecode = '6' then 73
                    when ecode = '7' then 79
                    when ecode = '8' then 87
                                     else -54 end,
               sum(isnull(a.jabo,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt,
               case when ecode = '1' then 43
                    when ecode = '2' then 49
                    when ecode = '3' then 55
                    when ecode = '4' then 61
                    when ecode = '5' then 67
                    when ecode = '6' then 73
                    when ecode = '7' then 79
                    when ecode = '8' then 87
                                     else -54 end

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               case when ecode = '1' then 44
                    when ecode = '2' then 50
                    when ecode = '3' then 56
                    when ecode = '4' then 62
                    when ecode = '5' then 68
                    when ecode = '6' then 74
                    when ecode = '7' then 80
                    when ecode = '8' then 88
                                     else -55 end,
               sum(isnull(a.sanjae,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-')  || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt,
               case when ecode = '1' then 44
                    when ecode = '2' then 50
                    when ecode = '3' then 56
                    when ecode = '4' then 62
                    when ecode = '5' then 68
                    when ecode = '6' then 74
                    when ecode = '7' then 80
                    when ecode = '8' then 88
                                     else -55 end


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               81,
               sum(isnull(a.hakgu,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt

        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               82,
               sum(isnull(a.gita,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '5'
         group by a.stddt


        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select
               'O',
               convert(varchar, a.stddt, 112),
               232,
               sum(isnull(a.totamt,0))
          from aor..tRep1070 a
         where a.stddt >= str_replace(@fromdate, '/', '-') || ' 00:00:00.000'
           and a.stddt <= str_replace(@todate, '/', '-')   || ' 00:00:00.000'
           and gcode = '6'
           and ecode = '2'
         group by a.stddt


    end


end


end