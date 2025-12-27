/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_mdoexamt_cnv1                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 21 2006  6:47PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_mdoexamt_cnv1                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_mdoexamt_cnv1')
begin
    DROP procedure tmp_mdoexamt_cnv1
end
go
create  procedure    tmp_mdoexamt_cnv1

as

begin

declare     @patno              varchar(8),
            @meddate            datetime,
            @meddept            varchar(3),
            @orddate            datetime,
            @ordseqno           numeric(9,0),
            @woslip             varchar(3),
            @wochcd             varchar(15),
            @wodntu             varchar(18),
            @wodntl             varchar(18),
            @bjykdt             varchar(10),
            @bjjbdt             varchar(10),
            @get_acptdate       datetime,
            @get_rsvdate        datetime,
            @bjpdno             int,
            @yn                 varchar(1),
            @jinstat            varchar(1),
            @str_orddate        varchar(10),
            @ordhquid           varchar(20),
            @cnt                numeric(5),
            @sw                 varchar(1),
            @a                  varchar(100)

BEGIN TRANSACTION

select @cnt = 0

declare sel_cur cursor for
-- exec tmp_mdoexamt_cnv1

 select distinct
        mdoexamt.patno,
        mdoexamt.meddate,
        mdoexamt.meddept,
        mdoexamt.orddate,
        mdoexamt.ordseqno,
        a.woslip,
  a.wochcd,
        a.wodntu,
        a.wodntl,
        b.bjykdt,
        b.bjjbdt --,mdoexamt.*
  from  opa.dbo.worderw a,
        ray.dbo.bjubsuw b,
        apoejubt_key    d,
        mdoexamt
  where a.wojbdt >= '1997-01-01'
    and a.wojbdt<= '2000-12-31'
    and a.wopart in ('XR')
    and a.wostat in ('A')
    and a.wojrno = b.bjjrno
    and a.wodpcd = b.bjdpcd
    and a.wochdt = b.bjjbdt
    and a.wojbno = b.bjjbno
    and mdoexamt.sugagrp  = 'BR1'
    and mdoexamt.patno    = d.patno
    and mdoexamt.meddate  = d.meddate_2
    and mdoexamt.patno    = a.wojrno
    and d.meddate         = convert(char(30),dateadd(mi,convert(int,wodpcd),wojbdt),109)
    and mdoexamt.meddept  = a.wodpcd
    and mdoexamt.orddate  = a.wochdt
    and mdoexamt.ordseqno = a.woseqn
    and mdoexamt.ordsite  = a.wodpcd
    and b.bjykgb = 'Y' -- 예약여부(y/n)
    and b.bjblgb = '1' -- 1:외래,2:입원
--  and a.wojrno = '00521428'
    and mdoexamt.colldate is null
-- 00515537
-- 00367392
-- 00525622
-- 00538724
-- 00035580

open sel_cur

print 'start'

fetch sel_cur into
            @patno,     @meddate,   @meddept,   @orddate,   @ordseqno,
            @woslip,    @wochcd,    @wodntu,    @wodntl,    @bjykdt,    @bjjbdt

while @@sqlstatus = 0
    begin

-- select * from ray.dbo.beeferw
-- where bejrno = '00367392'
-- order by bejbdt

/*

select * from opa.dbo.worderw
where wojrno = '00521428'
and wopart = 'XR'
and wostat = 'A'
order by wojbdt

select * from ray.dbo.bjubsuw
where bjjrno = '00521428'
order by bjjbdt

select * from ray.dbo.beeferw
where bejrno = '00521428'
order by bejbdt

select * from mdoexamt
where patno = '00521428'
and sugagrp = 'BR1'


-- exec tmp_mdoexamt_cnv1

sp_help mdoexamt

*/
              -- 예약일자 결과 존재여부 확인
                select @get_acptdate = null
                select @get_rsvdate  = @bjykdt

                if  not exists(select  *
                             from    ray.dbo.beeferw
           where   bejbdt  = @bjykdt
                             and     bejrno  = @patno
                             and     bedpcd  = @meddept
                             and     bechcd  = @wochcd
                             and     bedntu  = @wodntu
                             and     bedntl  = @wodntl
                             and     beslip  = @woslip
                             and     beblgu  = '1') -- 1:외래,2:입원
                    begin
                      set @yn = 'N'
                  end
                else
                    begin
                      set @yn = 'Y'
                      set @get_acptdate = @bjykdt
                    end

                select  @ordhquid = max(ordhquid)
                from    tmp_pacsordh
                where   ordhidno = @patno
                and     ordhitem = @wochcd
                and     ordhdate = substring(convert(varchar(10),@bjykdt,112),1,4) +
                                   substring(convert(varchar(10),@bjykdt,112),6,2) +
                                   substring(convert(varchar(10),@bjykdt,112),9,2)

                set     @sw = '0'

                -- 당일 결과 존재여부 확인
                if exists(select  *
   from    ray.dbo.beeferw
                             where   bejbdt  = @bjjbdt
                             and     bejrno  = @patno
                             and     bedpcd  = @meddept
                             and     bechcd  = @wochcd
                          and     bedntu  = @wodntu
                             and     bedntl  = @wodntl
                             and     beslip  = @woslip
                             and     beblgu  = '1') -- 1:외래,2:입원
begin
                      set @yn = 'Y'
                      set @sw = '1'
                      set @get_acptdate = @bjjbdt
                      set @get_rsvdate  = null
                    end

                if @sw = '1'
 begin
                     select  @ordhquid = max(ordhquid)
                     from    tmp_pacsordh
                     where   ordhidno = @patno
                     and     ordhitem = @wochcd
                     and     ordhdate = substring(convert(varchar(10),@bjjbdt,112),1,4) +
                                        substring(convert(varchar(10),@bjjbdt,112),6,2) +
                                        substring(convert(varchar(10),@bjjbdt,112),9,2)
                   end

       update  mdoexamt
                set     jinstat  = case when @yn = 'Y' then 'C'           else 'A'  end,
                        acptdate = case when @yn = 'Y' then @get_acptdate else null end,
                        rsvdate  = @get_rsvdate,
                        ordhquid = @ordhquid,
                        sutakchk = 'w'
                from    mdoexamt
                where   patno    = @patno
                and     meddate  = @meddate
                and     meddept  = @meddept
               and     orddate  = @orddate
                and     ordseqno = @ordseqno

                IF @@ERROR <> 0
                    begin
                      print ' TABLE(mdoexamt) update error! '
                      close sel_cur
                   deallocate cursor sel_cur
                      rollback transaction
                      return
                    end

                select  @jinstat = jinstat
                from    mdoexamt
                where   patno   = @patno
                and     meddate  = @meddate
                and     meddept  = @meddept
                and     orddate  = @orddate
                and     ordseqno = @ordseqno

                select @cnt = @cnt + 1
                select @a = str(@cnt)

                print  @a
                select @str_orddate = convert(varchar(10),@orddate,112)

                select @a = @jinstat + '  ' + @yn + '  ' + @patno + '  ' + @wochcd + '  ' + @str_orddate + '  ' + @bjykdt + ' ' + @ordhquid + '/'
                print  @a

        fetch sel_cur into
            @patno,     @meddate,   @meddept,   @orddate,   @ordseqno,
            @woslip,    @wochcd,    @wodntu,    @wodntl,    @bjykdt,    @bjjbdt

    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'

end

/*

A  Y  00265152  R600201  19971126  1998-09-28
A  N  00163615  R600101  19970415  1997-04-15
A  Y  00228174  R600910  19971229  1998-02-11

--set rowcount 0
select * from mdoexamt
where patno = '00347367'

*/




