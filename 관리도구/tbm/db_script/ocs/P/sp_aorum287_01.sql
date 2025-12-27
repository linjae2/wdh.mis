/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum287_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:05PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum287_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum287_01')
begin
    DROP procedure sp_aorum287_01
end
go
create procedure sp_aorum287_01(
  @fromdate varchar(10),
  @todate varchar(10)
)
as
begin

    /*
        임상검사실 검사실적.
    */

    select roomcode,
           (case when right(rtrim(roomname),4) = '검사' then roomname else roomname+ '검사' end) as roomname
      into #slxroomt
      from slxroomt
     where roomcode in ('L20','L22','L30','L33','L40','L51','L61','L80','L81','L82')


    select c.roomcode        as roomcode,
           max(c.roomname)   as gubun,
           count(m.roomcode) as cnt
    from slxblwkt m, #slxroomt c
   where m.patno > ''
     and m.examcode > ''
     and m.orddate >= @fromdate || ' 00:00:00'
     and m.orddate <= @todate   || ' 23:59:59'
     and m.roomcode =* c.roomcode
     and exists(select 1 from #slxroomt t where t.roomcode = m.roomcode)
     and m.jinstat = 'E'
   group by c.roomcode
   order by 1


end

