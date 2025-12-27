-----------------------------------------------------------------------------

-- DDL for View 'SNUDH_OCS.dbo.vw_acoepayt_sum_001'

-----------------------------------------------------------------------------
print 'Creating View vw_acoepayt_sum_001'

go

use OCS

go

setuser 'dbo'

go

create view vw_acoepayt_sum_001 as

select a.meddate,
       a.meddept,
       b.deptname,
       a.patno,
       a.pattype,
       a.meddr,
       c.workdept,
       a.totamt,
       a.spcamt,
       a.cardamt1,
       a.cashamt,
       a.changecd,
       a.rcpdate,
       a.rcpamt,
       a.misuamt,
       case a.changecd when '4' then
       a.rcpamt else 0
       end  rcpamt1,      --미수입금

       case when a.changecd <> '4' then
       a.rcpamt else 0
       end  rcpamt2,      --진료수입
--==============================================================================================
       case when a.changecd <> '4' and left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then
           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0
       end rcpamt3,  --일반 진료수입

       case when a.changecd <> '4' and left(pattype,1) = '1' and left(a.patno,1) <> 'S' then
           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0
       end rcpamt4,  --보험 진료수입

       case when a.changecd <> '4' and left(pattype,1) = '2' and left(a.patno,1) <> 'S' then
           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0
       end rcpamt5,  --보호 진료수입

       case when a.changecd <> '4' and left(pattype,1) = '4' and left(a.patno,1) <> 'S' then
           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0
       end rcpamt6,  --자보 진료수입

       case when a.changecd <> '4' and left(a.patno,1) = 'S' then
           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0
       end rcpamt7,  --수탁 진료수입

       case when a.changecd <> '4' and left(a.patno,1) <> 'S' then
           isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) else 0
       end rcpamt8,  --선택진료 수입

--==============================================================================================

       case when a.changecd = '4' and left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then
           isnull(a.misuamt,0) * -1  else 0
       end rcpamt9,  --일반 미수회입

       case when a.changecd = '4' and left(pattype,1) = '1' and left(a.patno,1) <> 'S' then
            isnull(a.misuamt,0) * -1 else 0
       end rcpamt10,  --보험 미수회입

       case when a.changecd = '4' and left(pattype,1) = '2' and left(a.patno,1) <> 'S' then
           isnull(a.misuamt,0) * -1 else 0
       end rcpamt11,  --보호 미수회입

       case when a.changecd = '4' and left(pattype,1) = '4' and left(a.patno,1) <> 'S' then
           isnull(a.misuamt,0) * -1 else 0
       end rcpamt12,  --자보 미수회입

       case when a.changecd = '4' and left(a.patno,1) = 'S' then
           isnull(a.misuamt,0) * -1 else 0
       end rcpamt13,  --수탁 미수회입

       case when a.changecd = '4' and left(a.patno,1) <> 'S' then
          (isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) * -1 else 0
       end rcpamt14,  --선택 미수회입

--==============================================================================================
       case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then
           a.misuamt else 0
       end rcpamt15,  --일반 미수발생금

       case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S' then
           a.misuamt else 0
       end rcpamt16,  --보험 미수발생금

       case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S' then
           a.misuamt else 0
       end rcpamt17,  --보호 미수발생금

       case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S' then
           a.misuamt else 0
       end rcpamt18,  --자보 미수발생금

       case when left(a.patno,1) = 'S' then
           a.misuamt else 0
       end rcpamt19,  --수탁 미수발생금

       case when left(a.patno,1) <> 'S' then
           isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)  else 0
       end rcpamt20,  --선택 미수발생금
