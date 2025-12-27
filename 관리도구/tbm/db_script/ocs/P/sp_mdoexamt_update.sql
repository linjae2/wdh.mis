/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_mdoexamt_update                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 17 2006  6:12PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_mdoexamt_update                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_mdoexamt_update')
begin
    DROP procedure sp_mdoexamt_update
end
go-- 서울대병원으로 보내는 수탁의뢰 검사릐 incomdr을 meddr 으로 업데이트 해준다.
create procedure   sp_mdoexamt_update

as

begin

    declare     @patno       varchar(8),
                @meddate     datetime,
                @meddept     varchar(2),
                @sugagrp     varchar(3),
                @sugacode    varchar(10),
                @incomdr     varchar(7),
                @meddr       varchar(7)

    begin transaction

declare sel_cur cursor for

select a.patno, a.meddate, a.meddept, a.sugagrp, a.sugacode,  a.incomdr, b.meddr
From mdoexamt a, apoejubt b
where a.meddate > '2006/03/18 00:00:00'
and a.meddate < '2006/04/17 23:59:59'
and a.sugagrp in ('BR1', 'BP1')
and a.portyn = 'Y'
and a.patno = b.patno
and a.meddate = b.meddate
and b.rejtyn is null


open  sel_cur

fetch sel_cur into
            @patno,    @meddate,  @meddept,     @sugagrp, @sugacode,  @incomdr, @meddr

while @@sqlstatus = 0
    begin
              update  mdoexamt
              setincomdr = @meddr
              where patno = @patno
                and meddate = @meddate
                and meddept = @meddept
                and sugacode = @sugacode
                and incomdr = @incomdr

            IF @@ERROR <> 0
       begin
                 CLOSE sel_cur
                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end

        fetch sel_cur into
            @patno,    @meddate,  @meddept,     @sugagrp, @sugacode,  @incomdr, @meddr
    end


close sel_cur
deallocate cursor sel_cur
commit

end

/* end of proc */





