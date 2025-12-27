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
 FROM ( SELECT (case when CC.LEVL=0 then CC.ACCT_BLN ||'9' else CC.ACCT_BLN end) ACCT_BLN,
               (case when CC.ACCT_CD='32211' then '32210'  else CC.ACCT_CD end) ACCT_CD,
               
               (case when CC.LEVL =0 then CC.ACCT_NM ||'ÃÑ°è' else 
                    (case when CC.ACCT_CD ='32211' then '32210' else CC.ACCT_CD end) || 
                          replicate(' ', 9-len(case when CC.ACCT_CD ='32211' then '32210' else CC.ACCT_CD end)) || 
                    (case when CC.ACCT_CD='32211' then 'Â÷±âÀÌ¿ùÀ×¿©±Ý' else CC.ACCT_NM end) 
               end) ACCT_CDNM,
               
               CC.LEVL LEVL ,
               CC.CD_YN CD_YN,
               (case CC.CD_YN when 'D' then SUM(isnull(MD_SUM,0) - isnull(MC_SUM,0)) 
                              when 'C' then SUM(isnull(MC_SUM,0) - isnull(MD_SUM,0)) end) TOT_AMT 
        FROM ( SELECT convert(varchar, ACCT_BLN) ACCT_BLN,
                      ACCT_CD,
                      ACCT_NM,
                      LEVL,
                      CD_YN 
               FROM GCCACCTT
               WHERE ( ((TB_YN = 'Y') AND (ACCT_CD != '32210') ) OR (ACCT_CD = '32211') ) 
                 AND LEVL <= 3 
             ) CC ,
             ( SELECT ACCT_CD,
                      MD_SUM,
                      MC_SUM 
               FROM GCSSSMNT B 
               WHERE FIS_YR = '2005' 
                 AND FIS_MONTH < '03' 
                 AND HOSPI LIKE isnull(rtrim(''),'%') 
                 AND MGTITEM1 IS NULL 
                 AND MGTITEM2 IS NULL 
                 AND MGTITEM3 IS NULL
             ) BB 
        WHERE BB.ACCT_CD =* CC.ACCT_CD 
        GROUP BY ACCT_BLN,CC.ACCT_CD, CC.ACCT_NM, CC.LEVL, CC.CD_YN
      ) PRE, 
      ( SELECT ACCT_BLN,
               ACCT_CD,
               ACCT_CDNM,
               LEVL,
               CD_YN,
               SUM(PRE_YR) PREYR_TOTAMT,
               SUM(CURR_ADD) CURR_ADD,
               SUM(CURR_DIS) CURR_DIS,
               SUM(AMT) CURR_AMT 
        FROM (SELECT (case when B.LEVL= 0 then B.ACCT_BLN ||'9' else B.ACCT_BLN end) ACCT_BLN,
                     (case when B.ACCT_CD='32211' then '32210' else B.ACCT_CD end) ACCT_CD,

                     (case when B.LEVL= 0 then B.ACCT_NM ||'ÃÑ°è' else 
                          (case when B.ACCT_CD ='32211' then '32210' else B.ACCT_CD end) || 
                                replicate(' ',9-len((case when B.ACCT_CD ='32211' then '32210' else B.ACCT_CD end))) || 
                          (case when B.ACCT_CD='32211' then 'Â÷±âÀÌ¿ùÀ×¿©±Ý' else B.ACCT_NM end) end
                     ) ACCT_CDNM,
                     B.LEVL LEVL,
                     B.CD_YN CD_YN,
                     (case when A.FIS_YR='2005' then 0 else 
                           (case B.CD_YN when 'D' then isnull(MD_SUM,0) -isnull(MC_SUM,0) 
                                         when 'C' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end
                     ) PRE_YR,
                     (case when A.FIS_YR = convert(varchar, convert(int, '2005')-1) then 0 else 
                           (case when B.CD_YN='D' then isnull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,
                     (case when A.FIS_YR=convert(varchar, convert(int,'2005')-1) then 0 else 
                           (case when B.CD_YN='D' then isnull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,
                     (case when A.FIS_YR=convert(varchar, convert(int, '2005')-1) then 0 else 
                           (case B.CD_YN when 'D' then isnull(MD_SUM,0) -isnull(MC_SUM,0) 
                                         when 'C' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT 
              FROM (SELECT convert(varchar, ACCT_BLN) ACCT_BLN,
                           ACCT_CD,
                           ACCT_NM,
                           LEVL,
                           CD_YN 
                    FROM GCCACCTT 
                    WHERE ( ((TB_YN = 'Y') AND (ACCT_CD != '32210') ) OR (ACCT_CD = '32211') ) 
                      AND LEVL <= 3 
                   ) B, GCSSSMNT A 
              WHERE A.FIS_YR BETWEEN convert(varchar, convert(int, '2005')-1) AND '2005' 
                AND A.FIS_MONTH BETWEEN '03' AND '03' 
                AND A.HOSPI LIKE isnull(rtrim(''),'%') 
                AND B.ACCT_CD = A.ACCT_CD 
                AND A.MGTITEM1 IS NULL 
                AND A.MGTITEM2 IS NULL 
                AND A.MGTITEM3 IS NULL 
             ) KK 
        GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN 
      ) CURR 
      
WHERE CURR.ACCT_CD =* PRE.ACCT_CD 
ORDER BY PRE.ACCT_CD
