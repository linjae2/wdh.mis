/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_mdoexamt_cnv2                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 15 2006  4:59PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_mdoexamt_cnv2                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_mdoexamt_cnv2')
begin
    DROP procedure tmp_mdoexamt_cnv2
end
go
create  procedure    tmp_mdoexamt_cnv2

as

begin

declare     @patno              varchar(8),
            @meddate            datetime,
            @meddept            varchar(3),
            @orddate            datetime,
            @ordseqno           numeric(9,0),
            @sugacode           varchar(15),
            @jinstat            varchar(1),
            @acptdate           datetime,
            @cnt                numeric(9,0),
            @a                  varchar(100)


BEGIN TRANSACTION

select  @cnt = 0

declare sel_cur cursor for


select  patno,meddate,meddept,orddate,sugacode,jinstat,acptdate
from   (select patno,meddate,meddept,orddate,sugacode,jinstat,acptdate,count(*) cnt
        from ocs.dbo.mdoexamt
        where sugagrp in ('BR1')
        and orddate >= '1997-01-01'
        and orddate <= '1998-12-31'
        and jinstat <> ''
        and colldate is null
        and jinstat = 'C'
--        and patno = '00213555'
        group by patno,meddate,meddept,orddate,sugacode,jinstat,acptdate) a
where   cnt >= 2


open sel_cur

print 'start'

fetch sel_cur into
            @patno,     @meddate,   @meddept,   @orddate,
            @sugacode,  @jinstat,   @acptdate

while @@sqlstatus = 0
    begin

                select  @ordseqno = null

                select  @ordseqno = max(ordseqno)
                from    ocs.dbo.mdoexamt
                where   patno    = @patno
                and     meddate  = @meddate
and     meddept  = @meddept
                and     orddate  = @orddate
                and     sugacode = @sugacode
                and     jinstat  = @jinstat
                and     acptdate = @acptdate
                IF @@ERROR = 0
        begin
                        update  mdoexamt
                        set     execdate = null,
                                jinstat  = null,
                                fcrstat  = null,
                                acptdate = null,
                                ordhquid = null,
                                sutakchk = 'a'      -- update check용 구분자
                        where   patno    = @patno
                        and     meddate  = @meddate
   and     meddept  = @meddept
                        and     orddate  = @orddate
                        and     sugacode = @sugacode
                        and     jinstat  = @jinstat
                        and     acptdate = @acptdate
               and     ordseqno = @ordseqno
                        IF @@ERROR <> 0
                           begin
                             print ' TABLE(mdoexamt) update error! '
                             close sel_cur
        deallocate cursor sel_cur
                             rollback transaction
                             return
                           end
                        select @cnt = @cnt + 1

                    end

                select@a = str(@cnt)
                print  @a

--                select @a = '      ' + @patno + '  ' + str(@ordseqno)
--                print  @a

        fetch sel_cur into
            @patno,     @meddate,   @meddept,   @orddate,
            @sugacode,  @jinstat,   @acptdate

    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'

end


