/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_Fox_UserMaster_Update                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 23 2006  7:36PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_Fox_UserMaster_Update                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_Fox_UserMaster_Update')
begin
    DROP procedure sp_Fox_UserMaster_Update
end
go
create procedure sp_Fox_UserMaster_Update( @iuserid varchar(08) )
as
begin

    declare @isuer_Key       Int        ,
            @itrigger_dttm   varchar(14),
            @ireplica_dttm   varchar(14),
            @iuser_id        varchar(32),
           @iuser_name      varchar(64),
            @ipassword       varchar(64),
            @iuser_status    varchar(1)

    Set nocount on
    select  @isuer_Key       = 0
    select  @itrigger_dttm   = ''
    select  @ireplica_dttm   = 'A'
  select  @iuser_id        = ''
    select  @iuser_name      = ''
    select  @ipassword       = ''
    select  @iuser_status    = ''

    select @isuer_Key = isnull(Max(user_key),0) + 1
          from users

    select  @itrigger_dttm   = convert(char(8),getdate(),112) + str_replace(convert(char(8),getdate(),108),':',null),
            @iuser_id        = userid,
            @iuser_name      = hname,
            @ipassword       = password,
            @iuser_status    = case when convert(char(10),yyyymmdd,111) = '2999/12/31' then 'N' else 'D' end
    from cousermt
    where userid = @iuserid



    insert into users (trigger_dttm,replica_dttm,user_id,user_name,password,user_status,user_level,comments)
              values (@itrigger_dttm,@ireplica_dttm,@iuser_id,@iuser_name,@ipassword,@iuser_status,'40',null)

end

