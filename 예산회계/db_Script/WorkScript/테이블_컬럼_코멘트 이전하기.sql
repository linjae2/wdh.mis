select
'insert into tabcomments values (object_id(''' + t.name + '''), ' + ', ''' + str_replace(m.comment,'''',' ') + ''', '''+ m.remarks + ''',''Y'')'
from tabcomments m, sysobjects t
where m.tableid = t.id

select
'insert into colcomments values (object_id(''' + t.name + '''), ' + convert(varchar,m.columnid) + ', ''' + str_replace(m.comment,'''',' ') + ''', '''+ m.remarks + ''')'
from colcomments m, syscolumns d, sysobjects t
where m.tableid = d.id
and m.columnid = d.colid
and m.tableid = t.id

