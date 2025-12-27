/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_myhelptext2                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 21 2006  4:49PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_myhelptext2                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_myhelptext2')
begin
    DROP procedure sp_myhelptext2
end
go
create procedure sp_myhelptext2(
@tname varchar(50)
)
as
begin


    if exists ( select 1
                  from syscomments m
                 where m.id = object_id(@tname) )
    begin

        declare @type varchar(5),
                @crdate varchar(20),
                @idx integer,
                @len integer,
                @cnt integer,
                @seqno numeric(5)

        -- object 명으로 type을 찾아온다.
        select @type = type,
               @crdate = crdate
          from sysobjects
        where id = (select distinct id
                      from syscomments m
                     where m.id = object_id(@tname))

        create table #scriptdate (seqno numeric(5) identity, data varchar(1000) null)

        insert into #scriptdate (data) values ('/*****************************************************************************/')        insert into #scriptdate (data) values ('/*  PROCEDURE 명 : */')
        insert into #scriptdate (data) values ('/*  DB 명        :                                                           */')
        insert into #scriptdate (data) values ('/*  Procedure ID : ' + @tname + '        */')
        insert into #scriptdate (data) values ('/*  내    용     :                                                           */')
        insert into #scriptdate (data) values ('/*  개발일자     :               */')
        insert into #scriptdate (data) values ('/*  생성일자     : ' + @crdate + '                                           */')
        insert into #scriptdate (data) values ('/*  개 발 자     :                      */')
        insert into #scriptdate (data) values ('/*  예    제     : ' + @tname + '                                            */')
        insert into #scriptdate (data) values ('/*****************************************************************************/')
        insert into #scriptdate (data) values ('if exists ( select 1                                                           ')
        insert into #scriptdate (data) values ('              from sysobjects                                      ')
        insert into #scriptdate (data) values ('             where type = ''' + @type + '''                                    ')
        insert into #scriptdate (data) values ('               and name = ''' + @tname + ''')                                  ')
        insert into #scriptdate (data) values ('begin                                                                          ')
        insert into #scriptdate (data) values ('    DROP procedure ' + @tname + '                                              ')
        insert into #scriptdate (data) values ('end                                                                            ')
        insert into #scriptdate (data) values ('go                                                           ')


        declare
                @field varchar(260)

        declare cur_text cursor for
            select  m.text
            from syscomments m
            where m.id = object_id(@tname)
            order by m.colid

        open cur_text

        fetch cur_text into @field

        while (@@sqlstatus = 0)
        begin

            set @field = str_replace(@field, char(9) , '    ')
            set @field = str_replace(@field, char(10)+char(13) , char(11))
            set @field = str_replace(@field, char(10) , char(11))
            set @field = str_replace(@field, char(13) , null)


            select @seqno = isnull(max(seqno), 0) from #scriptdate

select @len = len(data) from #scriptdate where seqno = @seqno


            set @cnt = charindex(char(11), @field) - 1

            if (@cnt < 0) set @cnt = 0


            if @len >= 255
                insert into #scriptdate (data) values (substring(@field, 1, @cnt))
            else
                update #scriptdate set data = data + substring(@field, 1, @cnt)
                where seqno = @seqno


                set @field = substring(@field, charindex(char(11), @field) + 1, len(@field) - charindex(char(11), @field) )

            set @idx = 0
            while (charindex(char(11), @field) > 0) and (@idx < 50)
            begin
                insert into #scriptdate (data) values ( substring(@field, 1, charindex(char(11), @field) - 1) )

                set @field = substring(@field, charindex(char(11), @field) + 1, len(@field) - charindex(char(11), @field) )

                set @idx = @idx + 1
            end


            select @seqno = isnull(max(seqno), 0) from #scriptdate

            if @idx = 0
                update #scriptdate set data = data + @field where seqno = @seqno
            else
                insert into #scriptdate (data) values ( @field )


            fetch cur_text into @field
 end


        select #scriptdate.seqno, #scriptdate.data from #scriptdate

        close cur_text

        deallocate cursor cur_text
    end else
    begin
        select null seqno, null data
    end
end

