/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_spxexamt_cnv4                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 21 2006  6:28PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_spxexamt_cnv4                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_spxexamt_cnv4')
begin
    DROP procedure tmp_spxexamt_cnv4
end
go
CREATE PROCEDURE    tmp_spxexamt_cnv4

AS

BEGIN

declare     @patno              varchar(8),
            @orddate            datetime,
            @ordseqno           numeric(9,  0),
            @admdate            datetime,
            @meddept            varchar(3),
            @patsect            varchar(1),
            @examcode           varchar(10),
            @grpseqno           numeric(9,  0),
            @grpcode            varchar(10),
            @pathno             varchar(20),
            @pathno1            varchar(20),
            @serial             numeric(5,  0),
            @orddr              varchar(20),
            @spccode            varchar(20),
            @acptdate           datetime,
            @acptid            varchar(7),
            @jinstat            varchar(1),
            @ord2yn             varchar(20),
            @freezeyn           varchar(1),
            @ordersrc           varchar(1),
            @blocknum           numeric(22, 0),
            @celblkyn           varchar(1),
            @slidenum           numeric(22, 0),
            @photoyn            varchar(1),
            @saveyn             varchar(1),
            @remark             varchar(3000),
            @workdate         datetime,
            @result             varchar(3000),
            @editid             varchar(7),
            @editdate           datetime,
            @setcode            varchar(10),
            @addyn              varchar(1),
    @instat             varchar(1),
            @cnt                numeric(5),
            @a                  varchar(10)

BEGIN TRANSACTION

select @cnt = 0

declare sel_cur cursor for

  select  distinct
          b.jcjrno,               -- patno   환자번호
          f.orddate,              -- orddate
          f.ordseqno,             -- ordseqno
          f.meddate_2,            -- admdate
          f.meddept,              -- meddept
          case f.iogu   when '1' then 'O' when '2'then 'I' else '' end,  -- patsect
--          f.sugacode,             -- examcode
          b.jcchcd,               -- examcode
          b.jcseqn + 500,         -- grpseqno
          '',                     -- grpcode
          str_replace(str_replace(str_replace(b.jcsmno,'-',null),'%',null),']',null),  -- pathno
          '',                     -- 병리번호1  pathno1
          f.ordseqno,             -- serial
          a.jjdtcd,               -- orddr 방사선진단지정의  13
          '',             -- spccode 검체코드
          b.jcjbdt,               -- acptdate     (검체)접수일자
          '',                     -- acptid       접수자 id
          'C',                    -- 진료지원STATUS.A:예약，B:접수，C:실시，E:판독
'',                     -- ord2yn
          '',                     -- 동결여부 freezeyn
          case a.jjjbgu when '1' then 'O' when '2' then 'I' else '' end,  -- 처방발생원(외래:O/병동:I，응급:E)   ordersrc  -- 사용하지 않음
          0,           -- blocknum
          '',                     -- celblkyn
          0,                      -- SlideNo. slidenum
          '',                     -- 사진여부 photoyn
          '',                     -- 보관여부 saveyn
          '',               -- 특기사항 remark
          '',                     -- 작업일시 workdate
          '',                     -- 구강병리검사결과 result
          'x',                    -- 수정자ID editid
          getdate(),              -- 수정일시 editdate
          '',                     -- setcode
          '',                     -- addyn
          ''                      -- instat

-- select *
  from    opy.dbo.jjubsuw a,      -- 접수
          opy.dbo.jchbamw b,      -- 검사내역
   opy.dbo.jresulw c,      -- 보고자
          opy.dbo.jsogenw d,      -- 소견자료
          temp_order3     f
  where   b.jcjbdt  >= '1997-01-01'
  and     b.jcjbdt  <= '2006-12-31'
  and     f.wojrno  *= a.jjjrno
  and     f.meddept *= a.jjdpcd
 and     f.orddate *= a.jjjbdt
  and     b.jcjbdt  *= a.jjgcdt
  and     f.wojrno   = b.jcjrno
  and     f.meddept  = b.jcdpcd
