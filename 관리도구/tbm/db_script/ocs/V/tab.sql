/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tab                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun  5 2006 10:23AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tab                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'tab')
begin
    DROP procedure tab
end
gocreate view tab as select  a.pattype
 
                   from apiplist a
                   where a.pattype = '11'
                   group by a.pattype

