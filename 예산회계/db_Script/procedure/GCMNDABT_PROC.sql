/********************************************************************************************************/
/*  PROCEDURE 명 :   자금통계 프로시져                                                                  */
/*  DB 명        :   mis                                                                                */
/*  Procedure ID :   GCMNDABT_PROC                                                                      */
/*  개요         :   전표거래 신규, 삭제일 경우 해당 전표의 최초계정에 대한 자금코드가 존재하면         */
/*                   해당금액을 자금일별요약테이블(gcmndabt)에 가.감한다.                               */
/*  특기사항     : 1. 최초계정에 대한 자금코드는                                                        */
/*                    전표의 금액이 차변에 발생되면 -자금의 감소이므로 대변자금코드(scmony_cd)          */
/*                    전표의 금액이 대변에 발생되면 -자금의 증가이므로 차변자금코드(sdmony_cd)가 된다.  */
/*                 2. 금액반영시 처리(while - loop설명)                                                 */
/*                    1) 전표발생 자금코드에 대하여 거래를 신규등록하거나, update해야하고.              */
/*                       전표발생 자금코드에 대한 상위 자금코드에 대하여도 동일한 작업을 해야한다.      */
/*  개발일자     :   2004.07                                                                            */
/*  개 발 자     :                                                                                      */
/********************************************************************************************************/

/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS   
  ( select 1 
     from sysobjects 
    where type = 'P'
      and name = 'GCMNDABT_PROC')
BEGIN
    DROP PROC GCMNDABT_PROC
END
GO


CREATE PROCEDURE GCMNDABT_PROC
( @in_state             VARCHAR(10),
  @old_fis_dte          VARCHAR(10),
  @new_fis_dte          VARCHAR(10),
  @old_bacct_cd         VARCHAR(09),
  @new_bacct_cd         VARCHAR(09),
  @old_d_mony           NUMERIC(16,2),
  @old_c_mony           NUMERIC(16,2),
  @new_d_mony           NUMERIC(16,2),
  @new_c_mony           NUMERIC(16,2),
  @retmsg               VARCHAR(300) OUTPUT )
