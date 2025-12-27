/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_table_rowcount                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 28 2006  1:32PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_table_rowcount                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_table_rowcount')
begin
    DROP procedure sp_table_rowcount
end
go
create procedure sp_table_rowcount
as

begin

    declare
    cur_tablename cursor for
    select a.name
    from   sysobjects a
    where  a.type = 'U'

    declare @tablename varchar(20)

    open cur_tablename

    fetch cur_tablenameinto @tablename

    while  @@sqlstatus = 0
    begin

        declare @result varchar(255)

        select @result = 'select '''+@tablename+''' a , count(*) b into   #T_tablecount from' +   @tablename

        exec(@result)

        fetch cur_tablename into @tablename
    end

    close cur_tablename

    deallocate cursor cur_tablename

end

