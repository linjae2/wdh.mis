/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_slx_update_rslt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 14 2006  4:29PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_slx_update_rslt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_slx_update_rslt')
begin
    DROP procedure sp_slx_update_rslt
end
gocreate procedure sp_slx_update_rslt (@i_spcid varchar(11),@i_patno varchar(8) ,@i_examcode varchar(10) ,@i_rslt varchar(20),@i_editid varchar(7) )
as
     update slxblwkt
       set rslt1    = @i_rslt,
           jinstat  = 'D',
           rsltdate = getdate(),
           examtech = @i_editid
     where
       spcid    = @i_spcid
       and examcode = @i_examcode

     update slxpastt
       set rslt1    = @i_rslt,
           jinstat  = 'D',
           rsltdate = getdate(),
           examtech = @i_editid
     where
       spcid    = @i_spcid
       and examcode = @i_examcode