--  and     f.woslip   = b.jcslip
--  and     case when f.jjjbdt is null then  f.orddate else f.jjgcdt end = b.jcjbdt
--and     case when f.jjgcdt is null then  b.jcjbdt else f.jjgcdt end =  b.jcjbdt
--  and     case when f.sugacode like '%G' then b.jcchcd else f.sugacode end = b.jcchcd
--  and     b.jcsmno  *= a.jjsmno xx
  and     b.jcsmno  *= c.jrsmno
  and     b.jcsmno  *= d.jssmno
  and     b.jcjrno  *= d.jsjrno
  and     b.jcsmno not in ('','01-1','02-1','05-1','1','1111','890505','980506','IH01--216','IH01--264',
                           '1.1','2','3','999999','IH01--123','IH01--245','XXXXXX')
  and     b.jcjbdt not in ('2000-00-05')
  AND   b.jcsmno = 'S06-150'
  and f.ordseqno = 9

-- and f.orddate = '2001-02-27'

--  and     left(b.jcsmno,2) <> 'IH'
--  and     f.wojrno = '00265482'
-- exec tmp_spxexamt_cnv4

--select  * from opy.dbo.jchbamwwhere jcjrno = '00324782' order by 1
--select  * from temp_order3 where wojrno = '00265482' order by 5
--select  * from opa.dbo.worderw  where wojrno = '00394017' and wopart = 'JO' and wostat = 'A'
--select  * from ipa.dbo.iorderw  where iojrno = '00394017' and iopart = 'JO' and iostat = 'A'
/*

select  * from temp_order3 where wojrno = '00520099' order by 5

select  * from opy.dbo.jjubsuw  where jjsmno = 'S06-150'

select  * from opy.dbo.jchbamw  where jcsmno = 'S06-150'

select  * from opy.dbo.jchbamw  where jcjrno = '00316011'

select  * from opy.dbo.jresulw  where jrsmno = 'S06-150'

select  * from opy.dbo.jsogenw  where jssmno = 'S06-150'

select * from spxexamt
where patno = '00440176'

select * from spxexamt
where pathno = 'S01128'

delete from spxexamt
where pathno = 'S01128'
and ordseqno <> 8


update spxexamt
set acptdate = '1999-01-11'
where pathno = 'S990011'



select  distinct jcsmno from opy.dbo.jchbamw order by 1

select pathno from spxworkt
order by 1

select * from spxworkt
where pathno = 'S980613'

*/



open sel_cur

print 'start'

fetch sel_cur into
            @patno,     @orddate,   @ordseqno,  @admdate,
            @meddept,   @patsect,   @examcode,  @grpseqno,
            @grpcode,   @pathno,    @pathno1,   @serial,
            @orddr,     @spccode,   @acptdate,  @acptid,
            @jinstat,   @ord2yn,    @freezeyn,  @ordersrc,
            @blocknum,  @celblkyn,  @slidenum,  @photoyn,
            @saveyn,    @remark,    @workdate,  @result,
            @editid,    @editdate,  @setcode,   @addyn,
            @instat

WHILE @@sqlstatus = 0
    begin
            if not exists  (select * from spxexamt
                            where patno    = @patno
             and   orddate  = @orddate
                            and   ordseqno = @ordseqno
                            and   admdate  = @admdate
                            and   meddept  = @meddept
                            and   patsect  = @patsect
                            and   examcode = @examcode)
                   --         and   grpseqno = @grpseqno)
            begin
                insert into spxexamt
                    (patno,     orddate,   ordseqno,  admdate,
        meddept,   patsect,   examcode,  grpseqno,
                    grpcode,   pathno,    pathno1,   serial,
                    orddr,     spccode,   acptdate,  acptid,
                    jinstat,   ord2yn,    freezeyn,  ordersrc,
     blocknum,  celblkyn,  slidenum,  photoyn,
                    saveyn,    remark,    workdate,  result,
                    editid,    editdate,  setcode,   addyn,
                    instat)
                values(@patno,     @orddate,   @ordseqno,  @admdate,
                    @meddept,   @patsect,   @examcode,  @grpseqno,
                    @grpcode,   @pathno,    @pathno1,   @serial,
                    @orddr,     @spccode,   case when @acptdate = '' then null else @acptdate end,  @acptid,
                    @jinstat,   @ord2yn,    @freezeyn,  @ordersrc,
                    @blocknum,  @celblkyn,  @slidenum,  @photoyn,
                    @saveyn,    @remark,    case when @workdate = '' then null else @workdate end,  @result,
              @editid,    @editdate,  @setcode,   @addyn,
                    @instat)

                select @cnt = @cnt + 1
                select @a = str(@cnt)
                print  @a
            end

            IF @@ERROR <> 0
     begin
                 print ' TABLE(spxexamt) insert error! '
                 CLOSE sel_cur
                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end

        fetch sel_cur into
            @patno,     @orddate,   @ordseqno,  @admdate,
            @meddept,   @patsect,   @examcode,  @grpseqno,
            @grpcode,   @pathno,    @pathno1,   @serial,
            @orddr,     @spccode,   @acptdate,  @acptid,
            @jinstat,   @ord2yn,    @freezeyn,  @ordersrc,
            @blocknum,  @celblkyn,  @slidenum,  @photoyn,
            @saveyn,    @remark,    @workdate,  @result,
            @editid,    @editdate,  @setcode,   @addyn,
            @instat

    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'

