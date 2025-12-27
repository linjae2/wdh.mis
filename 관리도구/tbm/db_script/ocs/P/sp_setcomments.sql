/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_setcomments                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 29 2006  5:31PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_setcomments                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_setcomments')
begin
    DROP procedure sp_setcomments
end
gocreate procedure sp_setcomments (
@colname varchar (30)
,@comments varchar(100)
)
as
begin

      if rtrim(@comments) is null
      begin
            set rowcount 1

            select @comments = c.comment
             from    tabcomments t,
                                  colcomments c,
                                  syscolumns  s,
                                  sysobjects  ss
                          where ss.id = s.id
                          and   s.id =  t.tableid
                   and   s.id = c.tableid
                          and   s.colid = c.columnid
                          and   s.name    = @colname
                          and   c.flag is null
                          group by  c.comment
                 order by count(*) desc

            set rowcount 0
      end

      if exists (
              select 1
              from    tabcomments t,
                      colcomments c,
                      syscolumns  s,
        sysobjects  ss
              where t.tableid = c.tableid
              and   t.tableid = s.id
              and   s.name    = @colname
              and   s.colid   = c.columnid
              and   ss.id     = s.id
              and   rtrim(c.comment) is null
      ) begin

            update  colcomments
               set  comment = @comments
                   ,flag = 'U'
            from    tabcomments t,
                    syscolumns  s,
                    sysobjects  ss
        where t.tableid = colcomments.tableid
            and   t.tableid = s.id
            and   s.name    = @colname
            and   s.colid   = colcomments.columnid
            and   ss.id     = s.id
            and   rtrim(colcomments.comment) is null
      end else
      begin
        if rtrim(@comments) is not null
           begin
              insert into colcomments (tableid, columnid, comment, flag)
              select  ss.id, s.colid, @comments, 'A'
              from    syscolumns  s,
                      sysobjects  ss
              where s.name    = @colname
              and   ss.id     = s.id
              and not exists (select 1 from colcomments d
                              where d.tableid = ss.id
                  and d.columnid = s.colid )
           end
      end

/*

      select  ss.name,
              s.name,
              c.comment
      from    tabcomments t,
              colcomments c,
              syscolumns  s,
  sysobjects  ss
      where   t.tableid   = c.tableid
      and     t.tableid   = s.id
      and     s.name      = @colname
      and     s.colid     = c.columnid
      and     ss.id       = s.id
*/

end
/*
      select  ss.name,
 s.name,
              c.comment
      from    tabcomments t,
              colcomments c,
              syscolumns  s,
              sysobjects  ss
      where   t.tableid   = c.tableid
      and     t.tableid   = s.id
      and     s.name      = 'wardno'
      and     s.colid     = c.columnid
      and     ss.id       = s.id
*/
--sp_setcomments 'wardno',  '병동코드'


