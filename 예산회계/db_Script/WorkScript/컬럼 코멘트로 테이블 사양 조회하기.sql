
select m.id, m.name, t.comment, d.colid, d.name, c.comment
from sysobjects m, syscolumns d, tabcomments t, colcomments c
where m.id = d.id
and m.id = t.tableid
and (m.name like '%pat%' or d.name like '%pat%')
and d.id = c.tableid
and d.colid = c.columnid
and c.comment like '%À¯Çü%'
order by m.name


