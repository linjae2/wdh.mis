SELECT C.COST_UNT                                      COST_UNT ,
        C.HOSPI                                         HOSPI    ,
        C.ACCT_CD                                       ACCT_CD  ,
        C.BUD_CD                                        BUD_CD   ,
        CONVERT(VARCHAR(4), C.BUD_SEQNO)                BUD_SEQNO,
        ISNULL(C.COMMENTS,'')                         COMMENTS ,
        ISNULL(C.PRE_COMMENTS,'')                     PRE_COMMENTS,
        ISNULL(C.CHG_RSN,'')                          CHG_RSN  ,
        ISNULL(C.CTRL_RSN,'')                         CTRL_RSN ,
        FLOOR(ISNULL(C.PRE_ALLO_MONY /1000, 0))         PRE_ALLO_MONY,
        FLOOR(ISNULL(C.REQ_MONY /1000, 0))              REQ_MONY ,
        FLOOR(ISNULL(C.CTRL_MONY/1000, 0))              CTRL_MONY,
        FLOOR(ISNULL(C.ALLO_MONY/1000, 0))              ALLO_MONY,
        FLOOR(ISNULL(C.Q1/1000, 0))                     REQ_Q1   ,
        FLOOR(ISNULL(C.Q2/1000, 0))                     REQ_Q2   ,
        FLOOR(ISNULL(C.Q3/1000, 0))                     REQ_Q3   ,
        FLOOR(ISNULL(C.Q4/1000, 0))                     REQ_Q4   ,
        FLOOR(ISNULL(B.BASE_BUD/1000, 0))               BASE_BUD ,
        FLOOR(ISNULL(B.Q1/1000, 0))                     ALLO_Q1  ,
        FLOOR(ISNULL(B.Q2/1000, 0))                     ALLO_Q2  ,
        FLOOR(ISNULL(B.Q3/1000, 0))                     ALLO_Q3  ,
        FLOOR(ISNULL(B.Q4/1000, 0))                     ALLO_Q4  ,
        FLOOR(ISNULL(B.Q5/1000, 0))                     ALLO_Q5  ,
        (CASE WHEN D.FIS_YR = '2005' THEN D.COMMENTS ELSE '' END) PRE_COMMENTS2,
        (CASE WHEN D.FIS_YR = '2005' THEN '' ELSE D.COMMENTS END) PRE_COMMENTS3,
        (CASE WHEN D.FIS_YR = '2005' THEN FLOOR(D.REQ_MONY/1000) ELSE '' END) PRE_ALLO_MONY2,
        (CASE WHEN D.FIS_YR = '2005' THEN '' ELSE FLOOR(D.REQ_MONY/1000) END) PRE_ALLO_MONY3,
        (CASE WHEN D.FIS_YR = '2005' THEN ¤D.CHG_RSN ELSE '' END)                CHG_RSN2,
        (CASE WHEN D.FIS_YR = '2005' THEN ¤'' ELSE '' END)                CHG_RSN3
   FROM
       (SELECT COST_UNT                    COST_UNT,
               ACCT_CD                     ACCT_CD ,
             	HOSPI                       HOSPI,
               BUD_CD                      BUD_CD  ,
               BUD_SEQNO                   BUD_SEQNO,
               SUM(ISNULL(BASE_BUD,0))     BASE_BUD,
               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 1  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q1,
               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 4  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q2,
               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 7  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q3,
               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 10 THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q4,
               SUM(CASE FIS_MONTH WHEN '99' THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q5
          FROM GCBGEXTT
         WHERE FIS_YR       = '2005'
           AND COST_UNT  LIKE '%'
           AND ACCT_CD   LIKE '%'
           AND BUD_CD    LIKE '2%'
         GROUP BY FIS_YR,COST_UNT,ACCT_CD,BUD_CD,BUD_SEQNO,HOSPI ) B,
       (SELECT COST_UNT        COST_UNT,
               ACCT_CD         ACCT_CD ,
   	          HOSPI           HOSPI,
               BUD_CD          BUD_CD  ,
               BUD_SEQNO       BUD_SEQNO,
               MAX(CASE FIS_YR WHEN '2005' THEN COMMENTS  ELSE null       END)    COMMENTS,
               MAX(CASE FIS_YR WHEN '2005' THEN null      ELSE COMMENTS   END)    PRE_COMMENTS,
               MAX(CASE FIS_YR WHEN '2005' THEN CHG_RSN   ELSE null       END)    CHG_RSN ,
               MAX(CASE FIS_YR WHEN '2005' THEN CTRL_RSN  ELSE null       END)    CTRL_RSN,
               SUM(CASE FIS_YR WHEN '2005' THEN ISNULL(REQ_MONY,0)  ELSE 0 END)   REQ_MONY,
               SUM(CASE FIS_YR WHEN '2005' THEN ISNULL(CTRL_MONY,0) ELSE 0 END)   CTRL_MONY,
               SUM(CASE FIS_YR WHEN '2005' THEN (CASE ACT_STEP WHEN '1' THEN 0 ELSE ISNULL(ALLO_MONY,0) END) ELSE 0 END) ALLO_MONY,
               SUM(CASE FIS_YR WHEN '2005' THEN 0 ELSE (CASE ACT_STEP WHEN '1' THEN 0 ELSE ISNULL(ALLO_MONY,0) END )END) PRE_ALLO_MONY,
               SUM(CASE FIS_YR WHEN '2005' THEN ISNULL(Q1,0) ELSE 0 END)  Q1,
               SUM(CASE FIS_YR WHEN '2005' THEN ISNULL(Q2,0) ELSE 0 END)  Q2,
               SUM(CASE FIS_YR WHEN '2005' THEN ISNULL(Q3,0) ELSE 0 END)  Q3,
               SUM(CASE FIS_YR WHEN '2005' THEN ISNULL(Q4,0) ELSE 0 END)  Q4
          FROM GCBGBGTT  A
         WHERE FIS_YR    IN ('2005', CONVERT(VARCHAR(4), CONVERT(NUMERIC(4), '2005') -1))
           AND COST_UNT  LIKE  '%'
           AND ACCT_CD   LIKE  '%'
           AND ACT_STEP  LIKE  '%'
           AND BUD_CD    LIKE  '2%'
           AND COST_UNT IN (SELECT COST_UNT FROM GCBGBGTT WHERE FIS_YR = '2005')
         GROUP BY COST_UNT, ACCT_CD, BUD_CD, BUD_SEQNO, HOSPI ) C,
       GCBGBGDT D

WHERE D.FIS_YR   BETWEEN CONVERT(VARCHAR(4),CONVERT(NUMERIC(4), '2005') -1) AND '2005'

AND C.HOSPI    *= D.HOSPI
AND C.COST_UNT *= D.COST_UNT
AND C.ACCT_CD  *= D.ACCT_CD
AND C.BUD_CD   *= D.BUD_CD

 AND C.COST_UNT  *= B.COST_UNT
   AND C.ACCT_CD   *= B.ACCT_CD
   AND C.HOSPI     *= B.HOSPI
   AND C.BUD_CD    *= B.BUD_CD
   AND C.BUD_SEQNO *= B.BUD_SEQNO
 ORDER BY C.BUD_CD, C.COST_UNT, C.ACCT_CD

