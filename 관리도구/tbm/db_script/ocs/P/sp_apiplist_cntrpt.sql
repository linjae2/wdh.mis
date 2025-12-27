/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apiplist_cntrpt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:22PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apiplist_cntrpt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apiplist_cntrpt')
begin
    DROP procedure sp_apiplist_cntrpt
end
go

create procedure sp_apiplist_cntrpt ( @a_datefrom varchar(10), @a_dateto varchar(10) )
as
begin

    declare @stmt           varchar(3000),       /* exec실행에 사용할 sql문 조합용 변수 */
            @v_roomgrad     varchar(2),          /* 커서 패치용 변수 */
            @v_bedcnt       int,
            @v_roomno       varchar(4),
            @v_fieldnm      varchar(6),
            @v_days         int                  /* 조회조건으로 주어진 기간에 해당하는 일수 */

    -- 병실등급별 병상수와 병실호수 집계테이블에 사용된 필드명을 구한다.
    declare cur_gradinfo cursor for
     select r.roomgrad,
            r.bedcnt,
            r.roomno,
            'room' || substring(r.roomno,3,2) as fieldnm
       from caroommt r
      where r.usestat  = 'U'
        and r.roomtype = '00'
        and r.roomno   <> '7777'
      order by r.roomgrad

    -- 조건으로 주어진 날짜사이의 날짜수를 구한다.
    set @v_days = datediff(day,convert(date,@a_datefrom), convert(date,@a_dateto)) + 1

    -- 등급별 병실별 자료를 임시저장할 테이블을 생성한다.
    create table #temp_apiplistcnt (
        roomgrad     varchar(2) null,
        bedcnt       int null,
        roomno       varchar(4) null,
        yearcnt      int null,
        yearbedint null,
        ipwon        int null,
        toiwon       int null,
        jaewon       int null,
        useratio     float null,
        ratio        float null)

    open  cur_gradinfo

    fetch cur_gradinfo into
          @v_roomgrad ,
          @v_bedcnt ,
          @v_roomno ,
          @v_fieldnm

    while @@sqlstatus = 0 begin

/*
※연병상수:일병상수*진료일수
※병상이용율:연입원환자수/연병상수*100
※병상회전율:｛(실입원+실퇴원)/2 /병상수 - 1병상당 몇 명의 실입원환자를 수용하였는가를 나타냄(높을수록 양호)
※평균재원일수(일): 연환자수/｛(실입원+실퇴원)/2｝
※병상회전간격:(연병상수-연환자수)/실퇴원환자수 -  환자가 퇴원후 다음 환자가 입원할 때까지 기간을 나타냄(낮을수록 양호)
*/

        set @stmt = ' insert into  #temp_apiplistcnt '
                  + ' select ''' + @v_roomgrad + ''' as grad, '
                  + '' + convert(varchar,@v_bedcnt) + ' as bedcnt, '
                  + '''' + @v_roomno + ''' as roomno, '
                  + 'sum(case when ipgubn = ''J'' then ' + @v_fieldnm + ' else 0 end) as yearcnt, '
                  + '' + convert(varchar,@v_days * @v_bedcnt) + ' as yearbed, '
                  + 'sum(case when ipgubn = ''I'' then ' + @v_fieldnm + ' else 0 end) as ipwon, '
                  + 'sum(case when ipgubn = ''T'' then ' + @v_fieldnm + ' else 0 end) as toiwon, '
                  + 'sum(case when ipgubn = ''J'' then ' + @v_fieldnm + ' else 0 end) as jaewon, '
                  + 'sum(case when ipgubn = ''J'' then ' + @v_fieldnm + ' else 0 end) / ' + convert(varchar,@v_days * @v_bedcnt) + '. * 100. as useratio, '
                  + 'sum(case when ipgubn in (''I'',''J'') then ' + @v_fieldnm + ' else 0 end) /2. / ' + convert(varchar,@v_bedcnt) + '. as ratio '
                  + 'from apiplistcnt m '
                  + 'where admdate >= ''' + @a_datefrom +''''
                  + 'and admdate <= ''' + @a_dateto +''''

        exec(@stmt)

        fetch cur_gradinfo into
              @v_roomgrad ,
              @v_bedcnt ,
             @v_roomno ,
              @v_fieldnm

    end -- while

    close cur_gradinfo
    deallocate cursor cur_gradinfo

    select c.roomgrad, c.codename                                                                                                                                                 , m.roomgrad, m.bedcnt, m.roomno, m.yearcnt, m.yearbed, m.ipwon, m.toiwon, m.jaewon, m.useratio, m.ratio
  from #temp_apiplistcnt m, carmgrmt c
     where m.roomgrad = c.roomgrad
end

