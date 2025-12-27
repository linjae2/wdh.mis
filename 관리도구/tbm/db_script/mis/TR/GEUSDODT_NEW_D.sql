/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GEUSDODT_NEW_D                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005 10:24PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GEUSDODT_NEW_D                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'GEUSDODT_NEW_D')
begin
    DROP procedure GEUSDODT_NEW_D
end
go

Create Trigger GEUSDODT_NEW_D
    On GEUSDODT_NEW
    For delete
As
-------------------------------------------------------------------------------------------------------------
 Declare
         @fQty Float,
         @IP_SEQ Int,
         @MGT_DEPT varchar(05),
         @BMtr_Cnt  Float,
         @CONV_QTY  Float,
         @RET_STATUS Int

 Declare @TOUT_CLS  varchar(01),
         @DEPT_CD varchar(05),
         @YR  varchar(04),
         @SEQ Int,
         @LINE_NO Int,
         @ASSET_CLS varchar(01),
         @MTR_CD  varchar(07),
         @MTR_SUBCD varchar(02),
         @QTY Float,
         @DMD_QTY Float,
         @CHA_RSN varchar(01),
         @BACK_YN varchar(01),
         @REAL_STCK Float

 Declare @RECE_DEPT_CD  varchar(05),
         @SUB_DOC_NO varchar(15),
         @TOUT_DTE  varchar(10),
         @BACK_RSN  varchar(01),
         @MTR_CNT   Int,
         @TOT_MONY  Float,
         @TOUT_CLS_CD varchar(01),
         @EQUIP_MGTNO varchar(10),
         @ID varchar(05),
         @USER_DATE varchar(10),
         @DMD_CLS varchar(01),
         @DMD_DEPT_CD varchar(05),
         @DMD_YR varchar(04),
         @EM_CLS_CD varchar(01),
         @DMD_SEQ Int,
         @REAL_CALC_YN varchar(01),
         @CALC_YN varchar(01)

 Declare @PUTIN_CLS  varchar(01)    /*2004-07-27 입고구분(일반불출과 반납불출에 따라서 입고구분변경되어야 함)*/


 Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'


----------------------------------------------------------------------------------------------------------
   Select @fQty = 0,@IP_SEQ = 0,
          @BMtr_Cnt = 0,@CONV_QTY = 0,@RET_STATUS = 0
   Select @TOUT_CLS = '',@DEPT_CD = '',@YR = '',@SEQ = 0,@LINE_NO = 0 ,@ASSET_CLS = '',@MTR_CD = '',@MTR_SUBCD = '',
          @QTY = 0,@DMD_QTY = 0,@CHA_RSN = '',@REAL_STCK = 0,@MGT_DEPT = '',@BACK_YN = ''
   Select @RECE_DEPT_CD = '',@SUB_DOC_NO = '',@TOUT_DTE = '',@BACK_RSN  = '',@MTR_CNT  = 0,@TOT_MONY = 0,
          @TOUT_CLS_CD  = '',@EQUIP_MGTNO   = '',@ID    = '',@USER_DATE = '',@DMD_CLS = '',@DMD_DEPT_CD = '',@DMD_YR = '',
          @DMD_SEQ = 0,@REAL_CALC_YN = '',@CALC_YN = ''
   ----------------------------------------------------------------------------------------------------------
   ------- 사용부서불출명세(GEUSDODT_NEW)
   ----------------------------------------------------------------------------------------------------------

   declare curGEUSDODT_NEW cursor for
      SELECT TOUT_CLS, -- 불출구분
             DEPT_CD,  -- 부서코드
             YR,       -- 년도
             SEQ,      -- SQL
             LINE_NO,  -- Line
             ASSET_CLS,--자산구분
             MTR_CD,   --물품코드
             MTR_SUBCD,--물품부코드
