/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : appatbat_update                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006  2:54PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : appatbat_update                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'appatbat_update')
begin
    DROP procedure appatbat_update
end
goCREATE PROCEDURE appatbat_update
as
begin
  declare @patno varchar(8),
          @sido varchar(20),
          @gugun varchar(20),
          @dong varchar(20),
          @ri varchar(60)
 
  declare select_cursor cursor for
 
        select a.patno, b.sido, b.gugun, b.dong, b.ri
          from appatbat a, gazipnot b
         where a.patno >= '00101834'
           and a.patno <= '00103000'
           and a.zipcode *= b.zipcode
 
  open select_cursor
    fetch select_cursor into @patno, @sido,@gugun, @dong, @ri
 
  while @@sqlstatus = 0 begin
    update appatbat
      set patgubn  = 'S0',
          sido     = @sido,
          gugun    = @gugun,
          dong     = @dong,
          ri       = @ri,
          editid   = 'SDS',
 editdate = getdate()
    where patno    = @patno
 
    fetch select_cursor into @patno, @sido, @gugun, @dong, @ri
 
  end
 
  close select_cursor
  deallocate cursor select_cursor
 
  commit
end
 