END




/*

select distinct jcsmno
from opy.dbo.jchbamw
where jcjbdt >= '1997-01-01'
and jcjbdt <= '2005-05-31'
order by 1

SELECT * from mdiexamt
where orddate <= '2005-05-31'

select  * from #temp_order where wojrno = '00385959'
select  * from opa.dbo.worderw  where wojrno = '00385959' and wopart = 'JO' and wostat = 'A'
select  * from ipa.dbo.iorderw  where iojrno = '00385959' and iopart = 'JO' and iostat = 'A'
select  * from opy.dbo.jjubsuw  where jjsmno = 'P00-1'
select  * from opy.dbo.jchbamw  where jcsmno = 'P00-1'
select  * from opy.dbo.jresulw  where jrsmno = 'P00-1'
select  * from opy.dbo.jsogenw  where jssmno = 'P00-1'
select  * from opy.dbo.mygumsa  where mymyno = 'P00-1'


select  * from temp_order2 where wojrno = '00265482'
select  * from opa.dbo.worderw  where wojrno = '00265482' and wopart = 'JO' and wostat = 'A'
select  * from ipa.dbo.iorderw  where iojrno = '00265482' and iopart = 'JO' and iostat = 'A'
select  * from opy.dbo.jjubsuw  where jjsmno = 'S03-255'
select  * from opy.dbo.jchbamw  where jcsmno = 'S03-255'
select  * from opy.dbo.jresulw  where jrsmno = 'S03-255'
select  * from opy.dbo.jsogenw  where jssmno = 'S03-255'
select  * from opy.dbo.mygumsa  where mymyno = 'S03-255'


select  * from opy.dbo.jchbamw  where jcjrno = '00417910' and left(jcsmno,2) <> 'IH'order by 1




select * from spxexamt
where orddate >= '2006-01-01'
and pathno like 'IH%'


select * from slxitemt
where examcode like 'L68%'




select  distinct jjsmno from opy.dbo.jjubsuw  order by 1
select  distinct jcsmno from opy.dbo.jchbamw  order by 1
select  distinct jrsmno from opy.dbo.jresulw  order by 1
select  distinct jssmno from opy.dbo.jsogenw  order by 1
select  distinct mymyno,mysmno from opy.dbo.mygumsa  order by 1

select  * from opy.dbo.jsogenw  where jsjrno = '00466270'
select  * from opy.dbo.mygumsa  where myjrno = '00466270'
select  * from spxexamt  where patno  = '00466270'


select convert(varchar(7),jjjbdt,112),count(*) from opy.dbo.jjubsuw
group by convert(varchar(7),jjjbdt,112)
order by 1

*/

