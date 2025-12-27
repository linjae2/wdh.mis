IF OBJECT_ID ('dbo.GAINSAMT_CHANGES') IS NOT NULL
	DROP TRIGGER dbo.GAINSAMT_CHANGES
GO


/************************************************************************/
/*  PROCEDURE 명 :                                                       */
/*  DB 명        :                                                       */
/*  Procedure ID : GAINSAMT_CHANGES                                     */
/*  내    용     :                                                        */
/*  개발일자     :                                                          */
/*  생성일자     : Jul 31 2006  2:42PM                                      */
/*  개 발 자     :                                                         */
/*  예    제     : GAINSAMT_CHANGES                                       */
/************************************************************************/
CREATE TRIGGER GAINSAMT_CHANGES ON GAINSAMT FOR INSERT, DELETE,UPDATE
AS
  /* 변수선언 */
  DECLARE     @g_state            VARCHAR(10)
            , @iRET_STATUS        numeric(16,3)
            , @iKEY               VARCHAR(100)        /* 프린트키값        */
            , @oRETMSG            VARCHAR(300)        /* 예산처리메세지       */


  /* 변수선언 */
  DECLARE     @new_ID          VARCHAR(15)

  /* 변수선언 */
  DECLARE     @old_ID          VARCHAR(15)
            , @old_NM          VARCHAR(10)
            , @old_SSN         VARCHAR(13)
            , @old_JOBTYPE_CD  VARCHAR(4)
            , @old_POSRK_CD    VARCHAR(4)
            , @old_LICNO       VARCHAR(20)
            , @old_PYSTEP      VARCHAR(4)
            , @old_DUTY_CD1    VARCHAR(20)
            , @old_DEPT_CD     VARCHAR(10)
            , @old_COST_UNT_CD VARCHAR(10)
            , @old_PYSTEP_DTE  VARCHAR(20)
            , @old_IN_DTE      VARCHAR(20)
            , @old_RET_DTE     VARCHAR(10)
            , @old_JOB_CD      VARCHAR(2)
            , @old_ADDR2       VARCHAR(100)
            , @old_ADDR        VARCHAR(50)
            , @old_ADDR_ZIP    VARCHAR(6)


  DECLARE     @e_mail           VARCHAR(100)

  /* Variable Initialize */
  SELECT @g_state           = ''
  SELECT @new_ID            = ''
  SELECT @old_ID            = ''
  SELECT @old_NM            = ''
  SELECT @old_SSN           = ''
  SELECT @old_JOBTYPE_CD    = ''
  SELECT @old_LICNO         = ''
  SELECT @old_POSRK_CD      = ''
  SELECT @old_PYSTEP        = ''
  SELECT @old_DUTY_CD1      = ''
  SELECT @old_DEPT_CD       = ''
  SELECT @old_COST_UNT_CD   = ''
  SELECT @old_PYSTEP_DTE    = ''
  SELECT @old_IN_DTE        = ''
  SELECT @old_RET_DTE       = ''
  SELECT @old_JOB_CD        = ''
  SELECT @old_ADDR2         = ''
  SELECT @old_ADDR          = ''
  SELECT @old_ADDR_ZIP      = ''


  /*inserted가 없으면 DELETE모드 */
  SELECT @g_state = (case when COUNT(1) = 0 then 'DELETE' else 'UPDATE' end) FROM inserted

  /*deleted가 없으면 INSERT모드  */
  if @g_state <> 'DELETE' begin
    SELECT @g_state = (case when COUNT(1) = 0 then 'INSERT' else 'UPDATE' end) FROM deleted
  end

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
    FROM inserted A, deleted B
          where A.ID = B.ID
  end

  /* Open Cursor */
  open sel_cur

  --IF (@g_state = 'INSERT') begin
  if (@g_state = 'INSERT') or (@g_state = 'DELETE') begin
    fetch sel_cur into @new_ID
  end
  --IF (@g_state = 'UPDATE')  or  (@g_state= 'DELETE') begin
  else if (@g_state = 'UPDATE') begin
    fetch sel_cur into @old_ID, @old_NM, @old_SSN, @old_JOBTYPE_CD, @old_POSRK_CD, @old_PYSTEP
                     , @old_DUTY_CD1, @old_COST_UNT_CD, @old_DEPT_CD, @old_PYSTEP_DTE, @old_IN_DTE
                     , @old_RET_DTE, @old_JOB_CD, @old_ADDR2, @old_ADDR, @old_ADDR_ZIP, @old_LICNO
  end

  WHILE @@sqlstatus = 0 BEGIN
    if (EXISTS(SELECT 1 FROM GAINSAMT_VIEW WHERE ID = @old_ID)) begin
      SELECT @e_mail = e_mail FROM GAINSAMT_VIEW WHERE ID = @old_ID
    end
    else SELECT @e_mail = NULL

    if (@g_state = 'UPDATE')
    begin
      If exists(Select 1 From GAINSAMT_VIEW Where ID = @old_ID )
      BEGIN
        DELETE FROM GAINSAMT_VIEW WHERE ID= @old_ID
      END

      PRINT "   = old_ID : %1!", @old_ID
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
               ''     ZIPNAME, @e_mail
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
              SELECT  CCD,    --/*Y*/  /*공통코드*/
                      CODEGUBN,   --/*Y*/   /*공통코드구분*//*공통코드명칭*/
                      CODNAME,
                      ETC
                FROM CCCODEST
               WHERE CODEGUBN = '007'
                AND YN IN ('Y','y')
          ) D,
          (SELECT   DEPT_CD CCD, --/* 부서코드 */
                DEPT_NM CODNAME
             FROM CCDEPART
          ) E, (
            SELECT DEPT_CD CCD, DEPT_NM CODNAME FROM CCDEPART) G
          WHERE A.ID = @old_ID
            AND A.JOBTYPE_CD *= B.CCD
            AND A.POSRK_CD *=D.CCD
            AND A.COST_UNT_CD *=G.CCD
            AND RTRIM(A.DEPT_CD) *= RTRIM(E.CCD)

          If exists(Select 1 From CCUSERMT Where WKPERS = @old_ID )
          begin
              DELETE FROM CCUSERMT
              WHERE WKPERS =  @old_ID
          END

          INSERT INTO CCUSERMT
            SELECT ID, CASE RET_DTE WHEN NULL THEN 'Y' ELSE 'N' END
                , DEPT_CD, DEPT_CD, NM, PWD, '1', NULL, NULL, NULL, NULL, NULL
                , NULL, NULL, NULL, CONVERT(CHAR(8),GETDATE(),112), 0, GETDATE()
                , 'N', 'N', NULL, EDIT_DTE, EDIT_ID
            FROM GAINSAMT WHERE ID = @old_ID
            
        --PRINT "   = ======= : %1!", @old_ID
        IF EXISTS(SELECT 1 FROM GBSALBCT WHERE ID = @old_ID )
        BEGIN
        UPDATE GBSALBCT
          SET
               NM          = @old_NM,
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
        END
        --PRINT "   = ======= : %1!", @old_ID


				IF NOT EXISTS(SELECT 1 
				       FROM inserted i JOIN deleted d ON d.ID = i.ID
				       WHERE i.ID = @old_ID
				     AND IsNull(i.NM, "") = IsNull(d.NM, "") AND IsNull(i.ENG_NM, "") = IsNull(d.ENG_NM, "")
				     AND IsNull(i.HANMUN_NM, "") = IsNull(d.HANMUN_NM, "") 
				     AND IsNull(i.SSN, "") = IsNull(d.SSN, ""))
				BEGIN
					--  BRTH, BRTH_CLS, SEX_CLS, JOBTYPE_CD, POSRK_CD, PYSTEP, DUTY_CD1, POS_DTE1, POS_EDTE1, DUTY_CD2, POS_DTE2, POS_EDTE2, DUTY_CD3
					--, POS_DTE3, POS_EDTE3, DUTY_CD4, POS_DTE4, POS_EDTE4, DUTY_CD5, POS_DTE5, POS_EDTE5, JOB_CD, JIK_CD, BRANCH_CD, COST_UNT_CD, ENTR_CLS_CD, PYSTEP_DTE
					--, IN_DTE, BLN_DTE, POSRK_DTE, BOHUN_CD, BOHUN_NO, BOHUN_ORG, HDC_CD, HDC_TYPE, RET_DTE, ADDR1_CD, HOUSE_HNM, RELA_HCD, HOUSEH_NAM, BONKWAN, RLIGN_NM, HOBBY_CD
					--, HOUSING_YN, MRY, HGHT, BWT, ABO, ADDR, ADDR_ZIP, HOUSE_TEL, DEPT_CD, PA_DUTY_YN, PA_PLACE_CD, PA_FROM, PA_TO, SUSPN_YN, SUSPN_FROM, SUSPN_TO, PPTIME_FROM
					--, PPTIME_TO, INTEL, PAGER_NO, HPHONE_NO, ADDR2, PREV_ID, UNION_YN, PTM_WKTM, LICNO, REGIT_NO, EMAIL_ADDR, BLN_DP, BLN_DP1, BLN_DP2, BLN_DP3, PTR_ACT_YN
					--, CLNC_ACT_YN, EDIT_DTE, EDIT_ID, PWD, INSA_CLS, POS_SDTE1, POS_SDTE2, POS_SDTE3, POS_SDTE4, POS_SDTE5, GUN_BO, JOBTYPE_ENM, DUTY_OLDCD1, HOBBY, GAUN
					--, GIJANG, SOMEA, INTERN_YN, SEND_GB, JUSO
	
	
	        If EXISTS( Select 1 From jocs..cousermt Where userid = @old_ID )
	        BEGIN
	        	--PRINT "   = ======= : %1!", @old_ID
	          Exec ocsmaster_update  @old_ID
	           --UPDATE ocs..cousermt SET
	           --    meddept  = (Select MIN(OCS_DEPT) FROM DEPT_CONNECT WHERE MIS_DEPT = @old_DEPT_CD),
	           --    workdept = (Select MIN(OCS_DEPT) FROM DEPT_CONNECT WHERE MIS_DEPT = @old_COST_UNT_CD),
	           --    licencno = @old_LICNO,
	           --    yyyymmdd = convert(datetime,isnull(rtrim(@old_RET_DTE),'2999-12-31'))
	          --WHERE userid = @old_ID
	        END ELSE
	        BEGIN
	        	--PRINT "   = ======= : %1!", @old_ID
	          Exec ocsmaster_update  @old_ID
	        END
        END
      END ELSE
      IF (@g_state = 'DELETE')
      BEGIN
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

            If exists (Select 1 From jocs..cousermt
                       Where userid = @new_ID )
            begin
              delete from jocs..cousermt
               WHERE userid = @new_ID
            end
       end

       else if (@g_state = 'INSERT')
       begin
            If exists (Select 1 From GAINSAMT_VIEW Where ID = @new_ID )
            begin
               DELETE FROM GAINSAMT_VIEW WHERE ID =  @new_ID
            END

          INSERT INTO GAINSAMT_VIEW
          SELECT ID,NM,SSN,ENG_NM,HANMUN_NM
               , A.JOBTYPE_CD JOBTYPE_CD      --/*현재직종코드*/
               , B.CODNAME JOBTYPE_NAME
               , A.POSRK_CD POSRK_CD          --/*현재직급코드*/
               , D.CODNAME POSRK_NAME,
               A.DEPT_CD DEPT_CD,  --/*부서코드*/
               E.CODNAME DEPT_NAME,
               A.COST_UNT_CD COST_UNT_CD,
               G.CODNAME COST_UNT_NAME,
               A.ADDR_ZIP  ZIPCODE,
               ''     ZIPNAME, @e_mail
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
          WHERE WKPERS = @new_ID
           END

           INSERT INTO CCUSERMT
            SELECT ID, CASE RET_DTE WHEN NULL THEN 'Y' ELSE 'N' END, DEPT_CD, DEPT_CD, NM, PWD
                 , '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, CONVERT(CHAR(8),GETDATE(),112)
                 , 0, GETDATE(), 'N', 'N', NULL, EDIT_DTE, EDIT_ID
             FROM GAINSAMT
             WHERE ID = @new_ID

           If not exists (Select 1 From jocs..cousermt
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
        fetch sel_cur into @old_ID, @old_NM, @old_SSN, @old_JOBTYPE_CD, @old_POSRK_CD, @old_PYSTEP
                         , @old_DUTY_CD1, @old_COST_UNT_CD, @old_DEPT_CD, @old_PYSTEP_DTE, @old_IN_DTE
                         , @old_RET_DTE, @old_JOB_CD, @old_ADDR2, @old_ADDR, @old_ADDR_ZIP, @old_LICNO
      end
    END
    /*Cursor Close */
    close sel_cur
    /* Cusor Deallocate */
    deallocate cursor sel_cur
    RETURN

GO

