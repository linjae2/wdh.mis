/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_slx_get_last                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar  6 2006  5:29PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_slx_get_last                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_slx_get_last')
begin
    DROP procedure sp_slx_get_last
end
gocreate procedure sp_slx_get_last (@i_spcid varchar(11),@i_patno varchar(8) ,@i_examcode varchar(10) ,@i_rslt varchar(20),@i_editid varchar(7) )
as
     declare @p_rslt  varchar(20),
             @p_rsltdate datetime

     select @p_rslt=rslt1 ,@p_rsltdate=rsltdate from slxpastt where patno=@i_patno and examcode=@i_examcode and jinstat='E' order by rsltdate desc


     update slxblwkt
       set rslt1    = @i_rslt,
           jinstat  = 'D',
           rsltdate = getdate(),
           examtech= @i_editid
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

