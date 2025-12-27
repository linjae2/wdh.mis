
DROP TRIGGER GAINSAMT_CHANGES
GO

CREATE TRIGGER GAINSAMT_CHANGES ON GAINSAMT FOR INSERT, DELETE,UPDATE
AS
    /* 변수선언 */
    DECLARE
        @g_state            VARCHAR(10)    ,
        @g_old_cnt          INT            ,
        @g_up_cnt           INT            ,

        @g_new_cnt          INT            ,
        @iRET_STATUS        INT            ,    /* 프로시져호출상태값   */
        @iERROR             INT            ,    /* SQL ErrorCode      */
        @iKEY               VARCHAR(100)   ,    /* 프린트키값        */
        @oRETMSG            VARCHAR(300)        /* 예산처리메세지       */


    /* 변수선언 */
    DECLARE
        @new_ID          VARCHAR(5)

  /* 변수선언 */
    DECLARE
        @old_ID          VARCHAR(5),
        @old_NM          VARCHAR(10),
        @old_SSN         VARCHAR(13),
        @old_JOBTYPE_CD  VARCHAR(4),
        @old_POSRK_CD    VARCHAR(4),
        @old_LICNO       VARCHAR(20),
        @old_PYSTEP      VARCHAR(4),
        @old_DUTY_CD1    VARCHAR(20),
        @old_DEPT_CD     VARCHAR(10),
        @old_COST_UNT_CD VARCHAR(10),
        @old_PYSTEP_DTE  VARCHAR(20),
        @old_IN_DTE      VARCHAR(20),
        @old_RET_DTE     VARCHAR(10),
        @old_JOB_CD      VARCHAR(2),
        @old_ADDR2       VARCHAR(100),
        @old_ADDR        VARCHAR(50),
        @old_ADDR_ZIP    VARCHAR(6)


    /* Variable Initialize */
    SELECT @g_state           = ''
    SELECT @g_old_cnt         = 0
    SELECT @g_new_cnt         = 0
    SELECT @g_up_cnt       = 0
    SELECT @iERROR            = 0
    SELECT @new_ID            = ''
    SELECT @old_ID            = ''
    SELECT @old_NM            = ''
    SELECT @old_SSN           = ''
    SELECT @old_JOBTYPE_CD    = ''
    SELECT @old_LICNO  = ''
    SELECT @old_POSRK_CD      = ''
    SELECT @old_PYSTEP        = ''
    SELECT @old_DUTY_CD1      = ''
    SELECT @old_DEPT_CD       = ''
    SELECT @old_COST_UNT_CD   = ''
    SELECT @old_PYSTEP_DTE    = ''
    SELECT @old_IN_DTE        = ''
    SELECT @old_RET_DTE      = ''
    SELECT @old_JOB_CD       = ''
    SELECT @old_ADDR2         = ''
    SELECT @old_ADDR          = ''
    SELECT @old_ADDR_ZIP      = ''


    /* 입력,수정,삭제여부를 판단하기 위함...
    SELECT @g_new_cnt= COUNT(*)
      FROM inserted

    SELECT @g_old_cnt = COUNT(*)
      FROM deleted
   */


    /*inserted가 없으면 DELETE모드 */
    SELECT @g_state = (case when COUNT(1) = 0 then 'DELETE' else 'UPDATE' end)
      FROM inserted

    /*deleted가 없으면 INSERT모드  */
    if @g_state <> 'DELETE'
    begin
       SELECT @g_state = (case when COUNT(1) = 0 then 'INSERT' else 'UPDATE' end)
         FROM deleted
    end


    /* 입력,수정,삭제 상태값 체크
    IF (@g_old_cnt = 0) and (@g_new_cnt > 0)
        SELECT @g_state = 'INSERT'
    ELSE IF (@g_old_cnt > 0) and (@g_new_cnt > 0)
        SELECT @g_state = 'UPDATE'
    ELSE IF (@g_old_cnt > 0) and (@g_new_cnt = 0)
        SELECT @g_state = 'DELETE'
    ELSE
        RETURN
*/
    if  (@g_state = 'INSERT')
    begin
        declare sel_cur cursor for
        SELECT A.ID FROM inserted A
    end
    else if  (@g_state = 'DELETE')
    begin
        declare sel_cur cursor for
        SELECT A.ID FROM deleted A
    end
    --IF (@g_state = 'UPDATE')  or  (@g_state = 'DELETE') begin
    else if (@g_state = 'UPDATE') begin
        declare sel_cur cursor for
        SELECT B.ID,A.NM,A.SSN,A.JOBTYPE_CD,A.POSRK_CD,A.PYSTEP,
              case  ISNULL(LTRIM(RTRIM(A.POS_EDTE1)),'N') when 'N' THEN A.DUTY_CD1 ELSE
               case  ISNULL(LTRIM(RTRIM(A.POS_EDTE2)),'N') when 'N' THEN A.DUTY_CD2 ELSE
                   case  ISNULL(LTRIM(RTRIM(A.POS_EDTE3)),'N') when 'N' THEN A.DUTY_CD3 ELSE
                      case  ISNULL(LTRIM(RTRIM(A.POS_EDTE4)),'N') when 'N' THEN A.DUTY_CD4 ELSE
                         case  ISNULL(LTRIM(RTRIM(A.POS_EDTE5)),'N') when 'N' THEN A.DUTY_CD5 END
                      END
                   END
                 END
              END  DUTY_CD1,
          A.COST_UNT_CD,A.DEPT_CD,A.PYSTEP_DTE,A.IN_DTE,A.RET_DTE,A.JOB_CD,A.ADDR2,A.ADDR,A.ADDR_ZIP,A.LICNO
          FROM inserted A,
               deleted B
          where A.ID = B.ID



     end
    /* Open Cursor */
    open sel_cur

    --IF (@g_state = 'INSERT') begin
    if (@g_state = 'INSERT') or (@g_state = 'DELETE') begin
        fetch sel_cur into
            @new_ID
    end
    --IF (@g_state = 'UPDATE')  or  (@g_state= 'DELETE') begin
    else if (@g_state = 'UPDATE') begin
        fetch sel_cur into
               @old_ID,
               @old_NM,
               @old_SSN,
               @old_JOBTYPE_CD,
               @old_POSRK_CD,
               @old_PYSTEP,
               @old_DUTY_CD1,
               @old_COST_UNT_CD,
               @old_DEPT_CD,
               @old_PYSTEP_DTE,
               @old_IN_DTE,
               @old_RET_DTE,
               @old_JOB_CD,
               @old_ADDR2,
               @old_ADDR,
               @old_ADDR_ZIP,
               @old_LICNO
    end

    while @@sqlstatus = 0
    begin
       if (@g_state = 'UPDATE')
       begin
          If exists(Select 1 From GAINSAMT_VIEW
                    Where ID = @old_ID )
          begin
                delete from GAINSAMT_VIEW
                    Where ID= @old_ID
          end

          INSERT INTO GAINSAMT_VIEW
          SELECT ID,NM,SSN,ENG_NM,HANMUN_NM,
               A.JOBTYPE_CD JOBTYPE_CD, --/*현재직종코드*/
               B.CODNAME JOBTYPE_NAME,
               A.POSRK_CD POSRK_CD,     --/*현재직급코드*/
               D.CODNAME POSRK_NAME,
               A.DEPT_CD DEPT_CD,  --/*부서코드*/
               E.CODNAME DEPT_NAME,
               A.COST_UNT_CD COST_UNT_CD,
               G.CODNAME COST_UNT_NAME,
               A.ADDR_ZIP  ZIPCODE,
               ''     ZIPNAME
          FROM GAINSAMT A,
          (  --/* 직종*/
             SELECT  CCD,    --/*Y*/   /*공통코드*/
                     CODEGUBN,   --/*Y*/   /*공통코드구분*//*공통코드명칭*/
                     CODNAME,
                    ETC
             FROM CCCODEST
             WHERE CODEGUBN = '005'
               AND YN IN ('Y', 'y')
          ) B,
          (   --/* 직급*/
              SELECT  CCD,    --/*Y*/   /*공통코드*/
                      CODEGUBN,   --/*Y*/   /*공통코드구분*//*공통코드명칭*/
                      CODNAME,
                      ETC
                FROM CCCODEST
               WHERE CODEGUBN = '007'
                AND YN IN ('Y', 'y')
          ) D,
          (SELECT   DEPT_CD CCD, --/* 부서코드 */
                DEPT_NM CODNAME
             FROM CCDEPART
          ) E,
          ( SELECT DEPT_CD CCD,        /* 부서코드 */
                    DEPT_NM CODNAME
              FROM CCDEPART
          ) G
          WHERE A.ID = @old_ID
            AND A.JOBTYPE_CD *= B.CCD
            AND A.POSRK_CD *=D.CCD
            AND A.COST_UNT_CD *=G.CCD
            AND RTRIM(A.DEPT_CD) *= RTRIM(E.CCD)


          If exists(Select 1 From CCUSERMT
                        Where WKPERS = @old_ID )
          begin
              DELETE FROM CCUSERMT
              WHERE WKPERS =  @old_ID
          END

          INSERT INTO CCUSERMT
           SELECT ID,
             CASE RET_DTE WHEN NULL THEN 'Y' ELSE 'N' END,
                DEPT_CD,
                DEPT_CD,
                NM,
                PWD,
                '1',
                NULL,
                NULL,
                NULL,
                NULL,
                NULL,
                NULL,
                NULL,
                NULL,
                CONVERT(CHAR(8),GETDATE(),112),
                0,
                GETDATE(),
                'N',
                'N',
                NULL,
                EDIT_DTE,
                EDIT_ID
         FROM GAINSAMT
         WHERE ID = @old_ID

         If exists(Select 1 From GBSALBCT
           Where ID = @old_ID )
         begin
           UPDATE GBSALBCT
           SET
                NM            = @old_NM,
                SSN           = @old_SSN,
                JOBTYPE_CD    = @old_JOBTYPE_CD,
                POSRK_CD      = @old_POSRK_CD,
                NEW_PYSTEP    = @old_PYSTEP,
                CU_DUTY_CD    = @old_DUTY_CD1,
                COST_UNT_CD   = @old_COST_UNT_CD,
                PYSTEP_DT     = @old_PYSTEP_DTE,
                IN_HOSPI_DT   = @old_IN_DTE,
                RET_DT        = @old_RET_DTE,
                JOB_CD        = @old_JOB_CD,
                ADDR          = @old_ADDR2 + '   ' + @old_ADDR,
                ADDR_ZIP      = @old_ADDR_ZIP
            WHERE ID = @old_ID
         end

         If exists ( Select 1 From ocs..cousermt
           Where userid = @old_ID )
         begin
           UPDATE ocs..cousermt
           SET
                meddept  = (Select MIN(OCS_DEPT) FROM DEPT_CONNECT WHERE MIS_DEPT = @old_DEPT_CD),
                workdept = (Select MIN(OCS_DEPT) FROM DEPT_CONNECT WHERE MIS_DEPT = @old_COST_UNT_CD),
                licencno = @old_LICNO,
                yyyymmdd = convert(datetime,isnull(rtrim(@old_RET_DTE),'2999-12-31'))
           WHERE userid = @old_ID
         end
         else
         begin
            Exec ocsmaster_update  @old_ID
         end
       END

       else if (@g_state = 'DELETE')
       begin
            If exists (Select 1 From GBSALBCT
              Where ID = @new_ID )
            begin
              delete from GBSALBCT
                WHERE ID = @new_ID
            end
            If exists (Select 1 From CCUSERMT
                      Where WKPERS = @new_ID )
            begin
              DELETE FROM CCUSERMT
              WHERE WKPERS =  @new_ID
            END

            If exists (Select 1 From GAINSAMT_VIEW
                        Where ID = @new_ID )
            begin
                delete from GAINSAMT_VIEW
                  WHERE ID = @new_ID
            end

            If exists (Select 1 From ocs..cousermt
                       Where userid = @new_ID )
            begin
              delete from ocs..cousermt
               WHERE userid = @new_ID
            end
       end

       else if (@g_state = 'INSERT')
       begin
            If exists (Select 1 From GAINSAMT_VIEW
                     Where ID = @new_ID )
            begin
               DELETE FROM GAINSAMT_VIEW
               WHERE ID =  @new_ID
            END

          INSERT INTO GAINSAMT_VIEW
          SELECT ID,NM,SSN,ENG_NM,HANMUN_NM,
               A.JOBTYPE_CD JOBTYPE_CD, --/*현재직종코드*/
               B.CODNAME JOBTYPE_NAME,
               A.POSRK_CD POSRK_CD,     --/*현재직급코드*/
               D.CODNAME POSRK_NAME,
               A.DEPT_CD DEPT_CD,  --/*부서코드*/
               E.CODNAME DEPT_NAME,
               A.COST_UNT_CD COST_UNT_CD,
               G.CODNAME COST_UNT_NAME,
               A.ADDR_ZIP  ZIPCODE,
               ''     ZIPNAME
          FROM GAINSAMT A,
          (  --/* 직종*/
             SELECT  CCD,    --/*Y*/   /*공통코드*/
                     CODEGUBN,   --/*Y*/   /*공통코드구분*//*공통코드명칭*/
                     CODNAME,
                     ETC
             FROM CCCODEST
             WHERE CODEGUBN = '005'
               AND YN IN ('Y', 'y')
          ) B,
          (   --/* 직급*/
              SELECT  CCD,    --/*Y*/   /*공통코드*/
                      CODEGUBN,   --/*Y*/   /*공통코드구분*//*공통코드명칭*/
                      CODNAME,
                      ETC
                FROM CCCODEST
               WHERE CODEGUBN = '007'
                AND YN IN ('Y', 'y')
          ) D,
            (
             SELECT   DEPT_CD CCD, --/* 부서코드 */
                DEPT_NM CODNAME
             FROM CCDEPART
         ) E,
          (
             SELECT DEPT_CD CCD,        /* 부서코드 */
                    DEPT_NM CODNAME
              FROM CCDEPART
          ) G
          WHERE A.ID = @new_ID
            AND A.JOBTYPE_CD *= B.CCD
            AND A.POSRK_CD *=D.CCD
            AND A.COST_UNT_CD *=G.CCD
            AND RTRIM(A.DEPT_CD) *= RTRIM(E.CCD)


           If exists (Select 1 From CCUSERMT
             Where WKPERS = @new_ID )
           begin
               DELETE FROM CCUSERMT
          WHERE WKPERS =  @new_ID
           END

           INSERT INTO CCUSERMT
            SELECT ID,
                 CASE RET_DTE WHEN NULL THEN 'Y' ELSE 'N' END,
                 DEPT_CD,
                 DEPT_CD,
                 NM,
                 PWD,
                 '1',
                 NULL,
                 NULL,
                 NULL,
                 NULL,
                 NULL,
                 NULL,
                 NULL,
                 NULL,
                 CONVERT(CHAR(8),GETDATE(),112),
                 0,
                 GETDATE(),
                 'N',
                 'N',
                 NULL,
                 EDIT_DTE,
                 EDIT_ID
          FROM GAINSAMT
          WHERE ID = @new_ID

           If not exists (Select 1 From ocs..cousermt
             Where userid = @new_ID )
           begin
                /* ocs  테이블에 insert */
                Exec ocsmaster_update  @new_ID
                --EXEC ocsmaster_update 'D9998'
           end
       end  /* INSERT */

       if (@g_state = 'INSERT')  or  (@g_state = 'DELETE')
       begin
              fetch sel_cur into
                 @new_ID
       end
       else if (@g_state = 'UPDATE') begin
        fetch sel_cur into
                    @old_ID,
                    @old_NM,
                    @old_SSN,
                    @old_JOBTYPE_CD,
                    @old_POSRK_CD,
                    @old_PYSTEP,
                    @old_DUTY_CD1,
                    @old_COST_UNT_CD,
                    @old_DEPT_CD,
                    @old_PYSTEP_DTE,
                    @old_IN_DTE,
                    @old_RET_DTE,
                    @old_JOB_CD,
                    @old_ADDR2,
                    @old_ADDR,
                    @old_ADDR_ZIP,
                    @old_LICNO
      end
    END
    /*Cursor Close */
    close sel_cur
    /* Cusor Deallocate */
    deallocate cursor sel_cur
    RETURN
