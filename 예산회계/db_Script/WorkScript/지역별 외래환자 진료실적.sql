select
--isnull(substring(z.zipcode,1,3),'999') as zipcode,
--isnull(z.sido || z.gugun, '±âÅ¸') as sidogugun,
z.sido || z.gugun as sidogugun,
sum(case when m.fstmedty = '0' and c.sex = 'M' then 1 else 0 end) as sinwhanman,
sum(case when m.fstmedty = '0' and c.sex = 'F' then 1 else 0 end) as sinwhanwoman,
sum(case when m.fstmedty = '1' and c.sex = 'M' then 1 else 0 end) as chojinman,
sum(case when m.fstmedty = '1' and c.sex = 'F' then 1 else 0 end) as chojinwoman,
sum(case when m.fstmedty = '2' and c.sex = 'M' then 1 else 0 end) as jaejinman,
sum(case when m.fstmedty = '2' and c.sex = 'F' then 1 else 0 end) as jaejinwoman,
sum(case when m.pattype like '5%' then 1 else 0 end) as ilban,
sum(case when m.pattype like '4%' then 1 else 0 end) as jabo,
sum(case when m.pattype like '2%' then 1 else 0 end) as boho,
sum(case when m.pattype like '1%' then 1 else 0 end) as bohum
from appatbat c, apoejubt m, gazipnot z
where m.patno = c.patno
and c.zipcode = z.zipcode
and m.meddate >= convert(date,'2005/12/01')
and m.meddate < dateadd(day, 1, convert(date,'2005/12/01'))
and m.serial >= 0
and isnull(m.rejtyn,'N') = 'N'
group by z.sido, z.gugun

--select * from apoejubt m where m.meddate >= convert(date,'2005/12/01') and m.meddate < dateadd(day, 1, convert(date,'2005/12/01'))


