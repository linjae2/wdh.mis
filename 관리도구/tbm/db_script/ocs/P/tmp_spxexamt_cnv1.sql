/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_spxexamt_cnv1                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr  5 2006 10:39AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_spxexamt_cnv1                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_spxexamt_cnv1')
begin
    DROP procedure tmp_spxexamt_cnv1
end
go
CREATE PROCEDURE    tmp_spxexamt_cnv1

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
    @instat             varchar(1)

BEGIN TRANSACTION

declare sel_cur cursor for

  select distinct a.jjjrno,      -- patno   환자번호    pk
        f.orddate,      -- orddate                      pk
        b.jcseno,        --           pk
        f.meddate_2,    -- admdate                      pk
        f.meddept,      -- meddept                      pk
        'O',            -- patsect                      pk
        e.mygucd,       -- examcode                     pk
        e.myseqn,       -- grpseqno                     pk
        '',             -- grpcode
--        str_replace(a.jjsmno,'-',null),   -- pathno
        str_replace(b.jcsmno,'-',null),   -- pathno
--        str_replace(a.jjsmno,'-',null),   -- PATHNO1
        '',             -- 병리번호1    pathno1
        0,              -- serial
        a.jjdtcd,       -- orddr 방사선진단지정의
        str_replace(a.jjsmno,'-',null),   -- spccode 검체코드
        a.jjgcdt,       -- acptdate     (검체)접수일자
        '',             -- acptid       접수자 id
        'E',            -- 진료지원STATUS.A:예약，B:접수，C:실시，E:판독
        '',             -- ord2yn
        '',             -- 동결여부 freezeyn
        case a.jjjbgu when '1' then 'O'
                  when '2' then 'I'
                      else          '' end,  -- 처방발생원(외래:O/병동:I，응급:E)   ordersrc  ---- 사용하지 않음
        0,              -- blocknum
        '',             -- celblkyn
        0,              -- SlideNo. slidenum
        '',             -- 사진여부 photoyn
        '',             -- 보관여부 saveyn
        '',             -- 특기사항 remark
        '',             -- 작업일시 workdate
        convert(varchar(100),e.myrult),       -- 구강병리검사결과 result
        'x',            -- 수정자ID editid
        getdate(),      -- 수정일시 editdate
        '',             -- setcode
        '',             -- addyn
        ''              -- instat
  from  opy.dbo.jjubsuw a,  -- 접수
        opy.dbo.jchbamw b,  -- 검사내역
        opy.dbo.jresulw c,  -- 보고자
        opy.dbo.jsogenw d,  -- 소견자료
        opy.dbo.mygumsa e,  -- 면역검사
        ( select    c.patno,  d.meddate_2, c.meddept, c.orddate, -- c.ordseqno, c.sugacode,
           b.jjjbdt, b.jjjrno,    b.jjdpcd,  b.jjseno,  b.jjgcdt
          from      opa.dbo.worderw  a,
                    opy.dbo.jjubsuw  b,
                    mdoexamt         c,
                    apoejubt_key     d
          where a.wochdt>= '2005-06-01'
          and a.wochdt    <= '2006-03-18'
          and a.wopart in ('JO')
          and a.wostat in ('A')
          and a.wosnap in ('Y')
          and a.wojrno   = b.jjjrno
          and a.wodpcd   = b.jjdpcd
          and a.wojbdt   = b.jjjbdt
          and a.wojbno   = b.jjseno
          and b.jjjbgu   = '1' -- 외래
          and c.patno    = d.patno
          and c.meddate  = d.meddate_2
          and c.patno    = a.wojrno
          and d.meddate  = convert(char(30),dateadd(mi,convert(int,a.wodpcd),a.wojbdt),109)
          and c.meddept  = a.wodpcd
          and c.orddate  = a.wochdt
          and c.ordseqno = a.woseqn
          and c.ordsite  = a.wodpcd
          and c.sugacode = a.wosucd
          and a.wojrno = '00533136'
          group by  c.patno,  d.meddate_2, c.meddept, c.orddate,
                    b.jjjbdt, b.jjjrno,    b.jjdpcd,  b.jjseno,  b.jjgcdt ) f
  where   a.jjgcdt = b.jcjbdt
  and     a.jjjrno = b.jcjrno
  and     a.jjdpcd = b.jcdpcd
  and    a.jjseno = b.jcseno
  and     a.jjjbdt >= '2005-06-01'
  and     a.jjjbdt <= '2006-03-18'
  and     a.jjsmno <> ''
  and     a.jjsmno *= c.jrsmno
  and     a.jjsmno *= d.jssmno
  and     a.jjjrno *= e.myjrno
  and     b.jcsmno *= e.mymyno
  and     b.jcchcd *= e.mygucd
  and     a.jjjbgu = '1'    -- 외래
  and     b.jcjbdt = f.jjgcdt
  and     b.jcjrno = f.jjjrno
  and     b.jcdpcd = f.jjdpcd
  and     b.jcseno = f.jjseno
  and     a.jjjbdt = f.jjjbdt
  and    (b.jcsmno <> 'S05-152'
and     b.jcjbdt <> '2005-02-15')
  and   a.jjjrno = '00533136'
  and   a.jjsmno = 'IH06-42'