IsNull(QTY,0),       -- 수량
             IsNull(REAL_STCK,0), -- 실재고량
             IsNull(DMD_QTY,0),
             REAL_CALC_YN
        FROM deleted -- 청구수량

      SELECT TOUT_CLS, -- 불출구분
             DEPT_CD,  -- 부서코드
             YR,     -- 년도
             SEQ,      -- SQL
             LINE_NO,  -- Line
             ASSET_CLS,--자산구분
             MTR_CD,   --물품코드
             MTR_SUBCD,--물품부코드
             IsNull(QTY,0),       -- 수량
             IsNull(REAL_STCK,0), -- 실재고량
             IsNull(DMD_QTY,0),
             REAL_CALC_YN
        FROM deleted -- 청구수량



   open curGEUSDODT_NEW

   fetch curGEUSDODT_NEW into @TOUT_CLS
                        , @DEPT_CD
                        , @YR
    , @SEQ
                        , @LINE_NO
                        , @ASSET_CLS
                        , @MTR_CD
                        , @MTR_SUBCD
                        , @QTY
                        , @REAL_STCK
                        , @DMD_QTY
                        , @CALC_YN

   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin
      select @EM_CLS_CD = ''


      -- 2005-01-08 사용부서 불출공통에 존재하지 않을경우 error리턴
      if not exists ( Select  1
     From GEUSDOCT
                      Where TOUT_CLS = @TOUT_CLS
                        And DEPT_CD  = @DEPT_CD
                        And YR       = @YR
                        And SEQ      = @SEQ )
      begin
         ROLLBACK TRIGGER WITH RAISERROR 20010 '사용부서불출공통(GEUSDOCT)정보가 없습니다.'
      end


      ----------------------------------------------------------------------------------------------------------
      ------- 사용부서불출공통(GEUSDOCT)
      ----------------------------------------------------------------------------------------------------------
      Select @RECE_DEPT_CD= RECE_DEPT_CD,                                       --수신부서코드
             @DMD_CLS     = Left(SUB_DOC_NO,1),                                 --청구구분
             @SUB_DOC_NO  = SUB_DOC_NO,                                         --참조번호
             @DMD_DEPT_CD = str_replace(Substring(SUB_DOC_NO,2,5),'-',''),      --청구부서
             @DMD_YR      = Substring(SUB_DOC_NO,7,4),                --청구년도
             @DMD_SEQ     = Convert(int,IsNull(Substring(SUB_DOC_NO,11,5),'')), -- 청구일련번호
             @TOUT_DTE    = TOUT_DTE,                                           --불출일자
             @BACK_RSN    = BACK_RSN,                                       --반납사유
             @BACK_YN     = BACK_YN,                                            --상태(반납:Y유효/조정:A/통계:B)
             @MTR_CNT     = MTR_CNT,                                            --물품건수
            @TOUT_CLS_CD = TOUT_CLS_CD,                                        --불출구분코드
             @IP_SEQ      = IP_SEQ,                                             --사용부서 OR 비상약품 입고 SEQ
             @REAL_CALC_YN= REAL_CALC_YN,                               --실재고조정여부( Y-재고조정, N-사용량등록, null-불출처리)  --2005-01-07구분값정리
             @ID          = ID,
             @USER_DATE   = USER_DATE From GEUSDOCT
      Where TOUT_CLS = @TOUT_CLS
        And DEPT_CD  = @DEPT_CD
        And YR       = @YR
        And SEQ      = @SEQ
      ----------------------------------------------------------------------------------------------------------
      -- 물품정보 GEMTCDIT
      ----------------------------------------------------------------------------------------------------------
      Select @MGT_DEPT = MGT_DEPT  --관리부서
      From GEMTCDIT
      Where ASSET_CLS = @ASSET_CLS
        And MTR_CD    = @MTR_CD
        And MTR_SUBCD = @MTR_SUBCD

      SELECT @PUTIN_CLS = (case when  @TOUT_CLS = 'C' then @TOUT_CLS else 'A' end)     /*2004-07-24 불출구분이 반납일 경우는 입고구분도 반납으로 설정*/


      ----------------------------------------------------------------------------------------------------------
      -- 불출시 사용부서 OR 비상약품 입고 SEQ가 존재할경우 start
      ----------------------------------------------------------------------------------------------------------
      if IsNull(@IP_SEQ,0) <> 0
      begin

         If @EM_CLS_CD = 'Y'
         Begin
           select @BMtr_Cnt =@MTR_CNT --- 입고물품건수

            ------------------------------------------------------------------
            --- 비상약품입고공통 GEEMMICT
            ------------------------------------------------------------------
            Update GEEMMICT Set
                 MTR_CNT = @BMtr_Cnt - 1
            Where PUTIN_CLS = @PUTIN_CLS
               And DEPT_CD  = @DEPT_CD
               And YR       = @YR
               And SEQ      = @IP_SEQ
            If @@ERROR <> 0
           Begin
               ROLLBACK TRIGGER WITH RAISERROR 20300 'Update GEEMMICT Error 발생.'
            End
            -------------------------------------------------------------------
            --- 비상약품입고명세 GEEMMIDT
            -------------------------------------------------------------------
            Delete From GEEMMIDT
            Where  PUTIN_CLS = @PUTIN_CLS
              And DEPT_CD   = @DEPT_CD
              And YR        = @YR
              And SEQ       = @IP_SEQ
        And ASSET_CLS = @ASSET_CLS
              And MTR_CD    = @MTR_CD
              And MTR_SUBCD = @MTR_SUBCD
            If @@ERROR <> 0
            Begin

               ROLLBACK TRIGGER WITH RAISERROR 20400 'Delete GEEMMIDT Error 발생.'
 End
            ----------------------------------------------------------------------
            --- 비상약품입고공통 GEEMMICT
            ----------------------------------------------------------------------
            If Not exists(Select 1 From GEEMMIDT
                           Where PUTIN_CLS = @PUTIN_CLS And DEPT_CD = @DEPT_CD
                            And YR = @YR  And SEQ = @IP_SEQ)
            Begin
               Delete From GEEMMICT
               Where PUTIN_CLS= @PUTIN_CLS
      And DEPT_CD  = @DEPT_CD
                 And YR       = @YR
                 And SEQ      = @IP_SEQ
               If @@ERROR <> 0
               Begin

                  ROLLBACK TRIGGER WITH RAISERROR 20500 'Delete GEEMMICT Error 발생.'
     End
            End
         End
         else
         begin
            --------------------------------------------------------------------------------
            -- 사용부서 일반청구에 의한 불출 처리-start
            -- 청구부서의 사용부서 입고공통과 입고명세에 등록
            --------------------------------------------------------------------------------
            Update GEUSDICT Set
               MTR_CNT  = IsNull(MTR_CNT,0) - 1
            Where PUTIN_CLS= @PUTIN_CLS
              And DEPT_CD  = @RECE_DEPT_CD
              And YR       = @YR
              And SEQ      = @IP_SEQ
            If @@ERROR <> 0
            Begin

               ROLLBACK TRIGGER WITH RAISERROR 20600 'Update GEUSDICT Error 발생.'
            End
            ----------------------------------------------------------------------------------------------------------
            --사용부서 입고명세 테이블 생성 GEUSDIDT
            ----------------------------------------------------------------------------------------------------------
            Delete From GEUSDIDT
            Where  PUTIN_CLS = @PUTIN_CLS
              And DEPT_CD   = @RECE_DEPT_CD
              And YR        = @YR
              And SEQ       = @IP_SEQ
              And ASSET_CLS = @ASSET_CLS
            And MTR_CD    = @MTR_CD
              And MTR_SUBCD = @MTR_SUBCD
            If @@ERROR <> 0
            Begin

              ROLLBACK TRIGGER WITH RAISERROR 20700 'Delete GEUSDIDT Error 발생.'
            End
            ----------------------------------------------------------------------------------------------------------
            --사용부서 입고공통 테이블 생성 GEUSDICT
            ----------------------------------------------------------------------------------------------------------
            If Not exists(Select 1 From GEUSDIDT
                           Where PUTIN_CLS = @PUTIN_CLS And DEPT_CD = @RECE_DEPT_CD
                            And YR = @YR  And SEQ = @IP_SEQ)
            Begin
               Delete From GEUSDICT
           Where PUTIN_CLS = @PUTIN_CLS
                 And DEPT_CD = @RECE_DEPT_CD
                 And YR      = @YR
                 And SEQ     = @IP_SEQ
               If @@ERROR <> 0
               Begin

                  ROLLBACK TRIGGER WITH RAISERROR 20800 'Delete GEUSDICT Error 발생.'
               End
            End
         End
      end
      ----------------------------------------------------------------------------------------------------------
      -- 불출시 사용부서 OR 비상약품 입고 SEQ가 존재할경우 end
      ----------------------------------------------------------------------------------------------------------

      ----------------------------------------------------------------------------------------------------------
