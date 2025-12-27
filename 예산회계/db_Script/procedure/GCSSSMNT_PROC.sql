/*****************************************************************************/
/*  PROCEDURE 명 :   계정일별요약, 월별요약 프로시져                         */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCSSSMNT_PROC                                           */
/*  내    용     :   전표입력시 해당 계정별 일별/월별 금액처리               */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/


/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS 
  ( select 1 
     from sysobjects 
    where type = 'P'
      and name = 'GCSSSMNT_PROC')
BEGIN
    DROP PROCEDURE GCSSSMNT_PROC
END
GO

/* 계정일별요약, 월별요약 프로시저 호출 */
CREATE PROCEDURE GCSSSMNT_PROC
               (  @in_state          VARCHAR(10)
                 ,@old_fis_dte       VARCHAR(10)
                 ,@old_acct_cd       VARCHAR(9)
                 ,@old_hospi         VARCHAR(1)
                 ,@old_d_mony        NUMERIC(16, 2)  
                 ,@old_c_mony        NUMERIC(16, 2)  
                 ,@old_mgtitem1      VARCHAR(22)
                 ,@old_mgtitem2      VARCHAR(22)
                 ,@old_mgtitem3      VARCHAR(22)
                 ,@new_fis_dte       VARCHAR(8)
                 ,@new_acct_cd       VARCHAR(9)
                 ,@new_hospi         VARCHAR(1)
                 ,@new_d_mony        NUMERIC(16, 2)    
                 ,@new_c_mony        NUMERIC(16, 2)    
                 ,@new_mgtitem1      VARCHAR(22)
                 ,@new_mgtitem2      VARCHAR(22)
                 ,@new_mgtitem3      VARCHAR(22)
                 ,@retmsg            VARCHAR(300) OUTPUT) /* 에러메세지 */
