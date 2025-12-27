/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : pr_sddrugmt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006  2:57PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : pr_sddrugmt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'pr_sddrugmt')
begin
    DROP procedure pr_sddrugmt
end
gocreate procedure  pr_sddrugmt
as
begin
declare
   @drugcode  varchar(20),
   @prodname  varchar(100),
   @drugname  varchar(100),
   @parmname   varchar(20)
declare
  c1 cursor for
    select drugcode, prodname, drugname, parmname from sddgcdmt
  open c1
  fetch c1 into @drugcode , @prodname   ,@drugname ,@parmname
  while @@sqlstatus = 0
  begin
          insert into sddrugmt (drugcode, prodname, prodname_en, prodname_pr,parmname)
          values (             @drugcode , @prodname   ,@drugname , @drugname, @parmname )
   fetch c1 into @drugcode , @prodname   ,@drugname ,@parmname
   end
   close c1
   DEALLOCATE CURSOR c1
   commit
end
 

