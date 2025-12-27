/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_spxworkt_cnv4                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 22 2006  6:22PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_spxworkt_cnv4                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_spxworkt_cnv4')
begin
    DROP procedure tmp_spxworkt_cnv4
end
go
CREATE PROCEDURE    tmp_spxworkt_cnv4

AS

BEGIN

declare     @pathno             varchar(20),
            @patno              varchar(8),
            @patname            varchar(20),
            @admdate            datetime,
            @orddr              varchar(20),
            @confdate           datetime,
            @confdr             varchar(20),
            @confyn             varchar(1),
            @reptyn             varchar(1),
            @reptdate           varchar(10),
           @reptdr             varchar(7),
            @spexdate           datetime,
            @spexdr             varchar(7),
            @diagdr             varchar(7),
            @confdr1            varchar(20),
            @mymynovarchar(15),
            @mydtcd             varchar(10),
            @mybhdt             datetime

--set rowcount 100
--select * from  opy.dbo.mygumsa


BEGIN TRANSACTION


declare sel_cur cursor for

 select  distinct str_replace(mymyno,'-',null),
         mydtcd,
         mybhdt
 from    opy.dbo.mygumsa

open sel_cur

print 'open'

fetch sel_cur into
        @mymyno,    @mydtcd, @mybhdt

WHILE @@sqlstatus = 0
    begin

--    set rowcount 0
--    select * from spxworkt
--   where pathno like 'IH%'

            update  spxworkt
            set     confdr   = @mydtcd,
                    confyn   = case when isnull(@mydtcd,'*') <> '*' then 'Y'     else null end,
                    confdate = case when isnull(@mydtcd,'*') <> '*' then @mybhdt else null end
            where   pathno   = @mymyno

            IF @@ERROR <> 0
               begin
                 print ' TABLE(spxworkt) insert error! '
                 CLOSE sel_cur
                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end

        fetch sel_cur into
                @mymyno,    @mydtcd, @mybhdt

    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'

END




