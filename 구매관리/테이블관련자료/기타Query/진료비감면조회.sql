select * from GAINSAMT_FAMILLY
WHERE NM LIKE '강완%'
and GUBN = 'SNU'


select * from ocs..cousermt
where userid = 'D0005'


select * from GAINSAMT_FAMILLY
WHERE ID = '20420'

select * from GAINSAMT_FAMILLY
WHERE FAMLY_NM LIKE '이윤형'


select o.userid, o.password, m.PWD, o.hname
from ocs..cousermt o, GAINSAMT m
where o.userid like '%'
and m.ID = o.userid
and m.PWD <> o.password




select * from GAINSAMT_OTHER
WHERE NM LIKE '강완%'



