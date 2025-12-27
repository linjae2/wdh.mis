/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : viw_ateam                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun  2 2006  9:17AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : viw_ateam                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'viw_ateam')
begin
    DROP procedure viw_ateam
end
gocreate view viw_ateam as select patno

                         from apiplist
                       where patno = '00508420'

