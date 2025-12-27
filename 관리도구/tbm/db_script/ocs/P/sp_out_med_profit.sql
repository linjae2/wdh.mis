/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_out_med_profit                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Feb 16 2006  4:53PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_out_med_profit                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_out_med_profit')
begin
    DROP procedure sp_out_med_profit
end
gocreate procedure sp_out_med_profit(
@a_from varchar(10),
@a_to varchar(10) = null,
@patno varchar(10) = '%'
)
as
begin
    if (@a_to is null) set @a_to = convert(varchar(10), getdate(), 111)

    set @patno = isnull(@patno + '%','%')

    declare @fromdate datetime,
            @todate   datetime,
            @errmsg   varchar(500)

    set @fromdate = convert(datetime, @a_from)
    set @todate   = dateadd(day, 1, convert(datetime, @a_to))

    create table #temp_out_med_profit (
  gcode varchar(1) not null,
        mcode varchar(1) not null,
        mname varchar(30) null,
        dcode varchar(1) not null,
        dname varchar(30) null,
        ilban numeric(15,2) default 0 null,
        sel numeric(15,2) default 0 null,
        bohum numeric(15,2) default 0 null,
        boho numeric(15,2) default 0 null,
        jabo numeric(15,2) default 0 null,
        etc numeric(15,2) default 0 null
        --constraint #temp_out_med_profit_pk primary key (mcode, dcode)
  )


    insert into #temp_out_med_profit
        select
            '0' as gcode,
            '0' as mcode,
            '외래수익' as mname,
            '1' as dcode,
            '외래' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0)) else 0 end) as ilban, --일반 진료수입
            sum(isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) as sel, --선택진료 수입
            sum(case when left(pattype,1) = '1' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) else 0 end) as bohum, --보험 진료수입
            sum(case when left(pattype,1) = '2' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) else 0 end) as boho, --보호 진료수입
            sum(case when left(pattype,1) = '4' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) else 0 end) as jabo, --자보 진료수입            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) -
isnull(a.spcmisuamt,0)) else 0 end) as etc --자보 진료수입
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        and a.patsec = 'O'
        and a.patno like @patno

    set @errmsg = ' 외래수익 / 외래 '
    print @errmsg

    insert into #temp_out_med_profit
        select
            '0' as gcode,
            '0' as mcode,
            '외래수익' as mname,
            '2' as dcode,
            '응급실' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) else 0 end) as ilban, --일반 진료수입
            sum(isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) as sel, --선택진료 수입
            sum(case when left(pattype,1) = '1' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) else 0 end) as bohum, --보험 진료수입            sum(case when left(pattype,1) = '2' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0))
