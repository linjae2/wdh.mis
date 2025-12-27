/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_dqcodamt_i                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 17 2006  5:22PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_dqcodamt_i                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_dqcodamt_i')
begin
    DROP procedure tr_dqcodamt_i
end
go/*  insert trigger "tr_dqcodamt_i" for table "dtordrmt"  */
create trigger tr_dqcodamt_i on dqcodamt for insert as
begin
    declare
        @maxcard  int,
        @numrows  int,
        @numnull  int,
        @errno    int,
        @errmsg   varcVarChar(20),
        @codname        VarChar(1000)
 
    select  @numrows = @@rowcount
    if @numrows = 0
        return
 
    declare sel_cur cursor for
        select ccd, codname
        from inserted
 
    open sel_cur
 
     fetch s 2
    begin
        print @ccd
 
        select @numrows = count(1) from dtcodamt where ccd = @ccd
 
        if @numrows = 0
        begin
            insert into dtcodamt(ccd, codname, used)
            values(@ccd, @codname, 'Y')amt
                set        ccd = @ccd
                        , codname = @codname
                        , used = 'Y'
            where ccd = @ccd
        end
 
        fetch sel_cur into @ccd, @codname
    end
 
    return
 
/*  errors han
