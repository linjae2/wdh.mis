set rowcount 500

select DISTINCT 'UPDATE ' + m.name + ' SET ' + d.name + ' = ''113249'' WHERE ' + d.name + ' = ''11324'' '
from sysobjects m, syscolumns d
--where (name like 'GC%' or name like 'GE%')
where m.id = d.id
and (d.name like '%ACCT_CD%' or d.name like '%ACCT_CD%')
order by m.name

select DISTINCT 'SELECT ' + d.name + ' AS OLD_CD FROM ' + m.name + ' WHERE ' + d.name + ' = ''11324'' ' + char(13) + char(10) + ' union all '+ char(13) + char(10)
from sysobjects m, syscolumns d
--where (name like 'GC%' or name like 'GE%')
where m.id = d.id
and (d.name like '%ACCT_CD%' or d.name like '%ACCT_CD%')
order by m.name


--CREATE TABLE CODE_CONV_DATA01 (TABCOMMENT VARCHAR(100), TABNAME VARCHAR(100), DATACNT INT)

select DISTINCT 'INSERT INTO CODE_CONV_DATA01 SELECT (select c.comment from tabcomments c where c.tableid = ' + convert(varchar,m.id) + ' ) tabcomment, ''' + m.name + ''' tabname, ' +
     ' count(*) datacnt FROM ' + m.name + ' m  ' +
       'WHERE ' + d.name + ' = ''11324'' ' + char(13) + 'GO'
from sysobjects m, syscolumns d
--where (name like 'GC%' or name like 'GE%')
where m.id = d.id
and (d.name like '%ACCT_CD%' or d.name like '%ACCT_CD%')
order by m.name


SELECT TABNAME, TABCOMMENT, DATACNT FROM CODE_CONV_DATA01 WHERE DATACNT > 0


set rowcount 0

