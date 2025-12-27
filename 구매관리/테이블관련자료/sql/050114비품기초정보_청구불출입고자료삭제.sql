begin transaction

--select distinct TOUT_CLS, DEPT_CD, YR, SEQ
delete
 from     GEUSDODT
 where exists
 (select 1
    from GEUSDOCT  A
   where A.DEPT_CD = '14AA'
     and A.YR = '2004'
     and A.TOUT_DTE = '2004-09-01'
     and A.ID = 'GE001'
     and GEUSDODT.TOUT_CLS = A.TOUT_CLS
     and GEUSDODT.DEPT_CD  = A.DEPT_CD
     and GEUSDODT.YR       = A.YR
     and GEUSDODT.SEQ      = A.SEQ )



--select 1
delete
    from GEUSDOCT  A
   where A.DEPT_CD = '14AA'
     and A.YR = '2004'
     and A.TOUT_DTE = '2004-09-01'
     and A.ID = 'GE001'



--select distinct PUTIN_CLS, DEPT_CD, YR, SEQ
delete
  from     GEUSDIDT
 where exists
 (select 1
    from GEUSDICT  A
   where A.DEPT_CD = '14AA'
     and A.YR = '2004'
     and A.PUTIN_DTE = '2004-09-01'
     and A.ID = 'GE001'
     and GEUSDIDT.PUTIN_CLS = A.PUTIN_CLS
     and GEUSDIDT.DEPT_CD  = A.DEPT_CD
     and GEUSDIDT.YR       = A.YR
     and GEUSDIDT.SEQ      = A.SEQ )



--select 1
delete
    from GEUSDICT  A
   where A.DEPT_CD = '14AA'
     and A.YR = '2004'
     and A.PUTIN_DTE = '2004-09-01'
     and A.ID = 'GE001'





--select distinct DMD_CLS, DEPT_CD, YR, SEQ
delete
  from     GEREQDET
 where exists
 (select 1
    from GEREQCMT  A
   where A.YR = '2004'
     and A.DMD_DTE = '2004-09-01'
     and A.ID = 'GE001'
     and GEREQDET.DMD_CLS = A.DMD_CLS
     and GEREQDET.DEPT_CD  = A.DEPT_CD
     and GEREQDET.YR       = A.YR
     and GEREQDET.SEQ      = A.SEQ )



--select 1
delete
    from GEREQCMT  A
   where A.YR = '2004'
     and A.DMD_DTE = '2004-09-01'
     and A.ID = 'GE001'

rollback transaction
