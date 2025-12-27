DROP PROCEDURE PROC_STOCK_GEUSDLDT
GO

CREATE  PROCEDURE PROC_STOCK_GEUSDLDT  @Dept_Cd VarChar(05)
                                     , @St_Date VarChar(10) = '2004-09-01'
                                     , @Et_Date VarChar(10) = '9999-99-99'
                                     , @Mtr_Cd VarChar(07)  = null

AS
     /* -------------------------------------------------------------------------------------------------------- */
     Declare
               @lsCurrASSET_CLS             VarChar(1)
             , @lsCurrMGR_DEPT              VarChar(7)
             , @lsCurrUSE_DEPT              VarChar(7)
             , @lsCurrMTR_CD                VarChar(7)
             , @lsCurrMTR_SUBCD             VarChar(2)
             , @lsCurrDTE                   VarChar(10)
             , @lsREAL_CALC_YN              VarChar(1)
             , @lfCurrCalc_Out_QTY          numeric(12, 2)
             , @lfCurrPUTIN_SUM_QTY         numeric(12, 2)
             , @lfCurrBACK_POUT_SUM_QTY     numeric(12, 2)
             , @lfCurrTOUT_SUM_QTY          numeric(12, 2)
             , @lfCurrBACK_PUTIN_SUM_QTY    numeric(12, 2)
             , @lfCurrADJ_SUM_QTY           numeric(12, 2)
             , @lfPrevB_M_STCK_QTY          numeric(12, 2)
             , @lfPrevAVE_PRC               numeric(12, 2)
             , @lfCurrB_M_STCK_QTY          numeric(12, 2)
             , @lfCurrAVE_PRC               numeric(12, 2)
             , @lfCurrBAD_SUM_QTY           numeric(12, 2)
             , @lfCurrOCS_SUM_QTY           numeric(12, 2)
             , @lfCurrREAL_SUM_QTY          numeric(12, 2)

     Declare   @sMsg Varchar(100)

      SELECT  C.MGT_DEPT                                                            MGR_DEPT
             ,A.DEPT_CD                                                             USER_DEPT
             ,A.PUTIN_DTE                                                           DTE
             ,B.ASSET_CLS                                                           ASSET_CLS
             ,B.MTR_CD                                                              MTR_CD
             ,B.MTR_SUBCD                                                           MTR_SUBCD
             ,(case when A.PUTIN_CLS = 'A' then B.QTY else 0 end)                   PUTIN_SUM_QTY
             ,(case when A.PUTIN_CLS = 'C' then B.QTY else 0 end)                   BACK_POUT_SUM_QTY
             , 0                                                                    TOUT_SUM_QTY
             , 0                                                                    BACK_PUTIN_SUM_QTY
             , 0                                                                    ADJ_SUM_QTY
             , 0                                                                    OCS_SUM_QTY
             , 0                                                                    REAL_STCK


        create table #GEUSDLDT_CALC (
               MGR_DEPT              VarChar(7)
             , USER_DEPT             VarChar(7)
             , DTE                   VarChar(10)
             , ASSET_CLS             VarChar(1)
             , MTR_CD                VarChar(7)
             , MTR_SUBCD             VarChar(2)
             , PUTIN_SUM_QTY         numeric(12, 2)
             , BACK_POUT_SUM_QTY     numeric(12, 2)
             , TOUT_SUM_QTY          numeric(12, 2)
             , BACK_PUTIN_SUM_QTY    numeric(12, 2)
             , ADJ_SUM_QTY           numeric(12, 2)
             , B_M_STCK_QTY          numeric(12, 2)
             , OCS_SUM_QTY           numeric(12, 2)
             , REAL_STCK             numeric(12, 2)
        )

