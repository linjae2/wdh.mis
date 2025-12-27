/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_slgsugamt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 13 2006  3:23PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_slgsugamt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_slgsugamt')
begin
    DROP procedure vw_slgsugamt
end
go
create view vw_slgsugamt as
   select m.examcode, m.examname, m.sugagrp, m.roomcode, m.rsltunit, d.sort
     from slxitemt m, slgcommt d
    where m.examcode = d.codename
      and d.codegubn = 'CODE'


