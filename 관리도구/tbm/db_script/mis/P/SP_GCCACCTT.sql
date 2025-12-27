/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SP_GCCACCTT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SP_GCCACCTT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SP_GCCACCTT')
begin
    DROP procedure SP_GCCACCTT
end
go


CREATE PROC SP_GCCACCTT
AS
    DECLARE
        @TMP_ACCT_CD        VARCHAR(9),
        @NO                 NUMERIC(5,0),
        @ACCT_LEVEL         NUMERIC(2,0),
        @FUL_ACCT_CD        VARCHAR(100),
        @SUP_ACCT_CD           VARCHAR(9),
             VARCHAR(9),
        @ACCT0              VARCHAR(9),
        @ACCT1              VARCHAR(9),
        @ACCT2              VARCHAR(9),
        @ACCT3              VARCHAR(9),
        @ACCT4              VARCHAR(9),
        @ACCT5              VARCHAR(9),
        @ii                 NUMERIC(5,0),
        @sw                 NUMERIC(5,0),
        @MaxLen             NUMERIC(5,0)

    /* Transaction Start */
    BEGIN TRANSACTION


    /* GCCACCTT_CON 자료 삭제 */
       DELETE FROM GCCACCTT_CON


 lare sel_cur cursor for


    SELECT ACCT_CD, SUP_ACCT_CD, LEVL
      FROM GCCACCTT
     ORDER BY LEVL


     open sel_cur

    fetch sel_cur into
          @ACCT_CD, @SUP_ACCT_CD, @ACCT_LEVEL


    WHILE @@sqlstatus = 0 begin
        IF @ACCT_LEVEL = 0 B         /* 최상위계정 등록 */
               insert GCCACCTT_CON     ( ACCT_CD,
                                         FUL_ACCT_CD,
                                         LEVL,
                                         SUP_ACCT_CD,
        ACCT0,
                                         ACCT1,
                                         ACCT2,
                                         ACCT3,
                                         ACCT4,
                                         ACCT5
                    )
                               values
                                    ( @ACCT_CD,
                                      '.'+@ACCT_CD,
                                      @ACCT_LEVEL,
                                      @ACCT_CD,
                                      @ACCT_CD,
                                      ' ',
                                      ' ',
                                      ' ',
                                      ' ',
      ' '
                                    )
        END
        ELSE BEGIN
            SELECT  @FUL_ACCT_CD = null
            SELECT  @TMP_ACCT_CD = null
            SELECT  @ACCT0       = ''
            SELECT  @ACCT1       = ''
            SELECT@ACCT2       = ''
            SELECT  @ACCT3       = ''
            SELECT  @ACCT4       = ''
            SELECT  @ACCT5       = ''


            SELECT @FUL_ACCT_CD  = FUL_ACCT_CD
              FROM GCCACCTT_CON
             WHERE ACCT_CD = @SUP_ACCT_CD


            SELECT @FUL_ACCT_CD = rtrim(@FUL_ACCT_CD + '.' + @ACCT_CD + '.')
            SELECT @MaxLen = Len(@FUL_ACCT_CD)
            SELECT @sw = 0
            SELECT @ii = 1


            while(@ii <= @MaxLen+ 1) begin
                /* FUL_ACCT_CD를 .로 구분해서 잘라서 관,항,목,세목,세세목 필드에 넣기 위함  */
                IF SUBSTRING(@FUL_ACCT_CD, @ii, 1) = '.' BEGIN
                    IF @sw = 0 BEGIN
                       SELECT @sw = 1
                    END
                    ELSE IF@sw = 1 BEGIN
                       SELECT @sw = 2
                       SELECT @ACCT0    = @TMP_ACCT_CD
                    END
                    ELSE IF @sw = 2 BEGIN
                       SELECT @sw = 3
                       SELECT @ACCT1    = @TMP_ACCT_CD
                    END
                    ELSE IF @sw = 3 BEGIN
                       SELECT @sw = 4
                       SELECT @ACCT2    = @TMP_ACCT_CD
                    END
                    ELSE IF @sw = 4 BEGIN
    SELECT @sw = 5
                       SELECT @ACCT3    = @TMP_ACCT_CD
                    END
                    ELSE IF @sw = 5 BEGIN
                       SELECT @sw = 6
                       SELECT @ACCT4    = @TMP_ACCT_CD
                    END
                    ELSE IF @sw = 6 BEGIN
                       SELECT @ACCT5    = @TMP_ACCT_CD
                    END

                    /* 반드시 null로 초기화 */
                    SELECT @TMP_ACCT_CD  = null
                END
ELSE BEGIN
                    SELECT @TMP_ACCT_CD = @TMP_ACCT_CD + SUBSTRING(@FUL_ACCT_CD, @ii, 1)
                END

                SELECT @ii = @ii + 1
            END

            SELECT @FUL_ACCT_CD = rtrim(SUBSTRING(@FUL_ACCT_CD, 1, LEN(@FUL_ACCT_CD) -1))

               insert GCCACCTT_CON     ( ACCT_CD,
                                         FUL_ACCT_CD,
                                         LEVL,
                                         SUP_ACCT_CD,
                                 ACCT1,
                                         ACCT2,
                                         ACCT3,
                                         ACCT4,
                                         ACCT5
 
                               values
                                    ( @ACCT_CD,
                                      @FUL_ACCT_CD,
                                      @ACCT_LEVEL,
                                      @SUP_ACCT_CD,
                         @ACCT0,
                                      @ACCT1,
                                      @ACCT2,
                                      @ACCT3,
                                      @ACCT4,
@ACCT5
                                    )
        END

        fetch sel_cur into
              @ACCT_CD, @SUP_ACCT_CD, @ACCT_LEVEL
    END

    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

    COMMIT TRANSACTION

    SELECTCTT_CON.NO, GCCACCTT_CON.ACCT_CD, GCCACCTT_CON.FUL_ACCT_CD, GCCACCTT_CON.ACCT0, GCCACCTT_CON.ACCT1, GCCACCTT_CON.ACCT2, GCCACCTT_CON.ACCT3, GCCACCTT_CON.ACCT4, GCCACCTT_CON.ACCT5, GCCACCTT_CON.SUP_ACCT_CD, GCCACCTT_CON.LEVL FROM GCCACCTT_CON     ORDER BY
 LEVL, ACCT_CD

    RETURN

