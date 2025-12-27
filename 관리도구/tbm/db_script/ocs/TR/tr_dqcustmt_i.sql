/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_dqcustmt_i                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 17 2006  7:19PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_dqcustmt_i                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_dqcustmt_i')
begin
    DROP procedure tr_dqcustmt_i
end
go/*  insert trigger "tr_dqcustmt_i" for table "dtordrmt"  */
create trigger tr_dqcustmt_i on dqcustmt for insert as
begin
    declare
        @maxcard  int,
        @numrows  int,
        @numnull  int,
        @errno    int,
        @errmsg   varc            VarChar(20),
        @custname        VarChar(1000)
 
    select  @numrows = @@rowcount
    if @numrows = 0
        return
 
    declare sel_cur cursor for
        select custcd, custname
        from inserted
 
    open sel_cur
 sqlstatus <> 2
    begin
        print @custcd
 
        select @numrows = count(1) from dtcustmt where custcd = @custcd
 
        if @numrows = 0
        begin
            insert into dtcustmt(custcd, custname, usedt, used)
     else if @numrows = 1
        begin
            update    dtcustmt
                set        custname = @custname
                      , usedt = getDate()
                        , used = 'Y'
            where custcd = @custcd
        end
 
 ror:
    raiserror @errno @errmsg
    rollback  transaction
end

