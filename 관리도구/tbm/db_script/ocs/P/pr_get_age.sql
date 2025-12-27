/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : pr_get_age                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006  2:57PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : pr_get_age                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'pr_get_age')
begin
    DROP procedure pr_get_age
end
gocreate procedure pr_get_age    @as_birthday    Varchar(10),
                               @as_nowday      Varchar(10) as
declare  @ls_birth_year   char(4),
         @ls_birth_month  char(2),
         @ls_birth_day    char(3),
         @ls_year   char(4),
         @ls_month  char(2),
         @ls_day    char(3),
         @ls_age    char(3),
         @ls_flag   char(1),
         @ll_result int
 
select @ll_result = 1
return @ll_result
 

