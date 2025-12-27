/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : PROC_STOCK_GEMTSTDT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul 25 2006  4:19PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : PROC_STOCK_GEMTSTDT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'PROC_STOCK_GEMTSTDT')
begin
    DROP procedure PROC_STOCK_GEMTSTDT
end
go
CREATE  PROCEDURE PROC_STOCK_GEMTSTDT  @Dept_Cd VarChar(05)
                                     , @St_Date VarChar(10) = '2004-09-01'
                                     , @Et_Date VarChar(10) = '9999-99-99'
                                     , @Mtr_Cd VarChar(07) = null
AS
     /* -------------------------------------------------------------------------------------------------------- */
     Declare
               @lsCurrASSET_CLS             VarChar(1)
             , @lsCurrMTR_CD       VarChar(7)
             , @lsCurrMTR_SUBCD             VarChar(2)
             , @lsCurrDTE                   VarChar(10)
             , @lfCurrPUTIN_SUM_QTY         numeric(12, 2)
             , @lfCurrBACK_POUT_SUM_QTY     numeric(12, 2)
          , @lfCurrTOUT_SUM_QTY          numeric(12, 2)
             , @lfCurrBACK_PUTIN_SUM_QTY    numeric(12, 2)
             , @lfCurrADJ_SUM_QTY           numeric(12, 2)
             , @lfCurrPUTIN_SUM_MONY        numeric(12, 2)
             , @lfCurrBACK_POUT_SUM_MONY    numeric(12, 2)
             , @lfPrevB_M_STCK_QTY          numeric(12, 2)
             , @lfPrevB_M_STCK_MONY         numeric(12, 2)
             , @lfPrevAVE_PRC               numeric(12, 2)
             , @lfCurrB_M_STCK_QTY          numeric(12, 2)
             , @lfCurrB_M_STCK_MONY         numeric(12, 2)
             , @lfCurrAVE_PRC               numeric(12, 2)
             , @lfCurrTOUT_SUM_MONY         numeric(12, 2)
             , @lfCurrBACK_PUTIN_SUM_MONY   numeric(12, 2)
             , @lfCurrADJ_SUM_MONY          numeric(12, 2)

     Declare   @sMsg Varchar(100)

