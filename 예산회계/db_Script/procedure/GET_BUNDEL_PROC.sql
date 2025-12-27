/*****************************************************************************/
/*  PROCEDURE 명 :   분개장에서 계정집계표를 조회하고 출력하기 위한 프로시져 */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GET_BUNDEL_PROC                                         */
/*  내    용     :   집합계정삭제                                            */
/*  개발일자     :   2004.11.30                                              */
/*  개 발 자     :                                                           */
/*****************************************************************************/

if EXISTS
  ( select 1
     from sysobjects
    where type = 'P'
      and name = 'GET_BUNDEL_PROC')
BEGIN
    DROP PROC GET_BUNDEL_PROC
END
GO


CREATE PROC GET_BUNDEL_PROC  (  @i_from_dte         VARCHAR(10)
                               ,@i_to_dte           VARCHAR(10)
                               ,@i_hospi            VARCHAR(1)   )
AS
    DECLARE
        @s_acct_cd          VARCHAR(9),
        @s_acct_nm          VARCHAR(50),
        @s_fis_dte          VARCHAR(10),
        @s_d_mony           NUMERIC(16,2),
        @s_c_mony           NUMERIC(16,2),
        @c_acct_cd          VARCHAR(9),
        @exist_cnt          INT,
        @sql_status_ser     INT,
        @sql_status_cnt     INT,
        @msg                VARCHAR(100)
        
    /*  조회자료 저장위해 임시 테이블 생성  */
    CREATE TABLE #TMP_BUNGAE (  FIS_DTE     VARCHAR(10),
                                ACCT_CD     VARCHAR(9),
                                ACCT_NM     VARCHAR(50),
                                D_MONY      NUMERIC(16,2),
                                C_MONY      NUMERIC(16,2) )

    /* Transaction Start */
    BEGIN TRANSACTION

	DECLARE sel_cur cursor for

    /* 해당조건에 맞는 계정별집계자료를 가져온다 */
       SELECT B.ACCT_CD      ACCT_CD,                           
              B.ACCT_NM      ACCT_NM,                           
              A.FIS_DTE      FIS_DTE,                           
              ISNULL(SUM(A.DD_SUM),0)  D_MONY,                  
              ISNULL(SUM(A.DC_SUM),0)  C_MONY                   
         FROM GCSSSDYT   A,                                     
              (SELECT ACCT_CD, ACCT_NM, SUP_ACCT_CD, CD_YN      
                 FROM GCCACCTT                                  
                WHERE TB_YN = 'Y') B                          
        WHERE A.FIS_DTE BETWEEN @i_from_dte AND @i_to_dte
          AND A.HOSPI   LIKE isnull( rtrim ( @i_hospi ),'%')  
          AND A.MGTITEM1 IS NULL                                
          AND A.MGTITEM2 IS NULL                                
          AND A.MGTITEM3 IS NULL                                
          AND ( (A.DD_SUM > 0) OR (A.DC_SUM > 0) )              
          AND B.ACCT_CD = A.ACCT_CD                             
        GROUP BY A.FIS_DTE, B.ACCT_CD, B.ACCT_NM
        ORDER BY FIS_DTE, ACCT_CD

 	OPEN sel_cur
	       
	FETCH sel_cur into  @s_acct_cd, 
	                    @s_acct_nm,
	                    @s_fis_dte,
	                    @s_d_mony,
	                    @s_c_mony

    /* 임시테이블에 담아둔다...나중에 값을 비교하기 위함.. (04-11-30) */
    WHILE @@sqlstatus = 0 begin
        INSERT INTO #TMP_BUNGAE  ( FIS_DTE,
                                   ACCT_CD,
                                   ACCT_NM,
                                   D_MONY,
                                   C_MONY)
                          VALUES ( @s_fis_dte,
                                   @s_acct_cd,
                                   @s_acct_nm,
                                   @s_d_mony,
                                   @s_c_mony
                                 )                                         

    	fetch sel_cur into  @s_acct_cd, 
    	                    @s_acct_nm,
    	                    @s_fis_dte,
    	                    @s_d_mony,
    	                    @s_c_mony
    END

    close sel_cur
    /* Cusor Deallocate */
    deallocate cursor sel_cur


    /* 해당조건에 맞는 계정별집계자료를 가져온다 */
	DECLARE sel_cur cursor for

       SELECT B.ACCT_CD      ACCT_CD,                           
              B.ACCT_NM      ACCT_NM,                           
              A.FIS_DTE      FIS_DTE,                           
              ISNULL(SUM(A.DD_SUM),0)  D_MONY,                  
              ISNULL(SUM(A.DC_SUM),0)  C_MONY                   
         FROM GCSSSDYT   A,                                     
              (SELECT ACCT_CD, ACCT_NM, SUP_ACCT_CD, CD_YN      
                 FROM GCCACCTT                                  
                WHERE TB_YN = 'Y') B                          
        WHERE A.FIS_DTE BETWEEN @i_from_dte AND @i_to_dte
          AND A.HOSPI   LIKE isnull( rtrim ( @i_hospi ),'%')  
          AND A.MGTITEM1 IS NULL                                
          AND A.MGTITEM2 IS NULL                                
          AND A.MGTITEM3 IS NULL                                
          AND ( (A.DD_SUM > 0) OR (A.DC_SUM > 0) )              
          AND B.ACCT_CD = A.ACCT_CD                             
        GROUP BY A.FIS_DTE, B.ACCT_CD, B.ACCT_NM
        ORDER BY FIS_DTE, ACCT_CD

 	OPEN sel_cur
	       
	FETCH sel_cur into  @s_acct_cd, 
	                    @s_acct_nm,
	                    @s_fis_dte,
	                    @s_d_mony,
	                    @s_c_mony

    SELECT @sql_status_ser  =  @@sqlstatus
     
    WHILE @sql_status_ser = 0 begin

        /* 조회된 계정의 하위계정값을 가져온다. */
    	DECLARE sel_cur1 cursor for

        SELECT AA.ACCT_CD
          FROM GCCACCTT_CON AA,
              ( SELECT ACCT_CD, LEVL
                  FROM GCCACCTT
              ) BB,
              ( SELECT ACCT_CD
                  FROM GCCACCTT
                 WHERE TB_YN = 'Y'
              ) CC
         WHERE BB.ACCT_CD = @s_acct_cd
           and BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0
                                          WHEN 1 THEN AA.ACCT1
                                          WHEN 2 THEN AA.ACCT2
                                          WHEN 3 THEN AA.ACCT3
                                          WHEN 4 THEN AA.ACCT4
                                          WHEN 5 THEN AA.ACCT5
                             END)
           and AA.ACCT_CD <> @s_acct_cd
           and AA.ACCT_CD = CC.ACCT_CD

     	OPEN sel_cur1
    	       
    	FETCH sel_cur1 into @c_acct_cd

        SELECT @sql_status_cnt  =  @@sqlstatus

        WHILE @sql_status_cnt = 0 begin
            /* 이미 조회된 자료에 하위계정이 포함되었는지를 체크한다 */
            SELECT @exist_cnt = COUNT(1)
              FROM #TMP_BUNGAE 
             WHERE FIS_DTE = @s_fis_dte
               AND ACCT_CD = @c_acct_cd
             
            IF @exist_cnt > 0 BEGIN
                /* 조회된 자료에 하위계정이 있으면 자기계정(집합계정)은 삭제한다 */
                DELETE FROM #TMP_BUNGAE
                 WHERE FIS_DTE = @s_fis_dte
                   AND ACCT_CD = @s_acct_cd   
            END

        	FETCH sel_cur1 into @c_acct_cd
            SELECT @sql_status_cnt  =  @@sqlstatus
        END
            
        CLOSE sel_cur1
        DEALLOCATE cursor sel_cur1
    
    	FETCH sel_cur into  @s_acct_cd, 
    	                    @s_acct_nm,
    	                    @s_fis_dte,
    	                    @s_d_mony,
    	                    @s_c_mony
        SELECT @sql_status_ser  =  @@sqlstatus
    END

    CLOSE sel_cur
    DEALLOCATE cursor sel_cur

    COMMIT TRANSACTION

    /* 최종자료 조회 */
    SELECT FIS_DTE, 
           ACCT_CD,
           ACCT_NM,
           ISNULL(SUM(D_MONY),0) D_MONY,
           ISNULL(SUM(C_MONY),0) C_MONY
      FROM #TMP_BUNGAE
     GROUP BY FIS_DTE, ACCT_CD, ACCT_NM
     ORDER BY FIS_DTE, ACCT_CD
     
    RETURN
GO