/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum610_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006 12:13PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum610_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum610_01')
begin
    DROP procedure sp_aorum610_01
end
go

create procedure sp_aorum610_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @patno varchar(8) = null,
  @rcpid varchar(8) = null,
  @misucd varchar(5) = null
)
as
begin

    /*
        미수발생대장
        외래 진료비 계약처별 후불(미수) 현황 - 수납기준
    */

    select a.mgrseqno MGRSEQNO,
           a.patno     PATNO,
           b.patname       PATNAME,
           a.owflag    OWFLAG,
           e.pattypnm     pattypnm,
           convert(char(10),a.meddate, 111) +' ' +
           convert(char(8), a.meddate, 108) MEDDATE,
           a.pattype       PATTYPE,
           a.typecd    TYPECD,
           isnull(a.misuamt,0) MISUAMT,
           a.misucd    MISUCD,
            f.custnm    custnm,
            g.deptname  deptname,
           convert(char(10), a.rsvdate, 111) RSVDATE,
           isnull(a.rcpamt,0) RCPAMT,
           a.repaycd       REPAYCD,
           a.jubtgubn      JUBTGUBN,
           a.remark    REMARK,
           a.cardamt1      CARDAMT1,
        b.citizen1+'-'+b.citizen2 CITIZEN,
           b.telno     TELNO,
           b.telno2    TELNO2,
           b.zipcode       ZIPCODE,
           b.sido+' '+b.gugun+' '+b.dong+' '+b.ri ADDRESS,
           b.address       ADDRESS1,
           t.meddept       MEDDEPT,
           isnull(a.spcmisuamt,0) SPCMISUAMT,
           isnull(a.spcmmisuamt,0) SPCMMISUAMT
      from acungmst a, appatbat b, apoejubt t, catypemt e,
           codeptmt g, cageyakt f
     where a.patno    = b.patno
       and a.patno    = t.patno
       AND left(a.patno,3) <> '009'
       and a.meddate  = t.meddate
       and a.misuamt > a.rcpamt
       and a.pattype = e.pattype
       and a.uncdate >= @fromdate || ' 00:00:00'
       and a.uncdate <= @todate   || ' 23:59:59'
       and a.custcd = f.custcd
       and t.meddept = g.meddept
       and a.owflag = 'O'
       and rtrim(t.rejtyn) is null
       and a.patno = isnull(rtrim(@patno), a.patno)
       and isnull(a.misucd,'*') = isnull(isnull(rtrim(@misucd),a.misucd),'*')
     order by t.meddept

end

