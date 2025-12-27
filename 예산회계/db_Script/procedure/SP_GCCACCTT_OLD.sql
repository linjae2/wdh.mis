 DROP PROC SP_GCCACCTT       
 GO

/*  계정코드를 트리구조로 조회하기 위한 프로시져 (GC9000S에서 사용) */
CREATE PROC SP_GCCACCTT
AS
 	DECLARE
	    @NO     NUMERIC(5,0),
        @MAXNO  NUMERIC(5,0),
        @NUM	NUMERIC(2,0),
        @IND	NUMERIC(1,0),
        @T_ACC	VARCHAR(10)

    /* Transaction Start */
	BEGIN TRANSACTION

    /* GCCACCTT_CON 자료 삭제 */
	DELETE FROM GCCACCTT_CON

	/* 변수초기화 */
    SELECT @NO  = 1
    SELECT @IND = 1
  	SELECT @NUM = 5

	while (@IND <= @NUM) BEGIN
	        /* 전체계정을 모두 처리하기 위하여 NumberType의 변수를 StringType으로 변경(WHERE문장비교) */
        	SELECT @T_ACC = CONVERT(VARCHAR(10), @IND)

    		/* 세팅된 계정값에 해당하는 하위계정을 모두 입력한다. */
	        INSERT GCCACCTT_CON 
	              ( ACCT_CD, FUL_ACCT_CD  )
	         SELECT ACCT_CD, '.'+SUP_ACCT_CD+'.'+ACCT_CD
	           FROM GCCACCTT
	          WHERE SUP_ACCT_CD = @T_ACC
	          ORDER BY ACCT_CD

	    	/* 하위계정이 하나도 없는 경우 처리하지 않는다. */
 	        if @@ROWCOUNT = 0 BREAK

		    /* 입력된 계정에 한해서 그에 해당하는 하위계정들을 모두 찾아서 입력한다. */
	        WHILE (1=1) BEGIN
                INSERT GCCACCTT_CON 
                        ( ACCT_CD, FUL_ACCT_CD )
                 SELECT A.ACCT_CD, B.FUL_ACCT_CD+'.'+A.ACCT_CD
                   FROM GCCACCTT A, GCCACCTT_CON B
                  WHERE B.NO = @NO
                    AND B.ACCT_CD = A.SUP_ACCT_CD
		    	  ORDER BY A.ACCT_CD
			
                /* 해당계정의 하위계정이 없을 경우 최대일련번호를 가져온다.(마지막 데이타인지 확인하기 위함) */
                IF @@ROWCOUNT = 0 BEGIN
                	SELECT @MAXNO = MAX(NO)
                  	  FROM GCCACCTT_CON
                
                	/* 입력된 마지막 자료인 경우 처리하지 않는다. */	
                	IF @MAXNO = @NO BREAK
                END
			
	          	SELECT @NO = @NO + 1
	        END /* WHILE */

	        SELECT @IND = @IND + 1
    END /* WHILE */
	 
	/* 최상위계정을 한번 입력해준다. (1.자산, 2.부채, 3.자본, 4.수익, 5.비용) */
    INSERT GCCACCTT_CON 
          ( ACCT_CD, FUL_ACCT_CD  )
     SELECT ACCT_CD, '.'+ACCT_CD
       FROM GCCACCTT
      WHERE ACCT_CD IN ('1','2','3','4','5')
      ORDER BY ACCT_CD

    /* Commit Transaction */
 	COMMIT TRANSACTION
    
    RETURN
GO