/* -------------------------------------------------------------------------------------------------------- */
begin
      /* 먼저 일통계 테이블 내역을 삭제하고 시작하는걸로 하자고..만일을 대비해서.... */
      /* 개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.  */
      /* 일통계 정보 삭제 */
      SELECT @lfCurrADJ_SUM_QTY = 0
      SELECT @lfCurrBAD_SUM_QTY = 0
      SELECT @lfCurrOCS_SUM_QTY = 0

      DELETE FROM GEUSDLDT
      WHERE DTE  BETWEEN ISNULL(RTRIM(@St_Date), DTE )
                     AND ISNULL(RTRIM(@Et_Date), DTE )
        --AND DTE NOT LIKE '%00'
        --AND ASSET_CLS = '1'
        AND MTR_CD  = ISNULL(RTRIM(@Mtr_Cd), MTR_CD)
        AND EXISTS (SELECT  1 FROM GEMTCDIT B
                    WHERE B.ASSET_CLS = GEUSDLDT.ASSET_CLS
                      AND B.MTR_CD    = GEUSDLDT.MTR_CD
                      AND B.MTR_SUBCD = GEUSDLDT.MTR_SUBCD
                      AND B.MGT_DEPT  = RTRIM(@Dept_Cd))
      if @@ERROR <> 0
      begin
          Rollback transaction
             raiserror 99999 'PROC_STOCK_GEUSDLDT 프로시져) Delete GEUSDLDT Error 발생.'
             return @@ERROR
      end

      SELECT  C.MGT_DEPT                                                            MGR_DEPT
             ,A.DEPT_CD                                                             USER_DEPT
             ,A.PUTIN_DTE                                                           DTE
             ,B.ASSET_CLS                                                           ASSET_CLS
             ,B.MTR_CD                                                              MTR_CD
             ,B.MTR_SUBCD                                                           MTR_SUBCD
             ,(case when A.PUTIN_CLS = 'A' then B.QTY else 0 end)                   PUTIN_SUM_QTY
             ,(case when A.PUTIN_CLS = 'C' then B.QTY else 0 end)                   BACK_POUT_SUM_QTY
             , 0                                                                    TOUT_SUM_QTY
             , 0                                                                    BACK_PUTIN_SUM_QTY
             , 0                                                                    ADJ_SUM_QTY
             , 0                                                                    OCS_SUM_QTY
             , 0                                                                    REAL_STCK
             INTO #GEUSDLDT_CALC
         FROM GEUSDICT A
             ,GEUSDIDT B
             ,GEMTCDIT C
             ,CCDEPART D
        WHERE A.PUTIN_CLS            = B.PUTIN_CLS
          AND A.DEPT_CD              = B.DEPT_CD
          AND A.YR                   = B.YR
          AND A.SEQ                  = B.SEQ
          AND C.ASSET_CLS            = B.ASSET_CLS
          AND C.MTR_CD               = B.MTR_CD
          AND C.MTR_SUBCD            = B.MTR_SUBCD
          AND RTRIM(A.SEND_DEPT_CD) *= D.DEPT_CD
          AND A.DEPT_CD              = @Dept_Cd
          AND B.MTR_CD               = @Mtr_Cd
          AND A.PUTIN_DTE  BETWEEN isnull(rtrim(@St_Date), A.PUTIN_DTE )
                               AND isnull(rtrim(@Et_Date), A.PUTIN_DTE )

      INSERT INTO #GEUSDLDT_CALC
      SELECT   C.MGT_DEPT                                                            MGR_DEPT
              ,A.DEPT_CD                                                             USER_DEPT
              ,A.TOUT_DTE                                                            DTE
              ,B.ASSET_CLS                                                           ASSET_CLS
              ,B.MTR_CD                                                              MTR_CD
              ,B.MTR_SUBCD                                                           MTR_SUBCD
              ,0                                                                     PUTIN_SUM_QTY
              ,0                                                                     BACK_POUT_SUM_QTY
              ,(case when A.TOUT_CLS not in ('C','D','T') then B.QTY else 0 end)     TOUT_SUM_QTY
              ,(case when A.TOUT_CLS = 'C' then B.QTY else 0 end)                    BACK_PUTIN_SUM_QTY
              ,(case when A.TOUT_CLS in ('D','T') then B.QTY else 0 end)             ADJ_SUM_QTY
              , 0                                                                    OCS_SUM_QTY
              ,(case when A.TOUT_CLS in ('D','T') then B.REAL_STCK else 0 end)       REAL_STCK
          FROM GEUSDOCT A
             , GEUSDODT B
             , GEMTCDIT C
              ,CCDEPART D
         WHERE A.TOUT_CLS             = B.TOUT_CLS
           AND A.DEPT_CD              = B.DEPT_CD
           AND A.YR                   = B.YR
           AND A.SEQ                  = B.SEQ
           AND RTRIM(A.RECE_DEPT_CD) *= D.DEPT_CD
           AND C.ASSET_CLS            = B.ASSET_CLS
           AND C.MTR_CD               = B.MTR_CD
           AND C.MTR_SUBCD            = B.MTR_SUBCD
           AND A.DEPT_CD              = @Dept_Cd
           AND B.MTR_CD               = @Mtr_Cd
           AND A.TOUT_DTE  BETWEEN isnull(rtrim(@St_Date), A.TOUT_DTE  )
                               AND isnull(rtrim(@Et_Date), A.TOUT_DTE  )

      INSERT INTO #GEUSDLDT_CALC
      SELECT   C.MGT_DEPT                                                            MGR_DEPT
              ,A.USE_DEPT_CD                                                         USER_DEPT
              ,A.DTE                                                                 DTE
              ,A.ASSET_CLS                                                           ASSET_CLS
              ,A.MTR_CD                                                              MTR_CD
              ,A.MTR_SUBCD                                                           MTR_SUBCD
              ,IN_QTY                                                                PUTIN_SUM_QTY
              ,0                                                                     BACK_POUT_SUM_QTY
              ,0                                                                     TOUT_SUM_QTY
              ,0                                                                     BACK_PUTIN_SUM_QTY
              ,0                                                                     ADJ_SUM_QTY
              ,USE_QTY                                                               OCS_SUM_QTY
              ,CURR_QTY                                                              REAL_STCK
      FROM GEUSSTDT A, GEMTCDIT C
      WHERE 1 = 1
      AND A.MTR_CD               = @Mtr_Cd
      AND A.ASSET_CLS            = C.ASSET_CLS
      AND A.MTR_CD               = C.MTR_CD
      AND A.MTR_SUBCD            = C.MTR_SUBCD
      AND A.DTE  BETWEEN isnull(rtrim(@St_Date), A.DTE  )
                     AND isnull(rtrim(@Et_Date), A.DTE  )

      Declare cur_PROC_STOCK_GEUSDLST cursor     -- cursor 선언
      For
             select MGR_DEPT                            MGR_DEPT
                   ,USER_DEPT                           USER_DEPT
                   ,ASSET_CLS                           ASSET_CLS
                   ,MTR_CD                              MTR_CD
                   ,MTR_SUBCD                           MTR_SUBCD
                   ,DTE                                 DTE
                   ,sum(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY
                   ,sum(BACK_POUT_SUM_QTY    )          BACK_POUT_SUM_QTY
                   ,sum(TOUT_SUM_QTY         )          TOUT_SUM_QTY
                   ,sum(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY
                   ,sum(ADJ_SUM_QTY          )          ADJ_SUM_QTY
                   ,sum(OCS_SUM_QTY          )          OCS_SUM_QTY
                   ,sum(REAL_STCK            )          REAL_STCK
             from  #GEUSDLDT_CALC
             group by  MGR_DEPT,USER_DEPT,ASSET_CLS,MTR_CD,MTR_SUBCD,DTE

      Open cur_PROC_STOCK_GEUSDLST
      Fetch cur_PROC_STOCK_GEUSDLST Into   @lsCurrMGR_DEPT
                                         , @lsCurrUSE_DEPT
                                         , @lsCurrASSET_CLS
                                         , @lsCurrMTR_CD
                                         , @lsCurrMTR_SUBCD
                                         , @lsCurrDTE
                                         , @lfCurrPUTIN_SUM_QTY
                                         , @lfCurrBACK_POUT_SUM_QTY
                                         , @lfCurrTOUT_SUM_QTY
                                         , @lfCurrBACK_PUTIN_SUM_QTY
                                         , @lfCurrADJ_SUM_QTY
                                         , @lfCurrOCS_SUM_QTY
                                         , @lfCurrREAL_SUM_QTY

    While @@Sqlstatus != 2
    Begin
          SELECT  @lfPrevB_M_STCK_QTY   = 0
                , @lfPrevAVE_PRC        = 0
                , @lfCurrAVE_PRC        = 0
                , @lfCurrCalc_Out_QTY   = 0
                , @lsREAL_CALC_YN       = ''
          /*전일재고량, 재고액 조회*/
          SELECT @lfPrevB_M_STCK_QTY   = B_M_STCK_QTY
                FROM GEUSDLDT
          WHERE ASSET_CLS = @lsCurrASSET_CLS
            AND MTR_CD    = @lsCurrMTR_CD
            AND MTR_SUBCD = @lsCurrMTR_SUBCD
            AND DTE       < @lsCurrDTE
          GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
          HAVING  DTE = MAX(DTE)

          /* 불출일경우 재고조정인지..아니면..일반 불출인지를 확인한다... */
          --IF (@lfCurrTOUT_SUM_QTY <> 0) OR (@lfCurrADJ_SUM_QTY <> 0)
          IF (@lfCurrADJ_SUM_QTY <> 0) OR (@lfCurrREAL_SUM_QTY <> 0)
          BEGIN
            SELECT @lsREAL_CALC_YN = A.REAL_CALC_YN
                 FROM GEUSDOCT A,GEUSDODT B
            WHERE A.TOUT_CLS = B.TOUT_CLS
              AND A.DEPT_CD = B.DEPT_CD
              AND A.YR = B.YR
              AND A.SEQ  = B.SEQ
              AND B.MTR_CD = @lsCurrMTR_CD
              AND B.MTR_SUBCD = @lsCurrMTR_SUBCD
              AND B.ASSET_CLS = @lsCurrASSET_CLS
              AND A.TOUT_DTE  = @lsCurrDTE
              SELECT @lsREAL_CALC_YN = 'Y'
          END

          IF @lsREAL_CALC_YN <> 'Y'
          BEGIN
              /* 현재고량 = 전일재고량+입고량-반출량-불출량+반입량-조정량 */
              SELECT @lfCurrB_M_STCK_QTY =   @lfPrevB_M_STCK_QTY
                                           + @lfCurrPUTIN_SUM_QTY
                                           - @lfCurrBACK_POUT_SUM_QTY
                                           - @lfCurrTOUT_SUM_QTY
                                           + @lfCurrBACK_PUTIN_SUM_QTY
                                           - @lfCurrADJ_SUM_QTY
          END
          ELSE
          BEGIN
              /* 조정일경우 조정수량 확인 작업 진행... */
              /* 신 조정수량... */
              SELECT @lfCurrCalc_Out_QTY = @lfPrevB_M_STCK_QTY - @lfCurrREAL_SUM_QTY
--              print ' lfCurrCalc_Out_QTY = %1!,lfPrevB_M_STCK_QTY = %2! ,lfCurrADJ_SUM_QTY = %3! , DTE = %4! ',
--                        @lfCurrCalc_Out_QTY,@lfPrevB_M_STCK_QTY,@lfCurrADJ_SUM_QTY,@lsCurrDTE

              --IF @lfCurrCalc_Out_QTY <> @lfCurrREAL_SUM_QTY
              BEGIN
                SELECT @lfCurrADJ_SUM_QTY = @lfCurrCalc_Out_QTY

                UPDATE GEUSDODT SET QTY = @lfCurrCalc_Out_QTY
                -- SELECT QTY, @lfCurrCalc_Out_QTY
                FROM GEUSDODT
                WHERE GEUSDODT.MTR_CD     = @lsCurrMTR_CD
                  AND GEUSDODT.MTR_SUBCD  = @lsCurrMTR_SUBCD
                  AND GEUSDODT.ASSET_CLS  = @lsCurrASSET_CLS
                  AND EXISTS (SELECT 1
                                FROM GEUSDOCT M
                               WHERE M.TOUT_DTE   = @lsCurrDTE
                                 AND GEUSDODT.TOUT_CLS   = M.TOUT_CLS
                                 AND GEUSDODT.DEPT_CD    = M.DEPT_CD
                                 AND GEUSDODT.YR         = M.YR
                                 AND GEUSDODT.SEQ        = M.SEQ )
              END

              SELECT @lfCurrADJ_SUM_QTY = @lfCurrCalc_Out_QTY
              SELECT @lfCurrB_M_STCK_QTY =   @lfCurrREAL_SUM_QTY
          END
--          Print ' REAL_SUM_QTY = %1!, B_M_STCK_QTY = %2!,ADJ_SUM_QTY = %3!, lfCurrCalc_Out_QTY =  %4!   ',
--                  @lfCurrREAL_SUM_QTY, @lfCurrB_M_STCK_QTY, @lfCurrADJ_SUM_QTY, @lfCurrCalc_Out_QTY
          /* 물품코드  일통계자료 생성 */
           INSERT INTO GEUSDLDT ( USE_DEPT_CD
                                , MANA_DEPT_CD
                                , ASSET_CLS
                                , MTR_CD
                                , MTR_SUBCD
                                , DTE
                                , B_M_STCK_QTY
                                , PUTIN_SUM_QTY
                                , TOUT_SUM_QTY
                                , BACK_PUTIN_SUM_QTY
                                , BACK_POUT_SUM_QTY
                                , ADJ_SUM_QTY
                                , BAD_SUM_QTY
                                , OCS_SUM_QTY )
                     VALUES     ( @lsCurrUSE_DEPT
                                , @lsCurrMGR_DEPT
                                , @lsCurrASSET_CLS
                                , @lsCurrMTR_CD
                                , @lsCurrMTR_SUBCD
                                , @lsCurrDTE
                                , @lfCurrB_M_STCK_QTY
                                , @lfCurrPUTIN_SUM_QTY
                                , @lfCurrTOUT_SUM_QTY
                                , @lfCurrBACK_PUTIN_SUM_QTY
                                , @lfCurrBACK_POUT_SUM_QTY
                                , @lfCurrADJ_SUM_QTY
                                , @lfCurrBAD_SUM_QTY
                                , @lfCurrOCS_SUM_QTY   )

            if @@ERROR <> 0
            Begin
               Rollback transaction
               raiserror 99999' PROC_STOCK_GEUSDLDT 프로시져) PROC_STOCK_GEUSDLDT Error'
               Close cur_PROC_STOCK_GEUSDLST
               deallocate cursor cur_PROC_STOCK_GEUSDLST
               Return @@ERROR
            End

            Fetch cur_PROC_STOCK_GEUSDLST Into   @lsCurrMGR_DEPT
                                               , @lsCurrUSE_DEPT
                                               , @lsCurrASSET_CLS
                                               , @lsCurrMTR_CD
                                               , @lsCurrMTR_SUBCD
                                               , @lsCurrDTE
                                               , @lfCurrPUTIN_SUM_QTY
                                               , @lfCurrBACK_POUT_SUM_QTY
                                               , @lfCurrTOUT_SUM_QTY
                                               , @lfCurrBACK_PUTIN_SUM_QTY
                                               , @lfCurrADJ_SUM_QTY
                                               , @lfCurrOCS_SUM_QTY
                                               , @lfCurrREAL_SUM_QTY
   End  -- while
   Close cur_PROC_STOCK_GEUSDLST
   deallocate cursor cur_PROC_STOCK_GEUSDLST
   drop table #GEUSDLDT_CALC
end

/*

SELECT * FROM GEUSDLDT
WHERE MTR_CD = 'APLI'
AND DTE > '2006'

SELECT * FROM GEUSDODT
WHERE MTR_CD = 'TACZ6'
AND YR = '2006'


SELECT * FROM GEUSDOCT
WHERE YR = '2006'
AND TOUT_DTE > '2006-01'
AND RTRIM(TOUT_DTE) IS NULL

select COUNT(*) from GEUSDSTT
where MTR_CD = 'ATI'


SELECT DISTINCT MTR_CD FROM GEUSDLDT
WHERE B_M_STCK_QTY < 0
AND DTE > '2006'

EXEC PROC_STOCK_GEUSDLDT '14AA','2006-07-27','','NAHC35'
*/


