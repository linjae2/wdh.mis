/*****************************************************************************/
/*  PROCEDURE 명 : 스크립트 소스 조회                                        */
/*  DB 명        : ocs                                                       */
/*  Procedure ID : sp_myhelptext                                             */
/*  내    용     :                                                           */
/*  개발일자     : 2006.05.25                                                */
/*  개 발 자     : 정재홍(nilriri2@hotmail.com)                              */
/*  예    제     : sp_myhelptext  sp_help                                    */
/*****************************************************************************/

/* 이미 존재하는 프로시져이면 삭제한다. */
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_myhelptext')
begin
    DROP procedure sp_myhelptext
end
go

create procedure sp_myhelptext(
@tname varchar(50)
)
as
begin



    if exists ( select 1
                  from syscomments m
                 where m.id = object_id(@tname) )
    begin

        declare @type varchar(5),
                @crdate varchar(20)

        -- object 명으로 type을 찾아온다.
        select @type = type,
               @crdate = crdate
          from sysobjects
        where id = (select distinct id
                      from syscomments m
                     where m.id = object_id(@tname))

        create table #scriptdate (data text)

        insert into #scriptdate (data) values ('/*****************************************************************************/' + char(13) + char(10) +
                                               '/*  PROCEDURE 명 :                                                           */' + char(13) + char(10) +
                                               '/*  DB 명        :                                                           */' + char(13) + char(10) +
                                               '/*  Procedure ID : ' + @tname + '                                            */' + char(13) + char(10) +
                                               '/*  내    용     :                                                           */' + char(13) + char(10) +
                                               '/*  개발일자     :                                                           */' + char(13) + char(10) +
                                               '/*  생성일자     : ' + @crdate + '                                           */' + char(13) + char(10) +
                                               '/*  개 발 자     :                                                           */' + char(13) + char(10) +
                                               '/*  예    제     : ' + @tname + '                                            */' + char(13) + char(10) +
                                               '/*****************************************************************************/' + char(13) + char(10) +
                                               'if exists ( select 1                                                           ' + char(13) + char(10) +
                                               '              from sysobjects                                                  ' + char(13) + char(10) +
                                               '             where type = ''' + @type + '''                                    ' + char(13) + char(10) +
                                               '               and name = ''' + @tname + ''')                                  ' + char(13) + char(10) +
                                               'begin                                                                          ' + char(13) + char(10) +
                                               '    DROP procedure ' + @tname + '                                              ' + char(13) + char(10) +
                                               'end                                                                            ' + char(13) + char(10) +
                                               'go                                                                             ' + char(13) + char(10))





        declare
                @field varchar(16384)

        declare cur_text cursor for
            select  m.text
            from syscomments m
            where m.id = object_id(@tname)
            order by m.colid

        open cur_text

        fetch cur_text into @field

        while @@sqlstatus = 0 begin

--            update #scriptdate set data = convert(varchar(16384), data) + @field
            update #scriptdate set data = convert(varchar, data) + @field

            fetch cur_text into @field
        end

        update #scriptdate set data = convert(varchar(16384), data) + char(13) + char(10)

        select * from #scriptdate

        close cur_text

        deallocate cursor cur_text
    end else
    begin
        select null
    end
end
go

sp_myhelptext sp_myhelptext2
