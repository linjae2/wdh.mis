/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_dqcodbmt_i                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 17 2006  5:30PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_dqcodbmt_i                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_dqcodbmt_i')
begin
    DROP procedure tr_dqcodbmt_i
end
go/*  insert trigger tr_dqcodbmt_i for table dqordrmt  */
create trigger tr_dqcodbmt_i on dqcodbmt for insert as
begin
    declare
        @maxcard  int,
        @numrows  int,
        @numnull  int,
        @errno    int,
        @errmsg   varchar(har(20),
        @codname        VarChar(1000)
 
    select  @numrows = @@rowcount
    if @numrows = 0
        return
 
    declare sel_cur cursor for
        select ccd, codname
        from inserted
 
    open sel_cur
 
     fetch sel_c    begin
        print @ccd
 
        select @numrows = count(1) from ocs..dtcodamt where ccd = @ccd
 
        if @numrows = 0
        begin
            insert into dtcodbmt(ccd, codname, used)
            values(@ccd, @codname, 'Y'dbmt
                set        ccd = @ccd
                        , codname = @codname
                        , used = 'Y'
            where ccd = @ccd
        end
 
        fetch sel_cur into @ccd, @codname
    end
 
    return
 
/*  errors ha
