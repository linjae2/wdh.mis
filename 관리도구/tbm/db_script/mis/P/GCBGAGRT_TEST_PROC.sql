/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCBGAGRT_TEST_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCBGAGRT_TEST_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCBGAGRT_TEST_PROC')
begin
    DROP procedure GCBGAGRT_TEST_PROC
end
go

CREATE PROCEDURE GCBGAGRT_TEST_PROC
                (  @FIS_YR           VARCHAR(4)  ,
                   @FIS_MONTH        VARCHAR(2)
                )
AS

    DELETE FROM TMP_GCBGAGRT
      WHERE FIS_YR    = @FIS_YR
        AND FIS_MONTH = @FIS_MONTH


       INSERT INTO TMP_GCBGAGRT
             ( FIS_YR,
               FIS_MONTH,
               MSTER_CD,
               ACCT_CD,
               ACCT_CDNM,
               LEVL,
               ESTI_MONY
             )
      SELECT @FIS_YR     ,
     A.MSTER_CD   MSTER_CD ,
             A.ACCT_CD    ACCT_CD  ,
             A.ACCT_CDNM  ACCT_CDNM,
             A.LEVL       LEVL     ,
            (case when A.INY='Y' then A.CURR else (-1 * A.CURR) end)  ESTI_MONY
       FROM
            (SELECT (case when CC.MSTER_CD is NULL then 'Y' else 'N' end)     INY,
                    (case when CC.MSTER_CD is NULL then (case when CC.ACCT_BLN=(case when 'PL'='BS' then 1 else 5 end) then 'D' else 'C' end)
                                      else DD.CD_YN end) CD_PLAC,
                    (case when CC.MSTER_CD is NULL then (case when CC.ACCT_CD='99999' then CC.ACCT_CD || '99'
                                                               else (case when (CC.LEVL =0 and 'PL'='BS') then  convert(varchar,CC.ACCT_BLN) ||'9'
                                                                          else convert(varchar,CC.ACCT_BLN) end) end)
                          else convert(varchar, DD.ACCT_BLN ) end ) ACCT_BLN,
                    (case when CC.MSTER_CD is NULL then CC.ACCT_CD else CC.MSTER_CD || '999' end)    MSTER_CD,
                    (case when CC.LEVL= 0 then '' else CC.ACCT_CD end) ACCT_CD,
                    (case when (CC.LEVL=0 and 'PL'='BS') then CC.ACCT_NM ||'총계'
                          else  CC.ACCT_NM end)  ACCT_CDNM,
                    CC.LEVL   LEVL ,
                    CC.CD_YN  CD_YN,
                    (case CC.CD_YN when 'D' then isnull(AA.CURR_DSUM,0) - isnull(AA.CURR_CSUM,0)
                                   when 'C' then isnull(AA.CURR_CSUM,0) - isnull(AA.CURR_DSUM,0) end) CURR
           FROM  GCCACCTT  CC,
                 (SELECT ACCT_CD, LEVL, ACCT_BLN, CD_YN
                    FROM (
                           SELECT A.ACCT_CD     ACCT_CD,
      A.LEVL        LEVL   ,
                                    B.ACCT_BLN    ACCT_BLN,
                                    B.CD_YN       CD_YN,
                                  B.ACCT_CD     MSTER_CD,
                                  B.LEVL        MSTE
                             FROM GCCACCTT  A,
                                  (SELECT ACCT_CD, ACCT_BLN, CD_YN, LEVL
                                     FROM GCCACCTT
                                    WHERE LEVL <= 5)  B
 WHERE B.ACCT_CD =* A.MSTER_CD
                              AND A.LEVL <= (case when A.MSTER_CD = A.ACCT_CD then 0 else 5 end) ) KK ) DD,
                (SELECT ACCT_CD,
                    SUM((case when FIS_YR = @FIS_YR then MD_SUM else 0 end))  CURR_DSUM,
                    SUM((case when FIS_YR = @FIS_YR then MC_SUM else 0 end))  CURR_CSUM
               FROM GCSSSMNT
              WHERE FIS_YR    = @FIS_YR
                AND FIS_MONTH BETWEEN (case when 'PL'='BS' then '00' else @FIS_MONTH end) AND @FIS_MONTH
                AND HOSPI     LIKE isnull( rtrim ('') , '%' )
                AND MGTITEM1 IS NULL
                AND MGTITEM2 IS NULL
                AND MGTITEM3 IS NULL
           GROUP BY ACCT_CD             ) AA
         WHERE AA.ACCT_CD =* CC.ACCT_CD
           AND DD.ACCT_CD =  CC.ACCT_CD
           AND isnull(CC.BS_YN, '*') LIKE (case when 'PL' ='BS' then 'Y' else '%' end)
           AND isnull(CC.PL_YN, '*') LIKE (case when 'PL' ='PL' then 'Y' else '%' end) )  A,
       (SELECT CC.MSTER_CD    MSTER_CD,
               SUM(case CC.CD_YN when 'D' then isnull(AA.CURR_DSUM,0) - isnull(AA.CURR_CSUM,0)
                                 when 'C' then isnull(AA.CURR_CSUM,0) - isnull(AA.CURR_DSUM,0) end) CURR
         FROM GCCACCTT  CC ,
         (SELECT ACCT_CD,
                      SUM((case when FIS_YR = @FIS_YR then MD_SUM else 0 end))  CURR_DSUM,
                      SUM((case when FIS_YR = @FIS_YR then MC_SUM else 0 end))  CURR_CSUM
                FROM GCSSSMNT
               WHERE FIS_YR    = @FIS_YR
                 AND FIS_MONTH BETWEEN (case when 'PL'='BS' then '00' else @FIS_MONTH end) AND @FIS_MONTH
                 AND HOSPI     LIKE isnull( rtrim(''), '%' )
                 AND MGTITEM1 IS NULL
                 AND MGTITEM2 IS NULL
                 AND MGTITEM3 IS NULL
            GROUP BY ACCT_CD ) AA
        WHERE AA.ACCT_CD =* CC.ACCT_CD
          AND isnull(CC.BS_YN, '*') LIKE (case when 'PL' ='BS' then 'Y' else '%' end)
          AND isnull(CC.PL_YN, '*') LIKE (casewhen 'PL' ='PL' then 'Y' else '%' end)
          AND CC.MSTER_CD IN (SELECT ACCT_CD
                                FROM GCCACCTT
                               WHERE LEVL <= 5)
       GROUP BY CC.MSTER_CD   ) B
      WHERE  B.MSTER_CD =* A.ACCT_CD
ORDER BY (case when 'PL' ='BS' then ACCT_BLN else '' end), MSTER_CD, ACCT_CD

    IF @@ERROR <> 0 BEGIN
        RETURN @@ERROR
    END

    SELECT TMP_GCBGAGRT.FIS_YR, TMP_GCBGAGRT.FIS_MONTH, TMP_GCBGAGRT.MSTER_CD, TMP_GCBGAGRT.ACCT_CD, TMP_GCBGAGRT.ACCT_CDNM, TMP_GCBGAGRT.LEVL, TMP_GCBGAGRT.ESTI_MONY
      FROM TMP_GCBGAGRT
     WHERE FIS_YR    = @FIS_YR
       AND FIS_MONTH = @FIS_MONTH
     ORDER BY ACCT_CD

    RETURN