AS
  DECLARE
    @sDDnew         VARCHAR(1),
    @sMMnew         VARCHAR(1),
    @sMgtitemNull   VARCHAR(1),  /*신규입력전표에 관리항목이 모두 null인지여부(결산계정) */
    @sAcctCd        VARCHAR(9),

    /* old계정코드에 대한 상위계정코드변수 */
    @tmp_ACCT_CD    VARCHAR(9),
    @sel_ACCT_CD    VARCHAR(60),
    @old_ACCT_CD1   VARCHAR(9),
    @old_ACCT_CD2   VARCHAR(9),
    @old_ACCT_CD3   VARCHAR(9),
    @old_ACCT_CD4   VARCHAR(9),
    @old_ACCT_CD5   VARCHAR(9),
    @old_ACCT_CD6   VARCHAR(9),
    /* new계정코드에 대한 상위계정코드변수 */
    @new_ACCT_CD1   VARCHAR(9),
    @new_ACCT_CD2   VARCHAR(9),
    @new_ACCT_CD3   VARCHAR(9),
    @new_ACCT_CD4   VARCHAR(9),
    @new_ACCT_CD5   VARCHAR(9),
    @new_ACCT_CD6   VARCHAR(9),
    @tCnt           INT,
    @tIdx           INT
    
    /* Variable Initialize */
    SELECT @sDDnew       = 'N'
    SELECT @sMMnew       = 'N'
    SELECT @sMgtitemNull = 'N'
    SELECT @sAcctCd      = ''
    
    /*****************************************************************************************/
    /* old, new 계정에 대한 상위계정을 조회해서 템프테이블 생성                              */    
    /* #TEMP Table이 프로시져내에선 실행되나 트리거에서 호출하면 에러발생...                 */    
    /* CONNCET BY START WITH문장대신 상위코드를 변수에 저장                                  */    
    /*****************************************************************************************/

    IF ISNULL(@old_acct_cd, '') <> '' BEGIN
        SELECT @tmp_ACCT_CD  = ''
        SELECT @sel_ACCT_CD  = ''
        SELECT @old_ACCT_CD1 = ''
        SELECT @old_ACCT_CD2 = ''
        SELECT @old_ACCT_CD3 = ''
        SELECT @old_ACCT_CD4 = ''
        SELECT @old_ACCT_CD5 = ''
        SELECT @old_ACCT_CD6 = ''
        SELECT @tCnt         = 1
        SELECT @tIdx         = 0
    
        SELECT @sel_ACCT_CD=FUL_ACCT_CD
          FROM GCCACCTT_CON
         WHERE ACCT_CD = @old_acct_cd
        
        WHILE (1=1) BEGIN
            SELECT @tIdx = PATINDEX('%.%', @sel_ACCT_CD)
        
            IF @tIdx > 1 
                SELECT @tmp_ACCT_CD = SUBSTRING(@sel_ACCT_CD, 1, PATINDEX('%.%', @sel_ACCT_CD)-1)
            ELSE IF @tIdx = 0 
                SELECT @tmp_ACCT_CD = SUBSTRING(@sel_ACCT_CD, 1, LEN(@sel_ACCT_CD))
            ELSE 
                SELECT @tmp_ACCT_CD = ''
        
            /* Temp Variable */
            IF @tmp_ACCT_CD <> '' BEGIN
                IF @tCnt = 1 SELECT @old_ACCT_CD1 = @tmp_ACCT_CD
                ELSE IF @tCnt = 2 SELECT @old_ACCT_CD2 = @tmp_ACCT_CD
                ELSE IF @tCnt = 3 SELECT @old_ACCT_CD3 = @tmp_ACCT_CD
                ELSE IF @tCnt = 4 SELECT @old_ACCT_CD4 = @tmp_ACCT_CD
                ELSE IF @tCnt = 5 SELECT @old_ACCT_CD5 = @tmp_ACCT_CD
                ELSE IF @tCnt = 6 SELECT @old_ACCT_CD6 = @tmp_ACCT_CD
                
                SELECT @tCnt = @tCnt+1
            END
        
            /* TEMP */
            SELECT @sel_ACCT_CD = SUBSTRING(@sel_ACCT_CD, @tIdx+1, LEN(@sel_ACCT_CD)-@tIdx+1)
            /* 더이상의 상위계정이 없으면 처리안한다. */    
            IF @tIdx = 0 BREAK
        END

    END
    
    IF ISNULL(@new_acct_cd, '') <> '' BEGIN
        SELECT @tmp_ACCT_CD  = ''
        SELECT @sel_ACCT_CD  = ''
        SELECT @new_ACCT_CD1 = ''
        SELECT @new_ACCT_CD2 = ''
        SELECT @new_ACCT_CD3 = ''
        SELECT @new_ACCT_CD4 = ''
        SELECT @new_ACCT_CD5 = ''
        SELECT @new_ACCT_CD6 = ''
        SELECT @tCnt         = 1
        SELECT @tIdx         = 0
    
        SELECT @sel_ACCT_CD=FUL_ACCT_CD
          FROM GCCACCTT_CON
         WHERE ACCT_CD = @new_acct_cd
        
        WHILE (1=1) BEGIN
            /* Find . */
            SELECT @tIdx = PATINDEX('%.%', @sel_ACCT_CD)
        
            IF @tIdx > 1 
                SELECT @tmp_ACCT_CD = SUBSTRING(@sel_ACCT_CD, 1, PATINDEX('%.%', @sel_ACCT_CD)-1)
            ELSE IF @tIdx = 0 
                SELECT @tmp_ACCT_CD = SUBSTRING(@sel_ACCT_CD, 1, LEN(@sel_ACCT_CD))
            ELSE 
                SELECT @tmp_ACCT_CD = ''
        
            /* Temp Variable */
            IF @tmp_ACCT_CD <> '' BEGIN
                IF @tCnt = 1 SELECT @new_ACCT_CD1 = @tmp_ACCT_CD
                ELSE IF @tCnt = 2 SELECT @new_ACCT_CD2 = @tmp_ACCT_CD
                ELSE IF @tCnt = 3 SELECT @new_ACCT_CD3 = @tmp_ACCT_CD
                ELSE IF @tCnt = 4 SELECT @new_ACCT_CD4 = @tmp_ACCT_CD
                ELSE IF @tCnt = 5 SELECT @new_ACCT_CD5 = @tmp_ACCT_CD
                ELSE IF @tCnt = 6 SELECT @new_ACCT_CD6 = @tmp_ACCT_CD
                
                SELECT @tCnt = @tCnt+1
            END
        
            /* TEMP */
            SELECT @sel_ACCT_CD = SUBSTRING(@sel_ACCT_CD, @tIdx+1, LEN(@sel_ACCT_CD)-@tIdx+1)
            /* 더이상의 상위계정이 없으면 처리안한다. */    
            IF @tIdx = 0 BREAK
        END

    END

    /*****************************************************************************************/
    /* 삭제 or 수정 : 기존일자,기존계정으로 발생된 금액을 상위계정까지 일별/월별 모두 차감함 */
    /*****************************************************************************************/
    IF (@in_state in ('DELETE', 'UPDATE')) BEGIN
        /* 현재 발생된 내역이 결산계정일경우(관리항목모두 없음) */
        IF (@old_mgtitem1 is null) and (@old_mgtitem2 is null) and (@old_mgtitem3 is null) 
            SELECT @sMgtitemNull = 'Y'

        /*관리항목 계정(전표입력한 입력계정) 삭감 */
        IF (@sMgtitemNull = 'N') BEGIN        
            /*계정의 일계 삭감*/
            update GCSSSDYT
               set DD_SUM       = ISNULL(DD_SUM,0) - ISNULL(@old_d_mony,0),
                   DC_SUM       = ISNULL(DC_SUM,0) - ISNULL(@old_c_mony,0)
             where FIS_YR       = SUBSTRING(@old_fis_dte,1,4)
               and FIS_MONTH    = SUBSTRING(@old_fis_dte,5,2)
               and FIS_DTE      = @old_fis_dte
               and HOSPI        = @old_hospi
               and ACCT_CD      = @old_acct_cd
               and MGTITEM1     = @old_mgtitem1  --(null 일경우는 없다고 가정. null인경우는 '**' 으로 insert)
               and MGTITEM2     = @old_mgtitem2
               and MGTITEM3     = @old_mgtitem3

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCSSMNT_PROC : 관리항목계정 일별요약 일계삭감시 GCSSSDYT Update Error...'
                RETURN @@ERROR
            END

            /*계정의 월계 삭감*/
            update GCSSSMNT
               set MD_SUM       = ISNULL(MD_SUM,0) - ISNULL(@old_d_mony,0),
                   MC_SUM       = ISNULL(MC_SUM,0) - ISNULL(@old_c_mony,0),
                   D_REMAINDER  = D_REMAINDER - ISNULL(@old_d_mony,0),
                   C_REMAINDER  = C_REMAINDER - ISNULL(@old_c_mony,0)
                   -- 차변잔액은 차변잔액계정인경우 차변금액 - 대변금액
                   -- 대변잔액은 대변잔액계정인경우 대변금액 - 차변금액 이므로