--==============================================================================================
       case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then
         a.totamt
       else 0
       end  spcamt1,   --일반 총금액

       case when left(a.pattype,1)= '5' and left(a.patno,1) <> 'S' then
         a.spcamt
       else 0
       end  spcamt2,   --일반 선택진료비

       case when left(a.pattype,1) = '5' and left(a.patno,1) = 'S' then
         a.totamt
         else 0
       end  spcamt3, --일반 수탁금액

       case when left(a.pattype,1)= '5' and left(a.patno,1) <> 'S' then
         a.misuamt
       else 0
       end spcamt4,   --일반 미수금액

       case when left(a.pattype,1)= '1' and left(a.patno,1) <> 'S' then
         a.totamt
       else 0
       end  spcamt5,  --보험 총금액

       case when left(a.pattype,1)= '1' and left(a.patno,1) <> 'S' then
         a.spcamt
       else 0
       end  spcamt6,   --보험 선택진료비

       case when left(a.pattype,1)= '5' and left(a.patno,1) = 'S' then
         a.totamt
       else 0
       end  spcamt7,   --보험 수탁 종 금액

       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then
         a.misuamt
       else 0
       end spcamt8,    --보호 미수금액

       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then
         a.totamt
       else 0
       end  spcamt9,   --보호 총금액

       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then
         a.spcamt
       else 0
       end  spcamt10,  --보호 선택진료비

       case when left(a.pattype,1)= '2' and left(a.patno,1) = 'S' then
         a.totamt
       else 0
       end  spcamt11,   --보호 수탁 총금액

       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then
         a.misuamt
       else 0
       end spcamt12,    --보호 미수금액

       case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then
         a.totamt
       else 0
       end  spcamt13,   --자보 총금액

       case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then
         a.spcamt
       else 0
       end  spcamt14,   --자보 선택진료비

       case when left(a.pattype,1)= '4' and left(a.patno,1) = 'S' then
         a.totamt
       else 0
       end  spcamt15,   --자보 수탁금액

       case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then
         a.misuamt
       else 0
       end spcamt16,     --자보 미수금액

       a.reqamt,
       a.jangamt,
       a.requniamt,

       case left(a.pattype,1) when '5'
       then case left(a.patno,1) when 'S' then 0 else
         (isnull(a.reqamt,0)+isnull(a.jangamt,0)) end
       else 0 end insamt1, --일반 급여 총금액

       case left(a.pattype,1) when '1'
       then case left(a.patno,1) when 'S' then 0 else
         (isnull(a.reqamt,0)+isnull(a.jangamt,0)) end
       else 0 end insamt2, --보험 급여 총금액

       case left(a.pattype,1) when '2'
       then case left(a.patno,1) when 'S' then 0 else
        (isnull(a.reqamt,0)+isnull(a.jangamt,0)) end
        else 0 end insamt3, --보호 급여 총금액

       case left(a.pattype,1) when '4'
       then case left(a.patno,1) when 'S' then 0 else
        (isnull(a.reqamt,0)+isnull(a.jangamt,0)+isnull(a.requniamt,0)) end
       else 0 end insamt4, --자보 급여 총금액

       case left(a.patno,1) when 'S'
       then (isnull(a.reqamt,0)+isnull(a.jangamt,0)) else 0 end insamt5, --수탁 총금액
       a.dcamt,
       a.spdcamt,
--=========================================================================================
       case left(a.pattype,1) when '5' then
         case left(a.patno,1) when 'S' then
         0 else isnull(a.dcamt,0)
         end
       else 0 end dcamt1, --일반 할인금액

       case left(a.pattype,1) when '1' then
         case left(a.patno,1) when 'S' then
          0 else isnull(a.dcamt,0)
         end
       else 0 end dcamt2, --보험 할인금액

       case left(a.pattype,1) when '2' then
         case left(a.patno,1) when 'S' then
         0 else isnull(a.dcamt,0)
         end
       else 0 end dcamt3,  --보호 할인금액

       case left(a.pattype,1) when '4' then
         case left(a.patno,1) when 'S' then
         0 else isnull(a.dcamt,0)
         end
       else 0 end dcamt4,   --자보 할인금액

       case left(a.patno,1) when 'S' then
         0 else isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)
       end dcamt6,   --선택진료 할인금액

       case left(a.patno,1) when 'S' then
         (isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) else 0 end dcamt5,    --수탁할인금액
--================================================================================================================
       a.spcmdcamt,
       a.spcmamt,
       a.spcmisuamt,
       a.spcmmisuamt
 from acoepayt a, codeptmt b, cousermt c
where a.meddept *= b.meddept
  and a.meddr *= c.userid

go

setuser

go