-- 사용부서 재고원장에 현재고량에 불출수량을 더한다.
      -- 재고원장이 없을경우 Error
      --            있을경우 기존 현재고량에 불출수량을 더한다.
      ----------------------------------------------------------------------------------------------------------
      If Not exists(Select 1
                      From GEUSDSTT
                     Where USE_DEPT_CD  = @DEPT_CD
                   --    And MANA_DEPT_CD = @MGT_DEPT
                       And ASSET_CLS    =  @ASSET_CLS
  And MTR_CD       = @MTR_CD
                       And MTR_SUBCD = @MTR_SUBCD )
      Begin
          ROLLBACK TRIGGER WITH RAISERROR 20500 '사용부서 재고원장 정보가 없습니다.'
      End Else
      Begin

         Update GEUSDSTT
            set CURR_STCK_QTY = CURR_STCK_QTY + @QTY
         Where USE_DEPT_CD  = @DEPT_CD
           -- And MANA_DEPT_CD = @MGT_DEPT
           And ASSET_CLS    = @ASSET_CLS
           And MTR_CD       = @MTR_CD
           And MTR_SUBCD    = @MTR_SUBCD
         If @@ERROR <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 21000 'Update GEUSDSTT Error 발생.'
         End
      End



      if @REAL_CALC_YN = 'Y'
      Begin

         -------------------------------------------------------------------------
  -- 실재고등록으로 인한 재고조정일경우
         -------------------------------------------------------------------------
         Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD               /* 사용부서        */
                                       ,@MGT_DEPT              /* 관리부서        */
                                       ,@ASSET_CLS             /* 자산구분        */
                                       ,@MTR_CD                /* 물품코드        */
                                       ,@MTR_SUBCD             /* 물품부코드      */
                                       ,@TOUT_DTE              /* 일자            */
                                       ,0                      /* 입고수량        */
                                       ,0                /* 불출수량        */
                                       ,0                      /* 반납입고수량    */
                                       ,0                      /* 반납불출수량    */
                                       ,@QTY                /* 재고조정수량    */
                                       ,0                      /* 불량수량        */
                                       ,0                      /* OCS사용량       */
                                       ,'Y'                /* 삭제여부        */
                                       ,@sMsg output           /* MSG처리         */




      End Else   -- 불출
      Begin
        if @TOUT_CLS = 'B'    --일반불출
        begin
           Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD                /* 사용부서        */
                                         ,@MGT_DEPT               /* 관리부서        */
                                         ,@ASSET_CLS              /* 자산구분        */
              ,@MTR_CD                 /* 물품코드        */
                                         ,@MTR_SUBCD              /* 물품부코드      */
                                         ,@TOUT_DTE               /* 일자            */
                       ,0                       /* 입고수량        */
                                         ,@QTY                    /* 불출수량        */
                                         ,0                       /* 반납입고수량    */
                                ,0                       /* 반납불출수량    */
                                         ,0                       /* 재고조정수량    */
                                         ,0                       /* 불량수량        */
                                         ,0                       /* OCS사용량       */
                                         ,'Y'                     /* 삭제여부        */
                                         ,@sMsg output            /* MSG처리      */
        end
        else
        begin                --사용량 반납일경우   반납입고수량으로 처리
           Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD                /* 사용부서        */
                                         ,@MGT_DEPT      /* 관리부서        */
                                         ,@ASSET_CLS              /* 자산구분        */
                                         ,@MTR_CD                 /* 물품코드        */
                                         ,@MTR_SUBCD              /* 물품부코드      */
                                         ,@TOUT_DTE               /* 일자            */
                                         ,0                       /* 입고수량        */
                                         ,0                       /* 불출수량        */
                                         ,@QTY                    /* 반납입고수량    */
                                         ,0                       /* 반납불출수량    */
        ,0                       /* 재고조정수량    */
                                         ,0                       /* 불량수량        */
                                         ,0                       /* OCS사용량       */
                 ,'Y'                     /* 삭제여부        */
                                         ,@sMsg output            /* MSG처리         */

        end
        If @RET_STATUS <> 0
        Begin

           ROLLBACK TRIGGER WITH RAISERROR 21200 @sMsg
        End
      End


       fetch curGEUSDODT_NEW into @TOUT_CLS
                            , @DEPT_CD
                            , @YR
                            , @SEQ
                            , @LINE_NO
                            , @ASSET_CLS
                            , @MTR_CD
                            , @MTR_SUBCD
                            , @QTY
                            , @REAL_STCK
                            , @DMD_QTY
                            , @CALC_YN


   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEUSDODT_NEW

   /* Cusor Deallocate */
   deallocate cursor curGEUSDODT_NEW

RETURN