else 0 end) as boho, --보호 진료수입
            sum(case when left(pattype,1) = '4' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) else 0 end) as jabo, --자보 진료수입
            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) else 0 end) as etc --자보 진료수입
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        and a.patsec = 'E'
       and a.patno like @patno
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
    insert into #temp_out_med_profit
        select
            '0' as gcode,
            '1' as mcode,
            '기타수익' as mname,
            '1' as dcode,
            '수탁검사' as dname,
            sum(case when left(m.pattype,1) = '5' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as ilban,
            0 as sel,
            sum(case when left(m.pattype,1) = '1' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as bohm,
            sum(case when left(m.pattype,1) = '2' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as boho,
            sum(case when left(m.pattype,1) = '4' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as jabo,
            sum(case when left(m.pattype,1) not in ('1','2','4','5') then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as etc
       from acoecalt m
      where 1=1
        and left(m.patno,1) = 'S'
        and isnull(rtrim(m.rejtyn),'N') = 'N'
        and m.accucd <> '31' -- 제증명료
        and m.ordersrc = 'O'
        and m.rcpdate >= @fromdate
        and m.rcpdate < @todate
        and m.patno like @patno

    insert into #temp_out_med_profit
        select
            '0' as gcode,
            '1' as mcode,
            '기타수익' as mname,
            '2' as dcode,
            '제증명료' as dname,
            sum(case when left(m.pattype,1) = '5' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as ilbansutak,
            0 as selsutak,
        sum(case when left(m.pattype,1) = '1' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as bohumsutak,
            sum(case when left(m.pattype,1) = '2' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as bohosutak,
  sum(case when left(m.pattype,1) = '4' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as jabosutak,
            sum(case when left(m.pattype,1) not in ('1','2','4','5') then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) as etcsutak
       from acoecalt m
      where 1=1
        and left(m.patno,1) <> 'S'
        and isnull(rtrim(m.rejtyn),'N') = 'N'
        and m.accucd = '31' -- 제증명료
        and m.ordersrc = 'O'
        and m.rcpdate >= @fromdate
        and m.rcpdate <@todate
        and m.patno like @patno

    -- 기타수익, 수탁검사의 금액을 외래수익 외래 금액에서 빼주기위해서..
    insert into #temp_out_med_profit
        select
            '0' as gcode,
            '0' as mcode,
            '외래수익' as mname,
            '1' as dcode,
            '외래' as dname,
            sum(case when left(m.pattype,1) = '5' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as ilban,
            0 as sel,
            sum(case when left(m.pattype,1) = '1' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as bohm,
            sum(case when left(m.pattype,1) = '2' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as boho,
            sum(case when left(m.pattype,1) = '4' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as jabo,
            sum(case when left(m.pattype,1) not in ('1','2','4','5') then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as etc
       from acoecalt m
      where 1=1
       and left(m.patno,1) = 'S'
        and isnull(rtrim(m.rejtyn),'N') = 'N'
        and m.accucd <> '31' -- 제증명료
        and m.ordersrc = 'O'
        and m.rcpdate >= @fromdate
        and m.rcpdate < @todate
        and m.patno like @patno

    -- 기타수익 제증명료를 외래수익 외래 금액에서 빼주기 위해서...
    insert into #temp_out_med_profit
        select
            '0' as gcode,
            '0' as mcode,
            '외래수익' as mname,
            '1' as dcode,
            '외래' as dname,
            sum(case when left(m.pattype,1) = '5' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as ilbansutak,
            0 as selsutak,
            sum(case when left(m.pattype,1) = '1' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as bohumsutak,
            sum(case when left(m.pattype,1) = '2' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as bohosutak,
            sum(case when left(m.pattype,1) = '4' then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as jabosutak,
            sum(case when left(m.pattype,1) not in ('1','2','4','5') then (isnull(m.addamt,0)+isnull(m.spcprice,0)) else 0 end) * -1 as etcsutak
       from acoecalt m
      where 1=1
        and left(m.patno,1) <> 'S'
        and isnull(rtrim(m.rejtyn),'N') = 'N'
        and m.accucd = '31' -- 제증명료
        and m.ordersrc = 'O'
        and m.rcpdate >= @fromdate
        and m.rcpdate < @todate
        and m.patno like @patno
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '2' as mcode,
            '미수금' as mname,
            '1' as dcode,
            '개인미수금' as dname,
            sum(case when substring(a.pattype,1,1) = '5' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as ilban,
            sum(isnull(spcmisuamt,0) + isnull(spcmmisuamt,0)) as sunteck,
            sum(case when substring(a.pattype,1,1) = '1' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as bohum,
            sum(case when substring(a.pattype,1,1) = '2' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as boho,
            sum(case when substring(a.pattype,1,1) = '4' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as jabo,
            sum(case when substring(a.pattype,1,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acuncmst a
      where a.misuamt > a.rcpamt
        and isnull(rtrim(a.rejtyn),'N') = 'N'
        anda.owflag = 'O'
        and a.meddate >= @fromdate
        and a.meddate < @todate
        and a.patno like @patno

    insert into #temp_out_med_profit
        select -- 계약처 미수
            '1' as gcode,
            '2' as mcode,
'미수금' as mname,
            '2' as dcode,
            '계약처미수금' as dname,
            sum(case when substring(a.pattype,1,1) = '5' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as ilban,
            sum(isnull(spcmisuamt,0) + isnull(spcmmisuamt,0)) as sunteck,
            sum(case when substring(a.pattype,1,1) = '1' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as bohum,
            sum(case when substring(a.pattype,1,1) = '2' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as boho,
            sum(case when substring(a.pattype,1,1) = '4' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as jabo,
            sum(case when substring(a.pattype,1,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acungmst a
      where a.misuamt > a.rcpamt
        and isnull(rtrim(a.rejtyn),'N') = 'N'
        and a.owflag = 'O'
        and a.meddate >= @fromdate
        and a.meddate < @todate
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '3' as mcode,
            '감면' as mname,
            '1' as dcode,
            '본원' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('01','02')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
           '3' as mcode,
            '감면' as mname,
            '2' as dcode,
            '서울대병원' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('08')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '3' as mcode,
            '감면' as mname,
            '3' as dcode,
            '분당서울대병원' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('AA','BB')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '3' as mcode,
            '감면' as mname,
            '4' as dcode,
            '보라매병원' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
 --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('CC','DD')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '3' as mcode,
            '감면' as mname,
            '5' as dcode,
            '강남건진센터' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  assel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('HH','II')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '3' as mcode,
            '감면' as mname,
            '6' as dcode,
            '서울대교직원' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
       --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('03','04')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '3' as mcode,
            '감면' as mname,
            '7' as dcode,
            '명예교수' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('GG')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '3' as mcode,
            '감면' as mname,
            '8' as dcode,
            '기타' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0))  as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.dcamt,0) + isnull(a.spcmdcamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode not in ('01','02','03','04','08','AA','BB','CC','DD','GG','HH','II')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '4' as mcode,
            '보증금' as mname,
            '0' as dcode,
'수입' as dname,
            0 as ilban,
            0 as sel,
            0 as bohum,
            0 as boho,
            0 as jabo,
            0 as etc

    insert into #temp_out_med_profit
        select
            '1' as gcode,
 '4' as mcode,
            '보증금' as mname,
            '1' as dcode,
            '환불' as dname,
            0 as ilban,
            0 as sel,
            0 as bohum,
            0 as boho,
            0 as jabo,
            0 as etc

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '5' as mcode,
            '수입' as mname,
            '1' as dcode,
            '현금입금' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.cashamt,0) else 0 end) as ilban, --일반 진료수입
            0 as sel, --선택진료 수입
            sum(case when left(pattype,1) = '1' then isnull(a.cashamt,0) else 0 end) as bohum, --보험 진료수입
            sum(case when left(pattype,1) = '2' then isnull(a.cashamt,0) else 0 end) as boho, --보호 진료수입
            sum(case when left(pattype,1) = '4' then isnull(a.cashamt,0) else 0 end) as jabo, --자보 진료수입
            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.cashamt,0) else 0 end) as etc --자보 진료수입
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        and a.patsec = 'O'
        and a.changecd <> '4'
        and left(a.patno,1) <> 'S'
  and a.patno like @patno

    insert into #temp_out_med_profit
        select -- 개인미수..
            '1' as gcode,
            '5' as mcode,
            '수입' as mname,
            '2' as dcode,
            '현금미입금' as dname,
 sum(case when substring(a.pattype,1,1) = '5' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as ilban,
            sum(isnull(spcmisuamt,0) + isnull(spcmmisuamt,0)) as sunteck,
            sum(case when substring(a.pattype,1,1) = '1' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as bohum,
            sum(case when substring(a.pattype,1,1) = '2' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as boho,
            sum(case when substring(a.pattype,1,1) = '4' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as jabo,
            sum(case when substring(a.pattype,1,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acuncmst a
      where a.misuamt > a.rcpamt
     and isnull(rtrim(a.rejtyn),'N') = 'N'
        and a.owflag = 'O'
        and a.meddate >= @fromdate
        and a.meddate < @todate
        and a.patno like @patno

    insert into #temp_out_med_profit
        select -- 계약처 미수
  '1' as gcode,
            '5' as mcode,
            '수입' as mname,
            '2' as dcode,
            '현금미입금' as dname,
            sum(case when substring(a.pattype,1,1) = '5' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) asilban,
            sum(isnull(spcmisuamt,0) + isnull(spcmmisuamt,0)) as sunteck,
            sum(case when substring(a.pattype,1,1) = '1' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as bohum,
            sum(case when substring(a.pattype,1,1) = '2' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as boho,
            sum(case when substring(a.pattype,1,1) = '4' then isnull(a.misuamt,0) - isnull(a.rcpamt,0) else 0 end) as jabo,
            sum(case when substring(a.pattype,1,1)in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acungmst a
      where a.misuamt > a.rcpamt
        and isnull(rtrim(a.rejtyn),'N') = 'N'
        and a.owflag = 'O'
        and a.meddate >= @fromdate
        and a.meddate < @todate
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as gcode,
            '5' as mcode,
            '수입' as mname,
            '3' as dcode,
            '카드발생' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as ilban,
            0 as sel,
            sum(case when left(pattype,1) = '1' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as bohum,
            sum(case when left(pattype,1) = '2' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as boho,
            sum(case when left(pattype,1) = '4' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as jabo,
          sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= @fromdate
        and a.rcpdate < @todate
        and a.patsec = 'O'
--         and a.changecd <> '4'
--         and left(a.patno,1) <> 'S'
--         and a.patno like @patno

    select
           gcode,
           mcode,
           mname,
           dcode,
           dname,
           sum(isnull(ilban,0)) as ilban,
           sum(isnull(sel,0)) as sel,
           sum(isnull(bohum,0)) as bohum,
           sum(isnull(boho,0)) as boho,
           sum(isnull(jabo,0)) as jabo,
           sum(isnull(etc,0)) as etc,
           0 sanjae,
  0 etchakgu,
           0 etcpat,
           sum(isnull(ilban,0)
             + isnull(sel,0)
             + isnull(bohum,0)
             + isnull(boho,0)
             + isnull(jabo,0)
             + isnull(etc,0)) as total

      from #temp_out_med_profit
     group by gcode, mcode, mname, dcode, dname
     order by mcode, dcode

    drop table #temp_out_med_profit
end

