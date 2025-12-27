/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_geterrcomment                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 29 2006  5:11PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_geterrcomment                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_geterrcomment')
begin
    DROP procedure sp_geterrcomment
end
go
create procedure sp_geterrcomment
as
begin
    declare
      cur_cols cursor for
      select  d.name
      from syscolumns d, sysobjects t
      where t.id = d.id
      and t.type = 'U'
      and not exists ( select 1
 from colcomments m
                         where m.tableid = d.id
                         and m.columnid = d.colid)

    declare @colname varchar(20)

    open cur_cols

    fetch cur_cols into @colname

    while  @@sqlstatus = 0
    begin
        exec sp_setcomments @colname, ''

        fetch cur_cols into @colname
    end

    close cur_cols
    deallocate cursor cur_cols

end

