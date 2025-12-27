/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_slx_update_extra                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar  6 2006  4:56PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_slx_update_extra                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_slx_update_extra')
begin
    DROP procedure sp_slx_update_extra
end
gocreate procedure sp_slx_update_extra (@i_spcid varchar(11),@i_patno varchar(8) ,@i_editid varchar(7) )
as
  update slxexift
     set jinstat  = 'D',
         editid   = @i_editid,
         editdate = getdate()
     where spcid    = @i_spcid

  update slxspext
      set jinstat  = 'D'
    where spcid    = @i_spcid

  update mdoexamt
     set jinstat  = 'D',
         rsltdate = getdate(),
         rsltid   = @i_editid
   where patno    = @i_patno
     and spcid1   = @i_spcid