/*
SELECT * from opa.dbo.worderw where wojrno = '00533136'
SELECT * from opy.dbo.jjubsuw where jjsmno = 'IH06-42'
SELECT * from opy.dbo.jchbamw where jcsmno = 'IH06-42'
SELECT * from opy.dbo.jresulw where jrsmno = 'IH06-42' -- x
SELECT * from opy.dbo.jsogenw where jssmno = 'IH06-42' -- x
SELECT * from opy.dbo.mygumsa where mymyno = 'IH06-42' -- x

00533136



*/

/*
  union

  select distinct b.jcjrno,       -- 환자번호
        f.orddate,      -- orddate
        b.jcseno,
        f.meddate_2,    -- admdate
        f.meddept,      -- meddept
        'O',            -- patsect
        e.mygucd,       -- examcode
        e.myseqn, -- grpseqno
        '',             -- grpcode
        str_replace(b.jcsmno,'-',null),   -- pathno
--        '',             -- 병리번호1    pathno1
        '',             -- 병리번호1    pathno1
        0,              -- serial
        f.wodtcd,       -- orddr 방사선진단지정의
        str_replace(b.jcsmno,'-',null),   -- spccode 검체코드
        b.jcjbdt,       -- acptdate     (검체)접수일자
        '',             -- acptid       접수자 id
        'E',            -- 진료지원STATUS.A:예약，B:접수，C:실시，E:판독
        '',             -- ord2yn
        '',             -- 동결여부 freezeyn
        'O',            -- 처방발생원(외래:O/병동:I，응급:E)   ordersrc  ---- 사용하지 않음
        0,              -- blocknum
        '',   -- celblkyn
        0,              -- SlideNo. slidenum
        '',             -- 사진여부 photoyn
        '',             -- 보관여부 saveyn
        '',             -- 특기사항 remark
        '',             -- 작업일시 workdate
        convert(varchar(100),e.myrult),       -- 구강병리검사결과 result
        'x',            -- 수정자ID editid
        getdate(),      -- 수정일시 editdate
        '',             -- setcode
        '',             -- addyn
        ''              -- instat
  from  opy.dbo.jchbamw b,  -- 검사내역
        opy.dbo.jresulw c,  -- 보고자
        opy.dbo.jsogenw d,  -- 소견자료
        opy.dbo.mygumsa e,  -- 면역검사
        ( select    c.patno,  d.meddate_2, c.meddept, c.orddate, -- c.ordseqno, c.sugacode,
                    a.wochdt, /*a.wochcd, */   a.woslip, a.wodtcd
          from      opa.dbo.worderw  a,
                    mdoexamt         c,
                    apoejubt_key     d
          where a.wochdt  >= '2005-06-01'
          and a.wochdt   <= '2006-03-18'
          and a.wopart in ('JO')
          and a.wostat in ('A')
          and a.wosnap in ('Y')
          and a.wodcgu   = 'N'
          and c.patno    = d.patno
          and c.meddate  = d.meddate_2
          and c.patno    =a.wojrno
          and d.meddate  = convert(char(30),dateadd(mi,convert(int,a.wodpcd),a.wojbdt),109)
          and c.meddept  = a.wodpcd
          and c.orddate  = a.wochdt
          and c.ordseqno = a.woseqn
          and c.ordsite  = a.wodpcd
      and c.sugacode = a.wosucd
            and   a.wojrno = '00542077'
          group by  c.patno,  d.meddate_2, c.meddept, c.orddate, -- c.ordseqno, c.sugacode,
                    a.wochdt, /*a.wochcd, */   a.woslip, a.wodtcd
           ) f
  where   b.jcjbdt >= '2005-06-01'
  and     b.jcjbdt <= '2006-03-18'
  and     b.jcsmno <> ''
  and     b.jcsmno *= c.jrsmno
  and     b.jcsmno *= d.jssmno
  and     b.jcjrno = e.myjrno
  and     b.jcsmno = e.mymyno
  and     b.jcchcd = e.mygucd
  and     b.jcyrgu = '1'    -- 완료
  and     b.jcjbdt = f.wochdt
  and     b.jcjrno = f.patno
  and     b.jcdpcd = f.meddept
