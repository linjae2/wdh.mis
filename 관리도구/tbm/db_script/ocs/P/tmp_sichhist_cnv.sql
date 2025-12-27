/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_sichhist_cnv                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 19 2006 11:23AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_sichhist_cnv                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_sichhist_cnv')
begin
    DROP procedure tmp_sichhist_cnv
end
go
CREATE PROCEDURE    tmp_sichhist_cnv

AS

BEGIN

declare     @meddate            datetime,
            @seqno              numeric(7,  0),
            @hosptype           varchar(2),
            @patno              varchar(8),
            @owflag             varchar(1),
            @meddept            varchar(3),
            @reqid              varchar(7),
            @usetype            varchar(2),
            @rtnwdate           datetime,
            @outdate            datetime,
       @rtndate            datetime,
            @rtnid              varchar(7),
            @lendpflg           varchar(1),
            @iotype             varchar(1),
            @reqdate            datetime,
            @wardno             varchar(3),
            @fstmedty           varchar(1),
            @autogubn           varchar(1),
            @migubn             varchar(1),
            @dschgubn           varchar(1),
            @gubun              varchar(1),
            @memo        varchar(200),
            @telno              varchar(15),
            @rejttype           varchar(1),
            @opflag             varchar(1),
            @rejtdate           datetime,
            @ip_addr            varchar(15),
     @prnt_sht           varchar(1),
            @to_day             varchar(1),
            @idong              varchar(1),
            @prnt_c             varchar(1),
            @new_meddate        datetime,
            @a                  varchar(100),
            @cnt                numeric(6)

BEGIN TRANSACTION

select      @cnt = 0

declare sel_cur cursor for

    select  meddate,
            seqno,
            meddept,
            patno,
            reqid
    from    sichhist
   where   meddate >= '2006-01-01 00:00'
    and     meddate <= '2006-03-31 23:59'

open sel_cur


fetch sel_cur into
            @meddate,   @seqno,     @meddept, @patno, @reqid

WHILE @@sqlstatus = 0
    begin

            select  @cnt = @cnt + 1
            select  @new_meddate = null

            select  @new_meddate = max(meddate)
            from    apoejubt
            where   patno   = @patno
            and     meddept = @meddept
            and     convert(varchar(8),meddate,112) = convert(varchar(8),@meddate,112)

            select  @a = str(@cnt) + '  ' + '  <' + @patno + '  ' + convert(varchar(8),@meddate,112) + '  ' + @meddept + '> <' +
                         convert(varchar(8),@new_meddate,112) + ' ' + convert(varchar(8),@new_meddate,108) + '>'

            print   @a

            insert into sichhist_chk(meddate, seqno, reqid, name,new_reqid,new_meddate)
                             values (@meddate,@seqno,@reqid,null,null,     @new_meddate)


/*
   if @new_meddate <> null
                begin
                    update  sichhist
                    set     meddate = @new_meddate
                    where   meddate = @meddate
                    and     seqno   = @seqno
                end
*/
        fetch sel_cur into
            @meddate,   @seqno,     @meddept, @patno, @reqid

    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'

END







