/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acippayt_001                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acippayt_001                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acippayt_001')
begin
    DROP procedure vw_acippayt_001
end
gocreate view vw_acippayt_001 as
 
select patno,
       admdate,
       rcpdate,
       pattype,
       dschdate,
       changecd,
       meddept,
       insamt,
       uniamt,
       spcamt,
       totamt,
       inownamt,
       ownamt,
   dcamt,
       dccode,
       spdcamt,
       spdccode,
       midamt,
       warranty,
       case left(pattype,1) when '5' then
       warranty else 0
       end warranty1,  --일반 보증금
       case left(pattype,1) when '1' then
       warranty else 0
       end warranty2,  --보험 보증금
       case left(pattype,1) when '2' then
       warranty else 0
       end warranty3,  --보호 보증금
       case left(pattype,1) when '4' then
       warranty else 0
       end warranty4,  --자보 보증금
       case left(pattype,1) when '5' then
       midamt else 0
       end midamt1,  --일반 중간납
       case left(pattype,1) when '1' then
       midamt else 0
       end midamt2,  --보험 중간납
       case left(pattype,1) when '2' then
   midamt else 0
       end midamt3,  --보호 중간납
       case left(pattype,1) when '4' then
       midamt else 0
       end midamt4,  --자보 중간납
       case left(pattype,1) when '5' then
       bldamt else 0
       end bldamt1,
       case left(pattype,1) when '1' then
       bldamt else 0
       end bldamt2,
       case left(pattype,1) when '2' then
       bldamt else 0
       end bldamt3,
       case left(pattype,1) when '4' then
       bldamt else 0
       end bldamt4,
       bldamt,
       rcpamt,
       rcptype,
       case rcptype when '1' then
       rcpamt else 0
       end rcpamt1, --외래정산금
       case rcptype when '2' then
       rcpamt else 0
       end rcpamt2, --보증금
       case rcptype when '3' then
   rcpamt else 0
       end rcpamt3, --중간납
       case rcptype when '4' then
       rcpamt else 0
       end rcpamt4, --가퇴원금
       case rcptype when '5' then
       rcpamt else 0
       end rcpamt5, --퇴원금
       case rcptype when '6' then
       rcpamt else 0
       end rcpamt6, --환불금
       case left(pattype,1) when '5'then
         case rcptype when '1' then
         rcpamt else 0
         end
       else 0
       end patrcpamt1, -- 일반 외래 정산금
       case left(pattype,1) when '5'then
         case rcptype when '2' then
         rcpamt else 0
         end
       else 0
       end patrcpamt2,  --일반 보증금
       case left(pattype,1) when '5'then
         case rcptype when '3' then
         rcpamt else 0
     end
       else 0
       end patrcpamt3,   --일반 중간납
       case left(pattype,1) when '5'then
         case rcptype when '4' then
         rcpamt else 0
         end
       else 0
       end patrcpamt4,  --일반 가퇴원금
       case left(pattype,1) when '5'then
         case rcptype when '5' then
         rcpamt else 0
         end
       else 0
       end patrcpamt5, --일반 퇴원금
       case left(pattype,1) when '5'then
         case rcptype when '6' then
         rcpamt else 0
         end
       else 0
       end patrcpamt6, --일반 환불금
       case left(pattype,1) when '1'then
         case rcptype when '1' then
         rcpamt else 0
         end
       else 0
       end patrcpamt7,
       case left(pattype,1) when '1'then
         case rcptype when '2' then
         rcpamt else 0
         end
       else 0
       end patrcpamt8,
       case left(pattype,1) when '1'then
         case rcptype when '3' then
         rcpamt else 0
         end
       else 0
       end patrcpamt9,
       case left(pattype,1) when '1'then
         case rcptype when '4' then
         rcpamt else 0
         end
       else 0
       end patrcpamt10,
       case left(pattype,1) when '1'then
         case rcptype when '5' then
         rcpamt else 0
         end
       else 0
       end patrcpamt11,
       case left(pattype,1) when '1'then
         case rcptype when '6' then
         rcpamt else 0
         end
       else 0
       end patrcpamt12,
       case left(pattype,1) when '2'then
         case rcptype when '1' then
         rcpamt else 0
         end
       else 0
       end patrcpamt13,
       case left(pattype,1) when '2'then
         case rcptype when '2' then
         rcpamt else 0
 end
       else 0
       end patrcpamt14,
       case left(pattype,1) when '2'then
         case rcptype when '3' then
         rcpamt else 0
         end
       else 0
       end patrcpamt15,
       case left(pattype,1) when '2'then
         case rcptype when '4' then
         rcpamt else 0
         end
       else 0
       end patrcpamt16,
       case left(pattype,1) when '2'then
         case rcptype when '5' then
         rcpamt else 0
         end
       else 0
       end patrcpamt17,
       case left(pattype,1) when '2'then
         case rcptype when '6' then
         rcpamt else 0
         end
       else 0
       end patrcpamt18,
       case left(pattype,1) when '4'then
         case rcptype when '1' then
         rcpamt else 0
         end
       else 0
       end patrcpamt19,
       case left(pattype,1) when '4'then
         case rcptype when '2' then
         rcpamt else 0
         end
       else 0
       end patrcpamt20,
       case left(pattype,1) when '4'then
         case rcptype when '3' then
         rcpamt else 0
         end
       else 0
       end patrcpamt21,
       case left(pattype,1) when '4'then
         case rcptype when '4' then
         rcpamt else 0
         end
       else 0
       end patrcpamt22,
       case left(pattype,1) when '4'then
         case rcptype when '5' then
         rcpamt else 0
         end
       else 0
       end patrcpamt23,
       case left(pattype,1) when '4'then
         case rcptype when '6' then
         rcpamt else 0
         end
       else 0
       end patrcpamt24
from acippayt
where isnull(rejtyn, 'N') = 'N'