/* -------------------------------------------------------------------------------------------------------- */
begin
      /* 먼저 일통계,이동평균단가 테이블 내역을 삭제하고 시작하는걸로 하자고..만일을 대비해서.... */
      /* 개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.  */
      /* 재고자산 일통계 정보 삭제 */
      DELETE FROM GEMTSTDT
      WHERE DTE  BETWEEN ISNULL(RTRIM(@St_Date), DTE )
                     AND ISNULL(RTRIM(@Et_Date), DTE )
        AND DTE NOT LIKE '%00'
        AND DTE > '2004-09-00'
        AND ASSET_CLS = '1'
        AND MTR_CD  = ISNULL(RTRIM(@Mtr_Cd), MTR_CD)
        AND EXISTS (SELECT  1 FROM GEMTCDIT B
                    WHERE B.ASSET_CLS = GEMTSTDT.ASSET_CLS
                      AND B.MTR_CD    = GEMTSTDT.MTR_CD
                      AND B.MTR_SUBCD = GEMTSTDT.MTR_SUBCD
                      AND B.MGT_DEPT  = RTRIM(@Dept_Cd))
    if @@ERROR <> 0
      begin
          Rollback transaction
             raiserror 99999 'PROC_STOCK_GEMTSTDT 프로시져) Delete GEMTSTDT Error 발생.'
             return @@ERROR
      end

      /* 재고자산 이동평균단가 정보 삭제 */
      DELETE  FROM GEMAVPRT
      WHERE OCC_DTE  BETWEEN ISNULL(RTRIM(@St_Date), OCC_DTE )
                         AND ISNULL(RTRIM(@Et_Date), OCC_DTE )
        and OCC_DTE NOT LIKE '%00'
        and OCC_DTE > '2004-09-00'
        and ASSET_CLS = '1'
        and MTR_CD  = ISNULL(RTRIM(@Mtr_Cd), MTR_CD)
        and EXISTS (SELECT  1  from GEMTCDIT B
                    WHERE B.ASSET_CLS = GEMAVPRT.ASSET_CLS
                      AND B.MTR_CD    = GEMAVPRT.MTR_CD
                      AND B.MTR_SUBCD = GEMAVPRT.MTR_SUBCD
                      AND B.MGT_DEPT  = RTRIM(@Dept_Cd))
      if @@ERROR <> 0
      begin
          Rollback transaction
             raiserror 99999 'PROC_STOCK_GEMTSTDT 프로시져) Delete GEMAVPRT Error 발생.'
             return @@ERROR
      end

      SELECT   A.PUTIN_DTE                                                      DTE
              ,B.ASSET_CLS                                                      ASSET_CLS
              ,B.MTR_CD                   MTR_CD
              ,B.MTR_SUBCD                                                      MTR_SUBCD
              ,(CASE WHEN A.PUTIN_CLS = 'A' THEN B.QTY ELSE 0 END)              PUTIN_SUM_QTY
              ,(CASE WHEN A.PUTIN_CLS = 'C' THEN B.QTY ELSE 0 END)              BACK_POUT_SUM_QTY
              , 0                                                               TOUT_SUM_QTY
              , 0                                                               BACK_PUTIN_SUM_QTY
          , 0                                                               ADJ_SUM_QTY
              ,(CASE WHEN A.PUTIN_CLS = 'A' THEN B.PUTIN_MONY ELSE 0 END)       PUTIN_SUM_MONY
              ,(CASE WHEN A.PUTIN_CLS = 'C' THEN B.PUTIN_MONY ELSE 0 END)       BACK_POUT_SUM_MONY
      INTO #GEMTSTDT_CALC
          FROM GEMDPICT A ,GEMDPIDT B ,GEMTCDIT C
         WHERE A.PUTIN_CLS            = B.PUTIN_CLS
           AND A.DEPT_CD              = B.DEPT_CD
           AND A.YR                   = B.YR
           AND A.SEQ                  = B.SEQ
           AND C.ASSET_CLS            = B.ASSET_CLS
           AND C.MTR_CD               = B.MTR_CD
           AND C.MTR_SUBCD            = B.MTR_SUBCD
           AND A.DEPT_CD              = @Dept_Cd
           AND B.QTY                 <> 0
           AND B.MTR_CD     = ISNULL(RTRIM(@Mtr_Cd), B.MTR_CD    )
           AND A.PUTIN_DTE  BETWEEN ISNULL(RTRIM(@St_Date), A.PUTIN_DTE )
                                       AND ISNULL(RTRIM(@Et_Date), A.PUTIN_DTE )
      INSERT INTO #GEMTSTDT_CALC
      SELECT   A.TOUT_DTE                                                            DTE
              ,B.ASSET_CLS                                                           ASSET_CLS
              ,B.MTR_CD                                                              MTR_CD
              ,B.MTR_SUBCD                                                           MTR_SUBCD
              ,0                                                                     PUTIN_SUM_QTY
              ,0                                                                     BACK_POUT_SUM_QTY
              ,(CASE WHEN A.TOUT_CLS NOT IN ('C','D','T') THEN B.QTY ELSE 0 END)     TOUT_SUM_QTY
              ,(CASE WHEN A.TOUT_CLS ='C' THEN B.QTY ELSE 0 END)                    BACK_PUTIN_SUM_QTY
              ,(CASE WHEN A.TOUT_CLS IN ('D','T') THEN B.QTY ELSE 0 END)             ADJ_SUM_QTY
              , 0                                                                    PUTIN_SUM_MONY
              , 0                                                                    BACK_POUT_SUM_MONY

          FROM GEMDPOCT A , GEMDPODT B , GEMTCDIT C
         WHERE A.TOUT_CLS             = B.TOUT_CLS
           AND A.DEPT_CD     = B.DEPT_CD
           AND A.YR                   = B.YR
           AND A.SEQ                  = B.SEQ
           AND C.ASSET_CLS            = B.ASSET_CLS
           AND C.MTR_CD               = B.MTR_CD
           AND C.MTR_SUBCD            = B.MTR_SUBCD
           AND A.DEPT_CD              = @Dept_Cd
           AND B.QTY                 <> 0
           AND B.MTR_CD    = ISNULL(RTRIM(@Mtr_Cd), B.MTR_CD    )
           AND A.TOUT_DTE  BETWEEN ISNULL(RTRIM(@St_Date), A.TOUT_DTE )
                     AND ISNULL(RTRIM(@Et_Date), A.TOUT_DTE )

      Declare cur_PROC_STOCK_GEMTSTDT cursor     -- cursor 선언
      For
          SELECT  ASSET_CLS                           ASSET_CLS
                 ,MTR_CD     MTR_CD
                 ,MTR_SUBCD                           MTR_SUBCD
                 ,DTE                                 DTE
                 ,SUM(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY
                 ,SUM(BACK_POUT_SUM_QTY    )     BACK_POUT_SUM_QTY
                 ,SUM(TOUT_SUM_QTY         )          TOUT_SUM_QTY
                 ,SUM(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY
                 ,SUM(ADJ_SUM_QTY          )          ADJ_SUM_QTY
                 ,SUM(PUTIN_SUM_MONY       )          PUTIN_SUM_MONY
                 ,SUM(BACK_POUT_SUM_MONY   )          BACK_POUT_SUM_MONY
             from  #GEMTSTDT_CALC
          GROUP BY  ASSET_CLS , MTR_CD , MTR_SUBCD , DTE
/*
      Declare cur_PROC_STOCK_GEMTSTDT cursor     -- cursor 선언
      For
          -- 기간별 입출고내역조회
          SELECT  ASSET_CLS                           ASSET_CLS
                 ,MTR_CD                              MTR_CD
                 ,MTR_SUBCD  MTR_SUBCD
                 ,DTE                                 DTE
                 ,SUM(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY
                 ,SUM(BACK_POUT_SUM_QTY    )          BACK_POUT_SUM_QTY
                 ,SUM(TOUT_SUM_QTY  )          TOUT_SUM_QTY
                 ,SUM(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY
                 ,SUM(ADJ_SUM_QTY          )          ADJ_SUM_QTY
                 ,SUM(PUTIN_SUM_MONY       )          PUTIN_SUM_MONY
,SUM(BACK_POUT_SUM_MONY   )          BACK_POUT_SUM_MONY
             from (
             --일출고내역조회
             SELECT   A.PUTIN_DTE                                                      DTE
                     ,B.ASSET_CLS                                 ASSET_CLS
                     ,B.MTR_CD                                                         MTR_CD
                     ,B.MTR_SUBCD                                                      MTR_SUBCD
   ,(CASE WHEN A.PUTIN_CLS = 'A' THEN B.QTY ELSE 0 END)              PUTIN_SUM_QTY
                     ,(CASE WHEN A.PUTIN_CLS = 'C' THEN B.QTY ELSE 0 END)              BACK_POUT_SUM_QTY
                     , 0                      TOUT_SUM_QTY
                     , 0                                                               BACK_PUTIN_SUM_QTY
                     , 0                                                               ADJ_SUM_QTY
         ,(CASE WHEN A.PUTIN_CLS = 'A' THEN B.PUTIN_MONY ELSE 0 END)       PUTIN_SUM_MONY
                     ,(CASE WHEN A.PUTIN_CLS = 'C' THEN B.PUTIN_MONY ELSE 0 END)       BACK_POUT_SUM_MONY
                 FROM GEMDPICT A ,GEMDPIDT B ,GEMTCDIT C
                WHERE A.PUTIN_CLS            = B.PUTIN_CLS
                  AND A.DEPT_CD              = B.DEPT_CD
                  AND A.YR                   = B.YR
                  AND A.SEQ                  = B.SEQ
                  AND C.ASSET_CLS            = B.ASSET_CLS
                  AND C.MTR_CD               = B.MTR_CD
                  AND C.MTR_SUBCD            = B.MTR_SUBCD
                  AND A.DEPT_CD              = @Dept_Cd
                  AND B.QTY                 <> 0
                  AND B.MTR_CD     = ISNULL(RTRIM(@Mtr_Cd), B.MTR_CD    )
                  AND A.PUTIN_DTE  BETWEEN ISNULL(RTRIM(@St_Date), A.PUTIN_DTE )
                                       AND ISNULL(RTRIM(@Et_Date), A.PUTIN_DTE )
            UNION ALL
             SELECT   A.TOUT_DTE                                                            DTE
                     ,B.ASSET_CLS                                                           ASSET_CLS
                     ,B.MTR_CD                                            MTR_CD
                     ,B.MTR_SUBCD                                                           MTR_SUBCD
                     ,0                                                                     PUTIN_SUM_QTY
                     ,0                                                                     BACK_POUT_SUM_QTY
                     ,(CASE WHEN A.TOUT_CLS NOT IN ('C','D','T') THEN B.QTY ELSE 0 END)     TOUT_SUM_QTY
                     ,(CASE WHEN A.TOUT_CLS = 'C' THEN B.QTY ELSE 0 END)                    BACK_PUTIN_SUM_QTY
                     ,(CASE WHEN A.TOUT_CLS IN ('D','T') THEN B.QTY ELSE 0 END)             ADJ_SUM_QTY
                     , 0                       PUTIN_SUM_MONY
                     , 0                                                                    BACK_POUT_SUM_MONY
                 FROM GEMDPOCT A , GEMDPODT B , GEMTCDIT C
                WHERE A.TOUT_CLS = B.TOUT_CLS
                  AND A.DEPT_CD              = B.DEPT_CD
                  AND A.YR                   = B.YR
                  AND A.SEQ                  = B.SEQ

                  AND C.ASSET_CLS            = B.ASSET_CLS
     AND C.MTR_CD               = B.MTR_CD
                  AND C.MTR_SUBCD            = B.MTR_SUBCD
                  AND A.DEPT_CD              = @Dept_Cd
                  AND B.QTY                 <> 0
                  AND B.MTR_CD    = ISNULL(RTRIM(@Mtr_Cd), B.MTR_CD    )
                  AND A.TOUT_DTE  BETWEEN ISNULL(RTRIM(@St_Date), A.TOUT_DTE )
                                      AND ISNULL(RTRIM(@Et_Date), A.TOUT_DTE )
           )  KK
           GROUP BY  ASSET_CLS , MTR_CD , MTR_SUBCD , DTE
*/

      Open cur_PROC_STOCK_GEMTSTDT
      Fetch cur_PROC_STOCK_GEMTSTDT Into   @lsCurrASSET_CLS
                                         , @lsCurrMTR_CD
                                         , @lsCurrMTR_SUBCD
                    , @lsCurrDTE
                                         , @lfCurrPUTIN_SUM_QTY
                                         , @lfCurrBACK_POUT_SUM_QTY
                                         , @lfCurrTOUT_SUM_QTY
                  , @lfCurrBACK_PUTIN_SUM_QTY
                                         , @lfCurrADJ_SUM_QTY
                                         , @lfCurrPUTIN_SUM_MONY
                                         , @lfCurrBACK_POUT_SUM_MONY
    Print 'open _cur '
    While @@Sqlstatus != 2
    Begin
          Print 'while _cur '
          SELECT  @lfPrevB_M_STCK_MONY  = 0
                , @lfPrevB_M_STCK_QTY   = 0
                , @lfPrevAVE_PRC        = 0
                , @lfCurrAVE_PRC     = 0


          /*전일재고량, 재고액 조회*/
          SELECT @lfPrevB_M_STCK_MONY  = B_M_STCK_MONY
                ,@lfPrevB_M_STCK_QTY   = B_M_STCK_QTY
                FROM GEMTSTDT
          WHERE ASSET_CLS = @lsCurrASSET_CLS
            AND MTR_CD    = @lsCurrMTR_CD
            AND MTR_SUBCD = @lsCurrMTR_SUBCD
            AND DTE      < @lsCurrDTE
          GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
          HAVING  DTE = MAX(DTE)

          /*전일 이동평균단가 조회*/
          SELECT @lfPrevAVE_PRC  = AVE_PRC
                ,@lfCurrAVE_PRC  = AVE_PRC
                FROM GEMAVPRT
          WHERE ASSET_CLS = @lsCurrASSET_CLS
            AND MTR_CD    = @lsCurrMTR_CD
            AND MTR_SUBCD = @lsCurrMTR_SUBCD
            AND OCC_DTE   < @lsCurrDTE
          GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
          HAVING  OCC_DTE = MAX(OCC_DTE)


          /* 현재고량 = 전일재고량+입고량-반출량-불출량+반입량-조정량 */
          SELECT @lfCurrB_M_STCK_QTY =   @lfPrevB_M_STCK_QTY
                                    + @lfCurrPUTIN_SUM_QTY
                                       - @lfCurrBACK_POUT_SUM_QTY
                                       - @lfCurrTOUT_SUM_QTY
                                       + @lfCurrBACK_PUTIN_SUM_QTY
                                       - @lfCurrADJ_SUM_QTY

          /* 입고수량이 존재할경우 이동평균단가 재계산 */
          if @lfCurrPUTIN_SUM_QTY <> 0
          begin
               /* (전일재고금액+입고금액)이 0 인 경우 skip - 2005.04.07 */
               if (@lfPrevB_M_STCK_MONY + @lfCurrPUTIN_SUM_MONY) = 0
                    SELECT @lfCurrAVE_PRC = 0
               else
                    /* 당일 이동평균단가(소수다섯자리이하절사) = (전일재고금액+입고금액)/(전일재고량+입고량) */
                  SELECT @lfCurrAVE_PRC = Convert(numeric(19, 5),
                                                    ROUND( (@lfPrevB_M_STCK_MONY + @lfCurrPUTIN_SUM_MONY) /
                                                           (@lfPrevB_M_STCK_QTY + @lfCurrPUTIN_SUM_QTY), 5))
          end

          SELECT @lfCurrBACK_POUT_SUM_MONY = ROUND((@lfCurrBACK_POUT_SUM_QTY * @lfCurrAVE_PRC),5)
          SELECT @lfCurrTOUT_SUM_MONY = ROUND((@lfCurrTOUT_SUM_QTY * @lfCurrAVE_PRC),5)
          SELECT @lfCurrBACK_PUTIN_SUM_MONY = ROUND((@lfCurrBACK_PUTIN_SUM_QTY * @lfCurrAVE_PRC),5)
          SELECT @lfCurrADJ_SUM_MONY = ROUND((@lfCurrADJ_SUM_QTY * @lfCurrAVE_PRC),5)

          SELECT @lfCurrB_M_STCK_MONY =  @lfPrevB_M_STCK_MONY
                  + @lfCurrPUTIN_SUM_MONY
                                       - @lfCurrBACK_POUT_SUM_MONY
                                       - @lfCurrTOUT_SUM_MONY
                                       + @lfCurrBACK_PUTIN_SUM_MONY
                           - @lfCurrADJ_SUM_MONY

          if (@lfCurrB_M_STCK_QTY = 0) and (@lfCurrB_M_STCK_MONY <> 0)
          begin
               /* 현재고수량이 0일경우 현재고금액을 0으로 바꿔주고..출고금액에 남은 현재고금액을 더해주다. */
            if @lfCurrTOUT_SUM_MONY > 0
               begin
                    SELECT @lfCurrTOUT_SUM_MONY = @lfCurrTOUT_SUM_MONY + @lfCurrB_M_STCK_MONY
               end
               else if @lfCurrBACK_PUTIN_SUM_MONY > 0
               begin
                    SELECT @lfCurrBACK_PUTIN_SUM_MONY = @lfCurrBACK_PUTIN_SUM_MONY + @lfCurrB_M_STCK_MONY
               end
               else if @lfCurrADJ_SUM_MONY > 0
               begin
                    SELECT @lfCurrADJ_SUM_MONY = @lfCurrADJ_SUM_MONY + @lfCurrB_M_STCK_MONY
               end
               SELECT @lfCurrB_M_STCK_MONY = 0
          end
          --
          if ((@lfCurrB_M_STCK_QTY > 0) and (@lfCurrB_M_STCK_MONY < 0))
            SELECT  @lfCurrB_M_STCK_MONY = ABS(@lfCurrB_M_STCK_MONY)


          /* Modify by Lee In-Jae 2005-03-24 */
          /* 물품코드  관리부서로 등록 */
          If not EXISTS(
             SELECT  1 FROM GEMTINIT
             WHERE  ASSET_CLS = @lsCurrASSET_CLS
               AND  MTR_CD = @lsCurrMTR_CD
               AND  MTR_SUBCD = @lsCurrMTR_SUBCD
               AND  INIT_YM = substring(@St_Date,1,7))
             INSERT INTO GEMTINIT(INIT_YM, MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD)
              VALUES(SUBSTRING(@St_Date,1,7)
                             , @Dept_Cd
                             , @lsCurrASSET_CLS
                             , @lsCurrMTR_CD
                             , @lsCurrMTR_SUBCD )

            if @@ERROR <> 0
            Begin
               Rollback transaction
               raiserror 99999 'PROC_STOCK_GEMTSTDT 프로시져) PROC_STOCK_GEMTSTDT Error '
               Close cur_PROC_STOCK_GEMTSTDT
               deallocate cursor cur_PROC_STOCK_GEMTSTDT
               Return @@ERROR
  End

          /* 물품코드  일통계자료 생성 */
           INSERT INTO GEMTSTDT ( ASSET_CLS
                                , MTR_CD
                                , MTR_SUBCD
                                , DTE
, B_M_STCK_QTY
                                , B_M_STCK_MONY
                                , PUTIN_SUM_QTY
                                , TOUT_SUM_QTY
                                , BACK_PUTIN_SUM_QTY
                                , BACK_POUT_SUM_QTY
                                , ADJ_SUM_QTY
                                , PUTIN_SUM_MONY
                                , TOUT_SUM_MONY
                                , BACK_PUTIN_SUM_MONY
                                , BACK_POUT_SUM_MONY
                                , ADJ_SUM_MONY  )
                     VALUES     ( @lsCurrASSET_CLS
                                , @lsCurrMTR_CD
                                , @lsCurrMTR_SUBCD
                                , @lsCurrDTE
                                , @lfCurrB_M_STCK_QTY
                                , @lfCurrB_M_STCK_MONY
                                , @lfCurrPUTIN_SUM_QTY
                                , @lfCurrTOUT_SUM_QTY
        , @lfCurrBACK_PUTIN_SUM_QTY
                                , @lfCurrBACK_POUT_SUM_QTY
                                , @lfCurrADJ_SUM_QTY
                                , @lfCurrPUTIN_SUM_MONY
                                , @lfCurrTOUT_SUM_MONY
                                , @lfCurrBACK_PUTIN_SUM_MONY
                                , @lfCurrBACK_POUT_SUM_MONY
                                , @lfCurrADJ_SUM_MONY   )

            if @@ERROR <> 0
            Begin
 Rollback transaction
               raiserror 99999 'PROC_STOCK_GEMTSTDT 프로시져) PROC_STOCK_GEMTSTDT Error '
               Close cur_PROC_STOCK_GEMTSTDT
               deallocate cursor cur_PROC_STOCK_GEMTSTDT
               Return @@ERROR
      End

           /* 물품코드  이동평균단가자료 생성 */
            INSERT INTO GEMAVPRT ( ASSET_CLS
                                  ,MTR_CD
                                  ,MTR_SUBCD
                                  ,OCC_DTE
                     ,PRC_CLS
                                  ,T_STCK
                                  ,T_STCK_MONY
                                  ,AVE_PRC         )
                          VALUES ( @lsCurrASSET_CLS
       , @lsCurrMTR_CD
                                 , @lsCurrMTR_SUBCD
                                 , @lsCurrDTE
                                 , (case when @lfCurrPUTIN_SUM_QTY > 0 then 'A' else null end)
                                 ,@lfCurrB_M_STCK_QTY
                                 , @lfCurrB_M_STCK_MONY
                                 , @lfCurrAVE_PRC)
        if @@ERROR <> 0
        Begin
           Rollback transaction
           raiserror 99999 'PROC_STOCK_GEMTSTDT 프로시져) PROC_STOCK_GEMTSTDT Error '
           Close cur_PROC_STOCK_GEMTSTDT
           deallocate cursor cur_PROC_STOCK_GEMTSTDT
           Return @@ERROR
        End
      Fetch cur_PROC_STOCK_GEMTSTDT Into   @lsCurrASSET_CLS
                  , @lsCurrMTR_CD
                                         , @lsCurrMTR_SUBCD
                                         , @lsCurrDTE
                                         , @lfCurrPUTIN_SUM_QTY
  , @lfCurrBACK_POUT_SUM_QTY
                                         , @lfCurrTOUT_SUM_QTY
                                         , @lfCurrBACK_PUTIN_SUM_QTY
                                         , @lfCurrADJ_SUM_QTY
             , @lfCurrPUTIN_SUM_MONY
                                         , @lfCurrBACK_POUT_SUM_MONY
   End  -- while
   Print 'END _cur '
   Close cur_PROC_STOCK_GEMTSTDT
   deallocate cursor cur_PROC_STOCK_GEMTSTDT
   drop table #GEMTSTDT_CALC
end



