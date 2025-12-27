 select a.id as TABLEID, b.colid as COLUMNID, a.name as TNAME, b.name AS CNAME, 
 f.comment as TCOMMENT, f.remarks as TREMARKS, 
 e.comment as COMMENT, e.remarks as REMARKS, d.name AS DATATYPE, 
 b.length AS LENGTH, b.prec AS PREC, b.scale AS SCALE, b.status AS STATUS, 
 case when b.status = 8 then '' else 'N' end AS NULLYN, 
 case when b.name = c.cname1 or 
                                  b.name = c.cname2 or 
                                  b.name = c.cname3 or 
                                  b.name = c.cname4 or 
                                  b.name = c.cname5 or 
                                  b.name = c.cname6 or 
                                  b.name = c.cname7 or 
                                  b.name = c.cname8 or 
                                  b.name = c.cname9 or 
                                  b.name = c.cname10 then 'PK' else '' end as PK, 
 'S' AS FLAG 
 from sysobjects a, syscolumns b, systypes d,( 
 select      aa.name as tname, 
             isnull(index_col(aa.name, indid, 1),'') + case when keycnt > 1 then '' else '' end cname1, 
             isnull(index_col(aa.name, indid, 2),'') + case when keycnt > 2 then '' else '' end cname2, 
             isnull(index_col(aa.name, indid, 3),'') + case when keycnt > 3 then '' else '' end cname3, 
             isnull(index_col(aa.name, indid, 4),'') + case when keycnt > 4 then '' else '' end cname4, 
             isnull(index_col(aa.name, indid, 5),'') + case when keycnt > 5 then '' else '' end cname5, 
             isnull(index_col(aa.name, indid, 6),'') + case when keycnt > 6 then '' else '' end cname6, 
             isnull(index_col(aa.name, indid, 7),'') + case when keycnt > 7 then '' else '' end cname7, 
             isnull(index_col(aa.name, indid, 8),'') + case when keycnt > 8 then '' else '' end cname8, 
             isnull(index_col(aa.name, indid, 9),'') + case when keycnt > 9 then '' else '' end cname9, 
             isnull(index_col(aa.name, indid, 10),'') cname10 
 from sysindexes bb, sysobjects aa 
 where bb.id = object_id(aa.name) 
 and bb.indid > 0 
 and bb.status & 2048 = 2048 
 and bb.status2 & 2 = 2 
 and aa.name = 'BACK_GEMAVPRT_20041104'
 and aa.type = 'U' 
 ) c, colcomments e, tabcomments f 
 where a.id = b.id 
 and b.usertype = d.usertype 
 and a.name *= c.tname 
 and b.id *= f.tableid 
 and b.id *= e.tableid 
 and b.colid *= e.columnid 
 and a.name = 'BACK_GEMAVPRT_20041104'
 and a.type = 'U' 
 order by a.name, b.colid 
