/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_apoejubt_003                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 25 2006 11:47AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_apoejubt_003                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_apoejubt_003')
begin
    DROP procedure vw_apoejubt_003
end
go
create view vw_apoejubt_003 as

select a.meddept   meddept,
       c.deptname  deptname,
       a.patno     patno,
       a.meddate   meddate,
       a.rejtyn    rejtyn,
       a.meddr     meddr,
       a.fstmedty  fstmedty,
       case a.fstmedty when '0' then 1 else 0 end fstmedty1,
       case a.fstmedty when '1' then 1 else 0 end fstmedty2,
       case a.fstmedty when '2' then 1 else 0 end fstmedty3,
       case left(a.pattype,1) when '5' then
              case a.fstmedty when '0' then 1 else 0 end
       else 0
       end patfst1,
       case left(a.pattype,1) when '5' then
              case a.fstmedty when '1' then 1 else 0 end
       else 0
       end patfst2,
       case left(a.pattype,1) when '5' then
              case a.fstmedty when '2' then 1 else 0 end
       else 0
       end patfst3,
       case left(a.pattype,1) when '1' then
              case a.fstmedty when '0' then 1 else 0 end
       else 0
       end patfst4,
       case left(a.pattype,1) when '1' then
              case a.fstmedty when '1' then 1 else 0 end
       else 0
       end patfst5,
       case left(a.pattype,1) when '1' then
              case a.fstmedty when '2' then 1 else 0 end
       else 0
       end patfst6,
       case left(a.pattype,1) when '2' then
              case a.fstmedty when '0' then 1 else 0 end
       else 0
       end patfst7,
       case left(a.pattype,1) when '2' then
              case a.fstmedty when '1' then 1 else 0 end
       else 0
       end patfst8,
       case left(a.pattype,1) when '2' then
              case a.fstmedty when '2' then 1 else 0 end
       else 0
       end patfst9,
       case left(a.pattype,1) when '4' then
              case a.fstmedty when '0' then 1 else 0 end
       else 0
       end patfst10,
       case left(a.pattype,1) when '4' then
              case a.fstmedty when '1' then 1 else 0 end
       else 0
       end patfst11,
       case left(a.pattype,1) when '4' then
              case a.fstmedty when '2' then 1 else 0 end
       else 0
       end patfst12,
      a.pattype   pattype,
      case left(a.pattype,1) when '5' then 1 else 0 end pattype1,
      case left(a.pattype,1) when '1' then 1 else 0 end pattype2,
      case left(a.pattype,1) when '2' then 1 else 0 end pattype3,
      case left(a.pattype,1) when '4' then 1 else 0 end pattype4,
      a.spcdryn   spcdryn,
      case a.spcdryn when 'Y' then 1 else 0 end spcdryn1,
      case a.spcdryn when 'N' then 1 else 0 end spcdryn2,

      case left(a.pattype,1) when '5' then
             case a.spcdryn when 'Y' then 1 else 0 end
      else 0
      end patspc1,
      case left(a.pattype,1) when '5' then
             case a.spcdryn when 'N' then 1 else 0 end
      else 0
      end patspc2,

      case left(a.pattype,1) when '1' then
            case a.spcdryn when 'Y' then 1 else 0 end
      else 0
      end patspc3,
      case left(a.pattype,1) when '1' then
             case a.spcdryn when 'N' then 1 else 0 end
      else 0
end patspc4,

      case left(a.pattype,1) when '2' then
            case a.spcdryn when 'Y' then 1 else 0 end
      else 0
      end patspc5,
      case left(a.pattype,1) when '2' then
             case a.spcdryn when 'N' then 1 else 0 end
else 0
      end patspc6,

      case left(a.pattype,1) when '4' then
            case a.spcdryn when 'Y' then 1 else 0 end
      else 0
      end patspc7,
      case left(a.pattype,1) when '4' then
             case a.spcdryn when 'N' then 1 else 0 end
      else 0
      end patspc8,

       case a.fstmedty when '0' then
            case a.spcdryn when 'Y' then 1 else 0 end
       else 0
       end fstspc1,

       case a.fstmedty when '0' then
            case a.spcdryn when 'N' then 1 else 0 end
       else 0
       end fstspc2,

       case a.fstmedty when '1' then
            case a.spcdryn when 'Y' then 1 else 0 end
       else 0
       end fstspc3,

       case a.fstmedty when '1' then
            case a.spcdryn when 'N' then 1 else 0 end
       else 0
       end fstspc4,

       case a.fstmedty when '2' then
           case a.spcdryn when 'Y' then 1 else 0 end
       else 0
       end fstspc5,
       case a.fstmedty when '2' then
            case a.spcdryn when 'N' then 1 else 0 end
       else 0
       end fstspc6,
      a.medyn     medyn,
      case a.medyn when 'Y' then 1 else 0 end medyn1,
      b.citizen1  citizen1,
      case a.fstmedty when '0' then
             case b.sex when 'M' then 1 else 0 end
      else 0
      end sexm1,
      case a.fstmedty when '0' then
             case b.sex when 'F' then 1 else 0 end
      else 0
      end sexf2,
      case a.fstmedty when '1' then
             case b.sex when 'M' then 1 else 0 end
      else 0
      end sexm3,
      case a.fstmedty when '1' then
             case b.sex when 'F' then 1 else 0 end
      else 0
      end sexf4,
      case a.fstmedty when '2' then
             case b.sex when 'M' then 1 else 0 end
      else 0
      end sexm5,
      case a.fstmedty when '2' then
             case b.sex when 'F' then 1 else 0 end
      else 0
      end sexf6,
      case b.sex when 'M' then 1 else 0 end sex1,
      case b.sex when 'F' then 1 else 0 end esx2,
      b.sex       sex,
      b.zipcode   zipcode,
      d.workdept,
      a.patsec
from apoejubt a, appatbat b, codeptmt c, cousermt d
where a.patno = b.patno
  and a.meddept = c.meddept
  and a.meddr *= d.userid
  and isnull(a.rejtyn, 'N') = 'N'
  and a.patsec <> 'C'
--  and a.meddate > dateadd(mm,-5,getdate())


