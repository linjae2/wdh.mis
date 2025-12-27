
--중복건 검사자료 생성.
SELECT BUD_DTE, ACCT_CD, COST_UNT, BUD_CD, ROWNO, BUD_SEQ, ESTI_MONY
--INTO GCBGAGRT2
     from GCBGAGRT
         where BUD_DTE    >= '2006'
           AND BUD_REQ_NO like '2006____1%'
           AND BUD_CD IN ('1','2')
           and BUD_SEQ    = 3
GROUP BY BUD_DTE, ACCT_CD, COST_UNT, BUD_CD, ROWNO, BUD_SEQ, ESTI_MONY
HAVING COUNT(*) > 1


-- 중복건 검사.
SELECT * FROM GCBGAGRT M
WHERE EXISTS ( SELECT 1 FROM GCBGAGRT2 D
               WHERE D.BUD_DTE = M.BUD_DTE
               AND D.ACCT_CD = M.ACCT_CD
               AND D.COST_UNT = M.COST_UNT
               AND D.BUD_CD = M.BUD_CD
               AND D.ROWNO = M.ROWNO
               AND D.BUD_SEQ = M.BUD_SEQ
               AND D.ESTI_MONY = M.ESTI_MONY)


--DELETE FROM GCBGAGRT WHERE BUD_DTE >= '2006' AND WORK_VALUE = 'X'


--DROP TABLE GCBGAGRT2




SELECT * FROM sysobjects
where name like 'GCBGAGRT%'
AND type = 'U'

drop table



select * from GCBGAGRT_CONV
