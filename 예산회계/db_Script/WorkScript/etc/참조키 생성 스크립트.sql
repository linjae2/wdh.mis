ALTER TABLE GCPSLPFT ADD constraint gccacctt_fk foreign key (ACCT_CD) references GCCACCTT(ACCT_CD)



    select obj.id, obj.name, Num_referential_constraints =
        (select count(*) from sysreferences
            where reftabid = obj.id and pmrydbname is NULL)
        +
        (select count(*) from sysreferences
            where tableid = obj.id and frgndbname is NULL
            and not (reftabid = obj.id and pmrydbname is NULL))

    from sysobjects obj
    where ( obj.sysstat2 & 3  != 0 ) and ( obj.type = "U" )
    order by Num_referential_constraints desc




select * from sysindexes where id = object_id('GCCACCTT')
select * from sysindexes where id = object_id('GCPSLPFT')
select * from sysconstraints where tableid = object_id('GCPSLPFT')
select * from sysreferences where tableid = object_id('GCPSLPFT')
select * from sysreferences where reftabid = object_id('GCCACCTT')

sp_helpindex 'GCCACCTT'
sp_helpconstraint 'GCPSLPFT'
sp_help 'GCCACCTT'

sp_helptext 'GCCACCTT'


ALTER TABLE GCPSLPFT ADD constraint gccacctt_fk foreign key (ACCT_CD) references GCCACCTT(ACCT_CD)

select d.name, 'ALTER TABLE ' + t.name + ' ADD CONSTRAINT ' + d.name + ' FOREIGN KEY(' + c.name + ') REFERENCES ' + r.name + '(' + c.name + ')'
from sysreferences m, sysobjects d, sysobjects t, sysobjects r, syscolumns c
where m.tableid = object_id('GCPSLPFT')
and c.id = object_id('GCPSLPFT')
and c.colid = m.fokey1
and t.id = c.id
and m.constrid = d.id
and m.reftabid = r.id


select d.name, 'ALTER TABLE ' + t.name + ' ADD CONSTRAINT ' + d.name + ' FOREIGN KEY(' + k.keys + ') REFERENCES ' + r.name + '(' + k.keys + ')'
  from sysreferences m, sysobjects d, sysobjects t, sysobjects r, (
       select m.tableid,
              max(case when c.colid = m.fokey1 then c.name else '' end)+
              max(case when c.colid = m.fokey2 then ','+c.name else '' end)+
              max(case when c.colid = m.fokey3 then ','+c.name else '' end)+
              max(case when c.colid = m.fokey4 then ','+c.name else '' end)+
              max(case when c.colid = m.fokey5 then ','+c.name else '' end)+
              max(case when c.colid = m.fokey6 then ','+c.name else '' end)+
              max(case when c.colid = m.fokey7 then ','+c.name else '' end) as keys
         from sysreferences m, syscolumns c
        where m.tableid = object_id('GEMDPODT')
          and c.id = object_id('GEMDPODT')
        group by m.tableid ) k
 where m.tableid = object_id('GEMDPODT')
   and m.tableid = k.tableid
   and t.id = m.tableid
   and m.constrid = d.id
   and m.reftabid = r.id






gccacctt_fk	1726678218
select * from sysobjects where name like 'gccacctt_fk%'


select * from sysreferences where name like 'GCPSLPFT%'

select * from sysconstraints where constrid = 1726678218

select * from sysindexes where id in (1726678218,	1037959743,	961435468)

select name from sysobjects where id = 1037959743


SELECT  id,           /* Flag for row in sysobjects found */
        (sysstat  & 16) as clust,    /* Flag for clustered index */
        (sysstat  & 32) as non_clust,    /* Flag for non-clustered index */
        ckfirst as constrid,        /* Flag for table check constraint */
        (sysstat2 & 4) as keycnt, /* Flag for > 1 table check constr */
        (sysstat2 & 2) as pmytabid, /* Flag for foreign key constraint */
        (sysstat2 & 1) as freftabid  /* Flag for referenced table constr*/
FROM sysobjects
WHERE id = object_id('GCCACCTT')


    IF (@indstat2 & 1 = 1)
    BEGIN
        SELECT @inddesc = @inddesc + ", FOREIGN REFERENCE"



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
-- and aa.name = 'aif0204t'
 and aa.id = 2148072
 and aa.type = 'U'

select * from sysconstraints where constrid = 18148129

select * from sysobjects where id = 18148129

select obj1.name, obj2.name, obj3.name
from sysreferences ref, sysobjects obj1, sysobjects obj2, sysobjects obj3
            where constrid = obj1.id
              and tableid  = obj2.id
              and reftabid = obj3.id
              and pmrydbname is NULL
              and reftabid = object_id('mdxdrugg')


 -- 참조키 컬럼목록을 조회한다.
 select aa.name as tname,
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
  where bb.id = aa.id
    and bb.status2 & 1 = 1
    and aa.id = object_id('mdxdrugg')
    and aa.type = 'U'

 -- 참조키 명칭을 조회한다.
    SELECT name, id, *
      FROM sysindexes
     WHERE id = object_id('mdxdrugg')
       AND status2 & 1 = 1





