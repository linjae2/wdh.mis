drop procedure sp_out_med_profit
go
create procedure sp_out_med_profit(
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
            '0' as mcode,
            '¿Ü·¡¼öÀÍ' as mname,
            '1' as dcode,
            '¿Ü·¡' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as ilban, --ÀÏ¹Ý Áø·á¼öÀÔ
            sum(isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) as sel, --¼±ÅÃÁø·á ¼öÀÔ
            sum(case when left(pattype,1) = '1' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as bohum, --º¸Çè Áø·á¼öÀÔ
            sum(case when left(pattype,1) = '2' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as boho, --º¸È£ Áø·á¼öÀÔ
            sum(case when left(pattype,1) = '4' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as jabo, --ÀÚº¸ Áø·á¼öÀÔ
            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as etc --ÀÚº¸ Áø·á¼öÀÔ
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and a.patsec = 'O'
        and a.changecd <> '4'
        and left(a.patno,1) <> 'S'
        and a.patno like @patno

    set @errmsg = ' ¿Ü·¡¼öÀÍ / ¿Ü·¡ '
    print @errmsg

    insert into #temp_out_med_profit
        select
            '0' as mcode,
            '¿Ü·¡¼öÀÍ' as mname,
            '2' as dcode,
            'ÀÀ±Þ½Ç' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as ilban, --ÀÏ¹Ý Áø·á¼öÀÔ
            sum(isnull(a.spcamt,0) - isnull(a.spcmisuamt,0)) as sel, --¼±ÅÃÁø·á ¼öÀÔ
            sum(case when left(pattype,1) = '1' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as bohum, --º¸Çè Áø·á¼öÀÔ
            sum(case when left(pattype,1) = '2' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as boho, --º¸È£ Áø·á¼öÀÔ
            sum(case when left(pattype,1) = '4' then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as jabo, --ÀÚº¸ Áø·á¼öÀÔ
            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0 end) as etc --ÀÚº¸ Áø·á¼öÀÔ
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and a.patsec = 'E'
        and a.changecd <> '4'
        and left(a.patno,1) <> 'S'
        and a.patno like @patno
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
    insert into #temp_out_med_profit
        select
            '1' as mcode,
            '±âÅ¸¼öÀÍ' as mname,
            '1' as dcode,
            '¼öÅ¹°Ë»ç' as dname,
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
        and m.accucd <> '31' -- Á¦Áõ¸í·á
        and m.ordersrc = 'O'
        and m.rcpdate >= convert(datetime, @fromdate)
        and m.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and m.patno like @patno

    insert into #temp_out_med_profit
        select
            '1' as mcode,
            '±âÅ¸¼öÀÍ' as mname,
            '2' as dcode,
            'Á¦Áõ¸í·á' as dname,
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
        and m.accucd = '31' -- Á¦Áõ¸í·á
        and m.ordersrc = 'O'
        and m.rcpdate >= convert(datetime, @fromdate)
        and m.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and m.patno like @patno

    -- ±âÅ¸¼öÀÍ, ¼öÅ¹°Ë»çÀÇ ±Ý¾×À» ¿Ü·¡¼öÀÍ ¿Ü·¡ ±Ý¾×¿¡¼­ »©ÁÖ±âÀ§ÇØ¼­..
    insert into #temp_out_med_profit
        select
            '0' as mcode,
            '¿Ü·¡¼öÀÍ' as mname,
            '1' as dcode,
            '¿Ü·¡' as dname,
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
        and m.accucd <> '31' -- Á¦Áõ¸í·á
        and m.ordersrc = 'O'
        and m.rcpdate >= convert(datetime, @fromdate)
        and m.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and m.patno like @patno

    -- ±âÅ¸¼öÀÍ Á¦Áõ¸í·á¸¦ ¿Ü·¡¼öÀÍ ¿Ü·¡ ±Ý¾×¿¡¼­ »©ÁÖ±â À§ÇØ¼­...
    insert into #temp_out_med_profit
        select
            '0' as mcode,
            '¿Ü·¡¼öÀÍ' as mname,
            '1' as dcode,
            '¿Ü·¡' as dname,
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
        and m.accucd = '31' -- Á¦Áõ¸í·á
        and m.ordersrc = 'O'
        and m.rcpdate >= convert(datetime, @fromdate)
        and m.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and m.patno like @patno
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------

    insert into #temp_out_med_profit
        select
            '2' as mcode,
            '¹Ì¼ö±Ý' as mname,
            '1' as dcode,
            '°³ÀÎ¹Ì¼ö±Ý' as dname,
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
        and a.meddate >= convert(datetime, @fromdate)
        and a.meddate < dateadd(day, 1, convert(datetime, @todate))
        and a.patno like @patno

    insert into #temp_out_med_profit
        select -- °è¾àÃ³ ¹Ì¼ö
            '2' as mcode,
            '¹Ì¼ö±Ý' as mname,
            '2' as dcode,
            '°è¾àÃ³¹Ì¼ö±Ý' as dname,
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
        and a.meddate >= convert(datetime, @fromdate)
        and a.meddate < dateadd(day, 1, convert(datetime, @todate))
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '1' as dcode,
            'º»¿ø' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('01','02')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '2' as dcode,
            '¼­¿ï´ëº´¿ø' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('08')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '3' as dcode,
            'ºÐ´ç¼­¿ï´ëº´¿ø' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('AA','BB')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '4' as dcode,
            'º¸¶ó¸Åº´¿ø' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('CC','DD')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '5' as dcode,
            '°­³²°ÇÁø¼¾ÅÍ' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('HH','II')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '6' as dcode,
            '¼­¿ï´ë±³Á÷¿ø' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('03','04')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '7' as dcode,
            '¸í¿¹±³¼ö' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode in ('GG')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '3' as mcode,
            '°¨¸é' as mname,
            '8' as dcode,
            '±âÅ¸' as dname,
            sum(case left(a.pattype,1) when '5' then isnull(a.dcamt,0) else 0 end) as ilban,
            sum(isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) as sel,
            sum(case left(a.pattype,1) when '1' then isnull(a.dcamt,0) else 0 end) as bohum,
            sum(case left(a.pattype,1) when '2' then isnull(a.dcamt,0) else 0 end) as boho,
            sum(case left(a.pattype,1) when '4' then isnull(a.dcamt,0) else 0 end) as jabo,
            sum(case when left(a.pattype,1) in ('5','1','2','4') then 0 else isnull(a.misuamt,0) - isnull(a.rcpamt,0) end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        --  and a.patsec = 'O'
        --  and a.changecd <> '4'
        --  and left(a.patno,1) <> 'S'
        --  and rtrim(dccode) is not null
        and a.dccode not in ('01','02','03','04','08','AA','BB','CC','DD','GG','HH','II')
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '4' as mcode,
            'º¸Áõ±Ý' as mname,
            '0' as dcode,
            '¼öÀÔ' as dname,
            0 as ilban,
            0 as sel,
            0 as bohum,
            0 as boho,
            0 as jabo,
            0 as etc

    insert into #temp_out_med_profit
        select
            '4' as mcode,
            'º¸Áõ±Ý' as mname,
            '1' as dcode,
            'È¯ºÒ' as dname,
            0 as ilban,
            0 as sel,
            0 as bohum,
            0 as boho,
            0 as jabo,
            0 as etc

    insert into #temp_out_med_profit
        select
            '5' as mcode,
            '¼öÀÔ' as mname,
            '1' as dcode,
            'Çö±ÝÀÔ±Ý' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.cashamt,0) else 0 end) as ilban, --ÀÏ¹Ý Áø·á¼öÀÔ
            0 as sel, --¼±ÅÃÁø·á ¼öÀÔ
            sum(case when left(pattype,1) = '1' then isnull(a.cashamt,0) else 0 end) as bohum, --º¸Çè Áø·á¼öÀÔ
            sum(case when left(pattype,1) = '2' then isnull(a.cashamt,0) else 0 end) as boho, --º¸È£ Áø·á¼öÀÔ
            sum(case when left(pattype,1) = '4' then isnull(a.cashamt,0) else 0 end) as jabo, --ÀÚº¸ Áø·á¼öÀÔ
            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.cashamt,0) else 0 end) as etc --ÀÚº¸ Áø·á¼öÀÔ
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and a.patsec = 'O'
        and a.changecd <> '4'
        and left(a.patno,1) <> 'S'
        and a.patno like @patno


/*
    insert into #temp_out_med_profit
        select
            '5' as mcode,
            '¼öÀÔ' as mname,
            '2' as dcode,
            'Çö±Ý¹ÌÀÔ±Ý' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.misuamt,0) else 0 end) as ilban,
            0 as sel,
            sum(case when left(pattype,1) = '1' then isnull(a.misuamt,0) else 0 end) as bohum,
            sum(case when left(pattype,1) = '2' then isnull(a.misuamt,0) else 0 end) as boho,
            sum(case when left(pattype,1) = '4' then isnull(a.misuamt,0) else 0 end) as jabo,
            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.misuamt,0) else 0 end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and a.patsec = 'O'
        and a.changecd <> '4'
        and left(a.patno,1) <> 'S'
        and a.patno like @patno
*/

    insert into #temp_out_med_profit
        select -- °³ÀÎ¹Ì¼öÌ
            '5' as mcode,
            '¼öÀÔ' as mname,
            '2' as dcode,
            'Çö±Ý¹ÌÀÔ±Ý' as dname,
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
        and a.meddate >= convert(datetime, @fromdate)
        and a.meddate < dateadd(day, 1, convert(datetime, @todate))
        and a.patno like @patno

    insert into #temp_out_med_profit
        select -- °è¾àÃ³ ¹Ì¼ö
            '5' as mcode,
            '¼öÀÔ' as mname,
            '2' as dcode,
            'Çö±Ý¹ÌÀÔ±Ý' as dname,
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
        and a.meddate >= convert(datetime, @fromdate)
        and a.meddate < dateadd(day, 1, convert(datetime, @todate))
        and a.patno like @patno

    insert into #temp_out_med_profit
        select
            '5' as mcode,
            '¼öÀÔ' as mname,
            '3' as dcode,
            'Ä«µå¹ß»ý' as dname,
            sum(case when left(a.pattype,1) = '5' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as ilban,
            0 as sel,
            sum(case when left(pattype,1) = '1' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as bohum,
            sum(case when left(pattype,1) = '2' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as boho,
            sum(case when left(pattype,1) = '4' then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as jabo,
            sum(case when left(pattype,1) not in ('1','2','4','5') then isnull(a.cardamt1,0)+isnull(a.cardamt2,0) else 0 end) as etc
       from acoepayt a
      where 1=1
        and a.rcpdate >= convert(datetime, @fromdate)
        and a.rcpdate < dateadd(day, 1, convert(datetime, @todate))
        and a.patsec = 'O'
        and a.changecd <> '4'
        and left(a.patno,1) <> 'S'
        and a.patno like @patno

    select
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
     group by mcode, mname, dcode, dname
     order by mcode, dcode

    drop table #temp_out_med_profit
end
go

sp_out_med_profit '2006-02-01', null--, '00535601'
go



