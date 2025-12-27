
select case when a.accucd <> '31' and left(a.patno,1) <> 'S' and left(a.pattype,1) = '5' and left(isnull(custcd,'0'),1) <> '6' then --일반
            a.addamt else 0
       end addamt1,
       case when a.accucd <> '31' and left(a.patno,1) <> 'S' and left(isnull(custcd,'0'),1) <> '6' then  --선택
            a.spcprice else 0
       end addamt2,
       case when a.accucd <> '31' and left(a.patno,1) <> 'S' and left(a.pattype,1) = '1' and left(isnull(custcd,'0'),1) <> '6' then  --보험
            a.addamt else 0
       end addamt3,
       case when a.accucd <> '31' and left(a.patno,1) <> 'S' and left(a.pattype,1) = '2' and left(isnull(custcd,'0'),1) <> '6' then  -- 보호
            a.addamt else 0
       end addamt4,
       case when a.accucd <> '31' and left(a.patno,1) <> 'S' and left(a.pattype,1) = '4' and left(isnull(custcd,'0'),1) <> '6' then  --자보
            a.addamt else 0
       end addamt5,
       case when a.accucd <> '31' and left(a.patno,1) <> 'S' and left(a.pattype,1) = '3' and left(isnull(custcd,'0'),1) <> '6' then  -- 산재
            a.addamt else 0
       end addamt6,
       case when a.accucd <> '31' and left(a.patno,1) <> 'S' and left(a.pattype,1) = '3' and left(isnull(custcd,'0'),1) = '6' then  --연구용환자
            a.addamt else 0
       end addamt7
from acoecalt a, apoejubt b
where a.rcpdate >= '2006-02-22 00:00:00'
  and a.rcpdate <= '2006-02-22 23:59:59'
  and a.patno = b.patno
  and a.meddate = b.meddate
  and isnull(b.rejtyn,'N') = 'N'
  and isnull(a.rejtyn,'N') = 'N'




