
--  PROJECT 명   : 사용부서 불출                                             */


--   drop trigger GEUSDODT_I


Create Trigger GEUSDODT_I
    On GEUSDODT
    For Insert
As
-------------------------------------------------------------------------------------------------------------
 Declare @TOUT_END_CD varchar(01),
         @fQty Float,
         @IP_SEQ Int,
         @MGT_DEPT varchar(05),
         @TOUT_SUM_QTY Float,
         @TOT_DEMND_QTY Float,
         @TOUT_ACCU_QTY Float,
         @BMtr_Cnt  Float,
         @CONV_QTY  Float,
         @TOUT_DMD_QTY Float,
         @fDMD_QTY Float,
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
         @TOUT_CLS_CD   varchar(01),
         @EQUIP_MGTNO   varchar(10),
         @ID    varchar(05),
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
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                            --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'





----------------------------------------------------------------------------------------------------------
   Select @TOUT_END_CD = '',@fQty = 0,@IP_SEQ = 0,@TOUT_SUM_QTY = 0,@TOT_DEMND_QTY = 0,@TOUT_ACCU_QTY = 0,
          @BMtr_Cnt = 0,@CONV_QTY=0,@TOUT_DMD_QTY = 0,@RET_STATUS = 0
   Select @TOUT_CLS = '',@DEPT_CD = '',@YR = '',@SEQ = 0,@LINE_NO = 0 ,@ASSET_CLS = '',@MTR_CD = '',@MTR_SUBCD = '',
          @QTY = 0,@DMD_QTY = 0,@CHA_RSN = '',@REAL_STCK = 0,@MGT_DEPT = '',@BACK_YN = ''
   Select @RECE_DEPT_CD = '',@SUB_DOC_NO = '',@TOUT_DTE = '',@BACK_RSN  = '',@MTR_CNT  = 0,@TOT_MONY = 0,
          @TOUT_CLS_CD  = '',@EQUIP_MGTNO   = '',@ID = '',@USER_DATE = '',@DMD_CLS = '',@DMD_DEPT_CD = '',@DMD_YR = '',
          @DMD_SEQ = 0,@REAL_CALC_YN = '',@CALC_YN = '',@fDMD_QTY = 0
   ----------------------------------------------------------------------------------------------------------
   ------- 사용부서불출명세(GEUSDODT)
   ----------------------------------------------------------------------------------------------------------
   declare curGEUSDODT cursor for
      Select TOUT_CLS, -- 불출구분
             DEPT_CD,  -- 부서코드
             YR,       -- 년도
             SEQ,      -- SQL
             LINE_NO,  -- Line
             ASSET_CLS,--자산구분
             MTR_CD,   --물품코드
             MTR_SUBCD,--물품부코드
             IsNull(QTY,0),       -- 수량
             IsNull(REAL_STCK,0), -- 실재고량
             IsNull(DMD_QTY,0),   -- 청구수량
             IsNull(REAL_CALC_YN,'')
        FROM inserted



   open curGEUSDODT
   fetch curGEUSDODT into @TOUT_CLS  ,
                          @DEPT_CD   ,
                          @YR        ,
                          @SEQ       ,
                          @LINE_NO   ,
                          @ASSET_CLS ,
                          @MTR_CD    ,
                          @MTR_SUBCD ,
                          @QTY       ,
                          @REAL_STCK ,
                          @DMD_QTY   ,
                          @CALC_YN
   while @@sqlstatus = 0
   begin

      select @EM_CLS_CD = ''

      ----------------------------------------------------------------------------------------------------------
      ------- 사용부서불출공통(GEUSDOCT)
      ----------------------------------------------------------------------------------------------------------
      Select @RECE_DEPT_CD= RECE_DEPT_CD,                                     --수신부서코드
             @DMD_CLS     = Left(SUB_DOC_NO,1),                               --청구구분
             @SUB_DOC_NO  = SUB_DOC_NO,                                       --참조번호
             @DMD_DEPT_CD = str_replace(Substring(SUB_DOC_NO,2,5),'-',''),    --청구부서
             @DMD_YR      = Substring(SUB_DOC_NO,7,4),                        --청구년도
             @DMD_SEQ     = Convert(int,IsNull(Substring(SUB_DOC_NO,11,5),'')),-- 청구일련번호
             @TOUT_DTE    = TOUT_DTE,      --불출일자
             @BACK_RSN    = BACK_RSN,      --반납사유
             @BACK_YN     = BACK_YN,       --상태(반납:Y유효/조정:A/통계:B)
             @MTR_CNT     = MTR_CNT,       --물품건수
             @TOUT_CLS_CD = TOUT_CLS_CD,   --불출구분코드(D:불출,X:실사조정)
             @IP_SEQ      = IP_SEQ,        --사용부서 OR 비상약품 입고 SEQ
             @REAL_CALC_YN= IsNull(REAL_CALC_YN,''),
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
      -- 청구
      ----------------------------------------------------------------------------------------------------------
      If IsNull(@DMD_CLS,'') <> ''
      Begin
         ----------------------------------------------------------------------------------------------------------
         -- 청구 공통 GEREQCMT ('' = 불출하나도없다 ,N = 하나라도 불출 ,Y = 불출완료)
         ----------------------------------------------------------------------------------------------------------
         Select @TOUT_SUM_QTY  = IsNull(TOUT_SUM_QTY,0),  --불출누계수량
                @TOT_DEMND_QTY = IsNull(TOT_DEMND_QTY,0), --총청구수량
                @EM_CLS_CD     = EM_CLS_CD                --비상약품'Y'인경우
         From GEREQCMT
         Where DMD_CLS = @DMD_CLS
           And DEPT_CD = @DMD_DEPT_CD
           And YR      = @DMD_YR
           And SEQ     = @DMD_SEQ
         ----------------------------------------------------------------------------------------------------------
         Update GEREQCMT Set
             TOUT_END_CD  = (Case When (@TOUT_SUM_QTY + @QTY) = 0 Then Null Else 'Y' End),
             TOUT_SUM_QTY = @TOUT_SUM_QTY + @QTY,     --총불출량
             ID           = @ID,
             USER_DATE    = @USER_DATE
         Where DMD_CLS = @DMD_CLS
           And DEPT_CD = @DMD_DEPT_CD
           And YR      = @DMD_YR
           And SEQ     = @DMD_SEQ
         If @@ERROR <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 20100 'Update GEREQCMT Error 발생.'
         End
         ----------------------------------------------------------------------------------------------------------
         -- 청구 명세 ger_upd_GEREQDET02
         ----------------------------------------------------------------------------------------------------------
         Select @TOUT_ACCU_QTY = IsNull(TOUT_ACCU_QTY,0), -- 불출누적수량
                @TOUT_DMD_QTY  = IsNull(DMD_QTY,0)        -- 청구수량
         From GEREQDET
         Where DMD_CLS = @DMD_CLS
           And DEPT_CD = @DMD_DEPT_CD
           And YR      = @DMD_YR
           And SEQ     = @DMD_SEQ
           And ASSET_CLS = @ASSET_CLS
           And MTR_CD    = @MTR_CD
           And MTR_SUBCD = @MTR_SUBCD
         ----------------------------------------------------------------------------------------------------------
         Update GEREQDET Set
             TOUT_END_CD  = (Case When (@TOUT_ACCU_QTY + @QTY) = 0 Then Null  Else 'Y' End),
             TOUT_ACCU_QTY=  @TOUT_ACCU_QTY + @QTY
         Where DMD_CLS = @DMD_CLS
           And DEPT_CD = @DMD_DEPT_CD
           And YR      = @DMD_YR
           And SEQ     = @DMD_SEQ
           And ASSET_CLS = @ASSET_CLS
           And MTR_CD    = @MTR_CD
           And MTR_SUBCD = @MTR_SUBCD
         If @@ERROR <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 20200 'Update GEREQDET Error 발생.'
         End
      End

      ----------------------------------------------------------------------------------------------------------
      --  비상약품 일때......    GEREQCMT 청구시정의 (EM_CLS_CD)
      ----------------------------------------------------------------------------------------------------------
      If @EM_CLS_CD = 'Y'
      Begin

         --------------------------------------------------------------------------------------------------------------------------
         --- 입고물품건수
         --------------------------------------------------------------------------------------------------------------------------
         select @BMtr_Cnt = @MTR_CNT
        /* 2004-09-24 입고물품건수는 청구불출 건수와 동일하므로 수정
         Select @BMtr_Cnt = IsNull(Count(MTR_CNT),0) + 1
         From GEEMMICT
         where PUTIN_CLS = @PUTIN_CLS
           And DEPT_CD   = @DEPT_CD
           And YR        = @YR
           And SEQ       = @IP_SEQ
         */
         --------------------------------------------------------------------------------------------------------------------------
         --- 비상약품입고공통 GEEMMICT
         --------------------------------------------------------------------------------------------------------------------------
                  
         If exists (select 1 from GEEMMICT
                    where PUTIN_CLS = @PUTIN_CLS And DEPT_CD  = @DEPT_CD
                      And YR  = @YR  And SEQ = @IP_SEQ)
         Begin            
             
             Update GEEMMICT Set
                 MTR_CNT    = @BMtr_Cnt
             Where PUTIN_CLS= @PUTIN_CLS
               And DEPT_CD  = @DEPT_CD
               And YR       = @YR
               And SEQ      = @IP_SEQ
             If @@ERROR <> 0
             Begin

                ROLLBACK TRIGGER WITH RAISERROR 20300 'Update GEEMMICT Error 발생'
             End
         End  
         Else
         Begin
             
             insert into GEEMMICT(PUTIN_CLS,DEPT_CD,YR,SEQ,REQ_DEPT_CD,SUB_DOC_NO,PUTIN_DTE,MTR_CNT,ID,USER_DATE)
                   values (@PUTIN_CLS,@DEPT_CD,@YR,@IP_SEQ,@DMD_DEPT_CD,@TOUT_CLS||rtrim(@DEPT_CD)+replicate('-', 5-char_length(rtrim(@DEPT_CD)))||@YR||Convert(VarChar(05),@SEQ),
                          @TOUT_DTE,@BMtr_Cnt,@ID,@USER_DATE)
             If @@ERROR <> 0
             Begin
                ROLLBACK TRIGGER WITH RAISERROR 20400 'Insert GEEMMIDT Error 발생.'
             End
         End
         --------------------------------------------------------------------------------------------------------------------------
         --- 비상약품입고명세 GEEMMIDT
         --------------------------------------------------------------------------------------------------------------------------
         insert into GEEMMIDT(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY)
                  values (@PUTIN_CLS,@DEPT_CD,@YR,@IP_SEQ,@LINE_NO,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@QTY,@DMD_QTY)
         If @@ERROR <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 20500 'Insert GEEMMIDT Error 발생'
         End
      End


      --------------------------------------------------------------------------------------------------------------------------
      --- 사용부서입고
      --------------------------------------------------------------------------------------------------------------------------
      If IsNull(@IP_SEQ,0) <> 0 And @EM_CLS_CD <> 'Y'  ---기타불출시 사용
      Begin
         --------------------------------------------------------------------------------------------------------------------------
         --- 사용부서입고 공통(제제계에서 불출시는 관리부서처럼 수량)
         --------------------------------------------------------------------------------------------------------------------------
         Select @CONV_QTY = 1   /*사용부서간 불출시는 환산수량 적용하지 않음. 2004-09-20*/

         Select @fQty     = IsNull(@QTY * @CONV_QTY,0)
         Select @fDMD_QTY = IsNull(@DMD_QTY * @CONV_QTY,0)

         If Not exists(Select 1 From GEUSDICT
                        Where PUTIN_CLS = @PUTIN_CLS And DEPT_CD = @RECE_DEPT_CD
                         And YR = @YR  And SEQ = @IP_SEQ)
         Begin
            Insert into GEUSDICT(PUTIN_CLS,DEPT_CD,YR,SEQ,SEND_DEPT_CD,SUB_DOC_NO,PUTIN_DTE,MTR_CNT,ID,USER_DATE)
                     Values (@PUTIN_CLS,@RECE_DEPT_CD,@YR,@IP_SEQ,@DEPT_CD,@SUB_DOC_NO,@TOUT_DTE,1,@ID,@USER_DATE)
            If @@ERROR <> 0
            Begin

               ROLLBACK TRIGGER WITH RAISERROR 20600 'Insert GEUSDICT Error 발생.'
            End
         End Else
         Begin
             Update GEUSDICT Set
                MTR_CNT  = IsNull(MTR_CNT,0) + 1
             Where PUTIN_CLS = @PUTIN_CLS
               And DEPT_CD   = @RECE_DEPT_CD
               And YR        = @YR
               And SEQ       = @IP_SEQ
            If @@ERROR <> 0
            Begin

               ROLLBACK TRIGGER WITH RAISERROR 20700 'Update GEUSDICT Error 발생.'
            End
         End
         ----------------------------------------------------------------------------------------------------------
         --사용부서 입고명세 테이블 생성 GEUSDIDT
         ----------------------------------------------------------------------------------------------------------
         Insert Into GEUSDIDT(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY)
               Values (@PUTIN_CLS,@RECE_DEPT_CD,@YR,@IP_SEQ,@LINE_NO,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@fQty,@fDMD_QTY)
         If @@ERROR <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 20800 'Insert GEUSDIDT Error 발생'
         End
      End
      ----------------------------------------------------------------------------------------------------------
      -- 사용부서재고
      ----------------------------------------------------------------------------------------------------------
      If Not exists(Select 1 From GEUSDSTT
                    Where USE_DEPT_CD  = @DEPT_CD
                      And MANA_DEPT_CD = @MGT_DEPT  And ASSET_CLS =  @ASSET_CLS
                      And MTR_CD = @MTR_CD And MTR_SUBCD = @MTR_SUBCD )
      Begin
         Insert Into GEUSDSTT(USE_DEPT_CD,MANA_DEPT_CD,ASSET_CLS,MTR_CD,MTR_SUBCD,
                                    CURR_STCK_QTY,FST_TOUT_DTE,SOME_STCK)
              values(@DEPT_CD,@MGT_DEPT,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,(@QTY*-1),@TOUT_DTE,0)
         If @@ERROR <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 20800 'Insert GEUSDSTT Error 발생.'
         End
      End Else
      Begin
         Update GEUSDSTT set
           CURR_STCK_QTY = CURR_STCK_QTY - @QTY,
           FST_TOUT_DTE  = @TOUT_DTE
         Where USE_DEPT_CD  = @DEPT_CD
           And MANA_DEPT_CD = @MGT_DEPT
           And ASSET_CLS    = @ASSET_CLS
           And MTR_CD       = @MTR_CD
           And MTR_SUBCD    = @MTR_SUBCD
         If @@ERROR <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 20900 'Update GEUSDSTT Error 발생.'
         End
      End
      ----------------------------------------------------------------------------------------------------------
      --  해당일자 이후의 조정분 불출 명세  다시 계산(실재고 조정일때)  왜 그 당시 설정한 실재고량을 맞추기 위해 (서울대병원 배병헌)
      --  사용부서품목별 월통계 입고 생성   (입고량,불출량,반납입고량,반납출고량,조정량,불량,OCS량,입력구분)
      ----------------------------------------------------------------------------------------------------------
      If @REAL_CALC_YN = 'O'  --조정량
      Begin
         Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD,@MGT_DEPT,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,0,0,0,0,@QTY,0,0,'N', @sMsg output
         If @RET_STATUS <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 21100 @sMsg
         End
      End
      Else Begin
        If @REAL_CALC_YN = 'Y'  --이후제고조정
        Begin
           Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD,@MGT_DEPT,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,0,0,0,0,@QTY,0,0,'N', @sMsg output
--         Exec @RET_STATUS = SETCALCGEUSDODT @TOUT_CLS,@DEPT_CD,@YR,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,@QTY,0,'N', @sMsg output
           If @RET_STATUS <> 0
           Begin

              ROLLBACK TRIGGER WITH RAISERROR 21100 @sMsg
           End
        End Else   -- 불출
        Begin
          Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD,@MGT_DEPT,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,0,@QTY,0,0,0,0,0,'N', @sMsg output
          If @RET_STATUS <> 0
          Begin

             ROLLBACK TRIGGER WITH RAISERROR 21200 @sMsg
          End
        End
      End

      fetch curGEUSDODT into @TOUT_CLS  ,
                             @DEPT_CD   ,
                             @YR        ,
                             @SEQ       ,
                             @LINE_NO   ,
                             @ASSET_CLS ,
                             @MTR_CD    ,
                             @MTR_SUBCD ,
                             @QTY       ,
                             @REAL_STCK ,
                             @DMD_QTY   ,
                             @CALC_YN

   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEUSDODT

   /* Cusor Deallocate */
   deallocate cursor curGEUSDODT



Return

