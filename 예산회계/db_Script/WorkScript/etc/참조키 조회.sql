/********************************************************************/
/* 연결정보 : Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=SNUDH_OCS;Password="";User ID=sa;Data Source="";Extended Properties="ider=Sybase.ASEOLEDBProvider.2";Server Name=172.16.90.236;Network Protocol=Winsock;Server Port Address=3000;HA Server Name="";HA Server Port Address="";Character Set="";Language="";Application Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Error Behavior=MS Compatible;Print Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement Only;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root File Name="";Interfaces File="";Interfaces File Server Name="";EnableSPColumnTypes=True;TruncateTimeTypeFractions=1*/
/* 상위폼명 : */
/* 실행시간 : 2005-12-29 21:24:31*/
/*********************************************************************/
 select d.name, ' ALTER TABLE ' + t.name + ' ADD CONSTRAINT ' + d.name + ' FOREIGN KEY(' + k.keys + ')REFERENCES ' + r.name + '(' + j.keys + ') '
   from sysreferences m, sysobjects d, sysobjects t, sysobjects r, (
        select m.tableid,
               max(case when c.colid = m.fokey1 then        c.name else '' end)+
               max(case when c.colid = m.fokey2 then ', '+c.name else '' end)+
               max(case when c.colid = m.fokey3 then ', '+c.name else '' end)+
               max(case when c.colid = m.fokey4 then ', '+c.name else '' end)+
               max(case when c.colid = m.fokey5 then ', '+c.name else '' end)+
               max(case when c.colid = m.fokey6 then ', '+c.name else '' end)+
               max(case when c.colid = m.fokey7 then ', '+c.name else '' end) as keys
          from sysreferences m, syscolumns c
         where m.tableid = c.id
        -- where m.tableid = object_id('acicasht')
         group by m.tableid ) k, (
        select m.reftabid,
               max(case when c.colid = m.refkey1 then      c.name else '' end)+
               max(case when c.colid = m.refkey2 then ', '+c.name else '' end)+
               max(case when c.colid = m.refkey3 then ', '+c.name else '' end)+
               max(case when c.colid = m.refkey4 then ', '+c.name else '' end)+
               max(case when c.colid = m.refkey5 then ', '+c.name else '' end)+
               max(case when c.colid = m.refkey6 then ', '+c.name else '' end)+
               max(case when c.colid = m.refkey7 then ', '+c.name else '' end) as keys
          from sysreferences m, syscolumns c
         where m.reftabid = c.id
        -- where m.tableid = object_id('acicasht')
         group by m.reftabid ) j
  where --m.tableid = object_id('acicasht') and
     m.tableid = k.tableid and
     m.reftabid = j.reftabid
    and t.id = m.tableid
    and m.constrid = d.id
    and m.reftabid = r.id


