/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_asedbchk                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006  2:57PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_asedbchk                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_asedbchk')
begin
    DROP procedure sp_asedbchk
end
goCREATE PROCEDURE sp_asedbchk
 
AS
 
 
 
DECLARE @d_name varchar(20)
 
DECLARE @d_size varchar(20)
 
DECLARE @d_dt varchar(14)
 
DECLARE @d_id int
 
DECLARE @dec_size decimal
 
 
 
SET NOCOUNT ON
 
 
 
select @d_name = NULL
 
select @d_size = NULL
 
select @d_dt = NULL
 
select @d_id = 0
 
 
 
create table #db_sized
 
(
 
name varchar(20) null,
 
size varchar(20) null,
 
usage varchar(20) null,
 
created varchar(14) null,
 
free varchar(20) null
 
)
 
 
 
declare get_dbname cursor FOR
 
select d.name as d_name,
 
str(u.size / 256, 10, 1) + " MB" as d_size,
 
d.dbid as d_id,
 
convert(char(14), d.crdate, 107) as d_dt
 
from master.dbo.sysdatabases d,
 
(select dbid, sum(size) as size from master.dbo.sysusages
 
group by dbid) u

where d.dbid = u.dbid
 
order by name
 
for read only
 
 
 
open get_dbname
 
 
 
FETCH get_dbname into @d_name, @d_size, @d_id, @d_dt
 
 
 
while @@sqlstatus = 0
 
begin
 
 
 
if @@sqlstatus = 1
 
begin
 
close get_dbname
 
deallocate cursor get_dbname
 
return
 
end
 
 
 
-- insert Database Name
 
insert into #db_sized
 
(name, size, usage, created, free)
 
values
 
(@d_name, @d_size, ' ', @d_dt, ' ')
 
 
 
 
 
-- insert segment Name & disk Usage
 
insert into #db_sized
 
select ' - '+ v.name,
 
str(u.size / 256, 10, 1) + " MB",
 
convert(char(20), m.description) ,
 
convert(char(19), u.crdate, 100) ,
 
case
 
when u.segmap = 4 then "not applicable"
 
else
 
str((curunreservedpgs(d.dbid, u.lstart,u.unreservedpgs) * 4), 16)

end
 
from master.dbo.sysdatabases d,
 
(select dbid, segmap, lstart, size, vstart,
 
unreservedpgs, crdate
 
from master.dbo.sysusages
 
where dbid = @d_id) u,
 
master.dbo.sysdevices v,
 
master.dbo.spt_values b,
 
master.dbo.sysmessages m
 
where d.dbid = u.dbid
 
and vstart between v.low and v.high
 
and v.status & 2 = 2
 
and d.name = @d_name
 
and b.type = "S"
 
and u.segmap & 7 = b.number
 
and b.msgnum = m.error
 
and isnull(m.langid, 0) = 0
 
 
 
select @dec_size = sum(convert(decimal(10), free))
 
from #db_sized
 
where usage like 'data%'
 
 
 
insert into #db_sized
 
(name, size, usage, created, free)
 
values
 
(' ▶ Free Byte Sum :', ' ', ' ', ' ', convert(char(20),@dec_size))
 
 
 
 
 
FETCH get_dbname into @d_name,@d_size, @d_id, @d_dt
 
 
 
end
 
 
 
close get_dbname
 
deallocate cursor get_dbname
 
 
 
select "Device Name" = name,
 
"Size" = size,
 
"Usage" = usage,
 
"Create Date" = created,
 
"Free Size" = free
 
from #db_sized
 
 
 
drop table #db_sized
 