--                   D_REMAINDER  = D_REMAINDER + (ISNULL(@old_d_mony,0) - ISNULL(@old_c_mony,0)),
--                   C_REMAINDER  = C_REMAINDER + (ISNULL(@old_c_mony,0) - ISNULL(@old_d_mony,0))
             where FIS_YR       = SUBSTRING(@old_fis_dte,1,4)
               and FIS_MONTH    = SUBSTRING(@old_fis_dte,5,2)
               and HOSPI        = @old_hospi
               and ACCT_CD      = @old_acct_cd
               and MGTITEM1     = @old_mgtitem1
               and MGTITEM2     = @old_mgtitem2
               and MGTITEM3     = @old_mgtitem3

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCSSMNT_PROC : 관리항목계정 월별요약 월계삭감시 GCSSSMNT Update Error...'
                RETURN @@ERROR
            END
        END                       

        /* 결산 계정의 일계(전표입력계정+ 입력계정의 상위계정) 삭감*/
        update GCSSSDYT
           set DD_SUM     = ISNULL(DD_SUM,0) - ISNULL(@old_d_mony,0),
               DC_SUM     = ISNULL(DC_SUM,0) - ISNULL(@old_c_mony,0)
         where FIS_YR     = SUBSTRING(@old_fis_dte,1,4)
           and FIS_MONTH  = SUBSTRING(@old_fis_dte,5,2)
           and FIS_DTE    = @old_fis_dte
           and HOSPI      = @old_hospi
           and ACCT_CD  in ( @old_ACCT_CD1,@old_ACCT_CD2,@old_ACCT_CD3,@old_ACCT_CD4,@old_ACCT_CD5,@old_ACCT_CD6  )
           and MGTITEM1 is null
           and MGTITEM2 is null
           and MGTITEM3 is null
           
        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCSSMNT_PROC : 결산계정 일별요약 일계삭감시 GCSSSDYT Update Error...'
            RETURN @@ERROR
        END
        
       
        /* 결산 계정의 월계(전표입력계정+ 입력계정의 상위계정)  삭감*/
        update GCSSSMNT
           set MD_SUM       = ISNULL(MD_SUM,0) - ISNULL(@old_d_mony,0),
               MC_SUM       = ISNULL(MC_SUM,0) - ISNULL(@old_c_mony,0),
               D_REMAINDER  = D_REMAINDER - ISNULL(@old_d_mony,0),
               C_REMAINDER  = C_REMAINDER - ISNULL(@old_c_mony,0)
         where FIS_YR       = SUBSTRING(@old_fis_dte,1,4)
           and FIS_MONTH    = SUBSTRING(@old_fis_dte,5,2)
           and HOSPI        = @old_hospi
           and ACCT_CD  in ( @old_ACCT_CD1,@old_ACCT_CD2,@old_ACCT_CD3,@old_ACCT_CD4,@old_ACCT_CD5,@old_ACCT_CD6  )
           and MGTITEM1 is null
           and MGTITEM2 is null
           and MGTITEM3 is null

        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCSSMNT_PROC : 결산계정 월별요약 월계삭감시 GCSSSMNT Update Error...'
            RETURN @@ERROR
        END

        /* 삭제는 아래 logic무시 return */
        IF (@in_state = 'DELETE') RETURN 0
    END  /* 작업구분-delete, update */


    IF (@in_state in ('INSERT', 'UPDATE')) BEGIN
        /* 현재 발생된 내역이 결산계정일경우(관리항목모두 없음) */
        IF (@new_mgtitem1 is null) and (@new_mgtitem2 is null) and (@new_mgtitem3 is null)
            SELECT @sMgtitemNull = 'Y'

        /*관리항목 계정(전표입력한 입력계정) 삭감 */
        IF (@sMgtitemNull = 'N') BEGIN
            /* 이미 존재하는 계정일별요약이면 수정한다. */
            IF EXISTS 
                ( select 1 
                    from GCSSSDYT 
                   where FIS_YR    = SUBSTRING(@new_fis_dte,1,4)
                     and FIS_MONTH = SUBSTRING(@new_fis_dte,5,2)
                     and FIS_DTE   = @new_fis_dte
                     and ACCT_CD   = @new_acct_cd
                     and HOSPI       = @new_hospi
                     and MGTITEM1    = @new_mgtitem1
                     and MGTITEM2    = @new_mgtitem2
                     and MGTITEM3    = @new_mgtitem3 
                )
            BEGIN
                update GCSSSDYT
                   set DD_SUM      = ISNULL(DD_SUM,0) + ISNULL(@new_d_mony,0),
                       DC_SUM      = ISNULL(DC_SUM,0) + ISNULL(@new_c_mony,0)
                 where FIS_YR      = SUBSTRING(@new_fis_dte,1,4)
                   and FIS_MONTH   = SUBSTRING(@new_fis_dte,5,2)
                   and FIS_DTE     = @new_fis_dte
                   and ACCT_CD     = @new_acct_cd
                   and HOSPI       = @new_hospi
                   and MGTITEM1    = @new_mgtitem1
                   and MGTITEM2    = @new_mgtitem2
                   and MGTITEM3    = @new_mgtitem3 

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 관리항목계정 일별요약 일계삭감시 GCSSSDYT Update Error...'
                    RETURN @@ERROR
                END
            END
            ELSE BEGIN
                /* 계정일별요약 입력 */
                insert into GCSSSDYT
                          ( FIS_YR   ,
                            FIS_MONTH,
                            FIS_DTE  ,
                            ACCT_CD  ,
                            HOSPI    ,
                            MGTITEM1 ,
                            MGTITEM2 ,
                            MGTITEM3 ,
                            DD_SUM   ,
                            DC_SUM   
                          )
                      values
                          ( SUBSTRING(@new_fis_dte,1,4),
                            SUBSTRING(@new_fis_dte,5,2),
                            @new_fis_dte            ,
                            @new_acct_cd            ,
                            @new_hospi              ,
                            @new_mgtitem1           ,
                            @new_mgtitem2           ,
                            @new_mgtitem3           ,
                            @new_d_mony             ,
                            @new_c_mony             
                          )

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 관리항목계정 일별요약 입력시 GCSSSDYT Insert Error...'
                    RETURN @@ERROR
                END
            END

            /* 이미 존재하는 계정월별요약이면 수정한다. */
            IF EXISTS 
                ( select 1 
                    from GCSSSMNT 
                   where FIS_YR    = SUBSTRING(@new_fis_dte,1,4)
                     and FIS_MONTH = SUBSTRING(@new_fis_dte,5,2)
                     and ACCT_CD   = @new_acct_cd
                     and HOSPI        = @new_hospi
                     and MGTITEM1     = @new_mgtitem1
                     and MGTITEM2     = @new_mgtitem2
                     and MGTITEM3     = @new_mgtitem3
                )
            BEGIN
                update GCSSSMNT
                   set MD_SUM       = ISNULL(MD_SUM,0) + ISNULL(@new_d_mony,0),
                       MC_SUM       = ISNULL(MC_SUM,0) + ISNULL(@new_c_mony,0),
                       -- 차변잔액 = 차변금액 - 대변금액
                       -- 대변잔액 = 대변금액 - 차변금액인데  수식이 이상함...
                       D_REMAINDER  = D_REMAINDER + ISNULL(@new_d_mony,0),
                       C_REMAINDER  = C_REMAINDER + ISNULL(@new_c_mony,0)
                 where FIS_YR       = SUBSTRING(@new_fis_dte,1,4)
                   and FIS_MONTH    = SUBSTRING(@new_fis_dte,5,2)
                   and ACCT_CD      = @new_acct_cd
                   and HOSPI        = @new_hospi
                   and MGTITEM1     = @new_mgtitem1
                   and MGTITEM2     = @new_mgtitem2
                   and MGTITEM3     = @new_mgtitem3

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 관리항목계정 월별요약 월계삭감시 GCSSSMNT Update Error...'
                    RETURN @@ERROR
                END
            END
            ELSE BEGIN                
                /* 계정월별요약 입력 */
                insert into GCSSSMNT
                          ( FIS_YR     ,
                            FIS_MONTH  ,
                            ACCT_CD    ,
                            HOSPI      ,
                            MGTITEM1   ,
                            MGTITEM2   ,
                            MGTITEM3   ,
                            MD_SUM     ,
                            MC_SUM     ,
                            D_REMAINDER,
                            C_REMAINDER
                          )
                      values
                          ( SUBSTRING(@new_fis_dte,1,4),
                            SUBSTRING(@new_fis_dte,5,2),
                            @new_acct_cd            ,
                            @new_hospi              ,
                            @new_mgtitem1           ,
                            @new_mgtitem2           ,
                            @new_mgtitem3           ,
                            @new_d_mony             ,
                            @new_c_mony             ,
                            @new_d_mony             ,
                            @new_c_mony             
                          )

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 관리항목계정 월별요약 입력시 GCSSSMNT Insert Error...'
                    RETURN @@ERROR
                END
            END
        END /* 관리항목 계정에대한 처리 */


        /***************************************************************************************/
        /*   일별요약테이블의 결산계정(상위계정모두)에 현재 발생금액 가산함                    */
        /*   월별요약테이블의 결산계정(상위계정모두)에 현재 발생금액 가산함                    */
        /***************************************************************************************/
        
        /* 조회된 계정 건수만큼 처리하기 위하여 커서를 설정한다. */
        declare sel_cur1 cursor for
    
        /* 생성된 템프테이블에서 상위계정코드 가져온다. */
