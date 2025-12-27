if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SP_GCOCSSLP_INSERT')
begin
    drop procedure SP_GCOCSSLP_INSERT
end
go


create procedure SP_GCOCSSLP_INSERT(
  @outin varchar(1),
  @rcpdate varchar(8),
  @seqno numeric(3,0),
  @money numeric(16,0)
)
as
begin

    -- 존재하지 않을경우만 새로 insert한다.
    if not exists ( select 1
                      from mis..GCOCSSLP m
                     where m.OUTIN   = @outin
                       and m.RCPDATE = @rcpdate
                       and m.SEQNO   = @seqno )
    begin

        delete
          from mis..GCOCSSLP
         where exists ( select 1
                          from mis..GCOCSSLP m
                         where m.OUTIN   = @outin
                           and m.RCPDATE = @rcpdate
                           and m.SEQNO   = 1 )


    end


    insert into mis..GCOCSSLP ( OUTIN, RCPDATE, SEQNO, MONEY )
    values ( @outin, @rcpdate, @seqno, @money )



end
go