AS
  DECLARE
    @sdmony_cd          VARCHAR(5),     /*차변자금코드*/
    @scmony_cd          VARCHAR(5),     /*대변자금코드*/
    @itot_sum           NUMERIC(16,2),  /*해당거래 발생전 일자+자금코드에 대한 거래누계*/
    @ipre_totsum        NUMERIC(16,2),  /*해당거래 발생전 일자+자금코드에 대한 최종누계*/
    @icnt               INT,            /*관,항,목에 대한 처리위한 loop변수*/
    @ccd                VARCHAR(10),    /*자금코드 */
    @sfunds_cd          VARCHAR(10),
    @sETC               VARCHAR(10),
    @sCCD               VARCHAR(10),
    @sFIND              INT
    
    /* 삭제나 수정일 경우 */
    IF UPPER(@in_state) in ('DELETE', 'UPDATE') BEGIN
        /* 자금코드는 차변금액발생(자금의 감소항목)일경우는 대변자금코드,
           대변금액발생(자금의 증가항목)일경우는 차변자금코드를 사용합니다. */
        SELECT @sfunds_cd = CASE ISNULL(@old_d_mony,0) WHEN 0 THEN D_MONY_CD ELSE C_MONY_CD END
          from GCCACCTT
         where ACCT_CD = @old_bacct_cd
         
        IF ISNULL(@sfunds_cd,'') = '' RETURN 0

        /*차변자금코드나 대변자금코드가 존재할 경우만 처리합니다. */
        IF  ISNULL(@sfunds_cd,'') <> ''  BEGIN
        
            /*********************************************************************************/
            /*   1) 자기코드 수정                                                            */
            /*********************************************************************************/
            /* 삭제,수정시에 해당일자포함하는 이후 old거래에 대하여 발생내역을 차감해준다.
               단. 일계(day_sum)은 해당일자만 차감해준다. */

            UPDATE GCMNDABT
               SET DAY_SUM = ISNULL(DAY_SUM,0) - 
                            (CASE FIS_DTE WHEN @old_fis_dte 
                                          THEN (CASE SIGN(CONVERT(NUMERIC, @sfunds_cd)-2000) WHEN -1 THEN @old_c_mony - @old_d_mony
                                                                                             ELSE @old_d_mony - @old_c_mony END) 
                                          ELSE 0 END)
                 , TOT_SUM = ISNULL(TOT_SUM,0) - 
                            (CASE SIGN(CONVERT(NUMERIC, @sfunds_cd)-2000) WHEN -1 THEN @old_c_mony - @old_d_mony
                                                                          ELSE @old_d_mony - @old_c_mony END)
             WHERE FIS_DTE >= @old_fis_dte
               AND FUNDS_CD = @sfunds_cd


            /*********************************************************************************/
            /*   2) 자기의 상위코드 수정                                                     */
            /*********************************************************************************/

            /* 임의값 설정 */
            SELECT @sFIND = 1
            SELECT @sCCD  = @sfunds_cd

            WHILE @sFIND = 1 BEGIN
                IF EXISTS 
                    ( SELECT 1 FROM CCCODEST 
                       WHERE CODEGUBN = '123'
                         AND CCD = @sCCD ) 
                BEGIN
                    /* 상위코드 구하기 */
                    SELECT @sETC = ISNULL(ETC,'*')
                      FROM CCCODEST
                     WHERE CODEGUBN = '123'
                       AND CCD = @sCCD
                         
                    /****** 최상위자금코드는 자료가 없을수 있으므로 처리한다 *********/
                    if ISNULL(@sETC,'*') = '*' BREAK
                         
                    /* 삭제,수정시에 해당일자포함하는 이후 old거래에 대하여 발생내역을 차감해준다.
                       단. 일계(day_sum)은 해당일자만 차감해준다. */
                    UPDATE GCMNDABT
                       SET DAY_SUM = ISNULL(DAY_SUM,0) -
                                    (CASE FIS_DTE WHEN @old_fis_dte 
                                                  THEN (CASE SIGN(CONVERT(NUMERIC, @sETC)-2000) WHEN -1 THEN @old_c_mony - @old_d_mony
                                                                                                        ELSE @old_d_mony - @old_c_mony END)
                                                  ELSE 0 END)
                         , TOT_SUM = ISNULL(TOT_SUM,0) - 
                                    (CASE SIGN(CONVERT(NUMERIC, @sETC)-2000) WHEN -1 THEN @old_c_mony - @old_d_mony
                                                                                     ELSE @old_d_mony - @old_c_mony END)
                     WHERE FIS_DTE >= @old_fis_dte
                       AND FUNDS_CD = @sETC
                       
                    SELECT @sFIND = 1
                    SELECT @sCCD = @sETC
                END
                ELSE
                    SELECT @sFIND = 0
            END
        END
    END

   
    IF UPPER(@in_state) in ('INSERT', 'UPDATE') BEGIN
        
        /* 계정에대한 대변금액발생 - 차변자금코드, 차변금액발생 -대변자금코드를 읽어옵니다.*/
        SELECT @sfunds_cd = CASE ISNULL(@new_d_mony,0) WHEN 0 THEN D_MONY_CD ELSE C_MONY_CD END
          from GCCACCTT
         where ACCT_CD = @new_bacct_cd

        IF ISNULL(@sfunds_cd,'*') = '*' RETURN 0

        /*차변자금코드나 대변자금코드가 존재할 경우만 처리합니다. */
        IF  ISNULL(@sfunds_cd,'*') <> '*'  BEGIN

            /*********************************************************************************/
            /*   1) 자기코드 입력,수정                                                       */
            /*********************************************************************************/
            /* 삭제,수정시에 해당일자포함하는 이후 old거래에 대하여 발생내역을 차감해준다.
               단. 일계(day_sum)은 해당일자만 차감해준다. */

            /* 거래일에 대한 누계구합니다. */
            SELECT @icnt = COUNT(1)
              FROM GCMNDABT
             WHERE FUNDS_CD = @sfunds_cd
               AND FIS_DTE  = @new_fis_dte

            IF @icnt = 0 BEGIN
                /* 거래일이전 자료체크 */
                SELECT @icnt = COUNT(1)
                  FROM GCMNDABT
                 WHERE FUNDS_CD = @sfunds_cd
                   AND FIS_DTE  = ( SELECT MAX(FIS_DTE) FROM GCMNDABT
                                     WHERE FIS_DTE < @new_fis_dte
                                       AND FUNDS_CD = @sfunds_cd )

                IF @icnt = 0  BEGIN
                    SELECT @ipre_totsum = 0
                END
                ELSE BEGIN
                    /* 거래일이전 최종누계를 구합니다.*/
                    SELECT @ipre_totsum = ISNULL(TOT_SUM, 0)
                    FROM GCMNDABT
                     WHERE FUNDS_CD = @sfunds_cd
                       AND FIS_DTE  = ( SELECT MAX(FIS_DTE) FROM GCMNDABT
                                         WHERE FIS_DTE < @new_fis_dte
                                           AND FUNDS_CD = @sfunds_cd )
                END
            
                /*현재일자 + 자금코드 에 대한 신규입력 */
                insert into GCMNDABT ( FIS_DTE  ,
                                       FUNDS_CD ,
                                       DAY_SUM  , 
                                       TOT_SUM  )
                              VALUES ( @new_fis_dte,
                                       @sfunds_cd,
                                       CASE SIGN(CONVERT(NUMERIC, @sfunds_cd)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                      ELSE @new_d_mony - @new_c_mony END ,
                                       @ipre_totsum + (CASE SIGN(CONVERT(NUMERIC, @sfunds_cd)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                                      ELSE @new_d_mony - @new_c_mony END) )
                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCMNDABT_PROC : GCMNDABT Insert Error...'
                    RETURN @@ERROR
                END
            END
            ELSE BEGIN                    
                /* 신규가 아닐경우는 해당일자포함하는 이후 거래에 대하여 발생내역을 더해준다.
                   단. 일계(day_sum)은 해당일자만 더해준다..*/
                UPDATE GCMNDABT
                   SET DAY_SUM = ISNULL(DAY_SUM,0) + ( CASE FIS_DTE WHEN @new_fis_dte
                                                                    THEN (CASE SIGN(CONVERT(NUMERIC, @sfunds_cd)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                                                       ELSE @new_d_mony - @new_c_mony END)
                                                                    ELSE 0 END )
                     , TOT_SUM = ISNULL(TOT_SUM,0) + ( CASE SIGN(CONVERT(NUMERIC, @sfunds_cd)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                                      ELSE @new_d_mony - @new_c_mony END )
                 WHERE FIS_DTE >= @new_fis_dte
                   AND FUNDS_CD = @sfunds_cd

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCMNDABT_PROC : GCMNDABT Insert Error...'
                    RETURN @@ERROR
                END
            END                    


            /*********************************************************************************/
            /*   2) 자기의 상위코드 수정                                                     */
            /*********************************************************************************/

            /* 임의값 설정 */
            SELECT @sFIND = 1
            SELECT @sCCD  = @sfunds_cd

            WHILE @sFIND = 1 BEGIN
                IF EXISTS 
                    ( SELECT 1 FROM CCCODEST 
                       WHERE CODEGUBN = '123'
                         AND CCD = @sCCD ) BEGIN

                    SELECT @sETC = ISNULL(ETC,'*')
                      FROM CCCODEST
                     WHERE CODEGUBN = '123'
                       AND CCD = @sCCD
                         
                    /****** 최상위자금코드는 자료가 없을수 있으므로 처리한다 *********/
                    if @sETC = '*' BREAK                         

                    /* 거래일에 대한 누계구합니다. */
                    SELECT @icnt = COUNT(1)
                      FROM GCMNDABT
                     WHERE FUNDS_CD = @sETC
                       AND FIS_DTE  = @new_fis_dte
        
                    IF @icnt = 0 BEGIN
                        /* 거래일이전 자료체크 */
                        SELECT @icnt = COUNT(1)
                          FROM GCMNDABT
                         WHERE FUNDS_CD = @sETC
                           AND FIS_DTE  = ( SELECT MAX(FIS_DTE) FROM GCMNDABT
                                             WHERE FIS_DTE < @new_fis_dte
                                               AND FUNDS_CD = @sETC )
        
                        IF @icnt = 0  BEGIN
                            SELECT @ipre_totsum = 0
                        END
                        ELSE BEGIN
                            /* 거래일이전 최종누계를 구합니다.*/
                            SELECT @ipre_totsum = ISNULL(TOT_SUM, 0)
                            FROM GCMNDABT
                             WHERE FUNDS_CD = @sETC
                               AND FIS_DTE  = ( SELECT MAX(FIS_DTE) FROM GCMNDABT
                                                 WHERE FIS_DTE < @new_fis_dte
                                                   AND FUNDS_CD = @sETC )
                        END
                    
                        /*현재일자 + 자금코드 에 대한 신규입력 */
                        insert into GCMNDABT ( FIS_DTE  ,
                                               FUNDS_CD ,
                                               DAY_SUM  , 
                                               TOT_SUM  )
                                      VALUES ( @new_fis_dte,
                                               @sETC,
                                               CASE SIGN(CONVERT(NUMERIC, @sETC)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                               ELSE @new_d_mony - @new_c_mony END ,
                                               @ipre_totsum + (CASE SIGN(CONVERT(NUMERIC, @sETC)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                                               ELSE @new_d_mony - @new_c_mony END) )
                        /* Sql Error Check */
                        IF @@ERROR <> 0 BEGIN
                            SELECT @retmsg = 'GCMNDABT_PROC : GCMNDABT Insert Error...'
                            RETURN @@ERROR
                        END
                    END
                    ELSE BEGIN                    
                        /* 신규가 아닐경우는 해당일자포함하는 이후 거래에 대하여 발생내역을 더해준다.
                           단. 일계(day_sum)은 해당일자만 더해준다..*/
                        UPDATE GCMNDABT
                           SET DAY_SUM = ISNULL(DAY_SUM,0) + ( CASE FIS_DTE WHEN @new_fis_dte 
                                                                            THEN (CASE SIGN(CONVERT(NUMERIC, @sETC)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                                                                  ELSE @new_d_mony - @new_c_mony END)
                                                                            ELSE 0 END )
                             , TOT_SUM = ISNULL(TOT_SUM,0) + ( CASE SIGN(CONVERT(NUMERIC, @sETC)-2000) WHEN -1 THEN @new_c_mony - @new_d_mony
                                                                                                               ELSE @new_d_mony - @new_c_mony END )
                         WHERE FIS_DTE >= @new_fis_dte
                           AND FUNDS_CD = @sETC
        
                        /* Sql Error Check */
                        IF @@ERROR <> 0 BEGIN
                            SELECT @retmsg = 'GCMNDABT_PROC : GCMNDABT Insert Error...'
                            RETURN @@ERROR
                        END
                    END                    
                       
                    SELECT @sFIND = 1
                    SELECT @sCCD = @sETC
                END
                ELSE
                    SELECT @sFIND = 0
            END
        END
    END
    
    RETURN 0
GO