--  and     b.jcchcd = f.wochcd
  and     b.jcslip = f.woslip
  and     b.jcjbdt + b.jcsmno + b.jcjrno + b.jcdpcd + convert(varchar(5),b.jcseno) not in
         (select  jjgcdt + jjsmno + jjjrno + jjdpcd + convert(varchar(5),jjseno)
          from    opy.dbo.jjubsuw
          where   jjgcdt = b.jcjbdt
          and     jjsmno = b.jcsmno
          and     jjjrno = b.jcjrno
        and     jjdpcd = b.jcdpcd
          and     jjseno = b.jcseno
          and     jjjbgu = '1')  -- 외래
  and   b.jcjrno = '00542077'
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
            if not exists  (select *
                            from    spxexamt
                            where   patno    = @patno
                            and     orddate  = @orddate
                            and     ordseqno = @ordseqno
                            and admdate  = @admdate
                            and     meddept  = @meddept
                            and     patsect  = @patsect
                            and     examcode = @examcode
                            and     grpseqno = @grpseqno)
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
                    @blocknum,  @celblkyn,  @slidenum,@photoyn,
                    @saveyn,    @remark,    case when @workdate = '' then null else @workdate end,  @result,
                    @editid,    @editdate,  @setcode,   @addyn,
                    @instat)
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
select * from spxexamt
where patno = '00539672'


select * from spxexamt
where pathno like 'IH065%'

*/


/*
select * fromspxworkt
where pathno = 'S06344'


select * from spxexamt
where patno = '00533136'

and grpseqno in (1,2)
00542077



update  spxexamt
set pathno = 'IH0653',
    pathno1 = 'S0698'
where patno = '00539672'
and grpseqno in (1,2)


opy.dbo.jjubsuw a,  -- 접수
        opy.dbo.jchbamw b,  -- 검사내역
        opy.dbo.jresulw c,  -- 보고자
        opy.dbo.jsogenw d,  -- 소견자료
        opy.dbo.mygumsa e,  -- 면역검사



SELECT * from opa.dbo.worderw where wojrno = '00533136'
SELECT * from opy.dbo.jjubsuw where jjsmno = 'IH06-42'
SELECT * from opy.dbo.jchbamw where jcsmno = 'IH06-42'
SELECT * from opy.dbo.jresulw where jrsmno = 'IH06-42' -- x
SELECT * from opy.dbo.jsogenw where jssmno = 'IH06-42' -- x
SELECT * from opy.dbo.mygumsa where mymyno = 'IH06-42' -- x

00533136




*/









