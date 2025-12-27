/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : v_sidogugun                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : v_sidogugun                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'v_sidogugun')
begin
    DROP procedure v_sidogugun
end
gocreate view v_sidogugun as
    SELECT
        substring(zipcode,1,3)as zipcode,
  sido + ' ' + gugun as zipname
    FROM gazipnot
 where zipcode >= '1' and zipcode < '9'
 group by substring(zipcode,1,3),sido,gugun