/*

drop table temp_order
delete temp_order

set rowcount 0

select * from temp_order
select * from temp_order2

alter table



    create table temp_order2 (
                iogu        varchar(1),
                wojrno      varchar(10),
                meddate_2   datetime,
                meddept     varchar(5),
      orddate     datetime,
                ordseqno    numeric(5),
                sugacode    varchar(15),
                woslip      varchar(5)
                )

--ALTER TABLE dbo.temp_order2 ADD PRIMARY KEY ()
--GO
        insert into temp_order2
            select  '1',
                    wojrno,
                    meddate_2,
                    meddept,
                    orddate,
                    ordseqno,
                    sugacode,
                    woslip
 from    temp_order



        insert  into temp_order2

                select   distinct '1', a.wojrno, d.meddate_2, c.meddept, c.orddate, c.ordseqno, c.sugacode, a.woslip
                from      opa.dbo.worderw a,
                          mdoexamt        c,
                          apoejubt_key    d
                where a.wojbdt >= '2005-01-01'
                and a.wojbdt   <= '2006-12-31'
                and a.wostat   = 'A'
                and a.wopart   = 'JO'
--              and a.wosnap = 'Y'
                and c.patno    = d.patno
                and c.meddate  = d.meddate_2
                and c.patno    = a.wojrno
                and d.meddate  = convert(char(30),dateadd(mi,convert(int,a.wodpcd),a.wojbdt),109)
        and c.meddept  = a.wodpcd
                and c.orddate  = a.wochdt
                and c.ordseqno = a.woseqn
                and c.ordsite  = a.wodpcd
--                and c.sugacode = a.wosucd
--                and a.wojrno = '00390548'


select * from opa.dbo.worderw
where wojrno = '00489706'
and wopart = 'JO'

select * from mdoexamt
where patno = '00489706'

select * from apoejubt_key
where patno = '00489706'



        insert  into temp_order3
                select  distinct
                        '2',
                        iojrno,
                        admdate,
                        meddept,
                        orddate,
                        ordseqno,
                        sugacode,
           ioslip
                from    ipa.dbo.iorderw a,
                        mdiexamt    c
                where a.iochdt  >= '2005-10-01'
                and a.iochdt  <= '2005-12-31'
                and a.iopart in ('JO')
                and a.iostat in ('A')
                and a.iodcgu   <> 'Y'
                and c.patno    = a.iojrno
                and c.admdate  = a.ioiwdt
                and c.meddept  = a.iodpcd
                and c.orddate  = a.iochdt
                and c.ordseqno = a.iochno
--              and c.sugacode = a.iochcd
                and c.meddept  = a.iodpcd
                and a.iojrno = '00530836'


-- 7757 Row(s) affected
select * from opa.dbo.worderw
where wojrno = '00361828'
and wopart = 'JO'

select * from ipa.dbo.iorderw
where iojrno = '00361828'
and iopart = 'JO'

select * from mdiexamt
where patno = '00361828'
and sugagrp = 'BP1'


select * from mdiexamt
where patno = '00361828'
and sugagrp = 'BP1'


select distinct orddate from mdiexamt
where sugagrp = 'BP1'
order by 1



select * from temp_order2
where iogu = '2'

delete from temp_order2
where iogu = '2'



set rowcount 0

select * from ipa.dbo.iorderw



select  * from mdoexamt         where patno  ='00398759'
select  * from opa.dbo.worderw  where wojrno = '00398759' and wopart = 'JO' and wostat = 'A'
select  * from ipa.dbo.iorderw  where iojrno = '00398759' and iopart = 'JO' and iostat = 'A'
select  * from apoejubt_key     where patno  = '00398759'
4820 Row(s) affected



set rowcount 0
select * from mdoexamt

select * from opa.dbo.worderw
where wochdt >= '2005-06-01'



                select  distinct '2',patno, admdate, meddept, orddate, ordseqno,sugacode --, jjjbdt, jjjrno, jjdpcd, jjseno,jjgcdt
                from    ipa.dbo.iorderw a,
                        mdiexamt    c
                where a.iochdt  >= '1997-04-01'
                and a.iochdt  <= '2997-12-31'
                and a.iopart in ('JO')
                and a.iostat in ('A')
                and a.iodcgu   = 'N'
                and c.patno    = a.iojrno
                and c.admdate  = a.ioiwdt
                and c.meddept  = a.iodpcd
                and c.orddate  = a.iochdt
                and c.ordseqno = a.iochno
                and c.sugacode = a.iochcd
                and c.meddept  = a.iodpcd
                and a.iojrno = '00506477'

select  * from ipa.dbo.iorderw  where iojrno = '00506477' and iopart = 'JO' and iostat = 'A'
select  * from mdiexamt  where patno = '00506477'


*/


