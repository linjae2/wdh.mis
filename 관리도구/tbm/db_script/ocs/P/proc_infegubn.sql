/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : proc_infegubn                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006  2:57PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : proc_infegubn                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'proc_infegubn')
begin
    DROP procedure proc_infegubn
end
gocreate procedure proc_infegubn
as
begin
  declare @icdtcode varchar(10),
          @infegubn varchar(1)
 
  declare siicdmst_infegubn_qry cursor for
    select icdtcode, infegubn
      from siicdmst_old
      where rtrim(infegubn) is not null
 
  open siicdmst_infegubn_qry
 
  fetch siicdmst_infegubn_qry into @icdtcode, @infegubn
 
  while @@sqlstatus = 0 begin
    update siicdmst
      set infegubn = @infegubn
      where icdtcode = @icdtcode
 
    fetch siicdmst_infegubn_qry into @icdtcode, @infegubn
  end
 
  close siicdmst_infegubn_qry
 
  deallocate cursor siicdmst_infegubn_qry
 
  commit
end
 

