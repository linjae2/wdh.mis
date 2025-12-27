/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SP_CCDEPART                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SP_CCDEPART                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SP_CCDEPART')
begin
    DROP procedure SP_CCDEPART
end
go
--SP_CCDEPART
--SELECT * FROM CCDEPART_CON

--DROP PROC SP_CCDEPART

CREATE PROC SP_CCDEPART
AS
        DECLARE
            @DEPT_CD        VARCHAR(10),
            @NO             NUMERIC(5,0),
            @DEPT_LEVEL     NUMERIC(5,0),
            @TP_DEPT_CD     VARCHAR(100),
            @SUP_DEPT_CD    VARCHAR(10),
            @TP_DEPT        VARCHAR(10),
            @TP_DEPT1       VARCHAR(10),
         @TP_DEPT2       VARCHAR(10),
         @TP_DEPT3       VARCHAR(10),
         @TP_DEPT4       VARCHAR(10),
         @TP_DEPT5       VARCHAR(10),
         @TP_DEPT6       VARCHAR(10),
         @SEQ1           VARCHAR(05),
         @ii             NUMERIC(5,0),
         @sw             NUMERIC(5,0),
         @MaxLen         NUMERIC(5,0)
    /* 상위레벨이0인것과 상위코드가 NULL인것을 같고온다 */
    declare ins_cur cursor for
    SELECT DEPT_CD, SUP_DEPT_CD, DEPT_LEVEL, SEQ1
      FROM CCDEPART
   order by DEPT_LEVEL

 /* CCDEPART_CON 자료 삭제 */
 delete from CCDEPART_CON

 open ins_cur
    fetch   ins_cur into    @DEPT_CD, @SUP_DEPT_CD, @DEPT_LEVEL,@SEQ1

 while @@sqlstatus = 0
 begin
    if @DEPT_LEVEL = 0
    begin
       insert CCDEPART_CON
                 (DEPT_CD, FUL_DEPT_CD, DEPT_LEVEL, SUP_DEPT_CD, DEPT1, DEPT2, DEPT3, DEPT4, DEPT5, DEPT6,SEQ1)
       values
              (@DEPT_CD, @DEPT_CD,  @DEPT_LEVEL, @DEPT_CD, @DEPT_CD, NULL, NULL, NULL, NULL, NULL,@SEQ1)
    end
    else
    begin
       SET  @TP_DEPT   = NULL
       SET  @TP_DEPT1  = NULL
       SET  @TP_DEPT2  = NULL
       SET  @TP_DEPT3  = NULL
       SET  @TP_DEPT4  = NULL
       SET  @TP_DEPT5  = NULL
       SET  @TP_DEPT6  = NULL
       SET  @SEQ1      = NULL


       SELECT @TP_DEPT_CD = FUL_DEPT_CD,
              @MaxLen = Len(@TP_DEPT_CD)
         FROM CCDEPART_CON
        WHERE DEPT_CD = @SUP_DEPT_CD


       SELECT @TP_DEPT_CD = @TP_DEPT_CD+ '.' +  @DEPT_CD + '.'
       SELECT @MaxLen = Len(@TP_DEPT_CD)
       SELECT @sw = 1
       SELECT @ii = 1

       SELECT @SEQ1 = SEQ1 FROM CCDEPART
       WHERE DEPT_CD  = SUBSTRING(@TP_DEPT_CD , @MaxLen - 5 ,5)
          OR DEPT_CD  = SUBSTRING(@TP_DEPT_CD , @MaxLen - 4 ,4)
       print @SEQ1 ,@TP_DEPT_CD

       while(@ii <= @MaxLen+ 1) begin
         if SUBSTRING(@TP_DEPT_CD, @ii, 1) = '.'  begin
            if @sw = 1 begin
      SELECT @sw = 2
               SELECT @TP_DEPT1 =  @TP_DEPT
               SELECT @TP_DEPT  = NULL
            end
            else if @sw = 2 begin
               SELECT @sw = 3
               SELECT @TP_DEPT2 =  @TP_DEPT
               SELECT @TP_DEPT  = NULL
            end
            else if @sw = 3 begin
               SELECT @sw = 4
               SELECT @TP_DEPT3 =  @TP_DEPT
               SELECT @TP_DEPT  = NULL
           end
            else if @sw = 4 begin
               SELECT @sw = 5
              SELECT @TP_DEPT4 =  @TP_DEPT
               SELECT @TP_DEPT  = NULL
            end
            else if @sw = 5 begin
               SELECT @sw = 6
               SELECT @TP_DEPT5 =  @TP_DEPT
               SELECT @TP_DEPT  = NULL
  end
            else if @sw = 6 begin
               SELECT @TP_DEPT6 =  @TP_DEPT
               SELECT @TP_DEPT  = NULL
            end
         end
         else begin
          SELECT @TP_DEPT =  @TP_DEPT + SUBSTRING(@TP_DEPT_CD, @ii, 1)
         end
         SELECT @ii = @ii + 1
       end

       SELECT @TP_DEPT_CD = SUBSTRING(@TP_DEPT_CD, 1, LEN(@TP_DEPT_CD) -1)

       INSERT CCDEPART_CON
                 (DEPT_CD, FUL_DEPT_CD, DEPT_LEVEL, SUP_DEPT_CD, DEPT1, DEPT2, DEPT3, DEPT4, DEPT5, DEPT6, SEQ1)
       VALUES
              (@DEPT_CD, @TP_DEPT_CD, @DEPT_LEVEL, @SUP_DEPT_CD,  @TP_DEPT1,  @TP_DEPT2,  @TP_DEPT3,  @TP_DEPT4,  @TP_DEPT5,  @TP_DEPT6, @SEQ1)

    end

    fetch   ins_cur into    @DEPT_CD, @SUP_DEPT_CD, @DEPT_LEVEL , @SEQ1
 end

 /* Commit Transaction */
 close ins_cur
 /* Cusor Deallocate */
 deallocate cursor ins_cur
 COMMIT TRANSACTION
  /* Cursor Close */
  RETURN