--        SELECT @sAcctCd = ACCT_CD
        SELECT ACCT_CD
          FROM GCCACCTT
         WHERE ACCT_CD in ( @new_ACCT_CD1,@new_ACCT_CD2,@new_ACCT_CD3,@new_ACCT_CD4,@new_ACCT_CD5,@new_ACCT_CD6 )
         ORDER BY ACCT_CD

        open sel_cur1  

        /* 계정 조회 */
        fetch sel_cur1 into @sAcctCd
                
        /* 계정건수만큼 처리 */
        WHILE @@sqlstatus = 0 BEGIN
            /* 이미 존재하는 계정일별요약이면 수정한다. */
            IF EXISTS 
                ( select 1 
                    from GCSSSDYT 
                   where FIS_YR    = SUBSTRING(@new_fis_dte,1,4)
                     and FIS_MONTH = SUBSTRING(@new_fis_dte,5,2)
                     and FIS_DTE   = @new_fis_dte
                     and ACCT_CD   = @sAcctCd
                     and HOSPI     = @new_hospi
                     and MGTITEM1    IS NULL
                     and MGTITEM2    IS NULL
                     and MGTITEM3    IS NULL
                )
            BEGIN
                update GCSSSDYT
                   set DD_SUM      = ISNULL(DD_SUM,0) + ISNULL(@new_d_mony,0),
                       DC_SUM      = ISNULL(DC_SUM,0) + ISNULL(@new_c_mony,0)
                 where FIS_YR      = SUBSTRING(@new_fis_dte,1,4)
                   and FIS_MONTH   = SUBSTRING(@new_fis_dte,5,2)
                   and FIS_DTE     = @new_fis_dte
                   and ACCT_CD     = @sAcctCd
                   and HOSPI       = @new_hospi
                   and MGTITEM1    IS NULL
                   and MGTITEM2    IS NULL
                   and MGTITEM3    IS NULL

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 결산계정 일별요약 일계삭감시 GCSSSDYT Update Error...'
                    RETURN @@ERROR
                END
            END
            ELSE BEGIN
                /* 계정일별요약 입력 */
                insert into GCSSSDYT
                          ( FIS_YR   ,
                            FIS_MONTH,
                            FIS_DTE  ,
                            ACCT_CD  ,
                            HOSPI    ,
                            DD_SUM   ,
                            DC_SUM   ,
                            MGTITEM1 ,
                            MGTITEM2 ,
                            MGTITEM3
                          )
                      values
                          ( SUBSTRING(@new_fis_dte,1,4),
                            SUBSTRING(@new_fis_dte,5,2),
                            @new_fis_dte            ,
                            @sAcctCd                ,
                            @new_hospi              ,
                            @new_d_mony             ,
                            @new_c_mony             ,
                            null                    ,
                            null                    ,
                            null                   
                          )

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 결산계정 일별요약 입력시 GCSSSDYT Insert Error...'
                    RETURN @@ERROR
                END
            END                

            /* 이미 존재하는 계정월별요약이면 수정한다. */
            IF EXISTS 
                ( select 1 
                    from GCSSSMNT 
                   where FIS_YR    = SUBSTRING(@new_fis_dte,1,4)
                     and FIS_MONTH = SUBSTRING(@new_fis_dte,5,2)
                     and ACCT_CD   = @sAcctCd
                     and HOSPI     = @new_hospi
                     and MGTITEM1     IS NULL
                     and MGTITEM2     IS NULL
                     and MGTITEM3     IS NULL
                )
            BEGIN
                update GCSSSMNT
                   set MD_SUM       = ISNULL(MD_SUM,0) + ISNULL(@new_d_mony,0),
                       MC_SUM       = ISNULL(MC_SUM,0) + ISNULL(@new_c_mony,0),
                       -- 차변잔액 = 차변금액 - 대변금액
                       -- 대변잔액 = 대변금액 - 차변금액인데  수식이 이상함...
                       D_REMAINDER  = D_REMAINDER + ISNULL(@new_d_mony,0),
                       C_REMAINDER  = C_REMAINDER + ISNULL(@new_c_mony,0)
                 where FIS_YR       = SUBSTRING(@new_fis_dte,1,4)
                   and FIS_MONTH    = SUBSTRING(@new_fis_dte,5,2)
                   and ACCT_CD      = @sAcctCd
                   and HOSPI        = @new_hospi
                   and MGTITEM1     IS NULL
                   and MGTITEM2     IS NULL
                   and MGTITEM3     IS NULL

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 결산계정 월별요약 월계삭감시 GCSSSMNT Update Error...'
                    RETURN @@ERROR
                END
            END
            ELSE BEGIN                
                /* 계정월별요약 입력 */
                insert into GCSSSMNT
                          ( FIS_YR     ,
                            FIS_MONTH  ,
                            ACCT_CD    ,
                            HOSPI      ,
                            MD_SUM     ,
                            MC_SUM     ,
                            D_REMAINDER,
                            C_REMAINDER,
                            MGTITEM1   ,
                            MGTITEM2   ,
                            MGTITEM3   
                          )
                      values
                          ( SUBSTRING(@new_fis_dte,1,4),
                            SUBSTRING(@new_fis_dte,5,2),
                            @sAcctCd                   ,
                            @new_hospi              ,
                            @new_d_mony             ,
                            @new_c_mony             ,
                            @new_d_mony             ,
                            @new_c_mony             ,
                            null                    ,
                            null                    ,
                            null                   
                          )

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSSMNT_PROC : 결산계정 월별요약 입력시 GCSSSMNT Insert Error...'
                    RETURN @@ERROR
                END
            END

            /* 다음 계정 조회 */
            fetch sel_cur1 into @sAcctCd
        END /* while */

        /* Cursor Close */
        close sel_cur1
        
        /* Cusor Deallocate */
        deallocate cursor sel_cur1
    END /* INSERT or UPDATE */

    RETURN 0
GO
