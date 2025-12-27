/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_slx_order_list                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar  6 2006  4:34PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_slx_order_list                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_slx_order_list')
begin
    DROP procedure sp_slx_order_list
end
go
create procedure sp_slx_order_list (@in_spcid varchar(11))
as
    select distinct
    a.roomcode,
    a.meddept,
    a.spcid,
    a.patno,
    d.patname,
    a.examcode,
    a.ordseqno,
    c.examname,
    d.sex ,
    convert(char(3),datediff(month, d.birthday,getdate())/12) age,
    a.jinstat,
    a.areano
 from slxitemt c, slxblwkt a, appatbat d
where a.spcid =@in_spcid
 and a.jinstat in ('C','D')
  and a.examcode = c.examcode
  and a.patno=d.patno
order by a.areano , a.spcid

