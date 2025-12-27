SELECT PRE.ACCT_BLN
 ACCT_BLN,
 PRE.ACCT_CDNM
 ACCT_CDNM,
 PRE.LEVL
 LEVL,
 PRE.CD_YN
 CD_YN,
 isnull(CURR.PREYR_TOTAMT,0) PREYR_TOTAMT,
 isnull(PRE.TOT_AMT ,0) PRE_TOTAMT,
 isnull(CURR.CURR_ADD,0) CURR_ADD,
 isnull(CURR.CURR_DIS,0) CURR_DIS,
 isnull(CURR.CURR_AMT,0) CURR_AMT,
 isnull(CURR.CURR_AMT,0) + isnull(PRE.TOT_AMT,0) CURR_TOTAMT
 FROM ( SELECT (case when CC.LEVL=0 then STR(CC.ACCT_BLN) ||'9' else STR(CC.ACCT_BLN) end) ACCT_BLN,
               (case when CC.ACCT_CD='32211' then '32210'  else CC.ACCT_CD end) ACCT_CD,
               (case when CC.LEVL =0 then CC.ACCT_NM ||'ÃÑ°è' else
                   case when CC.ACCT_CD ='32211' then '32210    Â÷±âÀÌ¿ùÀ×¿©±Ý' else LEFT(CC.ACCT_CD ||'         ',9)|| CC.ACCT_NM end
               end) ACCT_CDNM,
               CC.LEVL LEVL ,
               CC.CD_YN CD_YN,
               (case CC.CD_YN when 'D' then SUM(isnull(MD_SUM,0) - isnull(MC_SUM,0))
                              when 'C' then SUM(isnull(MC_SUM,0) - isnull(MD_SUM,0)) end) TOT_AMT
        FROM GCCACCTT CC , GCSSSMNT BB
        WHERE ( ((CC.TB_YN = 'Y') AND (CC.ACCT_CD != '32210') ) OR (CC.ACCT_CD = '32211') )
          AND CC.LEVL <= 3
          AND BB.FIS_YR = '2005'
          AND BB.FIS_MONTH < '03'
          AND BB.HOSPI LIKE isnull(rtrim(''),'%')
          --AND BB.MGTITEM1 IS NULL
          --AND BB.MGTITEM2 IS NULL
          --AND BB.MGTITEM3 IS NULL
          AND BB.ACCT_CD =* CC.ACCT_CD
        GROUP BY ACCT_BLN,CC.ACCT_CD, CC.ACCT_NM, CC.LEVL, CC.CD_YN
      ) PRE,
      
      ( SELECT (case when B.LEVL= 0 then STR(B.ACCT_BLN) ||'9' else STR(B.ACCT_BLN) end) ACCT_BLN,
             (case when B.ACCT_CD='32211' then '32210' else B.ACCT_CD end) ACCT_CD,

               (case when B.LEVL =0 then B.ACCT_NM ||'ÃÑ°è' else
                   (case when B.ACCT_CD ='32211' then '32210    Â÷±âÀÌ¿ùÀ×¿©±Ý' else LEFT(B.ACCT_CD ||'         ',9)|| B.ACCT_NM end)
               end) ACCT_CDNM,
             B.LEVL LEVL,
             B.CD_YN CD_YN,
             sum(case when A.FIS_YR='2005' then 0 else
                   (case B.CD_YN when 'D' then isnull(MD_SUM,0) -isnull(MC_SUM,0)
                                 when 'C' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end
             ) PREYR_TOTAMT,

             sum(case when A.FIS_YR = convert(varchar, convert(int, '2005')-1) then 0 else
                   (case when B.CD_YN='D' then isnull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,

             sum(case when A.FIS_YR=convert(varchar, convert(int,'2005')-1) then 0 else
                   (case when B.CD_YN='D' then isnull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,

             sum(case when A.FIS_YR=convert(varchar, convert(int, '2005')-1) then 0 else
                   (case B.CD_YN when 'D' then isnull(MD_SUM,0) -isnull(MC_SUM,0)
                                 when 'C' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) CURR_AMT

      FROM GCCACCTT B, GCSSSMNT A
      WHERE( ((B.TB_YN = 'Y') AND (B.ACCT_CD != '32210') ) OR (B.ACCT_CD = '32211') )
        AND B.LEVL <= 3
        AND A.FIS_YR BETWEEN convert(varchar, convert(int, '2005')-1) AND '2005'
        AND A.FIS_MONTH BETWEEN '03' AND '03'
        AND A.HOSPI LIKE isnull(rtrim(''),'%')
        AND B.ACCT_CD = A.ACCT_CD
        --AND A.MGTITEM1 IS NULL
        --AND A.MGTITEM2 IS NULL
        --AND A.MGTITEM3 IS NULL

        GROUP BY B.ACCT_BLN, A.ACCT_CD, B.ACCT_NM, B.LEVL, B.CD_YN
      ) CURR

WHERE CURR.ACCT_CD =* PRE.ACCT_CD
ORDER BY PRE.ACCT_CD


